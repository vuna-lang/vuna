.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.globl rt_data_true
rt_data_true:
  .ascii "True"
.globl rt_data_false
rt_data_false:
  .ascii "False"
.globl rt_data_nl
rt_data_nl:
  .ascii "\012"
.globl rt_data_divzero
rt_data_divzero:
  .ascii "vuna: runtime error: division by zero\012"
.globl rt_data_oom
rt_data_oom:
  .ascii "vuna: runtime error: out of memory\012"
.globl rt_data_mem_limit
rt_data_mem_limit:
  .ascii "vuna: runtime error: memory limit exceeded\012"
.globl rt_data_timeout
rt_data_timeout:
  .ascii "vuna: runtime error: timeout exceeded\012"
.globl rt_data_err_prefix
rt_data_err_prefix:
  .ascii "vuna: runtime error: "
.globl rt_data_assert_prefix
rt_data_assert_prefix:
  .ascii "assertion failed: "
.globl rt_data_todo_prefix
rt_data_todo_prefix:
  .ascii "TODO: "
.globl rt_data_impossible
rt_data_impossible:
  .ascii "vuna: runtime error: impossible branch\012"
.globl rt_data_unhandled
rt_data_unhandled:
  .ascii "vuna: runtime error: unhandled effect\012"
.globl rt_data_array_oob
rt_data_array_oob:
  .ascii "vuna: runtime error: Invalid_argument(\"index out of bounds\")\012"
.globl rt_data_path_long
rt_data_path_long:
  .ascii "vuna: runtime error: path too long\012"
.globl rt_data_thread_limit
rt_data_thread_limit:
  .ascii "vuna: runtime error: too many threads (limit 4096)\012"
.globl rt_data_thread_table
rt_data_thread_table:
  .ascii "vuna: runtime error: corrupt thread table entry\012"
.globl rt_data_join_after_detach
rt_data_join_after_detach:
  .ascii "vuna: runtime error: join after detach\012"
.globl rt_data_detach_after_join
rt_data_detach_after_join:
  .ascii "vuna: runtime error: detach after join\012"
.globl rt_data_thread_joining
rt_data_thread_joining:
  .ascii "vuna: runtime error: thread is already joining\012"
.globl rt_data_rmtree_deep
rt_data_rmtree_deep:
  .ascii "vuna: runtime error: directory tree too deep or stack too low\012"
.globl rt_data_proc_self_exe
rt_data_proc_self_exe:
  .ascii "/proc/self/exe\000"
.globl rt_data_tmp_suffix
rt_data_tmp_suffix:
  .ascii ".tmp\000"
.globl rt_data_sh_path
rt_data_sh_path:
  .ascii "/bin/sh\000"
.globl rt_data_sh_dash_c
rt_data_sh_dash_c:
  .ascii "-c\000"
.globl rt_data_dev_ptmx
rt_data_dev_ptmx:
  .ascii "/dev/ptmx\000"
.globl rt_data_dev_pts
rt_data_dev_pts:
  .ascii "/dev/pts/\000"
.globl rt_data_path_env
rt_data_path_env:
  .ascii "PATH\000"
.globl rt_data_env_mem_limit
rt_data_env_mem_limit:
  .ascii "VUNA_NATIVE_MEM_LIMIT\000"
.globl rt_data_env_stack
rt_data_env_stack:
  .ascii "VUNA_NATIVE_STACK_MB\000"
.globl rt_data_env_timeout
rt_data_env_timeout:
  .ascii "VUNA_NATIVE_TIMEOUT_MS\000"
.globl rt_data_env_cpus
rt_data_env_cpus:
  .ascii "VUNA_NATIVE_CPUS\000"
.globl rt_data_env_inherit
rt_data_env_inherit:
  .ascii "VUNA_NATIVE_INHERIT\000"
.globl rt_data_env_fiber_selftest
rt_data_env_fiber_selftest:
  .ascii "VUNA_NATIVE_FIBER_SELFTEST\000"
.globl rt_data_env_prefix
rt_data_env_prefix:
  .ascii "VUNA_NATIVE_\000"
.globl rt_data_cg_cpu_max
rt_data_cg_cpu_max:
  .ascii "/sys/fs/cgroup/cpu.max\000"
.globl rt_data_vdso_clock
rt_data_vdso_clock:
  .ascii "clock_gettime\000"
.globl rt_data_env_no_vdso
rt_data_env_no_vdso:
  .ascii "VUNA_NATIVE_NO_VDSO\000"
.globl rt_data_env_gc_min
rt_data_env_gc_min:
  .ascii "VUNA_NATIVE_GC_MIN\000"
.globl rt_data_env_gc_log
rt_data_env_gc_log:
  .ascii "VUNA_NATIVE_GC_LOG\000"
.globl rt_data_env_gc_par
rt_data_env_gc_par:
  .ascii "VUNA_NATIVE_GC_PAR\000"
.globl rt_data_env_gc_pace
rt_data_env_gc_pace:
  .ascii "VUNA_NATIVE_GC_PACE\000"
.globl rt_data_env_gc_stress
rt_data_env_gc_stress:
  .ascii "VUNA_NATIVE_GC_STRESS\000"
.globl rt_data_env_gc_nofree
rt_data_env_gc_nofree:
  .ascii "VUNA_NATIVE_GC_NOFREE\000"
.globl rt_data_env_gc_cards_all
rt_data_env_gc_cards_all:
  .ascii "VUNA_NATIVE_GC_CARDS_ALL\000"
.globl rt_data_env_gc_nopromote
rt_data_env_gc_nopromote:
  .ascii "VUNA_NATIVE_GC_NOPROMOTE\000"
.globl rt_data_env_gc_workers
rt_data_env_gc_workers:
  .ascii "VUNA_NATIVE_GC_WORKERS\000"
.globl rt_data_env_gc_wait
rt_data_env_gc_wait:
  .ascii "VUNA_NATIVE_GC_WAIT_MS\000"
.globl rt_data_env_gc_check
rt_data_env_gc_check:
  .ascii "VUNA_NATIVE_GC_CHECK\000"
.globl rt_data_gc_bad
rt_data_gc_bad:
  .ascii "  gc.bad: kind=\000"
.globl rt_data_gc_bad_count
rt_data_gc_bad_count:
  .ascii " count=\000"
.globl rt_data_gc_bad_class
rt_data_gc_bad_class:
  .ascii " class=\000"
.globl rt_data_gc_bad_wid
rt_data_gc_bad_wid:
  .ascii " wid=\000"
.globl rt_data_gc_blk
rt_data_gc_blk:
  .ascii " blk=0x\000"
.globl rt_data_gc_corrupt_free
rt_data_gc_corrupt_free:
  .ascii "vuna: runtime error: gc free list corrupt\012\000"
.globl rt_data_gc_corrupt_header
rt_data_gc_corrupt_header:
  .ascii "vuna: runtime error: gc bad block header\012\000"
.globl rt_data_gc_n
rt_data_gc_n:
  .ascii "gc n=\000"
.globl rt_data_gc_live
rt_data_gc_live:
  .ascii " live=\000"
.globl rt_data_gc_alloc
rt_data_gc_alloc:
  .ascii " alloc=\000"
.globl rt_data_gc_cards
rt_data_gc_cards:
  .ascii " cards=\000"
.globl rt_data_gc_gen_minor
rt_data_gc_gen_minor:
  .ascii " gen=minor\000"
.globl rt_data_gc_gen_full
rt_data_gc_gen_full:
  .ascii " gen=full\000"
.globl rt_data_gc_span
rt_data_gc_span:
  .ascii " span=\000"
.globl rt_data_gc_segs
rt_data_gc_segs:
  .ascii " segs=\000"
.globl rt_data_gc_mapped
rt_data_gc_mapped:
  .ascii " mapped=\000"
.globl rt_data_gc_objs
rt_data_gc_objs:
  .ascii " objs=\000"
.globl rt_data_gc_gcus
rt_data_gc_gcus:
  .ascii " gcus=\000"
.globl rt_data_gc_start
rt_data_gc_start:
  .ascii "gcstart\000"
.globl rt_data_gc_end
rt_data_gc_end:
  .ascii "gcend\000"
.globl rt_data_gc_total
rt_data_gc_total:
  .ascii " total=\000"
.globl rt_data_gc_count
rt_data_gc_count:
  .ascii " n=\000"
.globl rt_data_gc_alloc_prefix
rt_data_gc_alloc_prefix:
  .ascii "alloc \000"
.globl rt_data_gc_eq
rt_data_gc_eq:
  .ascii "=\000"
.globl rt_data_gc_nl
rt_data_gc_nl:
  .ascii "\012\000"
.globl rt_data_gc_hex_digits
rt_data_gc_hex_digits:
  .ascii "0123456789abcdef"
.globl rt_data_gc_site
rt_data_gc_site:
  .ascii "  site: \000"
.globl rt_data_gc_tag
rt_data_gc_tag:
  .ascii " tag=\000"
.globl rt_data_gc_obj
rt_data_gc_obj:
  .ascii " obj=0x\000"
.globl rt_data_gc_header
rt_data_gc_header:
  .ascii " header=0x\000"
.globl rt_data_gc_size
rt_data_gc_size:
  .ascii " size=\000"
.globl rt_data_gc_flags
rt_data_gc_flags:
  .ascii " flags=0x\000"
.globl rt_data_gc_not_heap
rt_data_gc_not_heap:
  .ascii " (not in heap)\000"
.globl rt_data_gc_thread
rt_data_gc_thread:
  .ascii "  thread=\000"
.globl rt_data_gc_pc
rt_data_gc_pc:
  .ascii " pc=0x\000"
.globl rt_data_gc_rsp
rt_data_gc_rsp:
  .ascii " rsp=0x\000"
.globl rt_data_gc_rbp
rt_data_gc_rbp:
  .ascii " rbp=0x\000"
.globl rt_data_gc_state
rt_data_gc_state:
  .ascii "  gc: running=\000"
.globl rt_data_gc_phase
rt_data_gc_phase:
  .ascii " phase=\000"
.globl rt_data_gc_phase_idle
rt_data_gc_phase_idle:
  .ascii "idle\000"
.globl rt_data_gc_phase_sweep
rt_data_gc_phase_sweep:
  .ascii "sweep\000"
.globl rt_data_gc_phase_mark
rt_data_gc_phase_mark:
  .ascii "mark\000"
.globl rt_data_gc_last
rt_data_gc_last:
  .ascii " last=\000"
.globl rt_data_gc_last_minor
rt_data_gc_last_minor:
  .ascii "minor\000"
.globl rt_data_gc_last_full
rt_data_gc_last_full:
  .ascii "full\000"
.globl rt_data_gc_count_kv
rt_data_gc_count_kv:
  .ascii " count=\000"
.globl rt_data_gc_workers_kv
rt_data_gc_workers_kv:
  .ascii " workers=\000"
.globl rt_data_gc_sweep_kv
rt_data_gc_sweep_kv:
  .ascii " sweep=\000"
.globl rt_data_gc_mark_kv
rt_data_gc_mark_kv:
  .ascii " mark=\000"
.globl rt_data_gc_mode_unknown
rt_data_gc_mode_unknown:
  .ascii "unknown\000"
.globl rt_data_gc_live_kv
rt_data_gc_live_kv:
  .ascii " live=\000"
.globl rt_data_gc_mapped_kv
rt_data_gc_mapped_kv:
  .ascii " mapped=\000"
.globl rt_data_gc_segs_kv
rt_data_gc_segs_kv:
  .ascii " segs=\000"
.globl rt_data_gc_threads_kv
rt_data_gc_threads_kv:
  .ascii " threads=\000"
.globl rt_data_gc_parked_kv
rt_data_gc_parked_kv:
  .ascii " parked=\000"
.globl rt_data_gc_trace
rt_data_gc_trace:
  .ascii "  trace:\000"
.globl rt_data_gc_trace_na
rt_data_gc_trace_na:
  .ascii " (unavailable)\000"
.globl rt_data_gc_space
rt_data_gc_space:
  .ascii " \000"
.globl rt_data_gc_dash
rt_data_gc_dash:
  .ascii "-\000"
.globl rt_data_gc_free_flag
rt_data_gc_free_flag:
  .ascii " free\000"
.globl rt_data_gc_old_flag
rt_data_gc_old_flag:
  .ascii " old\000"
.globl rt_data_gc_mark_flag
rt_data_gc_mark_flag:
  .ascii " mark\000"
.globl rt_data_gc_leaf_flag
rt_data_gc_leaf_flag:
  .ascii " leaf\000"
.globl rt_data_trap_site_unknown
rt_data_trap_site_unknown:
  .ascii "unknown\000"
.globl rt_data_site_fperform_none
rt_data_site_fperform_none:
  .ascii "fiber_perform: no handler for effect\000"
.globl rt_data_site_dhandle_status
rt_data_site_dhandle_status:
  .ascii "d_handle: handler status is neither done nor performed\000"
.globl rt_data_site_dself_none
rt_data_site_dself_none:
  .ascii "d_self: no current handler\000"
.globl rt_data_site_dresume_used
rt_data_site_dresume_used:
  .ascii "d_resume: resumption already used\000"
.globl rt_data_site_dresume_tail
rt_data_site_dresume_tail:
  .ascii "d_resume: tail fiber_switch returned\000"
.globl rt_data_site_dresume_nt_used
rt_data_site_dresume_nt_used:
  .ascii "d_resume_nt: resumption already used\000"
.globl rt_data_site_dresume_nt_kind
rt_data_site_dresume_nt_kind:
  .ascii "d_resume_nt: resumption is not inline\000"
.globl rt_data_site_dresume_nt_status
rt_data_site_dresume_nt_status:
  .ascii "d_resume_nt: handler status is neither done nor performed\000"
.globl rt_data_site_fselftest_resume
rt_data_site_fselftest_resume:
  .ascii "fiber_selftest: d_resume returned\000"
.globl rt_data_gc_sweep_par
rt_data_gc_sweep_par:
  .ascii "par\000"
.globl rt_data_gc_sweep_serial_stress
rt_data_gc_sweep_serial_stress:
  .ascii "serial_stress\000"
.globl rt_data_gc_sweep_serial_workers
rt_data_gc_sweep_serial_workers:
  .ascii "serial_workers\000"
.globl rt_data_gc_sweep_serial_segs
rt_data_gc_sweep_serial_segs:
  .ascii "serial_segs\000"
.globl rt_data_gc_mark_par
rt_data_gc_mark_par:
  .ascii "par\000"
.globl rt_data_gc_mark_serial_minor
rt_data_gc_mark_serial_minor:
  .ascii "serial_minor\000"
.globl rt_data_gc_mark_serial_workers
rt_data_gc_mark_serial_workers:
  .ascii "serial_workers\000"
.globl rt_data_gc_mark_serial_paroff
rt_data_gc_mark_serial_paroff:
  .ascii "serial_paroff\000"
.globl rt_data_trap_msg_impossible
rt_data_trap_msg_impossible:
  .ascii "vuna: runtime error: impossible branch\012\000"
.globl rt_data_trap_msg_oom
rt_data_trap_msg_oom:
  .ascii "vuna: runtime error: out of memory\012\000"
.globl rt_data_trap_msg_mem_limit
rt_data_trap_msg_mem_limit:
  .ascii "vuna: runtime error: memory limit exceeded\012\000"
.globl rt_data_trap_msg_divzero
rt_data_trap_msg_divzero:
  .ascii "vuna: runtime error: division by zero\012\000"
.globl rt_data_trap_msg_array_oob
rt_data_trap_msg_array_oob:
  .ascii "vuna: runtime error: Invalid_argument(\"index out of bounds\")\012\000"
.globl rt_data_trap_msg_unhandled
rt_data_trap_msg_unhandled:
  .ascii "vuna: runtime error: unhandled effect\012\000"
.globl rt_data_trap_msg_thread_limit
rt_data_trap_msg_thread_limit:
  .ascii "vuna: runtime error: too many threads\012\000"
.globl rt_data_trap_msg_thread_table
rt_data_trap_msg_thread_table:
  .ascii "vuna: runtime error: corrupt thread table entry\012\000"
.globl rt_data_trap_msg_join_after_detach
rt_data_trap_msg_join_after_detach:
  .ascii "vuna: runtime error: join after detach\012\000"
.globl rt_data_trap_msg_detach_after_join
rt_data_trap_msg_detach_after_join:
  .ascii "vuna: runtime error: detach after join\012\000"
.globl rt_data_trap_msg_thread_joining
rt_data_trap_msg_thread_joining:
  .ascii "vuna: runtime error: thread is already joining\012\000"
.globl rt_data_trap_msg_path_long
rt_data_trap_msg_path_long:
  .ascii "vuna: runtime error: path too long\012\000"
.globl rt_data_trap_msg_rmtree_deep
rt_data_trap_msg_rmtree_deep:
  .ascii "vuna: runtime error: directory tree too deep or stack too low\012\000"
.globl rt_data_trap_msg_gc_worker_wait
rt_data_trap_msg_gc_worker_wait:
  .ascii "vuna: runtime error: gc worker did not acknowledge\012\000"
.globl rt_data_trap_msg_gc_park
rt_data_trap_msg_gc_park:
  .ascii "vuna: runtime error: gc stop-the-world wait timed out\012\000"
.globl rt_data_trap_prefix_err
rt_data_trap_prefix_err:
  .ascii "vuna: runtime error: \000"
.globl rt_data_trap_prefix_assert
rt_data_trap_prefix_assert:
  .ascii "assertion failed: \000"
.globl rt_data_trap_prefix_todo
rt_data_trap_prefix_todo:
  .ascii "TODO: \000"
.globl rt_data_trap_msg_unknown_kind
rt_data_trap_msg_unknown_kind:
  .ascii "vuna: runtime error: unknown trap kind\012\000"
.globl rt_data_trap_field_requested
rt_data_trap_field_requested:
  .ascii " requested=\000"
.globl rt_data_trap_field_live
rt_data_trap_field_live:
  .ascii " live=\000"
.globl rt_data_trap_field_limit
rt_data_trap_field_limit:
  .ascii " limit=\000"
.globl rt_data_trap_field_lhs
rt_data_trap_field_lhs:
  .ascii " lhs=0x\000"
.globl rt_data_trap_field_rhs
rt_data_trap_field_rhs:
  .ascii " rhs=0x\000"
.globl rt_data_trap_field_index
rt_data_trap_field_index:
  .ascii " index=\000"
.globl rt_data_trap_field_length
rt_data_trap_field_length:
  .ascii " length=\000"
.globl rt_data_trap_field_array
rt_data_trap_field_array:
  .ascii " array=0x\000"
.globl rt_data_trap_field_effect_key
rt_data_trap_field_effect_key:
  .ascii " effect_key=\000"
.globl rt_data_trap_field_effect_name
rt_data_trap_field_effect_name:
  .ascii " effect_name=\000"
.globl rt_data_trap_field_slot
rt_data_trap_field_slot:
  .ascii " slot=\000"
.globl rt_data_trap_field_tcb
rt_data_trap_field_tcb:
  .ascii " tcb=0x\000"
.globl rt_data_trap_field_magic
rt_data_trap_field_magic:
  .ascii " magic=0x\000"
.globl rt_data_trap_field_thread
rt_data_trap_field_thread:
  .ascii " thread=0x\000"
.globl rt_data_trap_field_state
rt_data_trap_field_state:
  .ascii " state=\000"
.globl rt_data_trap_field_len
rt_data_trap_field_len:
  .ascii " len=\000"
.globl rt_data_trap_field_cap
rt_data_trap_field_cap:
  .ascii " cap=\000"
.globl rt_data_trap_field_path
rt_data_trap_field_path:
  .ascii " path=0x\000"
.globl rt_data_trap_field_stack_left
rt_data_trap_field_stack_left:
  .ascii " stack_left=\000"
.globl rt_data_trap_field_class
rt_data_trap_field_class:
  .ascii " class=\000"
.globl rt_data_trap_field_wid
rt_data_trap_field_wid:
  .ascii " wid=\000"
.globl rt_data_trap_field_gen
rt_data_trap_field_gen:
  .ascii " gen=\000"
.globl rt_data_trap_field_ack
rt_data_trap_field_ack:
  .ascii " ack=\000"
.globl rt_data_trap_field_tid
rt_data_trap_field_tid:
  .ascii " tid=\000"
.globl rt_data_trap_site_div
rt_data_trap_site_div:
  .ascii "div\000"
.globl rt_data_trap_site_array
rt_data_trap_site_array:
  .ascii "array\000"
.globl rt_data_trap_site_alloc
rt_data_trap_site_alloc:
  .ascii "alloc\000"
.globl rt_data_trap_site_mmap
rt_data_trap_site_mmap:
  .ascii "mmap\000"
.globl rt_data_trap_site_thread
rt_data_trap_site_thread:
  .ascii "thread\000"
.globl rt_data_trap_site_thread_table
rt_data_trap_site_thread_table:
  .ascii "thread.table\000"
.globl rt_data_trap_site_join
rt_data_trap_site_join:
  .ascii "thread.join\000"
.globl rt_data_trap_site_detach
rt_data_trap_site_detach:
  .ascii "thread.detach\000"
.globl rt_data_trap_site_joining
rt_data_trap_site_joining:
  .ascii "thread.joining\000"
.globl rt_data_trap_site_path
rt_data_trap_site_path:
  .ascii "path\000"
.globl rt_data_trap_site_rmtree
rt_data_trap_site_rmtree:
  .ascii "fs.removeTree\000"
.globl rt_data_trap_site_perform
rt_data_trap_site_perform:
  .ascii "perform\000"
.globl rt_data_trap_site_assert
rt_data_trap_site_assert:
  .ascii "assert\000"
.globl rt_data_trap_site_todo
rt_data_trap_site_todo:
  .ascii "todo\000"
.globl rt_data_trap_site_fail
rt_data_trap_site_fail:
  .ascii "prim_fail\000"
.globl rt_data_trap_site_gc
rt_data_trap_site_gc:
  .ascii "gc\000"
.globl rt_data_trap_site_gc_worker
rt_data_trap_site_gc_worker:
  .ascii "gc.worker\000"
.globl rt_data_trap_site_gc_park
rt_data_trap_site_gc_park:
  .ascii "gc.park\000"
.globl rt_data_log_x46_env_x46_level
rt_data_log_x46_env_x46_level:
  .ascii "VUNA_LOG\000"
.globl rt_data_log_x46_env_x46_scope
rt_data_log_x46_env_x46_scope:
  .ascii "VUNA_LOG_SCOPE\000"
.globl rt_data_log_x46_env_x46_format
rt_data_log_x46_env_x46_format:
  .ascii "VUNA_LOG_FORMAT\000"
.globl rt_data_log_x46_env_x46_file
rt_data_log_x46_env_x46_file:
  .ascii "VUNA_LOG_FILE\000"
.globl rt_data_log_x46_name_x46_off
rt_data_log_x46_name_x46_off:
  .ascii "off\000"
.globl rt_data_log_x46_name_x46_none
rt_data_log_x46_name_x46_none:
  .ascii "none\000"
.globl rt_data_log_x46_name_x46_error
rt_data_log_x46_name_x46_error:
  .ascii "error\000"
.globl rt_data_log_x46_name_x46_warn
rt_data_log_x46_name_x46_warn:
  .ascii "warn\000"
.globl rt_data_log_x46_name_x46_info
rt_data_log_x46_name_x46_info:
  .ascii "info\000"
.globl rt_data_log_x46_name_x46_debug
rt_data_log_x46_name_x46_debug:
  .ascii "debug\000"
.globl rt_data_log_x46_name_x46_trace
rt_data_log_x46_name_x46_trace:
  .ascii "trace\000"
.globl rt_data_log_x46_name_x46_jsonl
rt_data_log_x46_name_x46_jsonl:
  .ascii "jsonl\000"
.globl rt_data_log_x46_upper_x46_error
rt_data_log_x46_upper_x46_error:
  .ascii "ERROR\000"
.globl rt_data_log_x46_upper_x46_warn
rt_data_log_x46_upper_x46_warn:
  .ascii "WARN\000"
.globl rt_data_log_x46_upper_x46_info
rt_data_log_x46_upper_x46_info:
  .ascii "INFO\000"
.globl rt_data_log_x46_upper_x46_debug
rt_data_log_x46_upper_x46_debug:
  .ascii "DEBUG\000"
.globl rt_data_log_x46_upper_x46_trace
rt_data_log_x46_upper_x46_trace:
  .ascii "TRACE\000"
.globl rt_data_log_x46_lower_x46_error
rt_data_log_x46_lower_x46_error:
  .ascii "error\000"
.globl rt_data_log_x46_lower_x46_warn
rt_data_log_x46_lower_x46_warn:
  .ascii "warn\000"
.globl rt_data_log_x46_lower_x46_info
rt_data_log_x46_lower_x46_info:
  .ascii "info\000"
.globl rt_data_log_x46_lower_x46_debug
rt_data_log_x46_lower_x46_debug:
  .ascii "debug\000"
.globl rt_data_log_x46_lower_x46_trace
rt_data_log_x46_lower_x46_trace:
  .ascii "trace\000"
.globl rt_data_log_x46_frag_x46_space
rt_data_log_x46_frag_x46_space:
  .ascii " \000"
.globl rt_data_log_x46_frag_x46_nl
rt_data_log_x46_frag_x46_nl:
  .ascii "\012\000"
.globl rt_data_log_x46_json_x46_ts
rt_data_log_x46_json_x46_ts:
  .ascii "{\"ts\":\000"
.globl rt_data_log_x46_json_x46_pid
rt_data_log_x46_json_x46_pid:
  .ascii ",\"pid\":\000"
.globl rt_data_log_x46_json_x46_level
rt_data_log_x46_json_x46_level:
  .ascii ",\"level\":\"\000"
.globl rt_data_log_x46_json_x46_scope
rt_data_log_x46_json_x46_scope:
  .ascii "\",\"scope\":\"\000"
.globl rt_data_log_x46_json_x46_text
rt_data_log_x46_json_x46_text:
  .ascii "\",\"text\":\"\000"
.globl rt_data_log_x46_json_x46_close
rt_data_log_x46_json_x46_close:
  .ascii "\"}\000"
.globl rt_data_log_x46_json_x46_end
rt_data_log_x46_json_x46_end:
  .ascii "\"}\012\000"
.globl rt_data_log_x46_hex
rt_data_log_x46_hex:
  .ascii "0123456789abcdef"
.globl rt_data_obs_x46_env_x46_level
rt_data_obs_x46_env_x46_level:
  .ascii "VUNA_OBS\000"
.globl rt_data_obs_x46_env_x46_file
rt_data_obs_x46_env_x46_file:
  .ascii "VUNA_OBS_FILE\000"
.globl rt_data_obs_x46_env_x46_dir
rt_data_obs_x46_env_x46_dir:
  .ascii "VUNA_OBS_DIR\000"
.globl rt_data_obs_x46_meta_x46_head
rt_data_obs_x46_meta_x46_head:
  .ascii "{\"ph\":\"M\",\"name\":\"vuna.obs.schema\",\"pid\":\000"
.globl rt_data_obs_x46_tid
rt_data_obs_x46_tid:
  .ascii ",\"tid\":\000"
.globl rt_data_obs_x46_meta_x46_args
rt_data_obs_x46_meta_x46_args:
  .ascii ",\"args\":{\"schema\":\"vuna-obs 1\",\"level\":\000"
.globl rt_data_obs_x46_meta_x46_end
rt_data_obs_x46_meta_x46_end:
  .ascii "}}\012\000"
.globl rt_data_obs_x46_mark_x46_head
rt_data_obs_x46_mark_x46_head:
  .ascii "{\"ph\":\"i\",\"ts\":\000"
.globl rt_data_obs_x46_counter_x46_head
rt_data_obs_x46_counter_x46_head:
  .ascii "{\"ph\":\"C\",\"ts\":\000"
.globl rt_data_obs_x46_span_x46_head
rt_data_obs_x46_span_x46_head:
  .ascii "{\"ph\":\"X\",\"ts\":\000"
.globl rt_data_obs_x46_pid
rt_data_obs_x46_pid:
  .ascii ",\"pid\":\000"
.globl rt_data_obs_x46_name
rt_data_obs_x46_name:
  .ascii ",\"name\":\"\000"
.globl rt_data_obs_x46_mark_x46_cat
rt_data_obs_x46_mark_x46_cat:
  .ascii "\",\"cat\":\"vuna.mark\"}\012\000"
.globl rt_data_obs_x46_counter_x46_cat
rt_data_obs_x46_counter_x46_cat:
  .ascii "\",\"cat\":\"vuna.counter\",\"args\":{\"value\":\000"
.globl rt_data_obs_x46_counter_x46_end
rt_data_obs_x46_counter_x46_end:
  .ascii "}}\012\000"
.globl rt_data_obs_x46_cat
rt_data_obs_x46_cat:
  .ascii "\",\"cat\":\"\000"
.globl rt_data_obs_x46_dur
rt_data_obs_x46_dur:
  .ascii "\",\"dur\":\000"
.globl rt_data_obs_x46_span_x46_end
rt_data_obs_x46_span_x46_end:
  .ascii "}\012\000"
.globl rt_data_obs_x46_lab_x46_args
rt_data_obs_x46_lab_x46_args:
  .ascii ",\"args\":{\"def\":\"\000"
.globl rt_data_obs_x46_lab_x46_end
rt_data_obs_x46_lab_x46_end:
  .ascii "\"}}\012\000"
.globl rt_data_obs_x46_slash_x46_vuna
rt_data_obs_x46_slash_x46_vuna:
  .ascii "/vuna-\000"
.globl rt_data_obs_x46_jsonl
rt_data_obs_x46_jsonl:
  .ascii ".jsonl\000"
.globl rt_data_obs_x46_hex
rt_data_obs_x46_hex:
  .ascii "0123456789abcdef"
.globl rt_data_obs_x46_env_x46_interval
rt_data_obs_x46_env_x46_interval:
  .ascii "VUNA_OBS_INTERVAL\000"
.globl rt_data_obs_x46_env_x46_sample
rt_data_obs_x46_env_x46_sample:
  .ascii "VUNA_OBS_SAMPLE\000"
.globl rt_data_obs_x46_sample_x46_name
rt_data_obs_x46_sample_x46_name:
  .ascii ",\"name\":\"vuna.sample.cpu\",\"args\":{\"stack\":[\"\000"
.globl rt_data_obs_x46_sample_x46_mem_x46_name
rt_data_obs_x46_sample_x46_mem_x46_name:
  .ascii ",\"name\":\"vuna.sample.mem\",\"args\":{\"stack\":[\"\000"
.globl rt_data_obs_x46_sample_x46_mid
rt_data_obs_x46_sample_x46_mid:
  .ascii "\"],\"domain\":\000"
.globl rt_data_obs_x46_sample_x46_end
rt_data_obs_x46_sample_x46_end:
  .ascii "}}\012\000"
.globl rt_data_obs_x46_sample_x46_counter
rt_data_obs_x46_sample_x46_counter:
  .ascii ",\"name\":\"vuna.counter.sample.cpu\",\"args\":{\"value\":\000"
.globl rt_data_obs_x46_sample_x46_mem_x46_counter
rt_data_obs_x46_sample_x46_mem_x46_counter:
  .ascii ",\"name\":\"vuna.counter.sample.mem\",\"args\":{\"value\":\000"
.globl rt_data_obs_x46_counter_x46_heap_x46_words
rt_data_obs_x46_counter_x46_heap_x46_words:
  .ascii ",\"name\":\"vuna.counter.heap.words\",\"args\":{\"value\":\000"
.globl rt_data_obs_x46_counter_x46_alloc_x46_words
rt_data_obs_x46_counter_x46_alloc_x46_words:
  .ascii ",\"name\":\"vuna.counter.alloc.words\",\"args\":{\"value\":\000"
.globl rt_data_obs_x46_counter_x46_rss
rt_data_obs_x46_counter_x46_rss:
  .ascii ",\"name\":\"vuna.counter.mem.rss_bytes\",\"args\":{\"value\":\000"
.globl rt_data_obs_x46_counter_x46_peak_x46_rss
rt_data_obs_x46_counter_x46_peak_x46_rss:
  .ascii ",\"name\":\"vuna.counter.mem.peak_rss_bytes\",\"args\":{\"value\":\000"
.globl rt_data_obs_x46_rss_x46_na
rt_data_obs_x46_rss_x46_na:
  .ascii ",\"name\":\"vuna.mark.mem.rss.unavailable\",\"cat\":\"vuna.mark\"}\012\000"
.globl rt_data_obs_x46_trunc_x46_line
rt_data_obs_x46_trunc_x46_line:
  .ascii "{\"ph\":\"i\",\"ts\":0,\"pid\":0,\"tid\":0,\"name\":\"vuna.mark.obs.trace.truncated\",\"cat\":\"vuna.mark\"}\012\000"
.globl rt_data_obs_x46_env_x46_proc
rt_data_obs_x46_env_x46_proc:
  .ascii "VUNA_OBS_PROC\000"
.globl rt_data_obs_x46_env_x46_maxbytes
rt_data_obs_x46_env_x46_maxbytes:
  .ascii "VUNA_OBS_MAX_BYTES\000"
.globl rt_data_obs_x46_proc_x46_default
rt_data_obs_x46_proc_x46_default:
  .ascii "/proc\000"
.globl rt_data_obs_x46_proc_x46_status
rt_data_obs_x46_proc_x46_status:
  .ascii "/self/status\000"
.globl rt_data_obs_x46_needle_x46_rss
rt_data_obs_x46_needle_x46_rss:
  .ascii "VmRSS:\000"
.globl rt_data_obs_x46_needle_x46_hwm
rt_data_obs_x46_needle_x46_hwm:
  .ascii "VmHWM:\000"
.globl vuna_static_vuna_gv_Vunac_x46_Core_x46_Term_x46_freeVarAt_2
vuna_static_vuna_gv_Vunac_x46_Core_x46_Term_x46_freeVarAt_2:
  .quad vuna_gv_Vunac_x46_Core_x46_Term_x46_freeVarAt
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Core_x46_Term_x46_termGlobalNameAt_2
vuna_static_vuna_gv_Vunac_x46_Core_x46_Term_x46_termGlobalNameAt_2:
  .quad vuna_gv_Vunac_x46_Core_x46_Term_x46_termGlobalNameAt
  .quad 2
.globl vuna_static_vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9445_lam239_1
vuna_static_vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9445_lam239_1:
  .quad vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9445_lam239
  .quad 1
.globl vuna_static_vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9442_lam231_1
vuna_static_vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9442_lam231_1:
  .quad vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9442_lam231
  .quad 1
.globl vuna_static_vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9441_lam228_1
vuna_static_vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9441_lam228_1:
  .quad vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9441_lam228
  .quad 1
.globl vuna_static_vuna_Core_x46_liftA2_x36_s9400_lam80_2
vuna_static_vuna_Core_x46_liftA2_x36_s9400_lam80_2:
  .quad vuna_Core_x46_liftA2_x36_s9400_lam80
  .quad 2
.globl vuna_static_vuna_main_lam690_2
vuna_static_vuna_main_lam690_2:
  .quad vuna_main_lam690
  .quad 2
.globl vuna_static_vuna_main_lam697_2
vuna_static_vuna_main_lam697_2:
  .quad vuna_main_lam697
  .quad 2
.globl vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_selfExit_2
vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_selfExit_2:
  .quad vuna_gv_Base_x46_Effect_x46_Process_x46_selfExit
  .quad 2
.globl vuna_static_vuna_main_lam686_1
vuna_static_vuna_main_lam686_1:
  .quad vuna_main_lam686
  .quad 1
.globl vuna_static_vuna_Main_x46_runMain_lam657_2
vuna_static_vuna_Main_x46_runMain_lam657_2:
  .quad vuna_Main_x46_runMain_lam657
  .quad 2
.globl vuna_static_vuna_Main_x46_runMain_lam656_1
vuna_static_vuna_Main_x46_runMain_lam656_1:
  .quad vuna_Main_x46_runMain_lam656
  .quad 1
.globl vuna_static_vuna_Main_x46_runMain_lam667_2
vuna_static_vuna_Main_x46_runMain_lam667_2:
  .quad vuna_Main_x46_runMain_lam667
  .quad 2
.globl vuna_static_vuna_Main_x46_runMain_lam666_1
vuna_static_vuna_Main_x46_runMain_lam666_1:
  .quad vuna_Main_x46_runMain_lam666
  .quad 1
.globl vuna_static_vuna_Main_x46_runMain_lam679_2
vuna_static_vuna_Main_x46_runMain_lam679_2:
  .quad vuna_Main_x46_runMain_lam679
  .quad 2
.globl vuna_static_vuna_Main_x46_runMain_lam678_1
vuna_static_vuna_Main_x46_runMain_lam678_1:
  .quad vuna_Main_x46_runMain_lam678
  .quad 1
.globl vuna_static_vuna_Main_x46_sampleWanted_lam641_1
vuna_static_vuna_Main_x46_sampleWanted_lam641_1:
  .quad vuna_Main_x46_sampleWanted_lam641
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_runCompilerCliFor_8
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_runCompilerCliFor_8:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_runCompilerCliFor
  .quad 8
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_anyHelp_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_anyHelp_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_anyHelp
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_runCompilerCliFor_lam2769_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_runCompilerCliFor_lam2769_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_runCompilerCliFor_lam2769
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_runCompilerCliFor1_9
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_runCompilerCliFor1_9:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_runCompilerCliFor1
  .quad 9
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_stripFailFast_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_stripFailFast_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_stripFailFast
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_stripWithSources_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_stripWithSources_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_stripWithSources
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_stripShowCascade_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_stripShowCascade_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_stripShowCascade
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_flushSarif_5
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_flushSarif_5:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_flushSarif
  .quad 5
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_stripContinueOnError_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_stripContinueOnError_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_stripContinueOnError
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_stripDenyWarnings_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_stripDenyWarnings_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_stripDenyWarnings
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_stripMaxErrors_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_stripMaxErrors_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_stripMaxErrors
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_stripLang_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_stripLang_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_stripLang
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_stripDiagFormat_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_stripDiagFormat_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_stripDiagFormat
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_compileArgs_8
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_compileArgs_8:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_compileArgs
  .quad 8
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_buildArgs_8
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_buildArgs_8:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_buildArgs
  .quad 8
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_auditElabArgs_7
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_auditElabArgs_7:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_auditElabArgs
  .quad 7
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_auditIrArgs_7
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_auditIrArgs_7:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_auditIrArgs
  .quad 7
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_printVersion_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_printVersion_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_printVersion
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_removedCommand_4
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_removedCommand_4:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_removedCommand
  .quad 4
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_helpFor_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_helpFor_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_helpFor
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_unknownCommand_3
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_unknownCommand_3:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_unknownCommand
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkArgs_8
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkArgs_8:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkArgs
  .quad 8
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_markFix_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_markFix_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_markFix
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_markCheckScope_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_markCheckScope_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_markCheckScope
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_markCheckAll_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_markCheckAll_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_markCheckAll
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkEmit_7
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkEmit_7:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkEmit
  .quad 7
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkPkgDir_7
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkPkgDir_7:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkPkgDir
  .quad 7
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkFileEntry_6
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkFileEntry_6:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkFileEntry
  .quad 6
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkPackages_8
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkPackages_8:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkPackages
  .quad 8
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkPackageSeq_8
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkPackageSeq_8:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkPackageSeq
  .quad 8
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_isMachineFormat_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_isMachineFormat_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_isMachineFormat
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkPackagesSpawn_8
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkPackagesSpawn_8:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkPackagesSpawn
  .quad 8
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_markFormatExplicit_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_markFormatExplicit_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_markFormatExplicit
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_checkPackages_lam2661_1
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_checkPackages_lam2661_1:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_checkPackages_lam2661
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_checkPackagesSpawn_lam2640_1
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_checkPackagesSpawn_lam2640_1:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_checkPackagesSpawn_lam2640
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_isWorkspaceRoot_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_isWorkspaceRoot_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_isWorkspaceRoot
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkMemberLayers_8
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkMemberLayers_8:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkMemberLayers
  .quad 8
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkPkgsInProcess_8
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkPkgsInProcess_8:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkPkgsInProcess
  .quad 8
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_checkPackageCode_lam2512_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_checkPackageCode_lam2512_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_checkPackageCode_lam2512
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_checkPackageCode_lam2524_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_checkPackageCode_lam2524_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_checkPackageCode_lam2524
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkPackageErr_7
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkPackageErr_7:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkPackageErr
  .quad 7
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_checkPackageWithFixes_lam2461_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_checkPackageWithFixes_lam2461_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_checkPackageWithFixes_lam2461
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_ownedByPackage_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_ownedByPackage_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_ownedByPackage
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_packageRecover_7
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_packageRecover_7:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_packageRecover
  .quad 7
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_packageRecoverExe_7
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_packageRecoverExe_7:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_packageRecoverExe
  .quad 7
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_packageRecoverLib_7
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_packageRecoverLib_7:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_packageRecoverLib
  .quad 7
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_packageRecoverExe_lam2399_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_packageRecoverExe_lam2399_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_packageRecoverExe_lam2399
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Check_x46_dtCheckRecovering_5
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Check_x46_dtCheckRecovering_5:
  .quad vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Check_x46_dtCheckRecovering
  .quad 5
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_packageEntry_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_packageEntry_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_packageEntry
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_printRecovered_6
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_printRecovered_6:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_printRecovered
  .quad 6
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_printRecovered_lam2384_1
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_printRecovered_lam2384_1:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_printRecovered_lam2384
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_buildParse_13
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_buildParse_13:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_buildParse
  .quad 13
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_markExplain_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_markExplain_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_markExplain
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_markWasmOpt_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_markWasmOpt_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_markWasmOpt
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_buildRun_11
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_buildRun_11:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_buildRun
  .quad 11
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_defaultDir_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_defaultDir_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_defaultDir
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildRun_lam2215_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildRun_lam2215_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildRun_lam2215
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildRun_lam2226_1
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildRun_lam2226_1:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildRun_lam2226
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_isSingleLibraryPackage_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_isSingleLibraryPackage_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_isSingleLibraryPackage
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_libraryOnlyMessage_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_libraryOnlyMessage_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_libraryOnlyMessage
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_workspaceAllPackages_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_workspaceAllPackages_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_workspaceAllPackages
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_selectBuildTargets_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_selectBuildTargets_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_selectBuildTargets
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_workspaceMultiOut_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_workspaceMultiOut_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_workspaceMultiOut
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_buildTargets_12
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_buildTargets_12:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_buildTargets
  .quad 12
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildOne_lam2181_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildOne_lam2181_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildOne_lam2181
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_buildOneGo_11
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_buildOneGo_11:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_buildOneGo
  .quad 11
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildOneGo_lam2124_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildOneGo_lam2124_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildOneGo_lam2124
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_buildOneTarget_11
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_buildOneTarget_11:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_buildOneTarget
  .quad 11
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildOneGo_lam2136_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildOneGo_lam2136_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildOneGo_lam2136
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_checkPackage_8
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_checkPackage_8:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_checkPackage
  .quad 8
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildOneGo_lam2151_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildOneGo_lam2151_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildOneGo_lam2151
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_buildBackendOne_12
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_buildBackendOne_12:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_buildBackendOne
  .quad 12
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildBackendOne_lam1975_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildBackendOne_lam1975_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildBackendOne_lam1975
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildBackendOne_lam2006_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildBackendOne_lam2006_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildBackendOne_lam2006
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildBackendOne_lam2005_1
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildBackendOne_lam2005_1:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildBackendOne_lam2005
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildBackendOne_lam2015_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildBackendOne_lam2015_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildBackendOne_lam2015
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildBackendOne_lam2022_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildBackendOne_lam2022_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildBackendOne_lam2022
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildBackendOne_lam2021_1
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildBackendOne_lam2021_1:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildBackendOne_lam2021
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildBackendOne_lam2036_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildBackendOne_lam2036_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildBackendOne_lam2036
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildBackendOne_lam2035_1
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildBackendOne_lam2035_1:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildBackendOne_lam2035
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_finishWarningsDir_7
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_finishWarningsDir_7:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_finishWarningsDir
  .quad 7
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildBackendOne_lam2059_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildBackendOne_lam2059_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_buildBackendOne_lam2059
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_cleanOutDir_3
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_cleanOutDir_3:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_cleanOutDir
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_compileParse_11
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_compileParse_11:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_compileParse
  .quad 11
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_markRelease_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_markRelease_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_markRelease
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_markObsSample_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_markObsSample_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_markObsSample
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_parseWasmOptLevel_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_parseWasmOptLevel_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_parseWasmOptLevel
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_markOptLevel_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_markOptLevel_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_markOptLevel
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_isKnownTarget_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_isKnownTarget_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_isKnownTarget
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_markTarget_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_markTarget_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_markTarget
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_removedFlag_3
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_removedFlag_3:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_removedFlag
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_compileFinish_10
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_compileFinish_10:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_compileFinish
  .quad 10
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_withOpts_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_withOpts_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_withOpts
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_compileRun_9
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_compileRun_9:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_compileRun
  .quad 9
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_compilePkgDir_9
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_compilePkgDir_9:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_compilePkgDir
  .quad 9
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_compileFileEntry_9
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_compileFileEntry_9:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_compileFileEntry
  .quad 9
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_applyDiagConfig_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_applyDiagConfig_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_applyDiagConfig
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkEntryFileFixes_8
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkEntryFileFixes_8:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkEntryFileFixes
  .quad 8
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_checkEntryFile_lam1757_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_checkEntryFile_lam1757_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_checkEntryFile_lam1757
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Check_x46_dtCheck_5
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Check_x46_dtCheck_5:
  .quad vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Check_x46_dtCheck
  .quad 5
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_handleEntryCheckError_8
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_handleEntryCheckError_8:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_handleEntryCheckError
  .quad 8
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_checkEntryFileFixes_lam1708_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_checkEntryFileFixes_lam1708_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_checkEntryFileFixes_lam1708
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_checkPackageTests_lam1682_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_checkPackageTests_lam1682_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_checkPackageTests_lam1682
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_collectCheckTestSources_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_collectCheckTestSources_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_collectCheckTestSources
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkTestSources_8
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkTestSources_8:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkTestSources
  .quad 8
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkModuleFileFixes_8
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkModuleFileFixes_8:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_checkModuleFileFixes
  .quad 8
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_checkModuleFileEntry_lam1642_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_checkModuleFileEntry_lam1642_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_checkModuleFileEntry_lam1642
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Check_x46_dtCheckModuleFile_5
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Check_x46_dtCheckModuleFile_5:
  .quad vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Check_x46_dtCheckModuleFile
  .quad 5
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_finishFileWarningsP_5
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_finishFileWarningsP_5:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_finishFileWarningsP
  .quad 5
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_checkModuleFileFixes_lam1593_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_checkModuleFileFixes_lam1593_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_checkModuleFileFixes_lam1593
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_applyCheckPolicy_3
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_applyCheckPolicy_3:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_applyCheckPolicy
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_ownedByFile_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_ownedByFile_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_ownedByFile
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_cleanOutDir_lam1557_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_cleanOutDir_lam1557_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_cleanOutDir_lam1557
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_isSingleLibraryPackage_lam1487_1
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_isSingleLibraryPackage_lam1487_1:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_isSingleLibraryPackage_lam1487
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_isSingleLibraryPackage_lam1495_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_isSingleLibraryPackage_lam1495_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_isSingleLibraryPackage_lam1495
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_isSingleLibraryPackage_lam1496_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_isSingleLibraryPackage_lam1496_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_isSingleLibraryPackage_lam1496
  .quad 2
.globl vuna_static_vuna_gv_Base_x46_Data_x46_List_x46_length_1
vuna_static_vuna_gv_Base_x46_Data_x46_List_x46_length_1:
  .quad vuna_gv_Base_x46_Data_x46_List_x46_length
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_handleEntryCheckError_lam1456_1
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_handleEntryCheckError_lam1456_1:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_handleEntryCheckError_lam1456
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_isModuleFileEntry_lam1426_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_isModuleFileEntry_lam1426_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_isModuleFileEntry_lam1426
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_ClosureGraph_x46_topoLayers_3
vuna_static_vuna_gv_Vunac_x46_Loader_x46_ClosureGraph_x46_topoLayers_3:
  .quad vuna_gv_Vunac_x46_Loader_x46_ClosureGraph_x46_topoLayers
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_packageNameOf_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_packageNameOf_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_packageNameOf
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_packageDepsOf_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_packageDepsOf_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_packageDepsOf
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_memberCycleError_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_memberCycleError_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_memberCycleError
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_runMemberLayers_8
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_runMemberLayers_8:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_runMemberLayers
  .quad 8
.globl vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1
vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1:
  .quad vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  .quad 1
.globl vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_childWait_2
vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_childWait_2:
  .quad vuna_gv_Base_x46_Effect_x46_Process_x46_childWait
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_effectiveCheckScopes_lam1356_1
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_effectiveCheckScopes_lam1356_1:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_effectiveCheckScopes_lam1356
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_packageHasLibSurface_lam1347_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_packageHasLibSurface_lam1347_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_packageHasLibSurface_lam1347
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_collectCheckTestSources_lam1337_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_collectCheckTestSources_lam1337_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_collectCheckTestSources_lam1337
  .quad 2
.globl vuna_static_vuna_gv_Base_x46_Data_x46_String_x46_startsWith_2
vuna_static_vuna_gv_Base_x46_Data_x46_String_x46_startsWith_2:
  .quad vuna_gv_Base_x46_Data_x46_String_x46_startsWith
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_collectTestNames_4
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_collectTestNames_4:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_collectTestNames
  .quad 4
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_collectTestNames_lam1331_1
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_collectTestNames_lam1331_1:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_collectTestNames_lam1331
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_testWalkExhausted_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_testWalkExhausted_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_testWalkExhausted
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_collectTestDir_lam1255_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_collectTestDir_lam1255_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_collectTestDir_lam1255
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_collectTestDir_lam1267_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_collectTestDir_lam1267_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_collectTestDir_lam1267
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_checkDirExists_lam1236_1
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_checkDirExists_lam1236_1:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_checkDirExists_lam1236
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_isErrorDiag_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_isErrorDiag_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_isErrorDiag
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_keepDiagnostic_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_keepDiagnostic_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_keepDiagnostic
  .quad 2
.globl vuna_static_vuna_gv_Core_x46_not_1
vuna_static_vuna_gv_Core_x46_not_1:
  .quad vuna_gv_Core_x46_not
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_loadSuppressions_lam1122_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_loadSuppressions_lam1122_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_loadSuppressions_lam1122
  .quad 2
.globl vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsReadFile_2
vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsReadFile_2:
  .quad vuna_gv_Base_x46_Effect_x46_Fs_x46_fsReadFile
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_parseSourceDetailed_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_parseSourceDetailed_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_parseSourceDetailed
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_loadSuppressions_3
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_loadSuppressions_3:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_loadSuppressions
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CheckPolicy_x46_parseCheckSuppression_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CheckPolicy_x46_parseCheckSuppression_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_CheckPolicy_x46_parseCheckSuppression
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_loadSuppressions_lam1139_1
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_loadSuppressions_lam1139_1:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_loadSuppressions_lam1139
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_applyFixableWarnings_lam1090_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_applyFixableWarnings_lam1090_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_applyFixableWarnings_lam1090
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_preparedPath_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_preparedPath_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_preparedPath
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_writePrepared_3
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_writePrepared_3:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_writePrepared
  .quad 3
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_prepareFileFix_lam1038_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_prepareFileFix_lam1038_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_prepareFileFix_lam1038
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_prepareFileFix_lam1042_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_prepareFileFix_lam1042_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_prepareFileFix_lam1042
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_rangeEditOf_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_rangeEditOf_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_rangeEditOf
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_applicableEdits_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_applicableEdits_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_applicableEdits
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_printExplainLines_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_printExplainLines_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_printExplainLines
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_printExplainLines_lam897_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_printExplainLines_lam897_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_printExplainLines_lam897
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_packageName_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_packageName_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_packageName
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_auditIrArgs_lam779_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_auditIrArgs_lam779_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_auditIrArgs_lam779
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_auditIrArgs_lam794_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_auditIrArgs_lam794_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_auditIrArgs_lam794
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_auditModuleIrEff_5
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_auditModuleIrEff_5:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_auditModuleIrEff
  .quad 5
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_auditIrArgs_lam809_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_auditIrArgs_lam809_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_auditIrArgs_lam809
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_auditIrArgs_lam821_1
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_auditIrArgs_lam821_1:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_auditIrArgs_lam821
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_auditElabArgs_lam718_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_auditElabArgs_lam718_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_auditElabArgs_lam718
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_packageAppContext_3
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_packageAppContext_3:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_packageAppContext
  .quad 3
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_auditElabArgs_lam733_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_auditElabArgs_lam733_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_auditElabArgs_lam733
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_auditModuleElabEff_5
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_auditModuleElabEff_5:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_auditModuleElabEff
  .quad 5
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextWithRelease_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextWithRelease_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextWithRelease
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_printDiag_4
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_printDiag_4:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_printDiag
  .quad 4
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_auditElabArgs_lam748_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_auditElabArgs_lam748_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_auditElabArgs_lam748
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_auditElabArgs_lam760_1
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_auditElabArgs_lam760_1:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_auditElabArgs_lam760
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_executablePackageAt_4
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_executablePackageAt_4:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_executablePackageAt
  .quad 4
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_executablePackage_lam667_1
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_executablePackage_lam667_1:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_executablePackage_lam667
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_err_1
vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_err_1:
  .quad vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_err
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_printErr_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_printErr_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_printErr
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_printDiagList_lam620_1
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_printDiagList_lam620_1:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_printDiagList_lam620
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_printErrText_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_printErrText_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_printErrText
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_printDiagWithPrefix_5
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_printDiagWithPrefix_5:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_printDiagWithPrefix
  .quad 5
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_emitDiag_5
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_emitDiag_5:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_emitDiag
  .quad 5
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_takeErrorDiags_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_takeErrorDiags_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_takeErrorDiags
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_maxErrorsOf_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_maxErrorsOf_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_maxErrorsOf
  .quad 1
.globl vuna_static_vuna_gv_Base_x46_Data_x46_List_x46_reverse_1
vuna_static_vuna_gv_Base_x46_Data_x46_List_x46_reverse_1:
  .quad vuna_gv_Base_x46_Data_x46_List_x46_reverse
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_emitDiagSeq_5
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_emitDiagSeq_5:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_emitDiagSeq
  .quad 5
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_printErrText_lam520_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_printErrText_lam520_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_printErrText_lam520
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_printErrText_lam519_1
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_printErrText_lam519_1:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_printErrText_lam519
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Plugin_x46_RemovedFlags_x46_removedFlagHint_1
vuna_static_vuna_gv_Vuna_x46_Plugin_x46_RemovedFlags_x46_removedFlagHint_1:
  .quad vuna_gv_Vuna_x46_Plugin_x46_RemovedFlags_x46_removedFlagHint
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_usageErr_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_usageErr_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_CompilerCli_x46_usageErr
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_removedFlag_lam507_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_removedFlag_lam507_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_removedFlag_lam507
  .quad 2
.globl vuna_static_vuna_gv_Base_x46_Effect_x46_Console_x46_consolePrint_2
vuna_static_vuna_gv_Base_x46_Effect_x46_Console_x46_consolePrint_2:
  .quad vuna_gv_Base_x46_Effect_x46_Console_x46_consolePrint
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_removedFlag_lam517_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_removedFlag_lam517_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_removedFlag_lam517
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_removedFlag_lam516_1
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_removedFlag_lam516_1:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_removedFlag_lam516
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_removedCommand_lam494_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_removedCommand_lam494_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_removedCommand_lam494
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_removedCommand_lam493_1
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_removedCommand_lam493_1:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_removedCommand_lam493
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_unknownCommand_lam485_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_unknownCommand_lam485_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_unknownCommand_lam485
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_unknownCommand_lam484_1
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_unknownCommand_lam484_1:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_unknownCommand_lam484
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_usageErr_lam476_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_usageErr_lam476_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_usageErr_lam476
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_usageErr_lam475_1
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_usageErr_lam475_1:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_usageErr_lam475
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_helpFor_lam467_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_helpFor_lam467_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_helpFor_lam467
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_helpFor_lam466_1
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_helpFor_lam466_1:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_helpFor_lam466
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_printVersion_lam449_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_printVersion_lam449_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_printVersion_lam449
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_printVersion_lam448_1
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_printVersion_lam448_1:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_printVersion_lam448
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_visibleDiags_lam371_1
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_visibleDiags_lam371_1:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_visibleDiags_lam371
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_sourcePairsEff_lam318_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_sourcePairsEff_lam318_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_sourcePairsEff_lam318
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_sourceRefEff_lam260_1
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_sourceRefEff_lam260_1:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_sourceRefEff_lam260
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_sourceRefEff_lam268_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_sourceRefEff_lam268_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_sourceRefEff_lam268
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_findPkgRootGo_lam222_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_findPkgRootGo_lam222_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_findPkgRootGo_lam222
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_findPkgRootGo_lam248_2
vuna_static_vuna_Vunac_x46_Driver_x46_CompilerCli_x46_findPkgRootGo_lam248_2:
  .quad vuna_Vunac_x46_Driver_x46_CompilerCli_x46_findPkgRootGo_lam248
  .quad 2
.globl vuna_static_vuna_gv_Base_x46_Effect_x46_Tty_x46_handleTtyHostHost_2
vuna_static_vuna_gv_Base_x46_Effect_x46_Tty_x46_handleTtyHostHost_2:
  .quad vuna_gv_Base_x46_Effect_x46_Tty_x46_handleTtyHostHost
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Tty_x46_handleTtyHostHost_lam22_1
vuna_static_vuna_Base_x46_Effect_x46_Tty_x46_handleTtyHostHost_lam22_1:
  .quad vuna_Base_x46_Effect_x46_Tty_x46_handleTtyHostHost_lam22
  .quad 1
.globl vuna_static_vuna_gv_Base_x46_Effect_x46_Tty_x46_ttyOpHIOHost_4
vuna_static_vuna_gv_Base_x46_Effect_x46_Tty_x46_ttyOpHIOHost_4:
  .quad vuna_gv_Base_x46_Effect_x46_Tty_x46_ttyOpHIOHost
  .quad 4
.globl vuna_static_vuna_Base_x46_Effect_x46_Tty_x46_ttyOpHIOHost_lam5_2
vuna_static_vuna_Base_x46_Effect_x46_Tty_x46_ttyOpHIOHost_lam5_2:
  .quad vuna_Base_x46_Effect_x46_Tty_x46_ttyOpHIOHost_lam5
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Tty_x46_ttyOpHIOHost_lam14_2
vuna_static_vuna_Base_x46_Effect_x46_Tty_x46_ttyOpHIOHost_lam14_2:
  .quad vuna_Base_x46_Effect_x46_Tty_x46_ttyOpHIOHost_lam14
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_parseTarget_lam73_1
vuna_static_vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_parseTarget_lam73_1:
  .quad vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_parseTarget_lam73
  .quad 1
.globl vuna_static_vuna_gv_Base_x46_Data_x46_String_x46_split_2
vuna_static_vuna_gv_Base_x46_Data_x46_String_x46_split_2:
  .quad vuna_gv_Base_x46_Data_x46_String_x46_split
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_jsonSource_1
vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_jsonSource_1:
  .quad vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_jsonSource
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_jsonDiag_2
vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_jsonDiag_2:
  .quad vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_jsonDiag
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_jsonLabel_1
vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_jsonLabel_1:
  .quad vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_jsonLabel
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_jsonField_1
vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_jsonField_1:
  .quad vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_jsonField
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_jsonTrace_1
vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_jsonTrace_1:
  .quad vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_jsonTrace
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_jsonStr_1
vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_jsonStr_1:
  .quad vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_jsonStr
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_jsonSuggestion_1
vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_jsonSuggestion_1:
  .quad vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_jsonSuggestion
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_renderHuman_lam480_2
vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_renderHuman_lam480_2:
  .quad vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_renderHuman_lam480
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_renderHuman_lam485_1
vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_renderHuman_lam485_1:
  .quad vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_renderHuman_lam485
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_fieldLine_1
vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_fieldLine_1:
  .quad vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_fieldLine
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_suggestionLine_1
vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_suggestionLine_1:
  .quad vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_suggestionLine
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_renderHuman_lam488_1
vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_renderHuman_lam488_1:
  .quad vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_renderHuman_lam488
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_candidateTextOf_1
vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_candidateTextOf_1:
  .quad vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_candidateTextOf
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_sarifResult_1
vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_sarifResult_1:
  .quad vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_sarifResult
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_ruleJson_1
vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_ruleJson_1:
  .quad vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_ruleJson
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_uniqueCodes_lam418_2
vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_uniqueCodes_lam418_2:
  .quad vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_uniqueCodes_lam418
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_sarifResult_lam402_1
vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_sarifResult_lam402_1:
  .quad vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_sarifResult_lam402
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_sarifRelated_2
vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_sarifRelated_2:
  .quad vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_sarifRelated
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_sarifResult_lam407_1
vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_sarifResult_lam407_1:
  .quad vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_sarifResult_lam407
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_jsonTraceFuel_2
vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_jsonTraceFuel_2:
  .quad vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_jsonTraceFuel
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_jsonDiagEdit_1
vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_jsonDiagEdit_1:
  .quad vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_jsonDiagEdit
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_jsonCandidate_1
vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_jsonCandidate_1:
  .quad vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_jsonCandidate
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_jsonEscapeChar_1
vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_jsonEscapeChar_1:
  .quad vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_jsonEscapeChar
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_ghChar_1
vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_ghChar_1:
  .quad vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_ghChar
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_renderRelated_lam244_1
vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_renderRelated_lam244_1:
  .quad vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_renderRelated_lam244
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_renderRelated_lam243_1
vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_renderRelated_lam243_1:
  .quad vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_renderRelated_lam243
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_relatedBlocks_lam225_1
vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_relatedBlocks_lam225_1:
  .quad vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_relatedBlocks_lam225
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_relatedBlocks_lam241_2
vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_relatedBlocks_lam241_2:
  .quad vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_relatedBlocks_lam241
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_renderShortSnippetEff_lam169_2
vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_renderShortSnippetEff_lam169_2:
  .quad vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_renderShortSnippetEff_lam169
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_renderShortSnippetEff_lam172_1
vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_renderShortSnippetEff_lam172_1:
  .quad vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_renderShortSnippetEff_lam172
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_renderSnippet_lam144_2
vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_renderSnippet_lam144_2:
  .quad vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_renderSnippet_lam144
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_renderSnippet_lam159_2
vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_renderSnippet_lam159_2:
  .quad vuna_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_renderSnippet_lam159
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_tabToSpace_1
vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_tabToSpace_1:
  .quad vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_tabToSpace
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_diagText_1
vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_diagText_1:
  .quad vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_diagText
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Target_x46_runNativeBackend_7
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Target_x46_runNativeBackend_7:
  .quad vuna_gv_Vunac_x46_Driver_x46_Target_x46_runNativeBackend
  .quad 7
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Target_x46_runBackend_8
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Target_x46_runBackend_8:
  .quad vuna_gv_Vunac_x46_Driver_x46_Target_x46_runBackend
  .quad 8
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encodeProgram_1
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encodeProgram_1:
  .quad vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encodeProgram
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_runBackend_lam328_2
vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_runBackend_lam328_2:
  .quad vuna_Vunac_x46_Driver_x46_Target_x46_runBackend_lam328
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_runBackend_lam333_2
vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_runBackend_lam333_2:
  .quad vuna_Vunac_x46_Driver_x46_Target_x46_runBackend_lam333
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_runBackend_lam343_2
vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_runBackend_lam343_2:
  .quad vuna_Vunac_x46_Driver_x46_Target_x46_runBackend_lam343
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_runBackend_lam347_2
vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_runBackend_lam347_2:
  .quad vuna_Vunac_x46_Driver_x46_Target_x46_runBackend_lam347
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_runBackend_lam352_2
vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_runBackend_lam352_2:
  .quad vuna_Vunac_x46_Driver_x46_Target_x46_runBackend_lam352
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_runBackend_lam357_2
vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_runBackend_lam357_2:
  .quad vuna_Vunac_x46_Driver_x46_Target_x46_runBackend_lam357
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_runBackend_lam362_2
vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_runBackend_lam362_2:
  .quad vuna_Vunac_x46_Driver_x46_Target_x46_runBackend_lam362
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_runBackend_lam366_2
vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_runBackend_lam366_2:
  .quad vuna_Vunac_x46_Driver_x46_Target_x46_runBackend_lam366
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_runBackend_lam370_2
vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_runBackend_lam370_2:
  .quad vuna_Vunac_x46_Driver_x46_Target_x46_runBackend_lam370
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_keepPluginIr_lam265_2
vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_keepPluginIr_lam265_2:
  .quad vuna_Vunac_x46_Driver_x46_Target_x46_keepPluginIr_lam265
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_keepPluginIr_lam267_2
vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_keepPluginIr_lam267_2:
  .quad vuna_Vunac_x46_Driver_x46_Target_x46_keepPluginIr_lam267
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_keepPluginIr_lam266_1
vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_keepPluginIr_lam266_1:
  .quad vuna_Vunac_x46_Driver_x46_Target_x46_keepPluginIr_lam266
  .quad 1
.globl vuna_static_vuna_gv_Base_x46_Data_x46_List_x46_append_2
vuna_static_vuna_gv_Base_x46_Data_x46_List_x46_append_2:
  .quad vuna_gv_Base_x46_Data_x46_List_x46_append
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Target_x46_execDirs_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Target_x46_execDirs_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Target_x46_execDirs
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Target_x46_searchBackend_4
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Target_x46_searchBackend_4:
  .quad vuna_gv_Vunac_x46_Driver_x46_Target_x46_searchBackend
  .quad 4
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_searchBackend_lam227_2
vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_searchBackend_lam227_2:
  .quad vuna_Vunac_x46_Driver_x46_Target_x46_searchBackend_lam227
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Target_x46_backendPath_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Target_x46_backendPath_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Target_x46_backendPath
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_searchBackend_lam242_1
vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_searchBackend_lam242_1:
  .quad vuna_Vunac_x46_Driver_x46_Target_x46_searchBackend_lam242
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_splitNames_lam219_1
vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_splitNames_lam219_1:
  .quad vuna_Vunac_x46_Driver_x46_Target_x46_splitNames_lam219
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_hasTimeoutCmd_lam197_1
vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_hasTimeoutCmd_lam197_1:
  .quad vuna_Vunac_x46_Driver_x46_Target_x46_hasTimeoutCmd_lam197
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_pluginTimeoutEff_lam186_1
vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_pluginTimeoutEff_lam186_1:
  .quad vuna_Vunac_x46_Driver_x46_Target_x46_pluginTimeoutEff_lam186
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Synthetic_x46_stripRtLocsProgram_1
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Synthetic_x46_stripRtLocsProgram_1:
  .quad vuna_gv_Vuna_x46_Ir_x46_Synthetic_x46_stripRtLocsProgram
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Target_x46_writeNativeFiles_4
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Target_x46_writeNativeFiles_4:
  .quad vuna_gv_Vunac_x46_Driver_x46_Target_x46_writeNativeFiles
  .quad 4
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_writeNativeFiles_lam168_2
vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_writeNativeFiles_lam168_2:
  .quad vuna_Vunac_x46_Driver_x46_Target_x46_writeNativeFiles_lam168
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Target_x46_lowerProgramCachedEff_7
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Target_x46_lowerProgramCachedEff_7:
  .quad vuna_gv_Vunac_x46_Driver_x46_Target_x46_lowerProgramCachedEff
  .quad 7
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_loadUnitsEff_lam88_2
vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_loadUnitsEff_lam88_2:
  .quad vuna_Vunac_x46_Driver_x46_Target_x46_loadUnitsEff_lam88
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_lowerProgramForCodegen_lam16_1
vuna_static_vuna_Vunac_x46_Driver_x46_Target_x46_lowerProgramForCodegen_lam16_1:
  .quad vuna_Vunac_x46_Driver_x46_Target_x46_lowerProgramForCodegen_lam16
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Render_x46_renderStrLit_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Render_x46_renderStrLit_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Render_x46_renderStrLit
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Render_x46_renderFloatLit_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Render_x46_renderFloatLit_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Render_x46_renderFloatLit
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Render_x46_renderRodata_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Render_x46_renderRodata_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Render_x46_renderRodata
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Render_x46_renderClosure_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Render_x46_renderClosure_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Render_x46_renderClosure
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Render_x46_renderBss_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Render_x46_renderBss_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Render_x46_renderBss
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Render_x46_renderFunc_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Render_x46_renderFunc_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Render_x46_renderFunc
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Render_x46_pushFloats_2
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Render_x46_pushFloats_2:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Render_x46_pushFloats
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Render_x46_pushFloats_lam267_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Render_x46_pushFloats_lam267_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Render_x46_pushFloats_lam267
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Render_x46_pushLits_2
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Render_x46_pushLits_2:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Render_x46_pushLits
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Render_x46_pushLits_lam264_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Render_x46_pushLits_lam264_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Render_x46_pushLits_lam264
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Render_x46_pushFunc_2
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Render_x46_pushFunc_2:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Render_x46_pushFunc
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Render_x46_pushModuleKey_2
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Render_x46_pushModuleKey_2:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Render_x46_pushModuleKey
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Render_x46_moduleKeyOfFunc_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Render_x46_moduleKeyOfFunc_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Render_x46_moduleKeyOfFunc
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Render_x46_moduleKeysOf_lam254_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Render_x46_moduleKeysOf_lam254_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Render_x46_moduleKeysOf_lam254
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Render_x46_moduleKeysOf_lam255_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Render_x46_moduleKeysOf_lam255_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Render_x46_moduleKeysOf_lam255
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Render_x46_renderFunc_lam238_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Render_x46_renderFunc_lam238_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Render_x46_renderFunc_lam238
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Render_x46_asmString_lam227_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Render_x46_asmString_lam227_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Render_x46_asmString_lam227
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_buildWithDump_lam4304_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_buildWithDump_lam4304_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_buildWithDump_lam4304
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_buildWithDump_lam4307_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_buildWithDump_lam4307_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_buildWithDump_lam4307
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_buildWithDump_lam4343_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_buildWithDump_lam4343_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_buildWithDump_lam4343
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_nativeFuncLabelOf_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_nativeFuncLabelOf_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_nativeFuncLabelOf
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_buildWithDump_lam4368_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_buildWithDump_lam4368_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_buildWithDump_lam4368
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_buildWithDump_lam4369_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_buildWithDump_lam4369_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_buildWithDump_lam4369
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_runNativePass_lam4218_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_runNativePass_lam4218_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_runNativePass_lam4218
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_startFunc_lam3940_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_startFunc_lam3940_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_startFunc_lam3940
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_startFunc_lam3941_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_startFunc_lam3941_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_startFunc_lam3941
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_startFunc_lam3958_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_startFunc_lam3958_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_startFunc_lam3958
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_initNeedsWith_lam3906_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_initNeedsWith_lam3906_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_initNeedsWith_lam3906
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_ffIndirectOf_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_ffIndirectOf_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_ffIndirectOf
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_ffScratchOf_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_ffScratchOf_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_ffScratchOf
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_ffLabelOf_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_ffLabelOf_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_ffLabelOf
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_hasCallCycleFacts_lam3879_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_hasCallCycleFacts_lam3879_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_hasCallCycleFacts_lam3879
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_reachFuncLabelsWith_lam3844_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_reachFuncLabelsWith_lam3844_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_reachFuncLabelsWith_lam3844
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_refsTblOf_lam3829_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_refsTblOf_lam3829_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_refsTblOf_lam3829
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_funcFacts_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_funcFacts_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_funcFacts
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_instrLabelRefs_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_instrLabelRefs_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_instrLabelRefs
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_recursiveDefNames_lam3645_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_recursiveDefNames_lam3645_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_recursiveDefNames_lam3645
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_allocatingDefNames_lam3643_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_allocatingDefNames_lam3643_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_allocatingDefNames_lam3643
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_defMayAllocateDirectly_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_defMayAllocateDirectly_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_defMayAllocateDirectly
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_genDefs_lam3556_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_genDefs_lam3556_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_genDefs_lam3556
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_defsUseThread_lam3482_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_defsUseThread_lam3482_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_defsUseThread_lam3482
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_defUsesThread_lam3478_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_defUsesThread_lam3478_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_defUsesThread_lam3478
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_resolveDefAliases_2
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_resolveDefAliases_2:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_resolveDefAliases
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_resolveAliasIn_3
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_resolveAliasIn_3:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_resolveAliasIn
  .quad 3
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_resolveAlt_3
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_resolveAlt_3:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_resolveAlt
  .quad 3
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_nativeArityOf_2
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_nativeArityOf_2:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_nativeArityOf
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_genNatSuccCall_lam2673_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_genNatSuccCall_lam2673_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_genNatSuccCall_lam2673
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_tailZero_lam2410_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_tailZero_lam2410_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_tailZero_lam2410
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_cat_lam1876_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_cat_lam1876_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_cat_lam1876
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_capUsed_2
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_capUsed_2:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_capUsed
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_valueWrapperFunc_lam1678_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_valueWrapperFunc_lam1678_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_valueWrapperFunc_lam1678
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_genScalarOpW_lam1216_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_genScalarOpW_lam1216_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_genScalarOpW_lam1216
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_genDivInto_lam1073_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_genDivInto_lam1073_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_genDivInto_lam1073
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_catInstrs_lam965_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_catInstrs_lam965_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_catInstrs_lam965
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_spillReloadOne_2
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_spillReloadOne_2:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_spillReloadOne
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_spillReloadOne_lam952_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_spillReloadOne_lam952_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_spillReloadOne_lam952
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_spillReloadOne_lam953_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_spillReloadOne_lam953_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_spillReloadOne_lam953
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_needsRax_lam815_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_needsRax_lam815_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_needsRax_lam815
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_needsRax_lam818_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_needsRax_lam818_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_needsRax_lam818
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_needsRax_lam821_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_needsRax_lam821_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_needsRax_lam821
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_needsRax_lam824_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_needsRax_lam824_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_needsRax_lam824
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_needsRax_lam827_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_needsRax_lam827_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_needsRax_lam827
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_needsRax_lam830_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_needsRax_lam830_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_needsRax_lam830
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_needsRax_lam833_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_needsRax_lam833_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_needsRax_lam833
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_receivedMove_2
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_receivedMove_2:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_receivedMove
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_knownKept_2
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_knownKept_2:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_knownKept
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_cafOrderOf_lam507_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_cafOrderOf_lam507_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_cafOrderOf_lam507
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_cafOrderRounds_lam505_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_cafOrderRounds_lam505_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_cafOrderRounds_lam505
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_cafBudget_lam471_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_cafBudget_lam471_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_cafBudget_lam471
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_cafCellOf_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_cafCellOf_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_cafCellOf
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_wrapperShifts_lam390_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_wrapperShifts_lam390_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_wrapperShifts_lam390
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_pushOne_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_pushOne_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_pushOne
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irFloatLitsOfDef_1
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irFloatLitsOfDef_1:
  .quad vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irFloatLitsOfDef
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeFloatLitLabel_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeFloatLitLabel_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeFloatLitLabel
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_nativeStringsOfDef_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_nativeStringsOfDef_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_nativeStringsOfDef
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeStrLitLabel_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeStrLitLabel_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeStrLitLabel
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_addDefToPools_4
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_addDefToPools_4:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Module_x46_addDefToPools
  .quad 4
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_addLit_lam282_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_addLit_lam282_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_addLit_lam282
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_defTblOf_lam243_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_defTblOf_lam243_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_defTblOf_lam243
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_runtimeBinders_lam234_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_runtimeBinders_lam234_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Module_x46_runtimeBinders_lam234
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_cseDef_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_cseDef_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_cseDef
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceCse_3
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceCse_3:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceCse
  .quad 3
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceAltCse_3
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceAltCse_3:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceAltCse
  .quad 3
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatDef_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatDef_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatDef
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatAlt_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatAlt_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatAlt
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatIr_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatIr_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatIr
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineFloatLetsDef_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineFloatLetsDef_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineFloatLetsDef
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsAlt_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsAlt_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsAlt
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr_lam1768_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr_lam1768_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr_lam1768
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyDef_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyDef_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyDef
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyAlt_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyAlt_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyAlt
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineDefs_lam1434_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineDefs_lam1434_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineDefs_lam1434
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineDefs_lam1435_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineDefs_lam1435_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineDefs_lam1435
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineDefs_lam1436_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineDefs_lam1436_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineDefs_lam1436
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwGo_lam1379_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwGo_lam1379_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwGo_lam1379
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrApply_2
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrApply_2:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrApply
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCallerAlt_3
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCallerAlt_3:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCallerAlt
  .quad 3
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRwAlt_4
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRwAlt_4:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRwAlt
  .quad 4
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_defTblOf_lam282_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_defTblOf_lam282_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_defTblOf_lam282
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_arityTblOf_lam280_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_arityTblOf_lam280_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_arityTblOf_lam280
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBody_2
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBody_2:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBody
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineAlt_2
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineAlt_2:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineAlt
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsIn_2
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsIn_2:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsIn
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsField_2
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsField_2:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsField
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsAlt_2
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsAlt_2:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsAlt
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteAlt_6
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteAlt_6:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteAlt
  .quad 6
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_defTblOf_lam153_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_defTblOf_lam153_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_defTblOf_lam153
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_addFallLabelToBlock_2
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_addFallLabelToBlock_2:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_addFallLabelToBlock
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hasCallLike_lam2024_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hasCallLike_lam2024_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hasCallLike_lam2024
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_dispRegOf_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_dispRegOf_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_dispRegOf
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_promoteLoops_lam1132_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_promoteLoops_lam1132_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_promoteLoops_lam1132
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_promoteLoops_lam1133_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_promoteLoops_lam1133_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_promoteLoops_lam1133
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_shiftPositiveOffsets_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_shiftPositiveOffsets_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_shiftPositiveOffsets
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_substOperand_2
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_substOperand_2:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_substOperand
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_shiftInstrOff_2
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_shiftInstrOff_2:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_shiftInstrOff
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_frameAddressTaken_lam766_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_frameAddressTaken_lam766_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_frameAddressTaken_lam766
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheKillSlots_lam548_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheKillSlots_lam548_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheKillSlots_lam548
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheKillRegs_lam546_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheKillRegs_lam546_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheKillRegs_lam546
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_straightBetween_lam450_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_straightBetween_lam450_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_straightBetween_lam450
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hasRepMov_lam410_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hasRepMov_lam410_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hasRepMov_lam410
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_retargetRax_2
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_retargetRax_2:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_retargetRax
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_teardownInstrs_lam318_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_teardownInstrs_lam318_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_teardownInstrs_lam318
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_prologueOf_lam312_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_prologueOf_lam312_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_prologueOf_lam312
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_slotScoresOf_lam35_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_slotScoresOf_lam35_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_slotScoresOf_lam35
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_instrSlotOffs_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_instrSlotOffs_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_instrSlotOffs
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Params_x46_declOf_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Params_x46_declOf_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Params_x46_declOf
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Params_x46_paramFactsOf_lam326_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Params_x46_paramFactsOf_lam326_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Params_x46_paramFactsOf_lam326
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Params_x46_mergeFact_2
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Params_x46_mergeFact_2:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Params_x46_mergeFact
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Params_x46_emptyGroups_lam198_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Params_x46_emptyGroups_lam198_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Params_x46_emptyGroups_lam198
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Params_x46_unionRange_2
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Params_x46_unionRange_2:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Params_x46_unionRange
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Params_x46_isRuntime_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Params_x46_isRuntime_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Params_x46_isRuntime
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Range_x46_rangeOf_2
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Range_x46_rangeOf_2:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Range_x46_rangeOf
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Params_x46_bodyOfDef_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Params_x46_bodyOfDef_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Params_x46_bodyOfDef
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Live_x46_blockUses_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Live_x46_blockUses_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Live_x46_blockUses
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Live_x46_clearDeadSlots_lam343_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Live_x46_clearDeadSlots_lam343_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Live_x46_clearDeadSlots_lam343
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Live_x46_emitBlock_5
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Live_x46_emitBlock_5:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Live_x46_emitBlock
  .quad 5
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Live_x46_unwrittenSlots_lam332_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Live_x46_unwrittenSlots_lam332_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Live_x46_unwrittenSlots_lam332
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Live_x46_neverReadOffs_lam301_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Live_x46_neverReadOffs_lam301_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Live_x46_neverReadOffs_lam301
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Live_x46_neverReadOffs_lam302_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Live_x46_neverReadOffs_lam302_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Live_x46_neverReadOffs_lam302
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Live_x46_clearSlot_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Live_x46_clearSlot_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Live_x46_clearSlot
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Live_x46_blockHasApply_lam256_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Live_x46_blockHasApply_lam256_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Live_x46_blockHasApply_lam256
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Live_x46_ptrMapOf_lam233_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Live_x46_ptrMapOf_lam233_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Live_x46_ptrMapOf_lam233
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Live_x46_blockUsesBeforeDef_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Live_x46_blockUsesBeforeDef_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Live_x46_blockUsesBeforeDef
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Live_x46_blockDefs_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Live_x46_blockDefs_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Live_x46_blockDefs
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Live_x46_loopCarriedSlots_lam221_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Live_x46_loopCarriedSlots_lam221_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Live_x46_loopCarriedSlots_lam221
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Live_x46_blockDefs_lam186_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Live_x46_blockDefs_lam186_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Live_x46_blockDefs_lam186
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Live_x46_blockUses_lam184_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Live_x46_blockUses_lam184_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Live_x46_blockUses_lam184
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Live_x46_labelIndexOf_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Live_x46_labelIndexOf_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Live_x46_labelIndexOf
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_cloneDefOf_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_cloneDefOf_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_cloneDefOf
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_lowerFromSeeds_lam1458_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_lowerFromSeeds_lam1458_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_lowerFromSeeds_lam1458
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOfDef_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOfDef_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOfDef
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_isRuntimeBinder_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_isRuntimeBinder_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_isRuntimeBinder
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Devirt_x46_devirtualizeDefs_lam415_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Devirt_x46_devirtualizeDefs_lam415_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Devirt_x46_devirtualizeDefs_lam415
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Devirt_x46_substPairs_lam115_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Devirt_x46_substPairs_lam115_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Devirt_x46_substPairs_lam115
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Devirt_x46_substAltOne_3
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Devirt_x46_substAltOne_3:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Devirt_x46_substAltOne
  .quad 3
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Audit_x46_nativeAuditEnrich_lam153_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Audit_x46_nativeAuditEnrich_lam153_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Audit_x46_nativeAuditEnrich_lam153
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Audit_x46_auditDefKeys_2
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Audit_x46_auditDefKeys_2:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Audit_x46_auditDefKeys
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Audit_x46_nativeAuditLines_lam140_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Audit_x46_nativeAuditLines_lam140_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Audit_x46_nativeAuditLines_lam140
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Audit_x46_auditExamplesText_lam131_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Audit_x46_auditExamplesText_lam131_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Audit_x46_auditExamplesText_lam131
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Audit_x46_auditRestOf_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Audit_x46_auditRestOf_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Audit_x46_auditRestOf
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Audit_x46_auditInCategory_2
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Audit_x46_auditInCategory_2:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Audit_x46_auditInCategory
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Audit_x46_auditRestOf_lam117_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Audit_x46_auditRestOf_lam117_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Audit_x46_auditRestOf_lam117
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Audit_x46_auditKeys_2
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Audit_x46_auditKeys_2:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Audit_x46_auditKeys
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Audit_x46_auditAltKeys_2
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Audit_x46_auditAltKeys_2:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Audit_x46_auditAltKeys
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Audit_x46_auditRuntimeBinders_lam2_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Audit_x46_auditRuntimeBinders_lam2_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Audit_x46_auditRuntimeBinders_lam2
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fsCodesOf_lam19_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fsCodesOf_lam19_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fsCodesOf_lam19
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fsFailCmpInstrs_lam10_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fsFailCmpInstrs_lam10_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fsFailCmpInstrs_lam10
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_jumpTargets_lam874_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_jumpTargets_lam874_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_jumpTargets_lam874
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Cps_x46_mMarkedDef_1
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Cps_x46_mMarkedDef_1:
  .quad vuna_gv_Vuna_x46_Ir_x46_Cps_x46_mMarkedDef
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Cps_x46_cpsMachineStages_lam1896_1
vuna_static_vuna_Vuna_x46_Ir_x46_Cps_x46_cpsMachineStages_lam1896_1:
  .quad vuna_Vuna_x46_Ir_x46_Cps_x46_cpsMachineStages_lam1896
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Cps_x46_mApplysDef_1
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Cps_x46_mApplysDef_1:
  .quad vuna_gv_Vuna_x46_Ir_x46_Cps_x46_mApplysDef
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Cps_x46_cpsMachineStages_lam1897_1
vuna_static_vuna_Vuna_x46_Ir_x46_Cps_x46_cpsMachineStages_lam1897_1:
  .quad vuna_Vuna_x46_Ir_x46_Cps_x46_cpsMachineStages_lam1897
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Cps_x46_mStepsDef_1
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Cps_x46_mStepsDef_1:
  .quad vuna_gv_Vuna_x46_Ir_x46_Cps_x46_mStepsDef
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Cps_x46_cpsMachineStages_lam1898_1
vuna_static_vuna_Vuna_x46_Ir_x46_Cps_x46_cpsMachineStages_lam1898_1:
  .quad vuna_Vuna_x46_Ir_x46_Cps_x46_cpsMachineStages_lam1898
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Synthetic_x46_effCaseToLetDef_1
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Synthetic_x46_effCaseToLetDef_1:
  .quad vuna_gv_Vuna_x46_Ir_x46_Synthetic_x46_effCaseToLetDef
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Cps_x46_cpsMachineStages_lam1899_1
vuna_static_vuna_Vuna_x46_Ir_x46_Cps_x46_cpsMachineStages_lam1899_1:
  .quad vuna_Vuna_x46_Ir_x46_Cps_x46_cpsMachineStages_lam1899
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Cps_x46_splitAtBinder_lam699_1
vuna_static_vuna_Vuna_x46_Ir_x46_Cps_x46_splitAtBinder_lam699_1:
  .quad vuna_Vuna_x46_Ir_x46_Cps_x46_splitAtBinder_lam699
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Cps_x46_splitClauseParamsLegacy_lam663_1
vuna_static_vuna_Vuna_x46_Ir_x46_Cps_x46_splitClauseParamsLegacy_lam663_1:
  .quad vuna_Vuna_x46_Ir_x46_Cps_x46_splitClauseParamsLegacy_lam663
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Cps_x46_isEffResultTy_1
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Cps_x46_isEffResultTy_1:
  .quad vuna_gv_Vuna_x46_Ir_x46_Cps_x46_isEffResultTy
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect_lam250_1
vuna_static_vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect_lam250_1:
  .quad vuna_Vuna_x46_Ir_x46_Cps_x46_transformDirect_lam250
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Cps_x46_runtimeBinders_lam21_1
vuna_static_vuna_Vuna_x46_Ir_x46_Cps_x46_runtimeBinders_lam21_1:
  .quad vuna_Vuna_x46_Ir_x46_Cps_x46_runtimeBinders_lam21
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitCodecOf_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitCodecOf_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitCodecOf
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encodeUnit_1
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encodeUnit_1:
  .quad vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encodeUnit
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam70_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam70_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam70
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam90_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam90_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_readIrUnitOfModEff_lam90
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_currentIrUnitTagEff_lam44_1
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_currentIrUnitTagEff_lam44_1:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_currentIrUnitTagEff_lam44
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_auditModuleIrEff_lam1491_1
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_auditModuleIrEff_lam1491_1:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_auditModuleIrEff_lam1491
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_defNameOf_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_defNameOf_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_defNameOf
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_dataNameOf_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_dataNameOf_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_dataNameOf
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_groupOwners_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_groupOwners_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_groupOwners
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_auditIrOne_9
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_auditIrOne_9:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_auditIrOne
  .quad 9
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_groupMetaOf_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_groupMetaOf_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_groupMetaOf
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_bodyOnlyDef_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_bodyOnlyDef_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_bodyOnlyDef
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_sortGroups_lam1342_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_sortGroups_lam1342_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_sortGroups_lam1342
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_sortDefs_lam1336_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_sortDefs_lam1336_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_sortDefs_lam1336
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_auditIfOf_3
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_auditIfOf_3:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_auditIfOf
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_auditOne_7
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_auditOne_7:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_auditOne
  .quad 7
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_partDiffs_lam1207_1
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_partDiffs_lam1207_1:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_partDiffs_lam1207
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_partDiffs_lam1208_1
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_partDiffs_lam1208_1:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_partDiffs_lam1208
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_checkPackage_lam1163_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_checkPackage_lam1163_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_checkPackage_lam1163
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_checkPackageAt_10
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_checkPackageAt_10:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_checkPackageAt
  .quad 10
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_auditCheckAt_lam1134_1
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_auditCheckAt_lam1134_1:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_auditCheckAt_lam1134
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_summaryCheckPartsAt_lam1069_1
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_summaryCheckPartsAt_lam1069_1:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_summaryCheckPartsAt_lam1069
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_summaryCheckPartsAt_lam1100_1
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_summaryCheckPartsAt_lam1100_1:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_summaryCheckPartsAt_lam1100
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_fullCheckTarget_7
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_fullCheckTarget_7:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_fullCheckTarget
  .quad 7
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_checkUncachedAt_lam1030_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_checkUncachedAt_lam1030_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_checkUncachedAt_lam1030
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_summaryClosureMods_6
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_summaryClosureMods_6:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_summaryClosureMods
  .quad 6
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_goPkgsAt_10
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_goPkgsAt_10:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_goPkgsAt
  .quad 10
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_distinctPkgs_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_distinctPkgs_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_distinctPkgs
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_depModsOf_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_depModsOf_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_depModsOf
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_goPkgsAt_lam1006_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_goPkgsAt_lam1006_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_goPkgsAt_lam1006
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_goPkgsAt_lam1021_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_goPkgsAt_lam1021_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_goPkgsAt_lam1021
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_probeRequired_5
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_probeRequired_5:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_probeRequired
  .quad 5
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_depPairsOfPkgAt_lam986_1
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_depPairsOfPkgAt_lam986_1:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_depPairsOfPkgAt_lam986
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_buildDepEffAt_lam948_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_buildDepEffAt_lam948_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_buildDepEffAt_lam948
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_buildDepEffAt_lam951_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_buildDepEffAt_lam951_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_buildDepEffAt_lam951
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_buildDepEffAt_lam957_1
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_buildDepEffAt_lam957_1:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_buildDepEffAt_lam957
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_depIfacesOfWithAt_lam927_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_depIfacesOfWithAt_lam927_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_depIfacesOfWithAt_lam927
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_depIfacesOfWithAt_lam935_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_depIfacesOfWithAt_lam935_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_depIfacesOfWithAt_lam935
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_checkPackageAt_lam857_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_checkPackageAt_lam857_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_checkPackageAt_lam857
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_checkPackageAt_lam904_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_checkPackageAt_lam904_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_checkPackageAt_lam904
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_checkPackageAt_lam909_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_checkPackageAt_lam909_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_checkPackageAt_lam909
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_checkPackageAt_lam910_1
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_checkPackageAt_lam910_1:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_checkPackageAt_lam910
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_cleanForWrite_lam836_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_cleanForWrite_lam836_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_cleanForWrite_lam836
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_cleanForWrite_lam837_1
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_cleanForWrite_lam837_1:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_cleanForWrite_lam837
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_checkAndShadowWith_7
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_checkAndShadowWith_7:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_checkAndShadowWith
  .quad 7
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Check_x46_dtCheckTargetParts_5
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Check_x46_dtCheckTargetParts_5:
  .quad vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Check_x46_dtCheckTargetParts
  .quad 5
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_checkAndShadowWithClean_8
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_checkAndShadowWithClean_8:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_checkAndShadowWithClean
  .quad 8
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_writeIfaceShadowWithClean_lam787_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_writeIfaceShadowWithClean_lam787_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_writeIfaceShadowWithClean_lam787
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_writeIfaceShadowGo_lam672_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_writeIfaceShadowGo_lam672_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_writeIfaceShadowGo_lam672
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_writeIfaceShadowGo_lam675_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_writeIfaceShadowGo_lam675_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_writeIfaceShadowGo_lam675
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_modHashPair_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_modHashPair_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_modHashPair
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_writeIfaceShadowGo_lam693_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_writeIfaceShadowGo_lam693_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_writeIfaceShadowGo_lam693
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_writeIfaceShadowGo_lam704_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_writeIfaceShadowGo_lam704_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_writeIfaceShadowGo_lam704
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_ifaceSelfTestRequested_lam650_1
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_ifaceSelfTestRequested_lam650_1:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_ifaceSelfTestRequested_lam650
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_ifaceWriteEnabled_lam621_1
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_ifaceWriteEnabled_lam621_1:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_ifaceWriteEnabled_lam621
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_probeRequired_lam598_1
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_probeRequired_lam598_1:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_probeRequired_lam598
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_pkgEq_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_pkgEq_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_pkgEq
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_nameExportedBy_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_nameExportedBy_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_nameExportedBy
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_shadowClosureMods_lam572_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_shadowClosureMods_lam572_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_shadowClosureMods_lam572
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_shadowClosureMods_lam575_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_shadowClosureMods_lam575_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_shadowClosureMods_lam575
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_shadowClosureMods_lam576_1
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_shadowClosureMods_lam576_1:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_shadowClosureMods_lam576
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_ownInfoOf_3
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_ownInfoOf_3:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_ownInfoOf
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_selfModsOf_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_selfModsOf_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_selfModsOf
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_ownInfoOf_lam535_1
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_ownInfoOf_lam535_1:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_ownInfoOf_lam535
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_underTargetRoots_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_underTargetRoots_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_underTargetRoots
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_targetCleanRoots_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_targetCleanRoots_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_targetCleanRoots
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_ownCleanInfoWith_5
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_ownCleanInfoWith_5:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_ownCleanInfoWith
  .quad 5
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_explainContextEff_5
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_explainContextEff_5:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_explainContextEff
  .quad 5
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_packageContext_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_packageContext_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_packageContext
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_modNameIn_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_modNameIn_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_modNameIn
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_missPairEff_4
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_missPairEff_4:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_missPairEff
  .quad 4
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_readOneElabUnit_5
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_readOneElabUnit_5:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_readOneElabUnit
  .quad 5
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_modNameOf_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_modNameOf_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_modNameOf
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_summaryClosureMods_lam381_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_summaryClosureMods_lam381_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_summaryClosureMods_lam381
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_rawClosureModsEff_lam355_1
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_rawClosureModsEff_lam355_1:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_rawClosureModsEff_lam355
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_ifaceModsWithEff_6
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_ifaceModsWithEff_6:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_ifaceModsWithEff
  .quad 6
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_ifaceAuditRequested_lam263_1
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_ifaceAuditRequested_lam263_1:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_ifaceAuditRequested_lam263
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_elabFullRequested_lam254_1
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_elabFullRequested_lam254_1:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_elabFullRequested_lam254
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Loc_x46_locationPathUnder_3
vuna_static_vuna_gv_Vunac_x46_Base_x46_Loc_x46_locationPathUnder_3:
  .quad vuna_gv_Vunac_x46_Base_x46_Loc_x46_locationPathUnder
  .quad 3
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_duplicatePairNames_lam242_1
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_duplicatePairNames_lam242_1:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_duplicatePairNames_lam242
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_probePairs_lam226_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_probePairs_lam226_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_probePairs_lam226
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_closurePairLess_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_closurePairLess_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_closurePairLess
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_isSelfModOf_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_isSelfModOf_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_isSelfModOf
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_isDepModOf_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_isDepModOf_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_isDepModOf
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_closureModOfRoot_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_closureModOfRoot_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_closureModOfRoot
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_appendCoreImport_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_appendCoreImport_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_appendCoreImport
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_withAddr_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_withAddr_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_withAddr
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_depSrcOf_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_depSrcOf_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_depSrcOf
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_srcPairOf_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_srcPairOf_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_srcPairOf
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_ensureDirPathFuel_4
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_ensureDirPathFuel_4:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_ensureDirPathFuel
  .quad 4
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_ensureDirPathFuel_lam41_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_ensureDirPathFuel_lam41_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_ensureDirPathFuel_lam41
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_ensureDirPathFuel_lam48_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_ensureDirPathFuel_lam48_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_ensureDirPathFuel_lam48
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_ensureDirPathFuel_lam52_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_ensureDirPathFuel_lam52_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_ensureDirPathFuel_lam52
  .quad 2
.globl vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsMakeDir_2
vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsMakeDir_2:
  .quad vuna_gv_Base_x46_Effect_x46_Fs_x46_fsMakeDir
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_ClosureGraph_x46_cmName_1
vuna_static_vuna_gv_Vunac_x46_Loader_x46_ClosureGraph_x46_cmName_1:
  .quad vuna_gv_Vunac_x46_Loader_x46_ClosureGraph_x46_cmName
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_isOwnLibMod_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_isOwnLibMod_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_isOwnLibMod
  .quad 2
.globl vuna_static_vuna_gv_Base_x46_Effect_x46_Console_x46_handleConsoleHostHost_2
vuna_static_vuna_gv_Base_x46_Effect_x46_Console_x46_handleConsoleHostHost_2:
  .quad vuna_gv_Base_x46_Effect_x46_Console_x46_handleConsoleHostHost
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Console_x46_handleConsoleHostHost_lam50_1
vuna_static_vuna_Base_x46_Effect_x46_Console_x46_handleConsoleHostHost_lam50_1:
  .quad vuna_Base_x46_Effect_x46_Console_x46_handleConsoleHostHost_lam50
  .quad 1
.globl vuna_static_vuna_gv_Base_x46_Effect_x46_Console_x46_consoleOpHILib_4
vuna_static_vuna_gv_Base_x46_Effect_x46_Console_x46_consoleOpHILib_4:
  .quad vuna_gv_Base_x46_Effect_x46_Console_x46_consoleOpHILib
  .quad 4
.globl vuna_static_vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam7_2
vuna_static_vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam7_2:
  .quad vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam7
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam16_2
vuna_static_vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam16_2:
  .quad vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam16
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam23_1
vuna_static_vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam23_1:
  .quad vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam23
  .quad 1
.globl vuna_static_vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam32_2
vuna_static_vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam32_2:
  .quad vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam32
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam41_1
vuna_static_vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam41_1:
  .quad vuna_Base_x46_Effect_x46_Console_x46_consoleOpHILib_lam41
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decLabel_2
vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decLabel_2:
  .quad vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decLabel
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decField_2
vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decField_2:
  .quad vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decField
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decTrace_2
vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decTrace_2:
  .quad vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decTrace
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decSuggestion_2
vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decSuggestion_2:
  .quad vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decSuggestion
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decIce_2
vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decIce_2:
  .quad vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decIce
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_decTag_2
vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_decTag_2:
  .quad vuna_gv_Vunac_x46_Base_x46_Encoding_x46_decTag
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decOrigin_lam168_2
vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decOrigin_lam168_2:
  .quad vuna_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decOrigin_lam168
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decField_lam149_2
vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decField_lam149_2:
  .quad vuna_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decField_lam149
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decField_lam150_2
vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decField_lam150_2:
  .quad vuna_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decField_lam150
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decField_lam151_2
vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decField_lam151_2:
  .quad vuna_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decField_lam151
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decCandidate_2
vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decCandidate_2:
  .quad vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decCandidate
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decField_lam152_2
vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decField_lam152_2:
  .quad vuna_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decField_lam152
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decField_lam153_2
vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decField_lam153_2:
  .quad vuna_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decField_lam153
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decField_lam157_2
vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decField_lam157_2:
  .quad vuna_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decField_lam157
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decField_lam158_2
vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decField_lam158_2:
  .quad vuna_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decField_lam158
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decField_lam161_2
vuna_static_vuna_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decField_lam161_2:
  .quad vuna_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decField_lam161
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decEdit_2
vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decEdit_2:
  .quad vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decEdit
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decSpan_2
vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decSpan_2:
  .quad vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_Codec_x46_decSpan
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam196_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam196_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam196
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam217_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam217_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam217
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_writeBuildMeta_lam178_1
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_writeBuildMeta_lam178_1:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_writeBuildMeta_lam178
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaPairText_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaPairText_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaPairText
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_pairText_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_pairText_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_pairText
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_depIdentitiesEff_lam115_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_depIdentitiesEff_lam115_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_depIdentitiesEff_lam115
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_depRootIdentityEff_4
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_depRootIdentityEff_4:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_depRootIdentityEff
  .quad 4
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_manifestIdentityOf_3
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_manifestIdentityOf_3:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_manifestIdentityOf
  .quad 3
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_manifestIdentityOf_lam84_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_manifestIdentityOf_lam84_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_manifestIdentityOf_lam84
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam59_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam59_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam59
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam72_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam72_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam72
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam71_1
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam71_1:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam71
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootSources_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootSources_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootSources
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_entrySource_lam28_1
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_entrySource_lam28_1:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_entrySource_lam28
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootHash_lam19_1
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootHash_lam19_1:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootHash_lam19
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_closurePairOf_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_closurePairOf_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_closurePairOf
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootSources_lam3_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootSources_lam3_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootSources_lam3
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootSources_lam2_1
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootSources_lam2_1:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootSources_lam2
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Semantics_x46_depSemanticText_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Semantics_x46_depSemanticText_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Semantics_x46_depSemanticText
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Codec_x46_decodeUnit_lam580_2
vuna_static_vuna_Vuna_x46_Ir_x46_Codec_x46_decodeUnit_lam580_2:
  .quad vuna_Vuna_x46_Ir_x46_Codec_x46_decodeUnit_lam580
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encUnit_3
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encUnit_3:
  .quad vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encUnit
  .quad 3
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Codec_x46_encodeProgram_lam571_2
vuna_static_vuna_Vuna_x46_Ir_x46_Codec_x46_encodeProgram_lam571_2:
  .quad vuna_Vuna_x46_Ir_x46_Codec_x46_encodeProgram_lam571
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_decTyDecl_2
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_decTyDecl_2:
  .quad vuna_gv_Vuna_x46_Ir_x46_Codec_x46_decTyDecl
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_decGroup_2
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_decGroup_2:
  .quad vuna_gv_Vuna_x46_Ir_x46_Codec_x46_decGroup
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_decEntry_2
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_decEntry_2:
  .quad vuna_gv_Vuna_x46_Ir_x46_Codec_x46_decEntry
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encTyDecl_3
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encTyDecl_3:
  .quad vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encTyDecl
  .quad 3
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encGroup_3
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encGroup_3:
  .quad vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encGroup
  .quad 3
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encEntry_3
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encEntry_3:
  .quad vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encEntry
  .quad 3
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encListFam_2
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encListFam_2:
  .quad vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encListFam
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encNamedInt_2
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encNamedInt_2:
  .quad vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encNamedInt
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encCtorShape_2
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encCtorShape_2:
  .quad vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encCtorShape
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encBools_2
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encBools_2:
  .quad vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encBools
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_decDef_2
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_decDef_2:
  .quad vuna_gv_Vuna_x46_Ir_x46_Codec_x46_decDef
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encDef_3
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encDef_3:
  .quad vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encDef
  .quad 3
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Codec_x46_decIrConcat_lam416_2
vuna_static_vuna_Vuna_x46_Ir_x46_Codec_x46_decIrConcat_lam416_2:
  .quad vuna_Vuna_x46_Ir_x46_Codec_x46_decIrConcat_lam416
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Codec_x46_decIrTail_lam390_2
vuna_static_vuna_Vuna_x46_Ir_x46_Codec_x46_decIrTail_lam390_2:
  .quad vuna_Vuna_x46_Ir_x46_Codec_x46_decIrTail_lam390
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_decIrTys_2
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_decIrTys_2:
  .quad vuna_gv_Vuna_x46_Ir_x46_Codec_x46_decIrTys
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Codec_x46_decAltM_lam294_2
vuna_static_vuna_Vuna_x46_Ir_x46_Codec_x46_decAltM_lam294_2:
  .quad vuna_Vuna_x46_Ir_x46_Codec_x46_decAltM_lam294
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Codec_x46_decIrFloat_lam266_2
vuna_static_vuna_Vuna_x46_Ir_x46_Codec_x46_decIrFloat_lam266_2:
  .quad vuna_Vuna_x46_Ir_x46_Codec_x46_decIrFloat_lam266
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Codec_x46_decIrBool_lam264_2
vuna_static_vuna_Vuna_x46_Ir_x46_Codec_x46_decIrBool_lam264_2:
  .quad vuna_Vuna_x46_Ir_x46_Codec_x46_decIrBool_lam264
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Codec_x46_decIrStr_lam262_2
vuna_static_vuna_Vuna_x46_Ir_x46_Codec_x46_decIrStr_lam262_2:
  .quad vuna_Vuna_x46_Ir_x46_Codec_x46_decIrStr_lam262
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Codec_x46_decIrInt_lam260_2
vuna_static_vuna_Vuna_x46_Ir_x46_Codec_x46_decIrInt_lam260_2:
  .quad vuna_Vuna_x46_Ir_x46_Codec_x46_decIrInt_lam260
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Codec_x46_decIrRt_lam258_2
vuna_static_vuna_Vuna_x46_Ir_x46_Codec_x46_decIrRt_lam258_2:
  .quad vuna_Vuna_x46_Ir_x46_Codec_x46_decIrRt_lam258
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Codec_x46_decIrGlobal_lam243_2
vuna_static_vuna_Vuna_x46_Ir_x46_Codec_x46_decIrGlobal_lam243_2:
  .quad vuna_Vuna_x46_Ir_x46_Codec_x46_decIrGlobal_lam243
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Codec_x46_decIrVar_lam241_2
vuna_static_vuna_Vuna_x46_Ir_x46_Codec_x46_decIrVar_lam241_2:
  .quad vuna_Vuna_x46_Ir_x46_Codec_x46_decIrVar_lam241
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encIrTys_3
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encIrTys_3:
  .quad vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encIrTys
  .quad 3
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encIrTy_3
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encIrTy_3:
  .quad vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encIrTy
  .quad 3
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_decBinder_2
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_decBinder_2:
  .quad vuna_gv_Vuna_x46_Ir_x46_Codec_x46_decBinder
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Codec_x46_decBNameTag_lam124_2
vuna_static_vuna_Vuna_x46_Ir_x46_Codec_x46_decBNameTag_lam124_2:
  .quad vuna_Vuna_x46_Ir_x46_Codec_x46_decBNameTag_lam124
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Codec_x46_decBNameTag_lam125_2
vuna_static_vuna_Vuna_x46_Ir_x46_Codec_x46_decBNameTag_lam125_2:
  .quad vuna_Vuna_x46_Ir_x46_Codec_x46_decBNameTag_lam125
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Codec_x46_decBNameTag_lam126_2
vuna_static_vuna_Vuna_x46_Ir_x46_Codec_x46_decBNameTag_lam126_2:
  .quad vuna_Vuna_x46_Ir_x46_Codec_x46_decBNameTag_lam126
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_decIrTy_2
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_decIrTy_2:
  .quad vuna_gv_Vuna_x46_Ir_x46_Codec_x46_decIrTy
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Codec_x46_decIrTyTag_lam91_2
vuna_static_vuna_Vuna_x46_Ir_x46_Codec_x46_decIrTyTag_lam91_2:
  .quad vuna_Vuna_x46_Ir_x46_Codec_x46_decIrTyTag_lam91
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Codec_x46_decIrTyTag_lam92_1
vuna_static_vuna_Vuna_x46_Ir_x46_Codec_x46_decIrTyTag_lam92_1:
  .quad vuna_Vuna_x46_Ir_x46_Codec_x46_decIrTyTag_lam92
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Codec_x46_decIrTyTag_lam93_1
vuna_static_vuna_Vuna_x46_Ir_x46_Codec_x46_decIrTyTag_lam93_1:
  .quad vuna_Vuna_x46_Ir_x46_Codec_x46_decIrTyTag_lam93
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_decSpan_2
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_decSpan_2:
  .quad vuna_gv_Vuna_x46_Ir_x46_Codec_x46_decSpan
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encSpan_2
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encSpan_2:
  .quad vuna_gv_Vuna_x46_Ir_x46_Codec_x46_encSpan
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encBool_2
vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encBool_2:
  .quad vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encBool
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Graph_x46_gnKey_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Graph_x46_gnKey_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Graph_x46_gnKey
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Graph_x46_gnDeps_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Graph_x46_gnDeps_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Graph_x46_gnDeps
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Graph_x46_extKey_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Graph_x46_extKey_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Graph_x46_extKey
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Graph_x46_ifaceNodeOf_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Graph_x46_ifaceNodeOf_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Graph_x46_ifaceNodeOf
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Graph_x46_ifaceDepKey_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Graph_x46_ifaceDepKey_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Graph_x46_ifaceDepKey
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Graph_x46_sourceNodeOf_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Graph_x46_sourceNodeOf_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Graph_x46_sourceNodeOf
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Dt_x46_Check_x46_dtCheckLibraryRecovering_lam227_1
vuna_static_vuna_Vunac_x46_Driver_x46_Dt_x46_Check_x46_dtCheckLibraryRecovering_lam227_1:
  .quad vuna_Vunac_x46_Driver_x46_Dt_x46_Check_x46_dtCheckLibraryRecovering_lam227
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Dt_x46_Check_x46_dtCheckRecovering_lam214_1
vuna_static_vuna_Vunac_x46_Driver_x46_Dt_x46_Check_x46_dtCheckRecovering_lam214_1:
  .quad vuna_Vunac_x46_Driver_x46_Dt_x46_Check_x46_dtCheckRecovering_lam214
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Dt_x46_Check_x46_dtCheckModuleFile_lam152_1
vuna_static_vuna_Vunac_x46_Driver_x46_Dt_x46_Check_x46_dtCheckModuleFile_lam152_1:
  .quad vuna_Vunac_x46_Driver_x46_Dt_x46_Check_x46_dtCheckModuleFile_lam152
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Check_x46_dtCheckPartsWithProgram_3
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Check_x46_dtCheckPartsWithProgram_3:
  .quad vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Check_x46_dtCheckPartsWithProgram
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_BuiltinState_x46_builtinIfacesFor_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_BuiltinState_x46_builtinIfacesFor_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_BuiltinState_x46_builtinIfacesFor
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Dt_x46_Check_x46_dtCheckSourceChecked_lam136_1
vuna_static_vuna_Vunac_x46_Driver_x46_Dt_x46_Check_x46_dtCheckSourceChecked_lam136_1:
  .quad vuna_Vunac_x46_Driver_x46_Dt_x46_Check_x46_dtCheckSourceChecked_lam136
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_resolveProjectWith_2
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_resolveProjectWith_2:
  .quad vuna_gv_Vunac_x46_Loader_x46_Load_x46_resolveProjectWith
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextRelease_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextRelease_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextRelease
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Dt_x46_Check_x46_dtIncrementalChecked_lam122_1
vuna_static_vuna_Vunac_x46_Driver_x46_Dt_x46_Check_x46_dtIncrementalChecked_lam122_1:
  .quad vuna_Vunac_x46_Driver_x46_Dt_x46_Check_x46_dtIncrementalChecked_lam122
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Warn_x46_recordFieldNamesOf_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Warn_x46_recordFieldNamesOf_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Warn_x46_recordFieldNamesOf
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Warn_x46_selectorNamesOf_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Warn_x46_selectorNamesOf_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Warn_x46_selectorNamesOf
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_moduleExportsOf_1
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_moduleExportsOf_1:
  .quad vuna_gv_Vunac_x46_Loader_x46_Modules_x46_moduleExportsOf
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Warn_x46_exportTargetName_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Warn_x46_exportTargetName_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Warn_x46_exportTargetName
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Warn_x46_usedNameAt_3
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Warn_x46_usedNameAt_3:
  .quad vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Warn_x46_usedNameAt
  .quad 3
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Gc_x46_trapHead_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Gc_x46_trapHead_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Gc_x46_trapHead
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Gc_x46_trapFieldsLine_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Gc_x46_trapFieldsLine_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Gc_x46_trapFieldsLine
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcSweepModeCode_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcSweepModeCode_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcSweepModeCode
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcSweepModeTag_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcSweepModeTag_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcSweepModeTag
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcSweepModeDataLabel_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcSweepModeDataLabel_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcSweepModeDataLabel
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcMarkModeCode_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcMarkModeCode_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcMarkModeCode
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcMarkModeTag_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcMarkModeTag_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcMarkModeTag
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcMarkModeDataLabel_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcMarkModeDataLabel_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcMarkModeDataLabel
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcMarkModeRodataEntry_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcMarkModeRodataEntry_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcMarkModeRodataEntry
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcSweepModeRodataEntry_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcSweepModeRodataEntry_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcSweepModeRodataEntry
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeName_lam44_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeName_lam44_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeName_lam44
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativePrologueOf_lam18_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativePrologueOf_lam18_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativePrologueOf_lam18
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_findClosureMod_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_findClosureMod_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_findClosureMod
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_writeElabUnits_5
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_writeElabUnits_5:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_writeElabUnits
  .quad 5
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_writeElabUnits_lam226_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_writeElabUnits_lam226_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_writeElabUnits_lam226
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_writeElabUnitOfModEff_5
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_writeElabUnitOfModEff_5:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_writeElabUnitOfModEff
  .quad 5
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_writeElabUnits_lam248_1
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_writeElabUnits_lam248_1:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_writeElabUnits_lam248
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_writeElabUnitOfModEff_lam195_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_writeElabUnitOfModEff_lam195_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_writeElabUnitOfModEff_lam195
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Store_x46_storeWriteIfChangedEff_5
vuna_static_vuna_gv_Vunac_x46_Base_x46_Store_x46_storeWriteIfChangedEff_5:
  .quad vuna_gv_Vunac_x46_Base_x46_Store_x46_storeWriteIfChangedEff
  .quad 5
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_elabUnitCodecOf_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_elabUnitCodecOf_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_elabUnitCodecOf
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_encElabUnit_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_encElabUnit_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Iface_x46_encElabUnit
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_mergeDefLocsFrom_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_mergeDefLocsFrom_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Iface_x46_mergeDefLocsFrom
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_elabUnitMissReasonEff_lam148_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_elabUnitMissReasonEff_lam148_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_elabUnitMissReasonEff_lam148
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_elabUnitMissReasonEff_lam155_1
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_elabUnitMissReasonEff_lam155_1:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_elabUnitMissReasonEff_lam155
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_elabUnitMissReasonEff_lam167_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_elabUnitMissReasonEff_lam167_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_elabUnitMissReasonEff_lam167
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_elabUnitMissReasonEff_lam170_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_elabUnitMissReasonEff_lam170_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_elabUnitMissReasonEff_lam170
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_elabUnitMissReasonEff_lam171_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_elabUnitMissReasonEff_lam171_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_elabUnitMissReasonEff_lam171
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_3
vuna_static_vuna_gv_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_3:
  .quad vuna_gv_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff
  .quad 3
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_readElabUnitOfModEff_lam109_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_readElabUnitOfModEff_lam109_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_readElabUnitOfModEff_lam109
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_readElabUnitOfModEff_lam129_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_readElabUnitOfModEff_lam129_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_readElabUnitOfModEff_lam129
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_currentElabUnitTagEff_lam83_1
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_currentElabUnitTagEff_lam83_1:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_currentElabUnitTagEff_lam83
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_rootOfName_2
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_rootOfName_2:
  .quad vuna_gv_Vunac_x46_Loader_x46_Modules_x46_rootOfName
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextAllRoots_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextAllRoots_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextAllRoots
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_StateDir_x46_pkgStateDirEff_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_StateDir_x46_pkgStateDirEff_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_StateDir_x46_pkgStateDirEff
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_rootPkgDir_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_rootPkgDir_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_rootPkgDir
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextDir_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextDir_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextDir
  .quad 1
.globl vuna_static_partial_Base_x46_Data_x46_Maybe_x46_fromMaybe_2_1_0_
vuna_static_partial_Base_x46_Data_x46_Maybe_x46_fromMaybe_2_1_0_:
  .quad vuna_partial_shim_Base_x46_Data_x46_Maybe_x46_fromMaybe_2_1_0_
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_CompilerId_x46_readNamedNear_3
vuna_static_vuna_gv_Vunac_x46_Loader_x46_CompilerId_x46_readNamedNear_3:
  .quad vuna_gv_Vunac_x46_Loader_x46_CompilerId_x46_readNamedNear
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_CompilerId_x46_readFirstBuildId_2
vuna_static_vuna_gv_Vunac_x46_Loader_x46_CompilerId_x46_readFirstBuildId_2:
  .quad vuna_gv_Vunac_x46_Loader_x46_CompilerId_x46_readFirstBuildId
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Loc_x46_parentOfPath_1
vuna_static_vuna_gv_Vunac_x46_Base_x46_Loc_x46_parentOfPath_1:
  .quad vuna_gv_Vunac_x46_Base_x46_Loc_x46_parentOfPath
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Loader_x46_CompilerId_x46_readFirstBuildId_lam11_1
vuna_static_vuna_Vunac_x46_Loader_x46_CompilerId_x46_readFirstBuildId_lam11_1:
  .quad vuna_Vunac_x46_Loader_x46_CompilerId_x46_readFirstBuildId_lam11
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Loader_x46_CompilerId_x46_readFirstBuildId_lam29_2
vuna_static_vuna_Vunac_x46_Loader_x46_CompilerId_x46_readFirstBuildId_lam29_2:
  .quad vuna_Vunac_x46_Loader_x46_CompilerId_x46_readFirstBuildId_lam29
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_CompilerId_x46_sourceFrag_1
vuna_static_vuna_gv_Vunac_x46_Loader_x46_CompilerId_x46_sourceFrag_1:
  .quad vuna_gv_Vunac_x46_Loader_x46_CompilerId_x46_sourceFrag
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Loader_x46_CompilerId_x46_compilerIdOf_lam2_2
vuna_static_vuna_Vunac_x46_Loader_x46_CompilerId_x46_compilerIdOf_lam2_2:
  .quad vuna_Vunac_x46_Loader_x46_CompilerId_x46_compilerIdOf_lam2
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_StateDir_x46_ensureDirEff_lam32_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_StateDir_x46_ensureDirEff_lam32_2:
  .quad vuna_Vunac_x46_Frontend_x46_Packages_x46_StateDir_x46_ensureDirEff_lam32
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_StateDir_x46_ensureDirEff_lam39_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_StateDir_x46_ensureDirEff_lam39_2:
  .quad vuna_Vunac_x46_Frontend_x46_Packages_x46_StateDir_x46_ensureDirEff_lam39
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_StateDir_x46_ensureDirEff_lam43_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_StateDir_x46_ensureDirEff_lam43_2:
  .quad vuna_Vunac_x46_Frontend_x46_Packages_x46_StateDir_x46_ensureDirEff_lam43
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_StateDir_x46_ensureDirEff_lam48_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_StateDir_x46_ensureDirEff_lam48_2:
  .quad vuna_Vunac_x46_Frontend_x46_Packages_x46_StateDir_x46_ensureDirEff_lam48
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_StateDir_x46_pathIsDir_lam21_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_StateDir_x46_pathIsDir_lam21_1:
  .quad vuna_Vunac_x46_Frontend_x46_Packages_x46_StateDir_x46_pathIsDir_lam21
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff_4
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff_4:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff
  .quad 4
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextScanRoots_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextScanRoots_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextScanRoots
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff_lam88_2
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff_lam88_2:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff_lam88
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_appendBuiltinClosureMods_5
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_appendBuiltinClosureMods_5:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_appendBuiltinClosureMods
  .quad 5
.globl vuna_static_vuna_gv_Base_x46_Data_x46_List_x46_concatMap_2
vuna_static_vuna_gv_Base_x46_Data_x46_List_x46_concatMap_2:
  .quad vuna_gv_Base_x46_Data_x46_List_x46_concatMap
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff_lam93_1
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff_lam93_1:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff_lam93
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Walk_x46_mapEff_2
vuna_static_vuna_gv_Vunac_x46_Base_x46_Walk_x46_mapEff_2:
  .quad vuna_gv_Vunac_x46_Base_x46_Walk_x46_mapEff
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanModEff_5
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanModEff_5:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanModEff
  .quad 5
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_closureModName_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_closureModName_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_closureModName
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_slashToDot_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_slashToDot_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_slashToDot
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Walk_x46_collectFilesEff_4
vuna_static_vuna_gv_Vunac_x46_Base_x46_Walk_x46_collectFilesEff_4:
  .quad vuna_gv_Vunac_x46_Base_x46_Walk_x46_collectFilesEff
  .quad 4
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_skipSourceDir_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_skipSourceDir_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_skipSourceDir
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_collectVunaMeta_lam3_1
vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_collectVunaMeta_lam3_1:
  .quad vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_collectVunaMeta_lam3
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_ContentAddress_x46_importNameOf_1
vuna_static_vuna_gv_Vunac_x46_Loader_x46_ContentAddress_x46_importNameOf_1:
  .quad vuna_gv_Vunac_x46_Loader_x46_ContentAddress_x46_importNameOf
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_ContentAddress_x46_exportItemDep_1
vuna_static_vuna_gv_Vunac_x46_Loader_x46_ContentAddress_x46_exportItemDep_1:
  .quad vuna_gv_Vunac_x46_Loader_x46_ContentAddress_x46_exportItemDep
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_buildNat_lam532_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_buildNat_lam532_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_buildNat_lam532
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_buildNat_lam533_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_buildNat_lam533_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_buildNat_lam533
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_intifyBinder_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_intifyBinder_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_intifyBinder
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_buildFold_lam368_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_buildFold_lam368_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_buildFold_lam368
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_affOf_2
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_affOf_2:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_affOf
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_bidOf_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_bidOf_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_bidOf
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_termOf_1
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_termOf_1:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_termOf
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_foldAdd_lam114_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_foldAdd_lam114_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_foldAdd_lam114
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_affScale_2
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_affScale_2:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_affScale
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_affSub_2
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_affSub_2:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_affSub
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_affAdd_2
vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_affAdd_2:
  .quad vuna_gv_Vuna_x46_Target_x46_Native_x46_Affine_x46_affAdd
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_mergeTerms_lam21_1
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_mergeTerms_lam21_1:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_mergeTerms_lam21
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_mergeTerms_lam22_2
vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_mergeTerms_lam22_2:
  .quad vuna_Vuna_x46_Target_x46_Native_x46_Affine_x46_mergeTerms_lam22
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_arityOfTable_2
vuna_static_vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_arityOfTable_2:
  .quad vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_arityOfTable
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_annotateDef_2
vuna_static_vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_annotateDef_2:
  .quad vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_annotateDef
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_annotateAt_4
vuna_static_vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_annotateAt_4:
  .quad vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_annotateAt
  .quad 4
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_annotateField_3
vuna_static_vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_annotateField_3:
  .quad vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_annotateField
  .quad 3
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_annotateAlt_4
vuna_static_vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_annotateAlt_4:
  .quad vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_annotateAlt
  .quad 4
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_stripTailAt_2
vuna_static_vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_stripTailAt_2:
  .quad vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_stripTailAt
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_stripField_2
vuna_static_vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_stripField_2:
  .quad vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_stripField
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_stripAlt_2
vuna_static_vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_stripAlt_2:
  .quad vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_stripAlt
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_addDef_2
vuna_static_vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_addDef_2:
  .quad vuna_gv_Vuna_x46_Ir_x46_TailMark_x46_addDef
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Synthetic_x46_stripGroup_1
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Synthetic_x46_stripGroup_1:
  .quad vuna_gv_Vuna_x46_Ir_x46_Synthetic_x46_stripGroup
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Synthetic_x46_stripDef_1
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Synthetic_x46_stripDef_1:
  .quad vuna_gv_Vuna_x46_Ir_x46_Synthetic_x46_stripDef
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Synthetic_x46_stripRtLocs_1
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Synthetic_x46_stripRtLocs_1:
  .quad vuna_gv_Vuna_x46_Ir_x46_Synthetic_x46_stripRtLocs
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Synthetic_x46_stripRtLocsAlt_1
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Synthetic_x46_stripRtLocsAlt_1:
  .quad vuna_gv_Vuna_x46_Ir_x46_Synthetic_x46_stripRtLocsAlt
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Synthetic_x46_stripRtLocs_lam137_1
vuna_static_vuna_Vuna_x46_Ir_x46_Synthetic_x46_stripRtLocs_lam137_1:
  .quad vuna_Vuna_x46_Ir_x46_Synthetic_x46_stripRtLocs_lam137
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Synthetic_x46_effThunkIr_lam9_1
vuna_static_vuna_Vuna_x46_Ir_x46_Synthetic_x46_effThunkIr_lam9_1:
  .quad vuna_Vuna_x46_Ir_x46_Synthetic_x46_effThunkIr_lam9
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Synthetic_x46_effArgBinders_lam7_1
vuna_static_vuna_Vuna_x46_Ir_x46_Synthetic_x46_effArgBinders_lam7_1:
  .quad vuna_Vuna_x46_Ir_x46_Synthetic_x46_effArgBinders_lam7
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Direct_x46_effPairsOfGroup_1
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Direct_x46_effPairsOfGroup_1:
  .quad vuna_gv_Vuna_x46_Ir_x46_Direct_x46_effPairsOfGroup
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Direct_x46_effWithUnit_3
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Direct_x46_effWithUnit_3:
  .quad vuna_gv_Vuna_x46_Ir_x46_Direct_x46_effWithUnit
  .quad 3
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Direct_x46_directGroup_2
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Direct_x46_directGroup_2:
  .quad vuna_gv_Vuna_x46_Ir_x46_Direct_x46_directGroup
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Direct_x46_directOriginal_2
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Direct_x46_directOriginal_2:
  .quad vuna_gv_Vuna_x46_Ir_x46_Direct_x46_directOriginal
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Direct_x46_directTwin_2
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Direct_x46_directTwin_2:
  .quad vuna_gv_Vuna_x46_Ir_x46_Direct_x46_directTwin
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Direct_x46_etaTwin_lam543_1
vuna_static_vuna_Vuna_x46_Ir_x46_Direct_x46_etaTwin_lam543_1:
  .quad vuna_Vuna_x46_Ir_x46_Direct_x46_etaTwin_lam543
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Direct_x46_etaTwin_lam544_1
vuna_static_vuna_Vuna_x46_Ir_x46_Direct_x46_etaTwin_lam544_1:
  .quad vuna_Vuna_x46_Ir_x46_Direct_x46_etaTwin_lam544
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Direct_x46_safeBinder_1
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Direct_x46_safeBinder_1:
  .quad vuna_gv_Vuna_x46_Ir_x46_Direct_x46_safeBinder
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_euRecordsOf_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_euRecordsOf_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Iface_x46_euRecordsOf
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_euPreparedOf_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_euPreparedOf_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Iface_x46_euPreparedOf
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_BuiltinState_x46_withBuiltinModules_lam25_1
vuna_static_vuna_Vunac_x46_Driver_x46_BuiltinState_x46_withBuiltinModules_lam25_1:
  .quad vuna_Vunac_x46_Driver_x46_BuiltinState_x46_withBuiltinModules_lam25
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_BuiltinState_x46_withBuiltinIfaces_lam21_1
vuna_static_vuna_Vunac_x46_Driver_x46_BuiltinState_x46_withBuiltinIfaces_lam21_1:
  .quad vuna_Vunac_x46_Driver_x46_BuiltinState_x46_withBuiltinIfaces_lam21
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Dt_x46_ElabStart_x46_moduleOfIface_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Dt_x46_ElabStart_x46_moduleOfIface_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Dt_x46_ElabStart_x46_moduleOfIface
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_euCachedOf_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_euCachedOf_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Iface_x46_euCachedOf
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_cachedDatas_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_cachedDatas_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Cache_x46_cachedDatas
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Dt_x46_ElabStart_x46_depStartOf_lam27_1
vuna_static_vuna_Vunac_x46_Driver_x46_Dt_x46_ElabStart_x46_depStartOf_lam27_1:
  .quad vuna_Vunac_x46_Driver_x46_Dt_x46_ElabStart_x46_depStartOf_lam27
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_cachedGlobals_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_cachedGlobals_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Cache_x46_cachedGlobals
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Dt_x46_ElabStart_x46_depStartOf_lam29_1
vuna_static_vuna_Vunac_x46_Driver_x46_Dt_x46_ElabStart_x46_depStartOf_lam29_1:
  .quad vuna_Vunac_x46_Driver_x46_Dt_x46_ElabStart_x46_depStartOf_lam29
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_cachedOpaqueOf_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_cachedOpaqueOf_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Cache_x46_cachedOpaqueOf
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_cachedDefs_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_cachedDefs_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Cache_x46_cachedDefs
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_cachedInsts_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_cachedInsts_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Cache_x46_cachedInsts
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_cachedClasses_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_cachedClasses_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Cache_x46_cachedClasses
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Dt_x46_ElabStart_x46_dedupGlobals_lam25_1
vuna_static_vuna_Vunac_x46_Driver_x46_Dt_x46_ElabStart_x46_dedupGlobals_lam25_1:
  .quad vuna_Vunac_x46_Driver_x46_Dt_x46_ElabStart_x46_dedupGlobals_lam25
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_euNameOf_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_euNameOf_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Iface_x46_euNameOf
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Visibility_x46_findModuleNameField_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Visibility_x46_findModuleNameField_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Visibility_x46_findModuleNameField
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Seal_x46_sealModule_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Seal_x46_sealModule_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Seal_x46_sealModule
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_isAbstractOpaqueName_1
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_isAbstractOpaqueName_1:
  .quad vuna_gv_Vunac_x46_Loader_x46_Load_x46_isAbstractOpaqueName
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Dt_x46_Seal_x46_sealModule_lam24_1
vuna_static_vuna_Vunac_x46_Driver_x46_Dt_x46_Seal_x46_sealModule_lam24_1:
  .quad vuna_Vunac_x46_Driver_x46_Dt_x46_Seal_x46_sealModule_lam24
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Seal_x46_sealDeclOf_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Seal_x46_sealDeclOf_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Seal_x46_sealDeclOf
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Dt_x46_SessionCache_x46_auxKeyOne_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Dt_x46_SessionCache_x46_auxKeyOne_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Dt_x46_SessionCache_x46_auxKeyOne
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Util_x46_cachedNamesOne_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Util_x46_cachedNamesOne_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Dt_x46_Util_x46_cachedNamesOne
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Dt_x46_Util_x46_cachedNamesOne_lam3_1
vuna_static_vuna_Vunac_x46_Driver_x46_Dt_x46_Util_x46_cachedNamesOne_lam3_1:
  .quad vuna_Vunac_x46_Driver_x46_Dt_x46_Util_x46_cachedNamesOne_lam3
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Program_x46_lowerProgramCheckedOf_lam1459_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Program_x46_lowerProgramCheckedOf_lam1459_1:
  .quad vuna_Vunac_x46_Lowering_x46_Program_x46_lowerProgramCheckedOf_lam1459
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Lowering_x46_Program_x46_lowerModuleUnitOf_2
vuna_static_vuna_gv_Vunac_x46_Lowering_x46_Program_x46_lowerModuleUnitOf_2:
  .quad vuna_gv_Vunac_x46_Lowering_x46_Program_x46_lowerModuleUnitOf
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Lowering_x46_Program_x46_groupOfPair_1
vuna_static_vuna_gv_Vunac_x46_Lowering_x46_Program_x46_groupOfPair_1:
  .quad vuna_gv_Vunac_x46_Lowering_x46_Program_x46_groupOfPair
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Program_x46_checkProgramCodegenOf_lam1423_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Program_x46_checkProgramCodegenOf_lam1423_1:
  .quad vuna_Vunac_x46_Lowering_x46_Program_x46_checkProgramCodegenOf_lam1423
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Program_x46_checkRecursiveValueGuard_lam1420_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Program_x46_checkRecursiveValueGuard_lam1420_1:
  .quad vuna_Vunac_x46_Lowering_x46_Program_x46_checkRecursiveValueGuard_lam1420
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Lowering_x46_Program_x46_adjOfDef_2
vuna_static_vuna_gv_Vunac_x46_Lowering_x46_Program_x46_adjOfDef_2:
  .quad vuna_gv_Vunac_x46_Lowering_x46_Program_x46_adjOfDef
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Lowering_x46_Program_x46_recOkOfTbl_2
vuna_static_vuna_gv_Vunac_x46_Lowering_x46_Program_x46_recOkOfTbl_2:
  .quad vuna_gv_Vunac_x46_Lowering_x46_Program_x46_recOkOfTbl
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Lowering_x46_Program_x46_spanOfTbl_2
vuna_static_vuna_gv_Vunac_x46_Lowering_x46_Program_x46_spanOfTbl_2:
  .quad vuna_gv_Vunac_x46_Lowering_x46_Program_x46_spanOfTbl
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Program_x46_groupDefs_lam1412_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Program_x46_groupDefs_lam1412_1:
  .quad vuna_Vunac_x46_Lowering_x46_Program_x46_groupDefs_lam1412
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Program_x46_moduleBucketsOf_lam1397_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Program_x46_moduleBucketsOf_lam1397_1:
  .quad vuna_Vunac_x46_Lowering_x46_Program_x46_moduleBucketsOf_lam1397
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Program_x46_moduleBucketsOf_lam1398_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Program_x46_moduleBucketsOf_lam1398_1:
  .quad vuna_Vunac_x46_Lowering_x46_Program_x46_moduleBucketsOf_lam1398
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Lowering_x46_Program_x46_unitDefsOf_1
vuna_static_vuna_gv_Vunac_x46_Lowering_x46_Program_x46_unitDefsOf_1:
  .quad vuna_gv_Vunac_x46_Lowering_x46_Program_x46_unitDefsOf
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Lowering_x46_Program_x46_unitDeclsOf_1
vuna_static_vuna_gv_Vunac_x46_Lowering_x46_Program_x46_unitDeclsOf_1:
  .quad vuna_gv_Vunac_x46_Lowering_x46_Program_x46_unitDeclsOf
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Program_x46_assembleProgramOf_lam1372_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Program_x46_assembleProgramOf_lam1372_1:
  .quad vuna_Vunac_x46_Lowering_x46_Program_x46_assembleProgramOf_lam1372
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Program_x46_assembleProgramOf_lam1373_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Program_x46_assembleProgramOf_lam1373_1:
  .quad vuna_Vunac_x46_Lowering_x46_Program_x46_assembleProgramOf_lam1373
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Program_x46_assembleProgramOf_lam1376_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Program_x46_assembleProgramOf_lam1376_1:
  .quad vuna_Vunac_x46_Lowering_x46_Program_x46_assembleProgramOf_lam1376
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Program_x46_assembleProgramOf_lam1377_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Program_x46_assembleProgramOf_lam1377_1:
  .quad vuna_Vunac_x46_Lowering_x46_Program_x46_assembleProgramOf_lam1377
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Lowering_x46_Program_x46_recOkOfIrTbl_2
vuna_static_vuna_gv_Vunac_x46_Lowering_x46_Program_x46_recOkOfIrTbl_2:
  .quad vuna_gv_Vunac_x46_Lowering_x46_Program_x46_recOkOfIrTbl
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Lowering_x46_Program_x46_spanOfIrTbl_2
vuna_static_vuna_gv_Vunac_x46_Lowering_x46_Program_x46_spanOfIrTbl_2:
  .quad vuna_gv_Vunac_x46_Lowering_x46_Program_x46_spanOfIrTbl
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Program_x46_checkProgramOf_lam1307_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Program_x46_checkProgramOf_lam1307_1:
  .quad vuna_Vunac_x46_Lowering_x46_Program_x46_checkProgramOf_lam1307
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Program_x46_intrinsicWithUnboundIvar_lam1293_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Program_x46_intrinsicWithUnboundIvar_lam1293_1:
  .quad vuna_Vunac_x46_Lowering_x46_Program_x46_intrinsicWithUnboundIvar_lam1293
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Program_x46_bridgingIntrinsicNames_lam1214_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Program_x46_bridgingIntrinsicNames_lam1214_1:
  .quad vuna_Vunac_x46_Lowering_x46_Program_x46_bridgingIntrinsicNames_lam1214
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Program_x46_lowerConAppNonChainFuel_lam921_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Program_x46_lowerConAppNonChainFuel_lam921_1:
  .quad vuna_Vunac_x46_Lowering_x46_Program_x46_lowerConAppNonChainFuel_lam921
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Program_x46_lowerConAppNonChainFuel_lam942_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Program_x46_lowerConAppNonChainFuel_lam942_1:
  .quad vuna_Vunac_x46_Lowering_x46_Program_x46_lowerConAppNonChainFuel_lam942
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Program_x46_lowerAppFuel_lam816_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Program_x46_lowerAppFuel_lam816_1:
  .quad vuna_Vunac_x46_Lowering_x46_Program_x46_lowerAppFuel_lam816
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Program_x46_lowerLamChainFuel_lam800_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Program_x46_lowerLamChainFuel_lam800_1:
  .quad vuna_Vunac_x46_Lowering_x46_Program_x46_lowerLamChainFuel_lam800
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Model_x46_irTySubstVars_2
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Model_x46_irTySubstVars_2:
  .quad vuna_gv_Vuna_x46_Ir_x46_Model_x46_irTySubstVars
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Lowering_x46_Program_x46_eraseTele_1
vuna_static_vuna_gv_Vunac_x46_Lowering_x46_Program_x46_eraseTele_1:
  .quad vuna_gv_Vunac_x46_Lowering_x46_Program_x46_eraseTele
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Lowering_x46_Program_x46_runtimeArg_1
vuna_static_vuna_gv_Vunac_x46_Lowering_x46_Program_x46_runtimeArg_1:
  .quad vuna_gv_Vunac_x46_Lowering_x46_Program_x46_runtimeArg
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Lowering_x46_TypeRender_x46_tyDeclTys_1
vuna_static_vuna_gv_Vunac_x46_Lowering_x46_TypeRender_x46_tyDeclTys_1:
  .quad vuna_gv_Vunac_x46_Lowering_x46_TypeRender_x46_tyDeclTys
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_TypeRender_x46_ctorKeptFieldTys_lam527_1
vuna_static_vuna_Vunac_x46_Lowering_x46_TypeRender_x46_ctorKeptFieldTys_lam527_1:
  .quad vuna_Vunac_x46_Lowering_x46_TypeRender_x46_ctorKeptFieldTys_lam527
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Lowering_x46_TypeRender_x46_ctorArityNeed_5
vuna_static_vuna_gv_Vunac_x46_Lowering_x46_TypeRender_x46_ctorArityNeed_5:
  .quad vuna_gv_Vunac_x46_Lowering_x46_TypeRender_x46_ctorArityNeed
  .quad 5
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_TypeRender_x46_ctorFieldTys_lam178_1
vuna_static_vuna_Vunac_x46_Lowering_x46_TypeRender_x46_ctorFieldTys_lam178_1:
  .quad vuna_Vunac_x46_Lowering_x46_TypeRender_x46_ctorFieldTys_lam178
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_tyParamsOf_lam369_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_tyParamsOf_lam369_1:
  .quad vuna_Vunac_x46_Lowering_x46_Context_x46_tyParamsOf_lam369
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_ctorUsedLevels_lam346_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_ctorUsedLevels_lam346_1:
  .quad vuna_Vunac_x46_Lowering_x46_Context_x46_ctorUsedLevels_lam346
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_ctorOpaqueGo_lam332_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_ctorOpaqueGo_lam332_1:
  .quad vuna_Vunac_x46_Lowering_x46_Context_x46_ctorOpaqueGo_lam332
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Lowering_x46_Context_x46_isTypeHeadOpaqueDatas_2
vuna_static_vuna_gv_Vunac_x46_Lowering_x46_Context_x46_isTypeHeadOpaqueDatas_2:
  .quad vuna_gv_Vunac_x46_Lowering_x46_Context_x46_isTypeHeadOpaqueDatas
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_dataTblOf_lam316_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_dataTblOf_lam316_1:
  .quad vuna_Vunac_x46_Lowering_x46_Context_x46_dataTblOf_lam316
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Lowering_x46_Context_x46_useFlagsOfName_1
vuna_static_vuna_gv_Vunac_x46_Lowering_x46_Context_x46_useFlagsOfName_1:
  .quad vuna_gv_Vunac_x46_Lowering_x46_Context_x46_useFlagsOfName
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_intrinsicUseFlagsTbl_lam294_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_intrinsicUseFlagsTbl_lam294_1:
  .quad vuna_Vunac_x46_Lowering_x46_Context_x46_intrinsicUseFlagsTbl_lam294
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_intrinsicUseFlagsTbl_lam295_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_intrinsicUseFlagsTbl_lam295_1:
  .quad vuna_Vunac_x46_Lowering_x46_Context_x46_intrinsicUseFlagsTbl_lam295
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_intrinsicUseFlagsTbl_lam296_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_intrinsicUseFlagsTbl_lam296_1:
  .quad vuna_Vunac_x46_Lowering_x46_Context_x46_intrinsicUseFlagsTbl_lam296
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_intrinsicUseFlagsTbl_lam297_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_intrinsicUseFlagsTbl_lam297_1:
  .quad vuna_Vunac_x46_Lowering_x46_Context_x46_intrinsicUseFlagsTbl_lam297
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_intrinsicUseFlagsTbl_lam298_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_intrinsicUseFlagsTbl_lam298_1:
  .quad vuna_Vunac_x46_Lowering_x46_Context_x46_intrinsicUseFlagsTbl_lam298
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_eraseDefs_lam288_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_eraseDefs_lam288_1:
  .quad vuna_Vunac_x46_Lowering_x46_Context_x46_eraseDefs_lam288
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Lowering_x46_Context_x46_ctorStrEntry_1
vuna_static_vuna_gv_Vunac_x46_Lowering_x46_Context_x46_ctorStrEntry_1:
  .quad vuna_gv_Vunac_x46_Lowering_x46_Context_x46_ctorStrEntry
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Lowering_x46_Context_x46_locRowPair_1
vuna_static_vuna_gv_Vunac_x46_Lowering_x46_Context_x46_locRowPair_1:
  .quad vuna_gv_Vunac_x46_Lowering_x46_Context_x46_locRowPair
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_lowerSharedOf_lam264_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_lowerSharedOf_lam264_1:
  .quad vuna_Vunac_x46_Lowering_x46_Context_x46_lowerSharedOf_lam264
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_lowerSharedOf_lam265_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_lowerSharedOf_lam265_1:
  .quad vuna_Vunac_x46_Lowering_x46_Context_x46_lowerSharedOf_lam265
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_lowerSharedOf_lam266_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_lowerSharedOf_lam266_1:
  .quad vuna_Vunac_x46_Lowering_x46_Context_x46_lowerSharedOf_lam266
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_lowerSharedOf_lam271_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_lowerSharedOf_lam271_1:
  .quad vuna_Vunac_x46_Lowering_x46_Context_x46_lowerSharedOf_lam271
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_lowerSharedOf_lam272_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_lowerSharedOf_lam272_1:
  .quad vuna_Vunac_x46_Lowering_x46_Context_x46_lowerSharedOf_lam272
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_lowerSharedOf_lam275_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_lowerSharedOf_lam275_1:
  .quad vuna_Vunac_x46_Lowering_x46_Context_x46_lowerSharedOf_lam275
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_ctorTableOf_lam262_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_ctorTableOf_lam262_1:
  .quad vuna_Vunac_x46_Lowering_x46_Context_x46_ctorTableOf_lam262
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_ctorTableOf_lam261_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_ctorTableOf_lam261_1:
  .quad vuna_Vunac_x46_Lowering_x46_Context_x46_ctorTableOf_lam261
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_factsDepsOf_lam220_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_factsDepsOf_lam220_1:
  .quad vuna_Vunac_x46_Lowering_x46_Context_x46_factsDepsOf_lam220
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_recordFieldsOf_lam202_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_recordFieldsOf_lam202_1:
  .quad vuna_Vunac_x46_Lowering_x46_Context_x46_recordFieldsOf_lam202
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Lowering_x46_Context_x46_hasRecordRepr_1
vuna_static_vuna_gv_Vunac_x46_Lowering_x46_Context_x46_hasRecordRepr_1:
  .quad vuna_gv_Vunac_x46_Lowering_x46_Context_x46_hasRecordRepr
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_rtDatasOf_lam57_1
vuna_static_vuna_Vunac_x46_Lowering_x46_Context_x46_rtDatasOf_lam57_1:
  .quad vuna_Vunac_x46_Lowering_x46_Context_x46_rtDatasOf_lam57
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_ErasedView_x46_eraseTerm_lam165_1
vuna_static_vuna_Vunac_x46_Lowering_x46_ErasedView_x46_eraseTerm_lam165_1:
  .quad vuna_Vunac_x46_Lowering_x46_ErasedView_x46_eraseTerm_lam165
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Lowering_x46_ErasedView_x46_binderKept_1
vuna_static_vuna_gv_Vunac_x46_Lowering_x46_ErasedView_x46_binderKept_1:
  .quad vuna_gv_Vunac_x46_Lowering_x46_ErasedView_x46_binderKept
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Lowering_x46_ErasedView_x46_eraseTermIn_lam67_1
vuna_static_vuna_Vunac_x46_Lowering_x46_ErasedView_x46_eraseTermIn_lam67_1:
  .quad vuna_Vunac_x46_Lowering_x46_ErasedView_x46_eraseTermIn_lam67
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Model_x46_sameBinderId_2
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Model_x46_sameBinderId_2:
  .quad vuna_gv_Vuna_x46_Ir_x46_Model_x46_sameBinderId
  .quad 2
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Validate_x46_checkGroupOrderGo_lam22_2
vuna_static_vuna_Vuna_x46_Ir_x46_Validate_x46_checkGroupOrderGo_lam22_2:
  .quad vuna_Vuna_x46_Ir_x46_Validate_x46_checkGroupOrderGo_lam22
  .quad 2
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_RuntimeContract_x46_irSymbolsOfDef_1
vuna_static_vuna_gv_Vuna_x46_Ir_x46_RuntimeContract_x46_irSymbolsOfDef_1:
  .quad vuna_gv_Vuna_x46_Ir_x46_RuntimeContract_x46_irSymbolsOfDef
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Model_x46_irGroupDefs_1
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Model_x46_irGroupDefs_1:
  .quad vuna_gv_Vuna_x46_Ir_x46_Model_x46_irGroupDefs
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_RuntimeContract_x46_irSymbolsOf_1
vuna_static_vuna_gv_Vuna_x46_Ir_x46_RuntimeContract_x46_irSymbolsOf_1:
  .quad vuna_gv_Vuna_x46_Ir_x46_RuntimeContract_x46_irSymbolsOf
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_RuntimeContract_x46_irSymbolsOfAlt_1
vuna_static_vuna_gv_Vuna_x46_Ir_x46_RuntimeContract_x46_irSymbolsOfAlt_1:
  .quad vuna_gv_Vuna_x46_Ir_x46_RuntimeContract_x46_irSymbolsOfAlt
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_RuntimeContract_x46_irSymbolsOfField_1
vuna_static_vuna_gv_Vuna_x46_Ir_x46_RuntimeContract_x46_irSymbolsOfField_1:
  .quad vuna_gv_Vuna_x46_Ir_x46_RuntimeContract_x46_irSymbolsOfField
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Ir_x46_RuntimeContract_x46_irRtThreadSyms_lam0_1
vuna_static_vuna_Vuna_x46_Ir_x46_RuntimeContract_x46_irRtThreadSyms_lam0_1:
  .quad vuna_Vuna_x46_Ir_x46_RuntimeContract_x46_irRtThreadSyms_lam0
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Sym_x46_irRtSymText_1
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Sym_x46_irRtSymText_1:
  .quad vuna_gv_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_EffectDispatch_x46_dispatchGroup_1
vuna_static_vuna_gv_Vuna_x46_Ir_x46_EffectDispatch_x46_dispatchGroup_1:
  .quad vuna_gv_Vuna_x46_Ir_x46_EffectDispatch_x46_dispatchGroup
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_EffectDispatch_x46_dispatchDef_1
vuna_static_vuna_gv_Vuna_x46_Ir_x46_EffectDispatch_x46_dispatchDef_1:
  .quad vuna_gv_Vuna_x46_Ir_x46_EffectDispatch_x46_dispatchDef
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Canonical_x46_canonGroup_1
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Canonical_x46_canonGroup_1:
  .quad vuna_gv_Vuna_x46_Ir_x46_Canonical_x46_canonGroup
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Canonical_x46_canonicalizeDef_1
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Canonical_x46_canonicalizeDef_1:
  .quad vuna_gv_Vuna_x46_Ir_x46_Canonical_x46_canonicalizeDef
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_decExportEntry_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_decExportEntry_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_decExportEntry
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decMacroDecl_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decMacroDecl_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decMacroDecl
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_decRecordMeta_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_decRecordMeta_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_decRecordMeta
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_decDefLoc_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_decDefLoc_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Cache_x46_decDefLoc
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_decDepPair_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_decDepPair_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Iface_x46_decDepPair
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_encElabUnitPayload_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_encElabUnitPayload_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Iface_x46_encElabUnitPayload
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_encDepPair_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_encDepPair_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Iface_x46_encDepPair
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encDecl_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encDecl_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encDecl
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_encDefLoc_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_encDefLoc_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Cache_x46_encDefLoc
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Iface_x46_elabUnitOfModule_lam346_1
vuna_static_vuna_Vunac_x46_Driver_x46_Iface_x46_elabUnitOfModule_lam346_1:
  .quad vuna_Vunac_x46_Driver_x46_Iface_x46_elabUnitOfModule_lam346
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_elabUnitNamesOf_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_elabUnitNamesOf_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Iface_x46_elabUnitNamesOf
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Iface_x46_ctorNamesOf_lam297_1
vuna_static_vuna_Vunac_x46_Driver_x46_Iface_x46_ctorNamesOf_lam297_1:
  .quad vuna_Vunac_x46_Driver_x46_Iface_x46_ctorNamesOf_lam297
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Iface_x46_artifactNamesOf_lam294_1
vuna_static_vuna_Vunac_x46_Driver_x46_Iface_x46_artifactNamesOf_lam294_1:
  .quad vuna_Vunac_x46_Driver_x46_Iface_x46_artifactNamesOf_lam294
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Iface_x46_elabUnitsGo_lam257_1
vuna_static_vuna_Vunac_x46_Driver_x46_Iface_x46_elabUnitsGo_lam257_1:
  .quad vuna_Vunac_x46_Driver_x46_Iface_x46_elabUnitsGo_lam257
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_partOfDef_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_partOfDef_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Iface_x46_partOfDef
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_unitOwnersOfModuleWith_3
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_unitOwnersOfModuleWith_3:
  .quad vuna_gv_Vunac_x46_Driver_x46_Iface_x46_unitOwnersOfModuleWith
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_importNameOf_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_importNameOf_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Iface_x46_importNameOf
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_reverseBucket_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_reverseBucket_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Iface_x46_reverseBucket
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_opaqueBaseName_1
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_opaqueBaseName_1:
  .quad vuna_gv_Vunac_x46_Loader_x46_Load_x46_opaqueBaseName
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encImport_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encImport_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encImport
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encRecordMeta_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encRecordMeta_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encRecordMeta
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encMacroDecl_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encMacroDecl_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encMacroDecl
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encFixity_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encFixity_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encFixity
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encExportEntry_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encExportEntry_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encExportEntry
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_exportKeyOf_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_exportKeyOf_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Iface_x46_exportKeyOf
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_encGlobal_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_encGlobal_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Iface_x46_encGlobal
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Iface_x46_hashGlobals_lam109_1
vuna_static_vuna_Vunac_x46_Driver_x46_Iface_x46_hashGlobals_lam109_1:
  .quad vuna_Vunac_x46_Driver_x46_Iface_x46_hashGlobals_lam109
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encDtClassSem_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encDtClassSem_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encDtClassSem
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Iface_x46_hashClasses_lam104_1
vuna_static_vuna_Vunac_x46_Driver_x46_Iface_x46_hashClasses_lam104_1:
  .quad vuna_Vunac_x46_Driver_x46_Iface_x46_hashClasses_lam104
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encDtInstSem_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encDtInstSem_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encDtInstSem
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtInstKey_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtInstKey_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtInstKey
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Iface_x46_hashDatas_lam97_1
vuna_static_vuna_Vunac_x46_Driver_x46_Iface_x46_hashDatas_lam97_1:
  .quad vuna_Vunac_x46_Driver_x46_Iface_x46_hashDatas_lam97
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Iface_x46_hashOpaque_lam93_1
vuna_static_vuna_Vunac_x46_Driver_x46_Iface_x46_hashOpaque_lam93_1:
  .quad vuna_Vunac_x46_Driver_x46_Iface_x46_hashOpaque_lam93
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encList_3
vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encList_3:
  .quad vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encList
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_encDefView_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_encDefView_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Iface_x46_encDefView
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_defViewName_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_defViewName_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Iface_x46_defViewName
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_hashDefView_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_hashDefView_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Iface_x46_hashDefView
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Iface_x46_sortTextPairs_lam76_2
vuna_static_vuna_Vunac_x46_Driver_x46_Iface_x46_sortTextPairs_lam76_2:
  .quad vuna_Vunac_x46_Driver_x46_Iface_x46_sortTextPairs_lam76
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_hasLocName_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_hasLocName_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Iface_x46_hasLocName
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_defLocLE_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_defLocLE_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Iface_x46_defLocLE
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_defLocOf_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_defLocOf_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Iface_x46_defLocOf
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_restoreDefLocsSpansUnit_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_restoreDefLocsSpansUnit_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Iface_x46_restoreDefLocsSpansUnit
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_restoreDefLocsSpansDef_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Iface_x46_restoreDefLocsSpansDef_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Iface_x46_restoreDefLocsSpansDef
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Owner_x46_splitMetaOf_lam118_1
vuna_static_vuna_Vunac_x46_Driver_x46_Owner_x46_splitMetaOf_lam118_1:
  .quad vuna_Vunac_x46_Driver_x46_Owner_x46_splitMetaOf_lam118
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Owner_x46_splitMetaOf_lam119_1
vuna_static_vuna_Vunac_x46_Driver_x46_Owner_x46_splitMetaOf_lam119_1:
  .quad vuna_Vunac_x46_Driver_x46_Owner_x46_splitMetaOf_lam119
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Owner_x46_splitMetaOf_lam120_1
vuna_static_vuna_Vunac_x46_Driver_x46_Owner_x46_splitMetaOf_lam120_1:
  .quad vuna_Vunac_x46_Driver_x46_Owner_x46_splitMetaOf_lam120
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Owner_x46_moduleTerminationContext_lam113_1
vuna_static_vuna_Vunac_x46_Driver_x46_Owner_x46_moduleTerminationContext_lam113_1:
  .quad vuna_Vunac_x46_Driver_x46_Owner_x46_moduleTerminationContext_lam113
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Owner_x46_terminationContext_lam105_1
vuna_static_vuna_Vunac_x46_Driver_x46_Owner_x46_terminationContext_lam105_1:
  .quad vuna_Vunac_x46_Driver_x46_Owner_x46_terminationContext_lam105
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtClassName_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtClassName_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtClassName
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtDataName_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtDataName_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtDataName
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Owner_x46_splitClassDataOwnerOf_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Owner_x46_splitClassDataOwnerOf_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Owner_x46_splitClassDataOwnerOf
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Owner_x46_splitClassDefOwnerOf_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Owner_x46_splitClassDefOwnerOf_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Owner_x46_splitClassDefOwnerOf
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Driver_x46_Owner_x46_hasFieldRecordTypeExpr_lam53_1
vuna_static_vuna_Vunac_x46_Driver_x46_Owner_x46_hasFieldRecordTypeExpr_lam53_1:
  .quad vuna_Vunac_x46_Driver_x46_Owner_x46_hasFieldRecordTypeExpr_lam53
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_decDtData_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_decDtData_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_decDtData
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_decDtDef_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_decDtDef_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_decDtDef
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_decGlobalPair_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_decGlobalPair_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Cache_x46_decGlobalPair
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_decDtInst_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_decDtInst_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_decDtInst
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_decDtClass_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_decDtClass_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_decDtClass
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encDtData_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encDtData_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encDtData
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encDtDef_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encDtDef_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encDtDef
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_encGlobalPair_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_encGlobalPair_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Cache_x46_encGlobalPair
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encDtInst_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encDtInst_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encDtInst
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encDtClass_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encDtClass_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encDtClass
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_defTermMetas_1
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_defTermMetas_1:
  .quad vuna_gv_Vunac_x46_Driver_x46_Cache_x46_defTermMetas
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_freezeDef_2
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_freezeDef_2:
  .quad vuna_gv_Vunac_x46_Driver_x46_Cache_x46_freezeDef
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_fixData_3
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_fixData_3:
  .quad vuna_gv_Vunac_x46_Driver_x46_Cache_x46_fixData
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_fixDef_3
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_fixDef_3:
  .quad vuna_gv_Vunac_x46_Driver_x46_Cache_x46_fixDef
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_fixInst_3
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_fixInst_3:
  .quad vuna_gv_Vunac_x46_Driver_x46_Cache_x46_fixInst
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_fixClass_3
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_fixClass_3:
  .quad vuna_gv_Vunac_x46_Driver_x46_Cache_x46_fixClass
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_fixTerm_4
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_fixTerm_4:
  .quad vuna_gv_Vunac_x46_Driver_x46_Cache_x46_fixTerm
  .quad 4
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_fixCtor_3
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_fixCtor_3:
  .quad vuna_gv_Vunac_x46_Driver_x46_Cache_x46_fixCtor
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_fixFieldMeta_3
vuna_static_vuna_gv_Vunac_x46_Driver_x46_Cache_x46_fixFieldMeta_3:
  .quad vuna_gv_Vunac_x46_Driver_x46_Cache_x46_fixFieldMeta
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_decRecordFieldMeta_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_decRecordFieldMeta_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_decRecordFieldMeta
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_decPair_4
vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_decPair_4:
  .quad vuna_gv_Vunac_x46_Base_x46_Encoding_x46_decPair
  .quad 4
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_decTelePair_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_decTelePair_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_decTelePair
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decTerm_2
vuna_static_vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decTerm_2:
  .quad vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decTerm
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_decSpan_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_decSpan_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_decSpan
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_decDtCtor_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_decDtCtor_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_decDtCtor
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_decDtFieldMeta_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_decDtFieldMeta_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_decDtFieldMeta
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_decBinder_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_decBinder_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_decBinder
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encRecordFieldMeta_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encRecordFieldMeta_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encRecordFieldMeta
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encDtCtor_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encDtCtor_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encDtCtor
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encDtFieldMeta_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encDtFieldMeta_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encDtFieldMeta
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encBinder_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encBinder_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encBinder
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encPair_4
vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encPair_4:
  .quad vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encPair
  .quad 4
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encTelePair_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encTelePair_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encTelePair
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encMaybe_3
vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encMaybe_3:
  .quad vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encMaybe
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encSpan_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encSpan_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Canonical_x46_encSpan
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Driver_x46_elabProgramErrors_lam785_1
vuna_static_vuna_Vunac_x46_Elab_x46_Driver_x46_elabProgramErrors_lam785_1:
  .quad vuna_Vunac_x46_Elab_x46_Driver_x46_elabProgramErrors_lam785
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Driver_x46_withMetaCreated_3
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Driver_x46_withMetaCreated_3:
  .quad vuna_gv_Vunac_x46_Elab_x46_Driver_x46_withMetaCreated
  .quad 3
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Driver_x46_finishCore_lam770_1
vuna_static_vuna_Vunac_x46_Elab_x46_Driver_x46_finishCore_lam770_1:
  .quad vuna_Vunac_x46_Elab_x46_Driver_x46_finishCore_lam770
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Driver_x46_instCandidate_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Driver_x46_instCandidate_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Driver_x46_instCandidate
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Driver_x46_candidateLe_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Driver_x46_candidateLe_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Driver_x46_candidateLe
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam596_1
vuna_static_vuna_Vunac_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam596_1:
  .quad vuna_Vunac_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam596
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Driver_x46_matchedBodies_lam332_1
vuna_static_vuna_Vunac_x46_Elab_x46_Driver_x46_matchedBodies_lam332_1:
  .quad vuna_Vunac_x46_Elab_x46_Driver_x46_matchedBodies_lam332
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Driver_x46_showCounters_lam10_1
vuna_static_vuna_Vunac_x46_Elab_x46_Driver_x46_showCounters_lam10_1:
  .quad vuna_Vunac_x46_Elab_x46_Driver_x46_showCounters_lam10
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Driver_x46_showCounters_lam11_2
vuna_static_vuna_Vunac_x46_Elab_x46_Driver_x46_showCounters_lam11_2:
  .quad vuna_Vunac_x46_Elab_x46_Driver_x46_showCounters_lam11
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Class_x46_elabInstanceBodies_lam1080_1
vuna_static_vuna_Vunac_x46_Elab_x46_Class_x46_elabInstanceBodies_lam1080_1:
  .quad vuna_Vunac_x46_Elab_x46_Class_x46_elabInstanceBodies_lam1080
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Class_x46_applyCtxSubstsTo_3
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Class_x46_applyCtxSubstsTo_3:
  .quad vuna_gv_Vunac_x46_Elab_x46_Class_x46_applyCtxSubstsTo
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Class_x46_applyTermSubstsTo_3
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Class_x46_applyTermSubstsTo_3:
  .quad vuna_gv_Vunac_x46_Elab_x46_Class_x46_applyTermSubstsTo
  .quad 3
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Class_x46_instValueOf_lam1008_1
vuna_static_vuna_Vunac_x46_Elab_x46_Class_x46_instValueOf_lam1008_1:
  .quad vuna_Vunac_x46_Elab_x46_Class_x46_instValueOf_lam1008
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtDefName_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtDefName_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtDefName
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Class_x46_dictPlanName_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Class_x46_dictPlanName_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Class_x46_dictPlanName
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Class_x46_dictPlanPi_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Class_x46_dictPlanPi_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Class_x46_dictPlanPi
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Class_x46_literalClassArg_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Class_x46_literalClassArg_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Class_x46_literalClassArg
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Class_x46_substInstParamsMaybe_lam521_1
vuna_static_vuna_Vunac_x46_Elab_x46_Class_x46_substInstParamsMaybe_lam521_1:
  .quad vuna_Vunac_x46_Elab_x46_Class_x46_substInstParamsMaybe_lam521
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Class_x46_substInstParamsAlt_4
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Class_x46_substInstParamsAlt_4:
  .quad vuna_gv_Vunac_x46_Elab_x46_Class_x46_substInstParamsAlt
  .quad 4
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Class_x46_substInstParamsPair_4
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Class_x46_substInstParamsPair_4:
  .quad vuna_gv_Vunac_x46_Elab_x46_Class_x46_substInstParamsPair
  .quad 4
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Class_x46_elabInstanceConstrained_lam428_1
vuna_static_vuna_Vunac_x46_Elab_x46_Class_x46_elabInstanceConstrained_lam428_1:
  .quad vuna_Vunac_x46_Elab_x46_Class_x46_elabInstanceConstrained_lam428
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Class_x46_elabClassFinal_lam414_1
vuna_static_vuna_Vunac_x46_Elab_x46_Class_x46_elabClassFinal_lam414_1:
  .quad vuna_Vunac_x46_Elab_x46_Class_x46_elabClassFinal_lam414
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Meta_x46_isOpaqueRuntimeTyDecl_3
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Meta_x46_isOpaqueRuntimeTyDecl_3:
  .quad vuna_gv_Vunac_x46_Elab_x46_Meta_x46_isOpaqueRuntimeTyDecl
  .quad 3
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Class_x46_ctorResultType_lam392_1
vuna_static_vuna_Vunac_x46_Elab_x46_Class_x46_ctorResultType_lam392_1:
  .quad vuna_Vunac_x46_Elab_x46_Class_x46_ctorResultType_lam392
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Class_x46_firstDuplicateInstanceMethod_lam352_1
vuna_static_vuna_Vunac_x46_Elab_x46_Class_x46_firstDuplicateInstanceMethod_lam352_1:
  .quad vuna_Vunac_x46_Elab_x46_Class_x46_firstDuplicateInstanceMethod_lam352
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Class_x46_firstUnknownInstanceMethod_lam335_1
vuna_static_vuna_Vunac_x46_Elab_x46_Class_x46_firstUnknownInstanceMethod_lam335_1:
  .quad vuna_Vunac_x46_Elab_x46_Class_x46_firstUnknownInstanceMethod_lam335
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Class_x46_exprFreeLower_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Class_x46_exprFreeLower_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Class_x46_exprFreeLower
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Class_x46_addFreeLower_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Class_x46_addFreeLower_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Class_x46_addFreeLower
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Intrinsics_x46_isBuiltinTypeHead_1
vuna_static_vuna_gv_Vunac_x46_Base_x46_Intrinsics_x46_isBuiltinTypeHead_1:
  .quad vuna_gv_Vunac_x46_Base_x46_Intrinsics_x46_isBuiltinTypeHead
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Class_x46_projectionParamNames_lam77_1
vuna_static_vuna_Vunac_x46_Elab_x46_Class_x46_projectionParamNames_lam77_1:
  .quad vuna_Vunac_x46_Elab_x46_Class_x46_projectionParamNames_lam77
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_encExpr
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_InstName_x46_instNameChar_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_InstName_x46_instNameChar_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_InstName_x46_instNameChar
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decClassParam_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decClassParam_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decClassParam
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decClassMethod_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decClassMethod_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decClassMethod
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decField_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decField_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decField
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decCtor_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decCtor_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decCtor
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decClause_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decClause_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decClause
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBindingValue_lam502_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBindingValue_lam502_2:
  .quad vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBindingValue_lam502
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBindingValue_lam505_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBindingValue_lam505_2:
  .quad vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBindingValue_lam505
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam414_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam414_2:
  .quad vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam414
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decInterpPart_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decInterpPart_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decInterpPart
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam417_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam417_2:
  .quad vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam417
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam420_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam420_2:
  .quad vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam420
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrExpr_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrExpr_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrExpr
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decAlt_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decAlt_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decAlt
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decQty_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decQty_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decQty
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam462_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam462_1:
  .quad vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam462
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam465_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam465_2:
  .quad vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam465
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam468_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam468_2:
  .quad vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam468
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam471_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam471_2:
  .quad vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decExpr_lam471
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBinding_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBinding_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decBinding
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt_lam396_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt_lam396_2:
  .quad vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt_lam396
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt_lam399_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt_lam399_2:
  .quad vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDoStmt_lam399
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decInterpPart_lam382_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decInterpPart_lam382_2:
  .quad vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decInterpPart_lam382
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decInterpPart_lam385_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decInterpPart_lam385_2:
  .quad vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decInterpPart_lam385
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrPat_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrPat_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decStrPat
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam328_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam328_2:
  .quad vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam328
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam331_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam331_2:
  .quad vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam331
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam344_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam344_2:
  .quad vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decPat_lam344
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_decStr_2
vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_decStr_2:
  .quad vuna_gv_Vunac_x46_Base_x46_Encoding_x46_decStr
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decMetricKind_lam287_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decMetricKind_lam287_2:
  .quad vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decMetricKind_lam287
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decMetricKind_lam290_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decMetricKind_lam290_2:
  .quad vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decMetricKind_lam290
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDataStyle_lam264_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDataStyle_lam264_2:
  .quad vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDataStyle_lam264
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDataKind_lam252_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDataKind_lam252_2:
  .quad vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decDataKind_lam252
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decQty_lam238_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decQty_lam238_2:
  .quad vuna_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_decQty_lam238
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_InstCoherence_x46_instKeyHasClass_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_InstCoherence_x46_instKeyHasClass_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_InstCoherence_x46_instKeyHasClass
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Elab_x46_InstCoherence_x46_headsOverlapOne_lam36_1
vuna_static_vuna_Vunac_x46_Elab_x46_InstCoherence_x46_headsOverlapOne_lam36_1:
  .quad vuna_Vunac_x46_Elab_x46_InstCoherence_x46_headsOverlapOne_lam36
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decArg_2
vuna_static_vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decArg_2:
  .quad vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decArg
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decAlt_2
vuna_static_vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decAlt_2:
  .quad vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decAlt
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_decInt_2
vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_decInt_2:
  .quad vuna_gv_Vunac_x46_Base_x46_Encoding_x46_decInt
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decBinder_2
vuna_static_vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decBinder_2:
  .quad vuna_gv_Vunac_x46_Core_x46_Canonical_x46_decBinder
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Core_x46_Canonical_x46_encTerm_2
vuna_static_vuna_gv_Vunac_x46_Core_x46_Canonical_x46_encTerm_2:
  .quad vuna_gv_Vunac_x46_Core_x46_Canonical_x46_encTerm
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encInt_2
vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encInt_2:
  .quad vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encInt
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Core_x46_Canonical_x46_encBinder_2
vuna_static_vuna_gv_Vunac_x46_Core_x46_Canonical_x46_encBinder_2:
  .quad vuna_gv_Vunac_x46_Core_x46_Canonical_x46_encBinder
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_defShape_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_defShape_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_defShape
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_projPair_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_projPair_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_projPair
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_peNameOf_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_peNameOf_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_peNameOf
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_shapePair_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_shapePair_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_shapePair
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_classPair_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_classPair_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_classPair
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_ctorPair_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_ctorPair_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_ctorPair
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_groupsOfDef_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_groupsOfDef_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_groupsOfDef
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_grNameOf_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_grNameOf_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_grNameOf
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_groupToDecl_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_groupToDecl_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_groupToDecl
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_dictSymbolOf_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_dictSymbolOf_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_dictSymbolOf
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_fieldMetaName_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_fieldMetaName_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Input_x46_fieldMetaName
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_groupToDecl_lam13_1
vuna_static_vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_groupToDecl_lam13_1:
  .quad vuna_Vunac_x46_Elab_x46_Termination_x46_Input_x46_groupToDecl_lam13
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_callMode_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_callMode_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Termination_x46_callMode
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Termination_x46_dfsPost_lam163_1
vuna_static_vuna_Vunac_x46_Elab_x46_Termination_x46_dfsPost_lam163_1:
  .quad vuna_Vunac_x46_Elab_x46_Termination_x46_dfsPost_lam163
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Termination_x46_refsOfDef_lam120_1
vuna_static_vuna_Vunac_x46_Elab_x46_Termination_x46_refsOfDef_lam120_1:
  .quad vuna_Vunac_x46_Elab_x46_Termination_x46_refsOfDef_lam120
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_bindingBinderNames_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_bindingBinderNames_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Termination_x46_bindingBinderNames
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_bindingPatNames_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_bindingPatNames_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Termination_x46_bindingPatNames
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Sct_x46_edgeModeOf_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Sct_x46_edgeModeOf_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Sct_x46_edgeModeOf
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Sct_x46_tableSize_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Sct_x46_tableSize_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Sct_x46_tableSize
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Sct_x46_blindPairText_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Sct_x46_blindPairText_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Sct_x46_blindPairText
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Sct_x46_isBlindSite_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Sct_x46_isBlindSite_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Sct_x46_isBlindSite
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Sct_x46_argBases_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Sct_x46_argBases_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Sct_x46_argBases
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Sct_x46_bindingPatBinders_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Sct_x46_bindingPatBinders_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Sct_x46_bindingPatBinders
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Termination_x46_Sct_x46_tableSize_lam142_2
vuna_static_vuna_Vunac_x46_Elab_x46_Termination_x46_Sct_x46_tableSize_lam142_2:
  .quad vuna_Vunac_x46_Elab_x46_Termination_x46_Sct_x46_tableSize_lam142
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_fwDecl_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_fwDecl_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_fwDecl
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_fwDeclF_3
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_fwDeclF_3:
  .quad vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_fwDeclF
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_substFwd_3
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_substFwd_3:
  .quad vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_substFwd
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_fieldEntryName_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_fieldEntryName_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_fieldEntryName
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_fieldEntryIndex_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_fieldEntryIndex_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_fieldEntryIndex
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_ctorNameOf_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_ctorNameOf_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_ctorNameOf
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_declFuel_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_declFuel_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_declFuel
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_templWeight_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_templWeight_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_templWeight
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_posEntryPairs_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_posEntryPairs_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_posEntryPairs
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Metric_x46_isDataDecl_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Metric_x46_isDataDecl_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Metric_x46_isDataDecl
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Records_x46_recordFieldName_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Records_x46_recordFieldName_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Records_x46_recordFieldName
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtCtorName_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtCtorName_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtCtorName
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_specializeInterpPrimApp_lam3679_1
vuna_static_vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_specializeInterpPrimApp_lam3679_1:
  .quad vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_specializeInterpPrimApp_lam3679
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_checkTypeAtKindFuel_lam3506_1
vuna_static_vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_checkTypeAtKindFuel_lam3506_1:
  .quad vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_checkTypeAtKindFuel_lam3506
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_checkEFuelNoRowPlainGo_lam2833_1
vuna_static_vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_checkEFuelNoRowPlainGo_lam2833_1:
  .quad vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_checkEFuelNoRowPlainGo_lam2833
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_checkEFuelNoRowPlainGo_lam2843_1
vuna_static_vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_checkEFuelNoRowPlainGo_lam2843_1:
  .quad vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_checkEFuelNoRowPlainGo_lam2843
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_checkEFuelNoRowPlainGo_lam2850_1
vuna_static_vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_checkEFuelNoRowPlainGo_lam2850_1:
  .quad vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_checkEFuelNoRowPlainGo_lam2850
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_checkEFuelNoRowPlainGo_lam2857_1
vuna_static_vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_checkEFuelNoRowPlainGo_lam2857_1:
  .quad vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_checkEFuelNoRowPlainGo_lam2857
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Term_x46_Impl_x46_overValueAppCandidateMatches_5
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Term_x46_Impl_x46_overValueAppCandidateMatches_5:
  .quad vuna_gv_Vunac_x46_Elab_x46_Term_x46_Impl_x46_overValueAppCandidateMatches
  .quad 5
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Term_x46_Impl_x46_overValueAppArgMatches_6
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Term_x46_Impl_x46_overValueAppArgMatches_6:
  .quad vuna_gv_Vunac_x46_Elab_x46_Term_x46_Impl_x46_overValueAppArgMatches
  .quad 6
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Term_x46_Impl_x46_handleCheckCandidate_7
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Term_x46_Impl_x46_handleCheckCandidate_7:
  .quad vuna_gv_Vunac_x46_Elab_x46_Term_x46_Impl_x46_handleCheckCandidate
  .quad 7
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_elabSigDictDomains_lam2335_1
vuna_static_vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_elabSigDictDomains_lam2335_1:
  .quad vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_elabSigDictDomains_lam2335
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Meta_x46_localSigDictName_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Meta_x46_localSigDictName_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Meta_x46_localSigDictName
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Term_x46_Impl_x46_handleInferCandidate_6
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Term_x46_Impl_x46_handleInferCandidate_6:
  .quad vuna_gv_Vunac_x46_Elab_x46_Term_x46_Impl_x46_handleInferCandidate
  .quad 6
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_checkNatLitAltsFuel_lam2075_1
vuna_static_vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_checkNatLitAltsFuel_lam2075_1:
  .quad vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_checkNatLitAltsFuel_lam2075
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_checkNatLitAltsFuel_lam2078_1
vuna_static_vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_checkNatLitAltsFuel_lam2078_1:
  .quad vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_checkNatLitAltsFuel_lam2078
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_checkLitAltsFuel_lam2037_1
vuna_static_vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_checkLitAltsFuel_lam2037_1:
  .quad vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_checkLitAltsFuel_lam2037
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_checkLitAltsFuel_lam2040_1
vuna_static_vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_checkLitAltsFuel_lam2040_1:
  .quad vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_checkLitAltsFuel_lam2040
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_checkCaseMatrixFuel_lam1958_1
vuna_static_vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_checkCaseMatrixFuel_lam1958_1:
  .quad vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_checkCaseMatrixFuel_lam1958
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_checkCaseFuel_lam1940_1
vuna_static_vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_checkCaseFuel_lam1940_1:
  .quad vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_checkCaseFuel_lam1940
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_elabConAltFuel_lam1880_1
vuna_static_vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_elabConAltFuel_lam1880_1:
  .quad vuna_Vunac_x46_Elab_x46_Term_x46_Impl_x46_elabConAltFuel_lam1880
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Term_x46_Impl_x46_expandLocalFunsF_3
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Term_x46_Impl_x46_expandLocalFunsF_3:
  .quad vuna_gv_Vunac_x46_Elab_x46_Term_x46_Impl_x46_expandLocalFunsF
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Term_x46_Impl_x46_expandBindingF_3
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Term_x46_Impl_x46_expandBindingF_3:
  .quad vuna_gv_Vunac_x46_Elab_x46_Term_x46_Impl_x46_expandBindingF
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Term_x46_Impl_x46_expandAltF_3
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Term_x46_Impl_x46_expandAltF_3:
  .quad vuna_gv_Vunac_x46_Elab_x46_Term_x46_Impl_x46_expandAltF
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Term_x46_Impl_x46_expandDoStmtF_3
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Term_x46_Impl_x46_expandDoStmtF_3:
  .quad vuna_gv_Vunac_x46_Elab_x46_Term_x46_Impl_x46_expandDoStmtF
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Term_x46_Impl_x46_overValueCandidateMatches_5
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Term_x46_Impl_x46_overValueCandidateMatches_5:
  .quad vuna_gv_Vunac_x46_Elab_x46_Term_x46_Impl_x46_overValueCandidateMatches
  .quad 5
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtFieldName_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtFieldName_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtFieldName
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Match_x46_fallbackAltList_lam797_1
vuna_static_vuna_Vunac_x46_Elab_x46_Match_x46_fallbackAltList_lam797_1:
  .quad vuna_Vunac_x46_Elab_x46_Match_x46_fallbackAltList_lam797
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Match_x46_ctorAltListGo_lam785_1
vuna_static_vuna_Vunac_x46_Elab_x46_Match_x46_ctorAltListGo_lam785_1:
  .quad vuna_Vunac_x46_Elab_x46_Match_x46_ctorAltListGo_lam785
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Match_x46_asInnerClause_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Match_x46_asInnerClause_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Match_x46_asInnerClause
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Match_x46_asColumn_lam769_1
vuna_static_vuna_Vunac_x46_Elab_x46_Match_x46_asColumn_lam769_1:
  .quad vuna_Vunac_x46_Elab_x46_Match_x46_asColumn_lam769
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Match_x46_renameLocalClauseF_4
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Match_x46_renameLocalClauseF_4:
  .quad vuna_gv_Vunac_x46_Elab_x46_Match_x46_renameLocalClauseF
  .quad 4
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Match_x46_renameExprF_4
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Match_x46_renameExprF_4:
  .quad vuna_gv_Vunac_x46_Elab_x46_Match_x46_renameExprF
  .quad 4
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Match_x46_renameBindF_4
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Match_x46_renameBindF_4:
  .quad vuna_gv_Vunac_x46_Elab_x46_Match_x46_renameBindF
  .quad 4
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Match_x46_renameAltF_4
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Match_x46_renameAltF_4:
  .quad vuna_gv_Vunac_x46_Elab_x46_Match_x46_renameAltF
  .quad 4
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Match_x46_renameFieldValueF_4
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Match_x46_renameFieldValueF_4:
  .quad vuna_gv_Vunac_x46_Elab_x46_Match_x46_renameFieldValueF
  .quad 4
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Match_x46_patNamesOf_lam382_1
vuna_static_vuna_Vunac_x46_Elab_x46_Match_x46_patNamesOf_lam382_1:
  .quad vuna_Vunac_x46_Elab_x46_Match_x46_patNamesOf_lam382
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Match_x46_patNamesOf_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Match_x46_patNamesOf_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Match_x46_patNamesOf
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Match_x46_stripAsPat_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Match_x46_stripAsPat_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Match_x46_stripAsPat
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Case_x46_removeBranchSuggest_4
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Case_x46_removeBranchSuggest_4:
  .quad vuna_gv_Vunac_x46_Elab_x46_Case_x46_removeBranchSuggest
  .quad 4
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Case_x46_checkCaseDone_lam623_1
vuna_static_vuna_Vunac_x46_Elab_x46_Case_x46_checkCaseDone_lam623_1:
  .quad vuna_Vunac_x46_Elab_x46_Case_x46_checkCaseDone_lam623
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Case_x46_branchReachable_lam431_1
vuna_static_vuna_Vunac_x46_Elab_x46_Case_x46_branchReachable_lam431_1:
  .quad vuna_Vunac_x46_Elab_x46_Case_x46_branchReachable_lam431
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Case_x46_branchVerdict_lam423_1
vuna_static_vuna_Vunac_x46_Elab_x46_Case_x46_branchVerdict_lam423_1:
  .quad vuna_Vunac_x46_Elab_x46_Case_x46_branchVerdict_lam423
  .quad 1
.globl vuna_static_partial_Vunac_x46_Elab_x46_Coverage_x46_renderPatIn_3_2_64_1_
vuna_static_partial_Vunac_x46_Elab_x46_Coverage_x46_renderPatIn_3_2_64_1_:
  .quad vuna_partial_shim_Vunac_x46_Elab_x46_Coverage_x46_renderPatIn_3_2_64_1_
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Coverage_x46_renderPatIn_3
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Coverage_x46_renderPatIn_3:
  .quad vuna_gv_Vunac_x46_Elab_x46_Coverage_x46_renderPatIn
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Coverage_x46_specializeRow_3
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Coverage_x46_specializeRow_3:
  .quad vuna_gv_Vunac_x46_Elab_x46_Coverage_x46_specializeRow
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Coverage_x46_headCtorName_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Coverage_x46_headCtorName_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Coverage_x46_headCtorName
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Usage_x46_checkDefUsage_lam316_2
vuna_static_vuna_Vunac_x46_Elab_x46_Usage_x46_checkDefUsage_lam316_2:
  .quad vuna_Vunac_x46_Elab_x46_Usage_x46_checkDefUsage_lam316
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Usage_x46_checkTerm_lam248_2
vuna_static_vuna_Vunac_x46_Elab_x46_Usage_x46_checkTerm_lam248_2:
  .quad vuna_Vunac_x46_Elab_x46_Usage_x46_checkTerm_lam248
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Usage_x46_renameSuggestion_3
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Usage_x46_renameSuggestion_3:
  .quad vuna_gv_Vunac_x46_Elab_x46_Usage_x46_renameSuggestion
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Records_x46_desugarPattern_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Records_x46_desugarPattern_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Records_x46_desugarPattern
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Records_x46_desugarRecordDecl_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Records_x46_desugarRecordDecl_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Records_x46_desugarRecordDecl
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Records_x46_desugarPatternFuel_3
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Records_x46_desugarPatternFuel_3:
  .quad vuna_gv_Vunac_x46_Elab_x46_Records_x46_desugarPatternFuel
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Records_x46_desugarLocalClauseFuel_3
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Records_x46_desugarLocalClauseFuel_3:
  .quad vuna_gv_Vunac_x46_Elab_x46_Records_x46_desugarLocalClauseFuel
  .quad 3
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Records_x46_desugarBindingValueFuel_lam262_1
vuna_static_vuna_Vunac_x46_Elab_x46_Records_x46_desugarBindingValueFuel_lam262_1:
  .quad vuna_Vunac_x46_Elab_x46_Records_x46_desugarBindingValueFuel_lam262
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Records_x46_desugarBindingValueFuel_lam265_1
vuna_static_vuna_Vunac_x46_Elab_x46_Records_x46_desugarBindingValueFuel_lam265_1:
  .quad vuna_Vunac_x46_Elab_x46_Records_x46_desugarBindingValueFuel_lam265
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Records_x46_desugarExprFuel_3
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Records_x46_desugarExprFuel_3:
  .quad vuna_gv_Vunac_x46_Elab_x46_Records_x46_desugarExprFuel
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Records_x46_desugarBindFuel_3
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Records_x46_desugarBindFuel_3:
  .quad vuna_gv_Vunac_x46_Elab_x46_Records_x46_desugarBindFuel
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Records_x46_desugarAltFuel_3
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Records_x46_desugarAltFuel_3:
  .quad vuna_gv_Vunac_x46_Elab_x46_Records_x46_desugarAltFuel
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Records_x46_expandCaseAs_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Records_x46_expandCaseAs_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Records_x46_expandCaseAs
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Records_x46_desugarFieldValueFuel_3
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Records_x46_desugarFieldValueFuel_3:
  .quad vuna_gv_Vunac_x46_Elab_x46_Records_x46_desugarFieldValueFuel
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Records_x46_desugarDoStmtFuel_3
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Records_x46_desugarDoStmtFuel_3:
  .quad vuna_gv_Vunac_x46_Elab_x46_Records_x46_desugarDoStmtFuel
  .quad 3
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_resolveProjectKeeping_lam1520_1
vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_resolveProjectKeeping_lam1520_1:
  .quad vuna_Vunac_x46_Loader_x46_Load_x46_resolveProjectKeeping_lam1520
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_desugarApplyOps_1
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_desugarApplyOps_1:
  .quad vuna_gv_Vunac_x46_Loader_x46_Load_x46_desugarApplyOps
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_unusedImportWarnings_lam1483_1
vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_unusedImportWarnings_lam1483_1:
  .quad vuna_Vunac_x46_Loader_x46_Load_x46_unusedImportWarnings_lam1483
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_insertGlobalName_3
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_insertGlobalName_3:
  .quad vuna_gv_Vunac_x46_Loader_x46_Load_x46_insertGlobalName
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_exprRefStepWith_3
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_exprRefStepWith_3:
  .quad vuna_gv_Vunac_x46_Loader_x46_Load_x46_exprRefStepWith
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_patRefStepWith_3
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_patRefStepWith_3:
  .quad vuna_gv_Vunac_x46_Loader_x46_Load_x46_patRefStepWith
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_loadModuleSourceWithPreloadedRaw_5
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_loadModuleSourceWithPreloadedRaw_5:
  .quad vuna_gv_Vunac_x46_Loader_x46_Load_x46_loadModuleSourceWithPreloadedRaw
  .quad 5
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_isEntryModulePath_1
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_isEntryModulePath_1:
  .quad vuna_gv_Vunac_x46_Loader_x46_Modules_x46_isEntryModulePath
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_loadProjectSourceWithPreloadedGo_5
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_loadProjectSourceWithPreloadedGo_5:
  .quad vuna_gv_Vunac_x46_Loader_x46_Load_x46_loadProjectSourceWithPreloadedGo
  .quad 5
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_loadModuleSourceWithPreloadedRaw_lam1288_2
vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_loadModuleSourceWithPreloadedRaw_lam1288_2:
  .quad vuna_Vunac_x46_Loader_x46_Load_x46_loadModuleSourceWithPreloadedRaw_lam1288
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_loadProjectModulesWithPreloadedGo_4
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_loadProjectModulesWithPreloadedGo_4:
  .quad vuna_gv_Vunac_x46_Loader_x46_Load_x46_loadProjectModulesWithPreloadedGo
  .quad 4
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_loadProjectModulesWithPreloadedGo_lam1194_1
vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_loadProjectModulesWithPreloadedGo_lam1194_1:
  .quad vuna_Vunac_x46_Loader_x46_Load_x46_loadProjectModulesWithPreloadedGo_lam1194
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_loadProjectWithPreloadedMode_5
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_loadProjectWithPreloadedMode_5:
  .quad vuna_gv_Vunac_x46_Loader_x46_Load_x46_loadProjectWithPreloadedMode
  .quad 5
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_loadProjectWithPreloadedModeGo_5
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_loadProjectWithPreloadedModeGo_5:
  .quad vuna_gv_Vunac_x46_Loader_x46_Load_x46_loadProjectWithPreloadedModeGo
  .quad 5
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_loadProjectFromEntrySource_5
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_loadProjectFromEntrySource_5:
  .quad vuna_gv_Vunac_x46_Loader_x46_Load_x46_loadProjectFromEntrySource
  .quad 5
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_findModule_2
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_findModule_2:
  .quad vuna_gv_Vunac_x46_Loader_x46_Modules_x46_findModule
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_modulePackageOf_1
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_modulePackageOf_1:
  .quad vuna_gv_Vunac_x46_Loader_x46_Modules_x46_modulePackageOf
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextPackageName_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextPackageName_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextPackageName
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_loadCleanEntryProject_6
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_loadCleanEntryProject_6:
  .quad vuna_gv_Vunac_x46_Loader_x46_Load_x46_loadCleanEntryProject
  .quad 6
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_entryModuleOfPath_1
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_entryModuleOfPath_1:
  .quad vuna_gv_Vunac_x46_Loader_x46_Modules_x46_entryModuleOfPath
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_loadAllCore_8
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_loadAllCore_8:
  .quad vuna_gv_Vunac_x46_Loader_x46_Load_x46_loadAllCore
  .quad 8
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_loadModule_lam863_2
vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_loadModule_lam863_2:
  .quad vuna_Vunac_x46_Loader_x46_Load_x46_loadModule_lam863
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_withImportSpan_2
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_withImportSpan_2:
  .quad vuna_gv_Vunac_x46_Loader_x46_Load_x46_withImportSpan
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_parseFileWithPath_1
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_parseFileWithPath_1:
  .quad vuna_gv_Vunac_x46_Loader_x46_Load_x46_parseFileWithPath
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_isEntryMainExport_1
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_isEntryMainExport_1:
  .quad vuna_gv_Vunac_x46_Loader_x46_Load_x46_isEntryMainExport
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_importFixityOps_lam744_1
vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_importFixityOps_lam744_1:
  .quad vuna_Vunac_x46_Loader_x46_Load_x46_importFixityOps_lam744
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_visibleFixityOps_lam742_1
vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_visibleFixityOps_lam742_1:
  .quad vuna_Vunac_x46_Loader_x46_Load_x46_visibleFixityOps_lam742
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_exportEntryPublic_1
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_exportEntryPublic_1:
  .quad vuna_gv_Vunac_x46_Loader_x46_Load_x46_exportEntryPublic
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Ast_x46_macroName_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Ast_x46_macroName_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Ast_x46_macroName
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_importMacroNames_lam729_1
vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_importMacroNames_lam729_1:
  .quad vuna_Vunac_x46_Loader_x46_Load_x46_importMacroNames_lam729
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_desugarDecl_lam717_1
vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_desugarDecl_lam717_1:
  .quad vuna_Vunac_x46_Loader_x46_Load_x46_desugarDecl_lam717
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_desugarDecl_lam718_1
vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_desugarDecl_lam718_1:
  .quad vuna_Vunac_x46_Loader_x46_Load_x46_desugarDecl_lam718
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_desugarDecl_lam719_1
vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_desugarDecl_lam719_1:
  .quad vuna_Vunac_x46_Loader_x46_Load_x46_desugarDecl_lam719
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_desugarExprOk_lam702_1
vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_desugarExprOk_lam702_1:
  .quad vuna_Vunac_x46_Loader_x46_Load_x46_desugarExprOk_lam702
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Macro_x46_macroDeclOfDef_1
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Macro_x46_macroDeclOfDef_1:
  .quad vuna_gv_Vunac_x46_Loader_x46_Macro_x46_macroDeclOfDef
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_prepMacros_lam673_1
vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_prepMacros_lam673_1:
  .quad vuna_Vunac_x46_Loader_x46_Load_x46_prepMacros_lam673
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_preloadedImportNamesOf_1
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_preloadedImportNamesOf_1:
  .quad vuna_gv_Vunac_x46_Loader_x46_Load_x46_preloadedImportNamesOf
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_preloadedImports_lam629_1
vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_preloadedImports_lam629_1:
  .quad vuna_Vunac_x46_Loader_x46_Load_x46_preloadedImports_lam629
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_packageExportRoots_lam616_1
vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_packageExportRoots_lam616_1:
  .quad vuna_Vunac_x46_Loader_x46_Load_x46_packageExportRoots_lam616
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_entryScopeOf_lam572_2
vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_entryScopeOf_lam572_2:
  .quad vuna_Vunac_x46_Loader_x46_Load_x46_entryScopeOf_lam572
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_appModuleExistsIn_3
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_appModuleExistsIn_3:
  .quad vuna_gv_Vunac_x46_Loader_x46_Load_x46_appModuleExistsIn
  .quad 3
.globl vuna_static_vuna_gv_Base_x46_Data_x46_List_x46_filter_2
vuna_static_vuna_gv_Base_x46_Data_x46_List_x46_filter_2:
  .quad vuna_gv_Base_x46_Data_x46_List_x46_filter
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_isAppRoot_1
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_isAppRoot_1:
  .quad vuna_gv_Vunac_x46_Loader_x46_Modules_x46_isAppRoot
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_appModuleExistsIn_lam554_2
vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_appModuleExistsIn_lam554_2:
  .quad vuna_Vunac_x46_Loader_x46_Load_x46_appModuleExistsIn_lam554
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_appModuleExistsIn_lam563_2
vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_appModuleExistsIn_lam563_2:
  .quad vuna_Vunac_x46_Loader_x46_Load_x46_appModuleExistsIn_lam563
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_pathPrefixOf_lam530_2
vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_pathPrefixOf_lam530_2:
  .quad vuna_Vunac_x46_Loader_x46_Load_x46_pathPrefixOf_lam530
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_exportSpecToItem_1
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_exportSpecToItem_1:
  .quad vuna_gv_Vunac_x46_Loader_x46_Load_x46_exportSpecToItem
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_explicitExports_lam423_1
vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_explicitExports_lam423_1:
  .quad vuna_Vunac_x46_Loader_x46_Load_x46_explicitExports_lam423
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_renameExportEntry_2
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_renameExportEntry_2:
  .quad vuna_gv_Vunac_x46_Loader_x46_Load_x46_renameExportEntry
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_renameTypeEntry_2
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_renameTypeEntry_2:
  .quad vuna_gv_Vunac_x46_Loader_x46_Load_x46_renameTypeEntry
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_ownOrImportedValueRef2_lam271_1
vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_ownOrImportedValueRef2_lam271_1:
  .quad vuna_Vunac_x46_Loader_x46_Load_x46_ownOrImportedValueRef2_lam271
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_ownOrImportedTypeRef_lam237_1
vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_ownOrImportedTypeRef_lam237_1:
  .quad vuna_Vunac_x46_Loader_x46_Load_x46_ownOrImportedTypeRef_lam237
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_dedupeFixitiesOf_lam60_1
vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_dedupeFixitiesOf_lam60_1:
  .quad vuna_Vunac_x46_Loader_x46_Load_x46_dedupeFixitiesOf_lam60
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_dedupeFixitiesOf_lam62_1
vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_dedupeFixitiesOf_lam62_1:
  .quad vuna_Vunac_x46_Loader_x46_Load_x46_dedupeFixitiesOf_lam62
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_fixityClosureFuel_lam39_2
vuna_static_vuna_Vunac_x46_Loader_x46_Load_x46_fixityClosureFuel_lam39_2:
  .quad vuna_Vunac_x46_Loader_x46_Load_x46_fixityClosureFuel_lam39
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_parseFileWithPathMode_4
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Load_x46_parseFileWithPathMode_4:
  .quad vuna_gv_Vunac_x46_Loader_x46_Load_x46_parseFileWithPathMode
  .quad 4
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_MacroMap_x46_addVarName_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_MacroMap_x46_addVarName_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_MacroMap_x46_addVarName
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_MacroMap_x46_addCall_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_MacroMap_x46_addCall_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_MacroMap_x46_addCall
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_MacroMap_x46_addExpr_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_MacroMap_x46_addExpr_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_MacroMap_x46_addExpr
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_MacroMap_x46_ignorePat_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_MacroMap_x46_ignorePat_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_MacroMap_x46_ignorePat
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Walk_x46_concatMapEff_2
vuna_static_vuna_gv_Vunac_x46_Base_x46_Walk_x46_concatMapEff_2:
  .quad vuna_gv_Vunac_x46_Base_x46_Walk_x46_concatMapEff
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Base_x46_Walk_x46_mapEff_lam142_1
vuna_static_vuna_Vunac_x46_Base_x46_Walk_x46_mapEff_lam142_1:
  .quad vuna_Vunac_x46_Base_x46_Walk_x46_mapEff_lam142
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Base_x46_Walk_x46_collectFilesEff_lam110_2
vuna_static_vuna_Vunac_x46_Base_x46_Walk_x46_collectFilesEff_lam110_2:
  .quad vuna_Vunac_x46_Base_x46_Walk_x46_collectFilesEff_lam110
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Walk_x46_collectGo_7
vuna_static_vuna_gv_Vunac_x46_Base_x46_Walk_x46_collectGo_7:
  .quad vuna_gv_Vunac_x46_Base_x46_Walk_x46_collectGo
  .quad 7
.globl vuna_static_vuna_Vunac_x46_Base_x46_Walk_x46_collectFilesEff_lam124_2
vuna_static_vuna_Vunac_x46_Base_x46_Walk_x46_collectFilesEff_lam124_2:
  .quad vuna_Vunac_x46_Base_x46_Walk_x46_collectFilesEff_lam124
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Base_x46_Walk_x46_walkName_lam66_1
vuna_static_vuna_Vunac_x46_Base_x46_Walk_x46_walkName_lam66_1:
  .quad vuna_Vunac_x46_Base_x46_Walk_x46_walkName_lam66
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Base_x46_Walk_x46_walkName_lam70_1
vuna_static_vuna_Vunac_x46_Base_x46_Walk_x46_walkName_lam70_1:
  .quad vuna_Vunac_x46_Base_x46_Walk_x46_walkName_lam70
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Base_x46_Walk_x46_walkName_lam74_1
vuna_static_vuna_Vunac_x46_Base_x46_Walk_x46_walkName_lam74_1:
  .quad vuna_Vunac_x46_Base_x46_Walk_x46_walkName_lam74
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Base_x46_Walk_x46_walkName_lam80_1
vuna_static_vuna_Vunac_x46_Base_x46_Walk_x46_walkName_lam80_1:
  .quad vuna_Vunac_x46_Base_x46_Walk_x46_walkName_lam80
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Base_x46_Walk_x46_walkName_lam85_2
vuna_static_vuna_Vunac_x46_Base_x46_Walk_x46_walkName_lam85_2:
  .quad vuna_Vunac_x46_Base_x46_Walk_x46_walkName_lam85
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Base_x46_Walk_x46_walkName_lam91_2
vuna_static_vuna_Vunac_x46_Base_x46_Walk_x46_walkName_lam91_2:
  .quad vuna_Vunac_x46_Base_x46_Walk_x46_walkName_lam91
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Base_x46_Walk_x46_walkName_lam97_2
vuna_static_vuna_Vunac_x46_Base_x46_Walk_x46_walkName_lam97_2:
  .quad vuna_Vunac_x46_Base_x46_Walk_x46_walkName_lam97
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Walk_x46_walkFuelExhausted_1
vuna_static_vuna_gv_Vunac_x46_Base_x46_Walk_x46_walkFuelExhausted_1:
  .quad vuna_gv_Vunac_x46_Base_x46_Walk_x46_walkFuelExhausted
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Base_x46_Walk_x46_collectGo_lam41_2
vuna_static_vuna_Vunac_x46_Base_x46_Walk_x46_collectGo_lam41_2:
  .quad vuna_Vunac_x46_Base_x46_Walk_x46_collectGo_lam41
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_GitIgnore_x46_loadIgnoreFile_4
vuna_static_vuna_gv_Vunac_x46_Base_x46_GitIgnore_x46_loadIgnoreFile_4:
  .quad vuna_gv_Vunac_x46_Base_x46_GitIgnore_x46_loadIgnoreFile
  .quad 4
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_GitIgnore_x46_ignorePathOf_2
vuna_static_vuna_gv_Vunac_x46_Base_x46_GitIgnore_x46_ignorePathOf_2:
  .quad vuna_gv_Vunac_x46_Base_x46_GitIgnore_x46_ignorePathOf
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Walk_x46_walkName_8
vuna_static_vuna_gv_Vunac_x46_Base_x46_Walk_x46_walkName_8:
  .quad vuna_gv_Vunac_x46_Base_x46_Walk_x46_walkName
  .quad 8
.globl vuna_static_vuna_Vunac_x46_Base_x46_Walk_x46_concatMapEff_lam36_2
vuna_static_vuna_Vunac_x46_Base_x46_Walk_x46_concatMapEff_lam36_2:
  .quad vuna_Vunac_x46_Base_x46_Walk_x46_concatMapEff_lam36
  .quad 2
.globl vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsIsDirectory_2
vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsIsDirectory_2:
  .quad vuna_gv_Base_x46_Effect_x46_Fs_x46_fsIsDirectory
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Base_x46_Walk_x46_pathExistsDir_lam6_1
vuna_static_vuna_Vunac_x46_Base_x46_Walk_x46_pathExistsDir_lam6_1:
  .quad vuna_Vunac_x46_Base_x46_Walk_x46_pathExistsDir_lam6
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Expand_x46_expandDecl_lam138_1
vuna_static_vuna_Vunac_x46_Loader_x46_Expand_x46_expandDecl_lam138_1:
  .quad vuna_Vunac_x46_Loader_x46_Expand_x46_expandDecl_lam138
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Expand_x46_expandDecl_3
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Expand_x46_expandDecl_3:
  .quad vuna_gv_Vunac_x46_Loader_x46_Expand_x46_expandDecl
  .quad 3
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Expand_x46_expandDecl_lam141_1
vuna_static_vuna_Vunac_x46_Loader_x46_Expand_x46_expandDecl_lam141_1:
  .quad vuna_Vunac_x46_Loader_x46_Expand_x46_expandDecl_lam141
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Expand_x46_expandExpr_3
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Expand_x46_expandExpr_3:
  .quad vuna_gv_Vunac_x46_Loader_x46_Expand_x46_expandExpr
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Expand_x46_stampExpr_3
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Expand_x46_stampExpr_3:
  .quad vuna_gv_Vunac_x46_Loader_x46_Expand_x46_stampExpr
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Expand_x46_stampPat_3
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Expand_x46_stampPat_3:
  .quad vuna_gv_Vunac_x46_Loader_x46_Expand_x46_stampPat
  .quad 3
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Macro_x46_processBindingValue_lam348_1
vuna_static_vuna_Vunac_x46_Loader_x46_Macro_x46_processBindingValue_lam348_1:
  .quad vuna_Vunac_x46_Loader_x46_Macro_x46_processBindingValue_lam348
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Macro_x46_processBindingValue_lam353_1
vuna_static_vuna_Vunac_x46_Loader_x46_Macro_x46_processBindingValue_lam353_1:
  .quad vuna_Vunac_x46_Loader_x46_Macro_x46_processBindingValue_lam353
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Macro_x46_processLetSeq_lam302_1
vuna_static_vuna_Vunac_x46_Loader_x46_Macro_x46_processLetSeq_lam302_1:
  .quad vuna_Vunac_x46_Loader_x46_Macro_x46_processLetSeq_lam302
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Macro_x46_processExpr_6
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Macro_x46_processExpr_6:
  .quad vuna_gv_Vunac_x46_Loader_x46_Macro_x46_processExpr
  .quad 6
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_resolveDeclWithImplicitScopes_7
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_resolveDeclWithImplicitScopes_7:
  .quad vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_resolveDeclWithImplicitScopes
  .quad 7
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_resolveCtorSpec_7
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_resolveCtorSpec_7:
  .quad vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_resolveCtorSpec
  .quad 7
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_resolveDataDeriving_7
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_resolveDataDeriving_7:
  .quad vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_resolveDataDeriving
  .quad 7
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_resolveRecordField_6
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_resolveRecordField_6:
  .quad vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_resolveRecordField
  .quad 6
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_resolveRecordDeriving_6
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_resolveRecordDeriving_6:
  .quad vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_resolveRecordDeriving
  .quad 6
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Ast_x46_classParamName_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Ast_x46_classParamName_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Ast_x46_classParamName
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_resolveClassMethod_7
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_resolveClassMethod_7:
  .quad vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_resolveClassMethod
  .quad 7
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_resolveInstanceMethod_6
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_resolveInstanceMethod_6:
  .quad vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_resolveInstanceMethod
  .quad 6
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_checkBinder_2
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_checkBinder_2:
  .quad vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_checkBinder
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_resolvePattern_7
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_resolvePattern_7:
  .quad vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_resolvePattern
  .quad 7
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_resolveExpr_8
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_resolveExpr_8:
  .quad vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_resolveExpr
  .quad 8
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveLetSeq_lam1058_1
vuna_static_vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveLetSeq_lam1058_1:
  .quad vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveLetSeq_lam1058
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveBindingValue_lam1039_1
vuna_static_vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveBindingValue_lam1039_1:
  .quad vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveBindingValue_lam1039
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveBindingValue_lam1042_1
vuna_static_vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveBindingValue_lam1042_1:
  .quad vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveBindingValue_lam1042
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveGlobal_lam884_1
vuna_static_vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveGlobal_lam884_1:
  .quad vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveGlobal_lam884
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_exprLowerNames_1
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_exprLowerNames_1:
  .quad vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_exprLowerNames
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveNonLowerTypeName_lam755_1
vuna_static_vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveNonLowerTypeName_lam755_1:
  .quad vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveNonLowerTypeName_lam755
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveDottedTypeName_lam737_1
vuna_static_vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveDottedTypeName_lam737_1:
  .quad vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveDottedTypeName_lam737
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveLowerTypeName_lam719_1
vuna_static_vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveLowerTypeName_lam719_1:
  .quad vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveLowerTypeName_lam719
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveLowerTypeName_lam720_1
vuna_static_vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveLowerTypeName_lam720_1:
  .quad vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveLowerTypeName_lam720
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveLowerTypeName_lam721_1
vuna_static_vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveLowerTypeName_lam721_1:
  .quad vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveLowerTypeName_lam721
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam595_1
vuna_static_vuna_Vunac_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam595_1:
  .quad vuna_Vunac_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam595
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam596_2
vuna_static_vuna_Vunac_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam596_2:
  .quad vuna_Vunac_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam596
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam597_2
vuna_static_vuna_Vunac_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam597_2:
  .quad vuna_Vunac_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam597
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam598_3
vuna_static_vuna_Vunac_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam598_3:
  .quad vuna_Vunac_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam598
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_appendMessage_2
vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_appendMessage_2:
  .quad vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_appendMessage
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveCtorDotted_lam469_1
vuna_static_vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveCtorDotted_lam469_1:
  .quad vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveCtorDotted_lam469
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveTypeTarget_lam448_1
vuna_static_vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveTypeTarget_lam448_1:
  .quad vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveTypeTarget_lam448
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_pickTypeEntries_2
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_pickTypeEntries_2:
  .quad vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_pickTypeEntries
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveDottedTypeTargetOnly_lam431_1
vuna_static_vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveDottedTypeTargetOnly_lam431_1:
  .quad vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveDottedTypeTargetOnly_lam431
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Resolve_x46_pathEntryHits_lam402_1
vuna_static_vuna_Vunac_x46_Loader_x46_Resolve_x46_pathEntryHits_lam402_1:
  .quad vuna_Vunac_x46_Loader_x46_Resolve_x46_pathEntryHits_lam402
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_pickValueEntries_2
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_pickValueEntries_2:
  .quad vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_pickValueEntries
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveQualified_lam386_1
vuna_static_vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveQualified_lam386_1:
  .quad vuna_Vunac_x46_Loader_x46_Resolve_x46_resolveQualified_lam386
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_realModuleName_2
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_realModuleName_2:
  .quad vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_realModuleName
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_ctorFamilyEntryOf_3
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_ctorFamilyEntryOf_3:
  .quad vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_ctorFamilyEntryOf
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_exportTarget_1
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_exportTarget_1:
  .quad vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_exportTarget
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_pairExportTarget_1
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_pairExportTarget_1:
  .quad vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_pairExportTarget
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_pairIsDataCtor_2
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_pairIsDataCtor_2:
  .quad vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_pairIsDataCtor
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_declValueNames_1
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_declValueNames_1:
  .quad vuna_gv_Vunac_x46_Loader_x46_Resolve_x46_declValueNames
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Selectors_x46_fieldNameSelected_3
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Selectors_x46_fieldNameSelected_3:
  .quad vuna_gv_Vunac_x46_Loader_x46_Selectors_x46_fieldNameSelected
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Fixity_x46_reorderDeclF_3
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Fixity_x46_reorderDeclF_3:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Fixity_x46_reorderDeclF
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Fixity_x46_reorderInstanceMethodDeclF_3
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Fixity_x46_reorderInstanceMethodDeclF_3:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Fixity_x46_reorderInstanceMethodDeclF
  .quad 3
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Fixity_x46_reorderInstanceMethodDeclF_lam277_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Fixity_x46_reorderInstanceMethodDeclF_lam277_1:
  .quad vuna_Vunac_x46_Frontend_x46_Fixity_x46_reorderInstanceMethodDeclF_lam277
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Fixity_x46_reorderClassParamF_3
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Fixity_x46_reorderClassParamF_3:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Fixity_x46_reorderClassParamF
  .quad 3
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Fixity_x46_reorderInstanceMethodDeclF_lam288_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Fixity_x46_reorderInstanceMethodDeclF_lam288_1:
  .quad vuna_Vunac_x46_Frontend_x46_Fixity_x46_reorderInstanceMethodDeclF_lam288
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Fixity_x46_reorderExprF_3
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Fixity_x46_reorderExprF_3:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Fixity_x46_reorderExprF
  .quad 3
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Fixity_x46_reorderChainF_lam142_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Fixity_x46_reorderChainF_lam142_1:
  .quad vuna_Vunac_x46_Frontend_x46_Fixity_x46_reorderChainF_lam142
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Fixity_x46_chainOperandF_lam137_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Fixity_x46_chainOperandF_lam137_1:
  .quad vuna_Vunac_x46_Frontend_x46_Fixity_x46_chainOperandF_lam137
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Fixity_x46_collectChainF_lam116_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Fixity_x46_collectChainF_lam116_1:
  .quad vuna_Vunac_x46_Frontend_x46_Fixity_x46_collectChainF_lam116
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Fixity_x46_collectChainF_lam119_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Fixity_x46_collectChainF_lam119_1:
  .quad vuna_Vunac_x46_Frontend_x46_Fixity_x46_collectChainF_lam119
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Fixity_x46_collectChainF_lam122_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Fixity_x46_collectChainF_lam122_1:
  .quad vuna_Vunac_x46_Frontend_x46_Fixity_x46_collectChainF_lam122
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Fixity_x46_collectChainF_lam125_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Fixity_x46_collectChainF_lam125_1:
  .quad vuna_Vunac_x46_Frontend_x46_Fixity_x46_collectChainF_lam125
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Fixity_x46_collectChainF_lam128_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Fixity_x46_collectChainF_lam128_1:
  .quad vuna_Vunac_x46_Frontend_x46_Fixity_x46_collectChainF_lam128
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Fixity_x46_collectChainF_lam131_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Fixity_x46_collectChainF_lam131_1:
  .quad vuna_Vunac_x46_Frontend_x46_Fixity_x46_collectChainF_lam131
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Fixity_x46_reorderPatternF_3
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Fixity_x46_reorderPatternF_3:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Fixity_x46_reorderPatternF
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_withFallbackSpan_2
vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_withFallbackSpan_2:
  .quad vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_withFallbackSpan
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Fixity_x46_withFixitySpan_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Fixity_x46_withFixitySpan_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Fixity_x46_withFixitySpan
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Fixity_x46_fixityOpOf_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Fixity_x46_fixityOpOf_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Fixity_x46_fixityOpOf
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Layers_x46_withImportSpan_2
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Layers_x46_withImportSpan_2:
  .quad vuna_gv_Vunac_x46_Loader_x46_Layers_x46_withImportSpan
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Layers_x46_layerMatches_2
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Layers_x46_layerMatches_2:
  .quad vuna_gv_Vunac_x46_Loader_x46_Layers_x46_layerMatches
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_moduleDeclsOf_1
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_moduleDeclsOf_1:
  .quad vuna_gv_Vunac_x46_Loader_x46_Modules_x46_moduleDeclsOf
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_moduleNameOf_1
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_moduleNameOf_1:
  .quad vuna_gv_Vunac_x46_Loader_x46_Modules_x46_moduleNameOf
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_moduleTopoDeps_1
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_moduleTopoDeps_1:
  .quad vuna_gv_Vunac_x46_Loader_x46_Modules_x46_moduleTopoDeps
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_moduleOrderLess_2
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_moduleOrderLess_2:
  .quad vuna_gv_Vunac_x46_Loader_x46_Modules_x46_moduleOrderLess
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Loader_x46_Modules_x46_moduleTblOf_lam350_1
vuna_static_vuna_Vunac_x46_Loader_x46_Modules_x46_moduleTblOf_lam350_1:
  .quad vuna_Vunac_x46_Loader_x46_Modules_x46_moduleTblOf_lam350
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_withImporterSpan_2
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_withImporterSpan_2:
  .quad vuna_gv_Vunac_x46_Loader_x46_Modules_x46_withImporterSpan
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_candidateDir_1
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_candidateDir_1:
  .quad vuna_gv_Vunac_x46_Loader_x46_Modules_x46_candidateDir
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_rootDir_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_rootDir_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_rootDir
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_rootAllows_3
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_rootAllows_3:
  .quad vuna_gv_Vunac_x46_Loader_x46_Modules_x46_rootAllows
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_collectModuleFiles_6
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_collectModuleFiles_6:
  .quad vuna_gv_Vunac_x46_Loader_x46_Modules_x46_collectModuleFiles
  .quad 6
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_findExportTypesIn_2
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_findExportTypesIn_2:
  .quad vuna_gv_Vunac_x46_Loader_x46_Modules_x46_findExportTypesIn
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_findExportCtorsIn_2
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_findExportCtorsIn_2:
  .quad vuna_gv_Vunac_x46_Loader_x46_Modules_x46_findExportCtorsIn
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_findExportValuesIn_2
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_findExportValuesIn_2:
  .quad vuna_gv_Vunac_x46_Loader_x46_Modules_x46_findExportValuesIn
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_withImportSite_2
vuna_static_vuna_gv_Vunac_x46_Loader_x46_Modules_x46_withImportSite_2:
  .quad vuna_gv_Vunac_x46_Loader_x46_Modules_x46_withImportSite
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Ast_x46_importName_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Ast_x46_importName_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Ast_x46_importName
  .quad 1
.globl vuna_static_vuna_gv_Base_x46_Data_x46_List_x46_map_2
vuna_static_vuna_gv_Base_x46_Data_x46_List_x46_map_2:
  .quad vuna_gv_Base_x46_Data_x46_List_x46_map
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextAt_lam845_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextAt_lam845_1:
  .quad vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextAt_lam845
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextAt_lam859_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextAt_lam859_1:
  .quad vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextAt_lam859
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_baseOnlyContext_lam821_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_baseOnlyContext_lam821_1:
  .quad vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_baseOnlyContext_lam821
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_rootName_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_rootName_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_rootName
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_dependencyRootOf_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_dependencyRootOf_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_dependencyRootOf
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_workspacePackages_lam721_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_workspacePackages_lam721_1:
  .quad vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_workspacePackages_lam721
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_loadMembers_lam658_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_loadMembers_lam658_2:
  .quad vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_loadMembers_lam658
  .quad 2
.globl vuna_static_vuna_gv_Base_x46_Container_x46_MutRef_x46_withMutRef_2
vuna_static_vuna_gv_Base_x46_Container_x46_MutRef_x46_withMutRef_2:
  .quad vuna_gv_Base_x46_Container_x46_MutRef_x46_withMutRef
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_loadPackage_lam601_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_loadPackage_lam601_1:
  .quad vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_loadPackage_lam601
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_firstExistingBase_3
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_firstExistingBase_3:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_firstExistingBase
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_baseCandidates_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_baseCandidates_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_baseCandidates
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_manifestDir_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_manifestDir_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_manifestDir
  .quad 1
.globl vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsFileExists_2
vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsFileExists_2:
  .quad vuna_gv_Base_x46_Effect_x46_Fs_x46_fsFileExists
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_findManifestUpMaybe_3
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_findManifestUpMaybe_3:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_findManifestUpMaybe
  .quad 3
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_findManifestUpMaybeStep_lam500_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_findManifestUpMaybeStep_lam500_2:
  .quad vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_findManifestUpMaybeStep_lam500
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_findManifestUpMaybeStep_lam503_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_findManifestUpMaybeStep_lam503_2:
  .quad vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_findManifestUpMaybeStep_lam503
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_findManifestUpMaybe_lam486_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_findManifestUpMaybe_lam486_2:
  .quad vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_findManifestUpMaybe_lam486
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_loadDependencyList_lam325_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_loadDependencyList_lam325_2:
  .quad vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_loadDependencyList_lam325
  .quad 2
.globl vuna_static_vuna_gv_Base_x46_Container_x46_MutRef_x46_write_2
vuna_static_vuna_gv_Base_x46_Container_x46_MutRef_x46_write_2:
  .quad vuna_gv_Base_x46_Container_x46_MutRef_x46_write
  .quad 2
.globl vuna_static_vuna_gv_Base_x46_Container_x46_HashMap_x46_insert_5
vuna_static_vuna_gv_Base_x46_Container_x46_HashMap_x46_insert_5:
  .quad vuna_gv_Base_x46_Container_x46_HashMap_x46_insert
  .quad 5
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_verifyPathHashEff_lam219_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_verifyPathHashEff_lam219_2:
  .quad vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_verifyPathHashEff_lam219
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_verifyPathHashEff_lam230_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_verifyPathHashEff_lam230_2:
  .quad vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_verifyPathHashEff_lam230
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_verifyIdentityEff_lam197_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_verifyIdentityEff_lam197_2:
  .quad vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_verifyIdentityEff_lam197
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_verifyIdentityEff_lam208_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_verifyIdentityEff_lam208_2:
  .quad vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_verifyIdentityEff_lam208
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_verifyProvenanceEff_lam179_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_verifyProvenanceEff_lam179_2:
  .quad vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_verifyProvenanceEff_lam179
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_projectRootAbsEff_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_projectRootAbsEff_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_projectRootAbsEff
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_findWorkspaceUp_4
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_findWorkspaceUp_4:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_findWorkspaceUp
  .quad 4
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Loc_x46_normalizePath_1
vuna_static_vuna_gv_Vunac_x46_Base_x46_Loc_x46_normalizePath_1:
  .quad vuna_gv_Vunac_x46_Base_x46_Loc_x46_normalizePath
  .quad 1
.globl vuna_static_vuna_gv_Base_x46_Effect_x46_Env_x46_envRealPath_2
vuna_static_vuna_gv_Base_x46_Effect_x46_Env_x46_envRealPath_2:
  .quad vuna_gv_Base_x46_Effect_x46_Env_x46_envRealPath
  .quad 2
.globl vuna_static_vuna_Base_x46_Container_x46_MutRef_x46_write_lam8_2
vuna_static_vuna_Base_x46_Container_x46_MutRef_x46_write_lam8_2:
  .quad vuna_Base_x46_Container_x46_MutRef_x46_write_lam8
  .quad 2
.globl vuna_static_vuna_Base_x46_Container_x46_MutRef_x46_write_lam7_1
vuna_static_vuna_Base_x46_Container_x46_MutRef_x46_write_lam7_1:
  .quad vuna_Base_x46_Container_x46_MutRef_x46_write_lam7
  .quad 1
.globl vuna_static_vuna_Base_x46_Container_x46_MutRef_x46_read_lam3_1
vuna_static_vuna_Base_x46_Container_x46_MutRef_x46_read_lam3_1:
  .quad vuna_Base_x46_Container_x46_MutRef_x46_read_lam3
  .quad 1
.globl vuna_static_vuna_gv_Base_x46_Container_x46_MutRef_x46_cell_1
vuna_static_vuna_gv_Base_x46_Container_x46_MutRef_x46_cell_1:
  .quad vuna_gv_Base_x46_Container_x46_MutRef_x46_cell
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Store_x46_storeParentOf_1
vuna_static_vuna_gv_Vunac_x46_Base_x46_Store_x46_storeParentOf_1:
  .quad vuna_gv_Vunac_x46_Base_x46_Store_x46_storeParentOf
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Base_x46_Store_x46_storeWriteIfChangedEff_lam99_2
vuna_static_vuna_Vunac_x46_Base_x46_Store_x46_storeWriteIfChangedEff_lam99_2:
  .quad vuna_Vunac_x46_Base_x46_Store_x46_storeWriteIfChangedEff_lam99
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Base_x46_Store_x46_storeReadHeaderEff_lam67_1
vuna_static_vuna_Vunac_x46_Base_x46_Store_x46_storeReadHeaderEff_lam67_1:
  .quad vuna_Vunac_x46_Base_x46_Store_x46_storeReadHeaderEff_lam67
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Base_x46_Store_x46_storeReadHeaderEff_lam75_2
vuna_static_vuna_Vunac_x46_Base_x46_Store_x46_storeReadHeaderEff_lam75_2:
  .quad vuna_Vunac_x46_Base_x46_Store_x46_storeReadHeaderEff_lam75
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam363_2
vuna_static_vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam363_2:
  .quad vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam363
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam365_2
vuna_static_vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam365_2:
  .quad vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam365
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam364_1
vuna_static_vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam364_1:
  .quad vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam364
  .quad 1
.globl vuna_static_vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam362_1
vuna_static_vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam362_1:
  .quad vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam362
  .quad 1
.globl vuna_static_vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam355_1
vuna_static_vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam355_1:
  .quad vuna_Base_x46_Effect_x46_Process_x46_runProcessErrorHost_lam355
  .quad 1
.globl vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_processErrorRet_1
vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_processErrorRet_1:
  .quad vuna_gv_Base_x46_Effect_x46_Process_x46_processErrorRet
  .quad 1
.globl vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_processErrorOpHR_4
vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_processErrorOpHR_4:
  .quad vuna_gv_Base_x46_Effect_x46_Process_x46_processErrorOpHR
  .quad 4
.globl vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_handleProcessHostWithHost_2
vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_handleProcessHostWithHost_2:
  .quad vuna_gv_Base_x46_Effect_x46_Process_x46_handleProcessHostWithHost
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Process_x46_handleProcessHostWithHost_lam344_1
vuna_static_vuna_Base_x46_Effect_x46_Process_x46_handleProcessHostWithHost_lam344_1:
  .quad vuna_Base_x46_Effect_x46_Process_x46_handleProcessHostWithHost_lam344
  .quad 1
.globl vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_4
vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_4:
  .quad vuna_gv_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost
  .quad 4
.globl vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam33_2
vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam33_2:
  .quad vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam33
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam42_2
vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam42_2:
  .quad vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam42
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam55_2
vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam55_2:
  .quad vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam55
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam64_2
vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam64_2:
  .quad vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam64
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam68_2
vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam68_2:
  .quad vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam68
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam86_2
vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam86_2:
  .quad vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam86
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam95_1
vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam95_1:
  .quad vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam95
  .quad 1
.globl vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam99_2
vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam99_2:
  .quad vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam99
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam117_2
vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam117_2:
  .quad vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam117
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam126_1
vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam126_1:
  .quad vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam126
  .quad 1
.globl vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam130_2
vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam130_2:
  .quad vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam130
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam148_2
vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam148_2:
  .quad vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam148
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam157_1
vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam157_1:
  .quad vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam157
  .quad 1
.globl vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam161_2
vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam161_2:
  .quad vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam161
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam179_2
vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam179_2:
  .quad vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam179
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam188_3
vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam188_3:
  .quad vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam188
  .quad 3
.globl vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam192_2
vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam192_2:
  .quad vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam192
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam210_2
vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam210_2:
  .quad vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam210
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam219_2
vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam219_2:
  .quad vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam219
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam223_2
vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam223_2:
  .quad vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam223
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam241_2
vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam241_2:
  .quad vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam241
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam250_3
vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam250_3:
  .quad vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam250
  .quad 3
.globl vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam254_2
vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam254_2:
  .quad vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam254
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam282_2
vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam282_2:
  .quad vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam282
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam291_1
vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam291_1:
  .quad vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam291
  .quad 1
.globl vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam295_2
vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam295_2:
  .quad vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam295
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam313_2
vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam313_2:
  .quad vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam313
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam322_3
vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam322_3:
  .quad vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam322
  .quad 3
.globl vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam326_2
vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam326_2:
  .quad vuna_Base_x46_Effect_x46_Process_x46_processOpHIOWithHost_lam326
  .quad 2
.globl vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_processFail_2
vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_processFail_2:
  .quad vuna_gv_Base_x46_Effect_x46_Process_x46_processFail
  .quad 2
.globl vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_processErrorOfCode_2
vuna_static_vuna_gv_Base_x46_Effect_x46_Process_x46_processErrorOfCode_2:
  .quad vuna_gv_Base_x46_Effect_x46_Process_x46_processErrorOfCode
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processHostStatus_lam29_2
vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processHostStatus_lam29_2:
  .quad vuna_Base_x46_Effect_x46_Process_x46_processHostStatus_lam29
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processHostStatus_lam28_2
vuna_static_vuna_Base_x46_Effect_x46_Process_x46_processHostStatus_lam28_2:
  .quad vuna_Base_x46_Effect_x46_Process_x46_processHostStatus_lam28
  .quad 2
.globl vuna_static_vuna_gv_Base_x46_Effect_x46_Env_x46_handleEnvHostHost_2
vuna_static_vuna_gv_Base_x46_Effect_x46_Env_x46_handleEnvHostHost_2:
  .quad vuna_gv_Base_x46_Effect_x46_Env_x46_handleEnvHostHost
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Env_x46_handleEnvHostHost_lam81_1
vuna_static_vuna_Base_x46_Effect_x46_Env_x46_handleEnvHostHost_lam81_1:
  .quad vuna_Base_x46_Effect_x46_Env_x46_handleEnvHostHost_lam81
  .quad 1
.globl vuna_static_vuna_gv_Base_x46_Effect_x46_Env_x46_envOpHIOHost_4
vuna_static_vuna_gv_Base_x46_Effect_x46_Env_x46_envOpHIOHost_4:
  .quad vuna_gv_Base_x46_Effect_x46_Env_x46_envOpHIOHost
  .quad 4
.globl vuna_static_vuna_Base_x46_Effect_x46_Env_x46_envOpHIOHost_lam11_2
vuna_static_vuna_Base_x46_Effect_x46_Env_x46_envOpHIOHost_lam11_2:
  .quad vuna_Base_x46_Effect_x46_Env_x46_envOpHIOHost_lam11
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Env_x46_envOpHIOHost_lam20_1
vuna_static_vuna_Base_x46_Effect_x46_Env_x46_envOpHIOHost_lam20_1:
  .quad vuna_Base_x46_Effect_x46_Env_x46_envOpHIOHost_lam20
  .quad 1
.globl vuna_static_vuna_Base_x46_Effect_x46_Env_x46_envOpHIOHost_lam29_2
vuna_static_vuna_Base_x46_Effect_x46_Env_x46_envOpHIOHost_lam29_2:
  .quad vuna_Base_x46_Effect_x46_Env_x46_envOpHIOHost_lam29
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Env_x46_envOpHIOHost_lam38_2
vuna_static_vuna_Base_x46_Effect_x46_Env_x46_envOpHIOHost_lam38_2:
  .quad vuna_Base_x46_Effect_x46_Env_x46_envOpHIOHost_lam38
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Env_x46_envOpHIOHost_lam46_2
vuna_static_vuna_Base_x46_Effect_x46_Env_x46_envOpHIOHost_lam46_2:
  .quad vuna_Base_x46_Effect_x46_Env_x46_envOpHIOHost_lam46
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Env_x46_envOpHIOHost_lam55_2
vuna_static_vuna_Base_x46_Effect_x46_Env_x46_envOpHIOHost_lam55_2:
  .quad vuna_Base_x46_Effect_x46_Env_x46_envOpHIOHost_lam55
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Env_x46_envOpHIOHost_lam63_2
vuna_static_vuna_Base_x46_Effect_x46_Env_x46_envOpHIOHost_lam63_2:
  .quad vuna_Base_x46_Effect_x46_Env_x46_envOpHIOHost_lam63
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Env_x46_envOpHIOHost_lam72_1
vuna_static_vuna_Base_x46_Effect_x46_Env_x46_envOpHIOHost_lam72_1:
  .quad vuna_Base_x46_Effect_x46_Env_x46_envOpHIOHost_lam72
  .quad 1
.globl vuna_static_vuna_gv_Base_x46_Effect_x46_Clock_x46_handleClockHostHost_2
vuna_static_vuna_gv_Base_x46_Effect_x46_Clock_x46_handleClockHostHost_2:
  .quad vuna_gv_Base_x46_Effect_x46_Clock_x46_handleClockHostHost
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Clock_x46_handleClockHostHost_lam40_1
vuna_static_vuna_Base_x46_Effect_x46_Clock_x46_handleClockHostHost_lam40_1:
  .quad vuna_Base_x46_Effect_x46_Clock_x46_handleClockHostHost_lam40
  .quad 1
.globl vuna_static_vuna_gv_Base_x46_Effect_x46_Clock_x46_clockOpHIOHost_4
vuna_static_vuna_gv_Base_x46_Effect_x46_Clock_x46_clockOpHIOHost_4:
  .quad vuna_gv_Base_x46_Effect_x46_Clock_x46_clockOpHIOHost
  .quad 4
.globl vuna_static_vuna_Base_x46_Effect_x46_Clock_x46_clockOpHIOHost_lam5_2
vuna_static_vuna_Base_x46_Effect_x46_Clock_x46_clockOpHIOHost_lam5_2:
  .quad vuna_Base_x46_Effect_x46_Clock_x46_clockOpHIOHost_lam5
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Clock_x46_clockOpHIOHost_lam14_2
vuna_static_vuna_Base_x46_Effect_x46_Clock_x46_clockOpHIOHost_lam14_2:
  .quad vuna_Base_x46_Effect_x46_Clock_x46_clockOpHIOHost_lam14
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Clock_x46_clockOpHIOHost_lam22_2
vuna_static_vuna_Base_x46_Effect_x46_Clock_x46_clockOpHIOHost_lam22_2:
  .quad vuna_Base_x46_Effect_x46_Clock_x46_clockOpHIOHost_lam22
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Clock_x46_clockOpHIOHost_lam31_1
vuna_static_vuna_Base_x46_Effect_x46_Clock_x46_clockOpHIOHost_lam31_1:
  .quad vuna_Base_x46_Effect_x46_Clock_x46_clockOpHIOHost_lam31
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_depKeyOf_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_depKeyOf_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_depKeyOf
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_filePathLe_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_filePathLe_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_filePathLe
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_walkName_lam107_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_walkName_lam107_2:
  .quad vuna_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_walkName_lam107
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_walkName_lam110_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_walkName_lam110_2:
  .quad vuna_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_walkName_lam110
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_walkName_lam113_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_walkName_lam113_2:
  .quad vuna_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_walkName_lam113
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_walkName_lam118_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_walkName_lam118_2:
  .quad vuna_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_walkName_lam118
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_walkName_lam124_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_walkName_lam124_2:
  .quad vuna_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_walkName_lam124
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_walkName_lam135_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_walkName_lam135_2:
  .quad vuna_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_walkName_lam135
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_collectNames_lam100_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_collectNames_lam100_2:
  .quad vuna_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_collectNames_lam100
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_collectDirFiles_lam33_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_collectDirFiles_lam33_2:
  .quad vuna_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_collectDirFiles_lam33
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_collectNames_6
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_collectNames_6:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_collectNames
  .quad 6
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_collectDirFiles_lam54_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_collectDirFiles_lam54_2:
  .quad vuna_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_collectDirFiles_lam54
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_readManifestFile_lam9_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_readManifestFile_lam9_1:
  .quad vuna_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_readManifestFile_lam9
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_readManifestFile_lam17_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_readManifestFile_lam17_2:
  .quad vuna_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_readManifestFile_lam17
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_GitIgnore_x46_ignoreContextAt_2
vuna_static_vuna_gv_Vunac_x46_Base_x46_GitIgnore_x46_ignoreContextAt_2:
  .quad vuna_gv_Vunac_x46_Base_x46_GitIgnore_x46_ignoreContextAt
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_GitIgnore_x46_trimTrailingSlash_1
vuna_static_vuna_gv_Vunac_x46_Base_x46_GitIgnore_x46_trimTrailingSlash_1:
  .quad vuna_gv_Vunac_x46_Base_x46_GitIgnore_x46_trimTrailingSlash
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_GitIgnore_x46_ancestorChain_3
vuna_static_vuna_gv_Vunac_x46_Base_x46_GitIgnore_x46_ancestorChain_3:
  .quad vuna_gv_Vunac_x46_Base_x46_GitIgnore_x46_ancestorChain
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_GitIgnore_x46_loadChain_4
vuna_static_vuna_gv_Vunac_x46_Base_x46_GitIgnore_x46_loadChain_4:
  .quad vuna_gv_Vunac_x46_Base_x46_GitIgnore_x46_loadChain
  .quad 4
.globl vuna_static_vuna_Vunac_x46_Base_x46_GitIgnore_x46_findGitRoot_lam38_2
vuna_static_vuna_Vunac_x46_Base_x46_GitIgnore_x46_findGitRoot_lam38_2:
  .quad vuna_Vunac_x46_Base_x46_GitIgnore_x46_findGitRoot_lam38
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Base_x46_GitIgnore_x46_findGitRoot_lam45_2
vuna_static_vuna_Vunac_x46_Base_x46_GitIgnore_x46_findGitRoot_lam45_2:
  .quad vuna_Vunac_x46_Base_x46_GitIgnore_x46_findGitRoot_lam45
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_GitIgnore_x46_parseGitignoreLine_2
vuna_static_vuna_gv_Vunac_x46_Base_x46_GitIgnore_x46_parseGitignoreLine_2:
  .quad vuna_gv_Vunac_x46_Base_x46_GitIgnore_x46_parseGitignoreLine
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Pkg_x46_encIdentity_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Pkg_x46_encIdentity_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Pkg_x46_encIdentity
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encStr_2
vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encStr_2:
  .quad vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encStr
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Pkg_x46_encStrPair_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Pkg_x46_encStrPair_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Pkg_x46_encStrPair
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Pkg_x46_hashFile_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Pkg_x46_hashFile_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Pkg_x46_hashFile
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Pkg_x46_encFiles_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Pkg_x46_encFiles_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Pkg_x46_encFiles
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Pkg_x46_encFile_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Pkg_x46_encFile_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Canonical_x46_Pkg_x46_encFile
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Base_x46_Encoding_x46_decListHead_lam135_2
vuna_static_vuna_Vunac_x46_Base_x46_Encoding_x46_decListHead_lam135_2:
  .quad vuna_Vunac_x46_Base_x46_Encoding_x46_decListHead_lam135
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Base_x46_Encoding_x46_decMaybe_lam122_2
vuna_static_vuna_Vunac_x46_Base_x46_Encoding_x46_decMaybe_lam122_2:
  .quad vuna_Vunac_x46_Base_x46_Encoding_x46_decMaybe_lam122
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Base_x46_Encoding_x46_decStr_lam94_2
vuna_static_vuna_Vunac_x46_Base_x46_Encoding_x46_decStr_lam94_2:
  .quad vuna_Vunac_x46_Base_x46_Encoding_x46_decStr_lam94
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Base_x46_Encoding_x46_decInt_lam78_2
vuna_static_vuna_Vunac_x46_Base_x46_Encoding_x46_decInt_lam78_2:
  .quad vuna_Vunac_x46_Base_x46_Encoding_x46_decInt_lam78
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Base_x46_Encoding_x46_decInt_lam79_2
vuna_static_vuna_Vunac_x46_Base_x46_Encoding_x46_decInt_lam79_2:
  .quad vuna_Vunac_x46_Base_x46_Encoding_x46_decInt_lam79
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_depOfString_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_depOfString_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_depOfString
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_fvBool_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_fvBool_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_fvBool
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Manifest_x46_boolField_lam242_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Manifest_x46_boolField_lam242_1:
  .quad vuna_Vunac_x46_Frontend_x46_Manifest_x46_boolField_lam242
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_fvInt_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_fvInt_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_fvInt
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Manifest_x46_intField_lam240_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Manifest_x46_intField_lam240_1:
  .quad vuna_Vunac_x46_Frontend_x46_Manifest_x46_intField_lam240
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_fvStringList_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_fvStringList_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_fvStringList
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Manifest_x46_stringListField_lam238_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Manifest_x46_stringListField_lam238_1:
  .quad vuna_Vunac_x46_Frontend_x46_Manifest_x46_stringListField_lam238
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_fvString_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_fvString_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_fvString
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Manifest_x46_stringField_lam236_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Manifest_x46_stringField_lam236_1:
  .quad vuna_Vunac_x46_Frontend_x46_Manifest_x46_stringField_lam236
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Manifest_x46_readField_lam220_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Manifest_x46_readField_lam220_1:
  .quad vuna_Vunac_x46_Frontend_x46_Manifest_x46_readField_lam220
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Manifest_x46_readField_lam219_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Manifest_x46_readField_lam219_1:
  .quad vuna_Vunac_x46_Frontend_x46_Manifest_x46_readField_lam219
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Manifest_x46_readField_lam224_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Manifest_x46_readField_lam224_1:
  .quad vuna_Vunac_x46_Frontend_x46_Manifest_x46_readField_lam224
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Manifest_x46_readField_lam223_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Manifest_x46_readField_lam223_1:
  .quad vuna_Vunac_x46_Frontend_x46_Manifest_x46_readField_lam223
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Manifest_x46_readField_lam228_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Manifest_x46_readField_lam228_1:
  .quad vuna_Vunac_x46_Frontend_x46_Manifest_x46_readField_lam228
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Manifest_x46_readField_lam227_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Manifest_x46_readField_lam227_1:
  .quad vuna_Vunac_x46_Frontend_x46_Manifest_x46_readField_lam227
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Manifest_x46_readField_lam232_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Manifest_x46_readField_lam232_1:
  .quad vuna_Vunac_x46_Frontend_x46_Manifest_x46_readField_lam232
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Manifest_x46_readField_lam231_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Manifest_x46_readField_lam231_1:
  .quad vuna_Vunac_x46_Frontend_x46_Manifest_x46_readField_lam231
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_setAccPath_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_setAccPath_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_setAccPath
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_setAccGit_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_setAccGit_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_setAccGit
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_setAccRev_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_setAccRev_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_setAccRev
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_setAccUrl_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_setAccUrl_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_setAccUrl
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_setAccHash_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_setAccHash_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_setAccHash
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_setAccIdentity_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_setAccIdentity_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_setAccIdentity
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_isDepTableSectionFor_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_isDepTableSectionFor_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Manifest_x46_isDepTableSectionFor
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam554_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam554_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam554
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam556_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam556_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam556
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam555_1
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam555_1:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam555
  .quad 1
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam553_1
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam553_1:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam553
  .quad 1
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam546_1
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam546_1:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_runFsErrorHost_lam546
  .quad 1
.globl vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsErrorRet_1
vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsErrorRet_1:
  .quad vuna_gv_Base_x46_Effect_x46_Fs_x46_fsErrorRet
  .quad 1
.globl vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsErrorOpHR_4
vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsErrorOpHR_4:
  .quad vuna_gv_Base_x46_Effect_x46_Fs_x46_fsErrorOpHR
  .quad 4
.globl vuna_static_vuna_gv_Core_x46_joinEff_1
vuna_static_vuna_gv_Core_x46_joinEff_1:
  .quad vuna_gv_Core_x46_joinEff
  .quad 1
.globl vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_handleFsHostHost_2
vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_handleFsHostHost_2:
  .quad vuna_gv_Base_x46_Effect_x46_Fs_x46_handleFsHostHost
  .quad 2
.globl vuna_static_vuna_gv_Core_x46_handleCoreAtId_7
vuna_static_vuna_gv_Core_x46_handleCoreAtId_7:
  .quad vuna_gv_Core_x46_handleCoreAtId
  .quad 7
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_handleFsHostHost_lam535_1
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_handleFsHostHost_lam535_1:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_handleFsHostHost_lam535
  .quad 1
.globl vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_4
vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_4:
  .quad vuna_gv_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost
  .quad 4
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam65_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam65_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam65
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam74_1
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam74_1:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam74
  .quad 1
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam78_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam78_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam78
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam96_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam96_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam96
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam105_3
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam105_3:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam105
  .quad 3
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam109_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam109_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam109
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam127_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam127_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam127
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam136_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam136_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam136
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam140_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam140_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam140
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam158_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam158_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam158
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam167_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam167_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam167
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam171_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam171_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam171
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam189_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam189_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam189
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam198_1
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam198_1:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam198
  .quad 1
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam202_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam202_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam202
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam220_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam220_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam220
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam229_1
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam229_1:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam229
  .quad 1
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam233_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam233_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam233
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam251_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam251_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam251
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam260_1
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam260_1:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam260
  .quad 1
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam264_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam264_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam264
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam282_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam282_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam282
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam291_1
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam291_1:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam291
  .quad 1
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam295_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam295_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam295
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam313_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam313_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam313
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam322_1
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam322_1:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam322
  .quad 1
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam326_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam326_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam326
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam344_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam344_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam344
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam353_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam353_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam353
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam357_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam357_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam357
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam375_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam375_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam375
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam384_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam384_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam384
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam388_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam388_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam388
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam406_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam406_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam406
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam415_1
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam415_1:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam415
  .quad 1
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam419_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam419_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam419
  .quad 2
.globl vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsFailAt_1
vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsFailAt_1:
  .quad vuna_gv_Base_x46_Effect_x46_Fs_x46_fsFailAt
  .quad 1
.globl vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsErrorOfCode_2
vuna_static_vuna_gv_Base_x46_Effect_x46_Fs_x46_fsErrorOfCode_2:
  .quad vuna_gv_Base_x46_Effect_x46_Fs_x46_fsErrorOfCode
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam442_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam442_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam442
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam451_1
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam451_1:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam451
  .quad 1
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam460_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam460_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam460
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam469_1
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam469_1:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam469
  .quad 1
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam473_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam473_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam473
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam494_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam494_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam494
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam503_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam503_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam503
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam510_1
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam510_1:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam510
  .quad 1
.globl vuna_static_rt_gv_natFromInt_1
vuna_static_rt_gv_natFromInt_1:
  .quad rt_gv_natFromInt
  .quad 1
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam514_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam514_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsOpHIOHost_lam514
  .quad 2
.globl vuna_static_vuna_gv_Base_x46_Effect_x46_Host_x46_hostSync_1
vuna_static_vuna_gv_Base_x46_Effect_x46_Host_x46_hostSync_1:
  .quad vuna_gv_Base_x46_Effect_x46_Host_x46_hostSync
  .quad 1
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsHostStatus_lam59_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsHostStatus_lam59_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsHostStatus_lam59
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsHostStatus_lam58_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_fsHostStatus_lam58_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_fsHostStatus_lam58
  .quad 2
.globl vuna_static_vuna_gv_Core_x46_sendCoreId_5
vuna_static_vuna_gv_Core_x46_sendCoreId_5:
  .quad vuna_gv_Core_x46_sendCoreId
  .quad 5
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_sortEntries_lam32_2
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_sortEntries_lam32_2:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_sortEntries_lam32
  .quad 2
.globl vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_sortEntries_lam33_1
vuna_static_vuna_Base_x46_Effect_x46_Fs_x46_sortEntries_lam33_1:
  .quad vuna_Base_x46_Effect_x46_Fs_x46_sortEntries_lam33
  .quad 1
.globl vuna_static_vuna_gv_Core_x46_raise_1
vuna_static_vuna_gv_Core_x46_raise_1:
  .quad vuna_gv_Core_x46_raise
  .quad 1
.globl vuna_static_vuna_gv_Core_x46_dropEffHead_1
vuna_static_vuna_gv_Core_x46_dropEffHead_1:
  .quad vuna_gv_Core_x46_dropEffHead
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseFixityOrDecl_lam2136_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseFixityOrDecl_lam2136_2:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseFixityOrDecl_lam2136
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseFixityOrDecl_lam2139_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseFixityOrDecl_lam2139_2:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseFixityOrDecl_lam2139
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseFixityOrDecl_lam2142_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseFixityOrDecl_lam2142_2:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseFixityOrDecl_lam2142
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseFixityOrDecl_lam2145_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseFixityOrDecl_lam2145_2:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseFixityOrDecl_lam2145
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseFixityOrDecl_lam2150_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseFixityOrDecl_lam2150_2:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseFixityOrDecl_lam2150
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseFixityOrDecl_lam2155_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseFixityOrDecl_lam2155_2:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseFixityOrDecl_lam2155
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseDecl_lam2130_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseDecl_lam2130_1:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseDecl_lam2130
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseExportDecl_lam2077_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseExportDecl_lam2077_1:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseExportDecl_lam2077
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semCtor_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semCtor_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semCtor
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseCtor_lam1985_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseCtor_lam1985_1:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseCtor_lam1985
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semDecl_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semDecl_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semDecl
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseInstanceDecl_lam1955_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseInstanceDecl_lam1955_1:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseInstanceDecl_lam1955
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semMethod_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semMethod_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semMethod
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseMethodSig_lam1917_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseMethodSig_lam1917_1:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseMethodSig_lam1917
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseClassHead_lam1907_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseClassHead_lam1907_1:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseClassHead_lam1907
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseClassHead_lam1910_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseClassHead_lam1910_2:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseClassHead_lam1910
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseClassParams_lam1895_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseClassParams_lam1895_1:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseClassParams_lam1895
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semField_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semField_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semField
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseField_lam1850_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseField_lam1850_1:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseField_lam1850
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseWhere_lam1790_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseWhere_lam1790_2:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseWhere_lam1790
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseWhereBindings_lam1781_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseWhereBindings_lam1781_2:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseWhereBindings_lam1781
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semParsedDecl_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semParsedDecl_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semParsedDecl
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseOpacityDecl_lam1774_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseOpacityDecl_lam1774_1:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseOpacityDecl_lam1774
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseAxiomExport_lam1735_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseAxiomExport_lam1735_2:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseAxiomExport_lam1735
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semMacroDecl_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semMacroDecl_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semMacroDecl
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semDoStmt_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semDoStmt_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semDoStmt
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semHandleOp_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semHandleOp_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semHandleOp
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semHandleRet_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semHandleRet_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semHandleRet
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseHandleBody_lam1567_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseHandleBody_lam1567_2:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseHandleBody_lam1567
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semAlt_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semAlt_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semAlt
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseLetBindings_lam1492_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseLetBindings_lam1492_2:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseLetBindings_lam1492
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseRecordAssignments_lam1431_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseRecordAssignments_lam1431_2:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseRecordAssignments_lam1431
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semMacroAtom_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semMacroAtom_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semMacroAtom
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseAtom_lam1285_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseAtom_lam1285_2:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseAtom_lam1285
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semExpr_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semExpr_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semExpr
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseBindingDef_lam1156_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseBindingDef_lam1156_2:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseBindingDef_lam1156
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseBindingDef_lam1157_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseBindingDef_lam1157_2:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseBindingDef_lam1157
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semBindingItem_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semBindingItem_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semBindingItem
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semPat_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semPat_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semPat
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_patBinderBindings_lam896_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_patBinderBindings_lam896_1:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_patBinderBindings_lam896
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_patBinderBindings_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_patBinderBindings_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_patBinderBindings
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_bindArrowTok_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_bindArrowTok_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_bindArrowTok
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_handleAlt_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_handleAlt_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_handleAlt
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseDeriving_lam663_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseDeriving_lam663_2:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseDeriving_lam663
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseDeriving_lam660_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseDeriving_lam660_1:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseDeriving_lam660
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseMetricKind_lam619_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseMetricKind_lam619_2:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseMetricKind_lam619
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseMetricKind_lam623_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseMetricKind_lam623_2:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseMetricKind_lam623
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseMetricKind_lam622_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseMetricKind_lam622_2:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseMetricKind_lam622
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseMetricKind_lam632_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseMetricKind_lam632_2:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseMetricKind_lam632
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseMetricKind_lam635_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseMetricKind_lam635_2:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseMetricKind_lam635
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseMetricKind_lam638_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseMetricKind_lam638_1:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseMetricKind_lam638
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_parseHeaderSourceWith_3
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_parseHeaderSourceWith_3:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_parseHeaderSourceWith
  .quad 3
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseHeaderRun_lam589_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseHeaderRun_lam589_2:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseHeaderRun_lam589
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semFixity_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semFixity_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semFixity
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semReexportImport_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semReexportImport_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semReexportImport
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseExportImport_lam450_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseExportImport_lam450_1:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseExportImport_lam450
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseExportImportBody_lam448_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseExportImportBody_lam448_2:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseExportImportBody_lam448
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_qualifyExportItem_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_qualifyExportItem_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_qualifyExportItem
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semModHead_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semModHead_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semModHead
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseModDecl_lam435_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseModDecl_lam435_1:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseModDecl_lam435
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semExportItem_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semExportItem_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semExportItem
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseExportMembers_lam386_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseExportMembers_lam386_1:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseExportMembers_lam386
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseExportMembers_lam385_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseExportMembers_lam385_1:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseExportMembers_lam385
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseExportMembers_lam387_2
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseExportMembers_lam387_2:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseExportMembers_lam387
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseExportMembers_lam380_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseExportMembers_lam380_1:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseExportMembers_lam380
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semImport_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semImport_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semImport
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseImportSpec_lam101_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseImportSpec_lam101_1:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseImportSpec_lam101
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semExportNamespace_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semExportNamespace_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Parser_x46_semExportNamespace
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseExportNamespace_lam71_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Parser_x46_parseExportNamespace_lam71_1:
  .quad vuna_Vunac_x46_Frontend_x46_Parser_x46_parseExportNamespace_lam71
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_modHeadOf_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_modHeadOf_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_modHeadOf
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_importOf_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_importOf_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_importOf
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_fixityOf_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_fixityOf_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_fixityOf
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_macroDeclOf_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_macroDeclOf_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_macroDeclOf
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_declOf_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_declOf_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_declOf
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_exportOf_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_exportOf_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_exportOf
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_reexportsOf_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_reexportsOf_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_reexportsOf
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_opacityOf_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_opacityOf_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_opacityOf
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Cst_x46_fixityFactsOfParts_lam262_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Cst_x46_fixityFactsOfParts_lam262_1:
  .quad vuna_Vunac_x46_Frontend_x46_Cst_x46_fixityFactsOfParts_lam262
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Cst_x46_fixityFactsOfParts_lam263_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Cst_x46_fixityFactsOfParts_lam263_1:
  .quad vuna_Vunac_x46_Frontend_x46_Cst_x46_fixityFactsOfParts_lam263
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Cst_x46_applySurfaceTree_6
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Cst_x46_applySurfaceTree_6:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Cst_x46_applySurfaceTree
  .quad 6
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Cst_x46_tokenSpanOf_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Cst_x46_tokenSpanOf_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Cst_x46_tokenSpanOf
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Cst_x46_nestEvents_lam160_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Cst_x46_nestEvents_lam160_1:
  .quad vuna_Vunac_x46_Frontend_x46_Cst_x46_nestEvents_lam160
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_Cst_x46_nestEvents_lam169_1
vuna_static_vuna_Vunac_x46_Frontend_x46_Cst_x46_nestEvents_lam169_1:
  .quad vuna_Vunac_x46_Frontend_x46_Cst_x46_nestEvents_lam169
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Cst_x46_nodeSpan_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Cst_x46_nodeSpan_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Cst_x46_nodeSpan
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Cst_x46_commentStartsAtOrAfter_2
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Cst_x46_commentStartsAtOrAfter_2:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Cst_x46_commentStartsAtOrAfter
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Dict_x46_tryMatchInst_lam896_1
vuna_static_vuna_Vunac_x46_Elab_x46_Dict_x46_tryMatchInst_lam896_1:
  .quad vuna_Vunac_x46_Elab_x46_Dict_x46_tryMatchInst_lam896
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Dict_x46_tryViaArgs_lam858_1
vuna_static_vuna_Vunac_x46_Elab_x46_Dict_x46_tryViaArgs_lam858_1:
  .quad vuna_Vunac_x46_Elab_x46_Dict_x46_tryViaArgs_lam858
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Dict_x46_finishInstanceSearch_lam810_1
vuna_static_vuna_Vunac_x46_Elab_x46_Dict_x46_finishInstanceSearch_lam810_1:
  .quad vuna_Vunac_x46_Elab_x46_Dict_x46_finishInstanceSearch_lam810
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Dict_x46_instMatchInst_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Dict_x46_instMatchInst_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Dict_x46_instMatchInst
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Dict_x46_dictSolvedAt_3
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Dict_x46_dictSolvedAt_3:
  .quad vuna_gv_Vunac_x46_Elab_x46_Dict_x46_dictSolvedAt
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Dict_x46_labelCandName_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Dict_x46_labelCandName_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Dict_x46_labelCandName
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Dict_x46_labelCandFull_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Dict_x46_labelCandFull_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Dict_x46_labelCandFull
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Dict_x46_isDictFamily_lam1_1
vuna_static_vuna_Vunac_x46_Elab_x46_Dict_x46_isDictFamily_lam1_1:
  .quad vuna_Vunac_x46_Elab_x46_Dict_x46_isDictFamily_lam1
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_isOpaqueRuntimeTyDecl_lam812_1
vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_isOpaqueRuntimeTyDecl_lam812_1:
  .quad vuna_Vunac_x46_Elab_x46_Meta_x46_isOpaqueRuntimeTyDecl_lam812
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Meta_x46_zonkValueOnly_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Meta_x46_zonkValueOnly_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Meta_x46_zonkValueOnly
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Meta_x46_nvarOpaqueCtx_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Meta_x46_nvarOpaqueCtx_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Meta_x46_nvarOpaqueCtx
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Meta_x46_isTypeHeadOpaqueEc_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Meta_x46_isTypeHeadOpaqueEc_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Meta_x46_isTypeHeadOpaqueEc
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_instSignatureRigsIn_lam659_1
vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_instSignatureRigsIn_lam659_1:
  .quad vuna_Vunac_x46_Elab_x46_Meta_x46_instSignatureRigsIn_lam659
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_instSignatureRigsIn_lam660_1
vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_instSignatureRigsIn_lam660_1:
  .quad vuna_Vunac_x46_Elab_x46_Meta_x46_instSignatureRigsIn_lam660
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Meta_x46_insertSigDictsNamed_4
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Meta_x46_insertSigDictsNamed_4:
  .quad vuna_gv_Vunac_x46_Elab_x46_Meta_x46_insertSigDictsNamed
  .quad 4
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Meta_x46_sigDictName_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Meta_x46_sigDictName_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Meta_x46_sigDictName
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Ast_x46_ctorDisplayName_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Ast_x46_ctorDisplayName_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Ast_x46_ctorDisplayName
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_relevantMetas_lam168_1
vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_relevantMetas_lam168_1:
  .quad vuna_Vunac_x46_Elab_x46_Meta_x46_relevantMetas_lam168
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Meta_x46_termMetasAll_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Meta_x46_termMetasAll_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Meta_x46_termMetasAll
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtCtorType_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtCtorType_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtCtorType
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_relevantMetas_lam169_1
vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_relevantMetas_lam169_1:
  .quad vuna_Vunac_x46_Elab_x46_Meta_x46_relevantMetas_lam169
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime_lam131_1
vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime_lam131_1:
  .quad vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime_lam131
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime_lam138_1
vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime_lam138_1:
  .quad vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime_lam138
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime_lam143_1
vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime_lam143_1:
  .quad vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime_lam143
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime_lam148_1
vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime_lam148_1:
  .quad vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime_lam148
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll_lam79_1
vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll_lam79_1:
  .quad vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll_lam79
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll_lam86_1
vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll_lam86_1:
  .quad vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll_lam86
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll_lam89_1
vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll_lam89_1:
  .quad vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll_lam89
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll_lam92_1
vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll_lam92_1:
  .quad vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll_lam92
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Sig_x46_kindOverrideOf_3
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Sig_x46_kindOverrideOf_3:
  .quad vuna_gv_Vunac_x46_Elab_x46_Sig_x46_kindOverrideOf
  .quad 3
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Sig_x46_qualifiedBannedTbl_lam244_1
vuna_static_vuna_Vunac_x46_Elab_x46_Sig_x46_qualifiedBannedTbl_lam244_1:
  .quad vuna_Vunac_x46_Elab_x46_Sig_x46_qualifiedBannedTbl_lam244
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Sig_x46_scanSigOne_3
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Sig_x46_scanSigOne_3:
  .quad vuna_gv_Vunac_x46_Elab_x46_Sig_x46_scanSigOne
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Sig_x46_exprMaxAppArity_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Sig_x46_exprMaxAppArity_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Sig_x46_exprMaxAppArity
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Sig_x46_addMaxAppArity_3
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Sig_x46_addMaxAppArity_3:
  .quad vuna_gv_Vunac_x46_Elab_x46_Sig_x46_addMaxAppArity
  .quad 3
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_AstWalk_x46_patBinders_lam677_1
vuna_static_vuna_Vunac_x46_Frontend_x46_AstWalk_x46_patBinders_lam677_1:
  .quad vuna_Vunac_x46_Frontend_x46_AstWalk_x46_patBinders_lam677
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_AstWalk_x46_patBinders_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_AstWalk_x46_patBinders_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_AstWalk_x46_patBinders
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_AstWalk_x46_mapOneInterpExpr_lam342_1
vuna_static_vuna_Vunac_x46_Frontend_x46_AstWalk_x46_mapOneInterpExpr_lam342_1:
  .quad vuna_Vunac_x46_Frontend_x46_AstWalk_x46_mapOneInterpExpr_lam342
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_AstWalk_x46_mapBindingValueExpr_lam282_1
vuna_static_vuna_Vunac_x46_Frontend_x46_AstWalk_x46_mapBindingValueExpr_lam282_1:
  .quad vuna_Vunac_x46_Frontend_x46_AstWalk_x46_mapBindingValueExpr_lam282
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Frontend_x46_AstWalk_x46_mapBindingValueExpr_lam287_1
vuna_static_vuna_Vunac_x46_Frontend_x46_AstWalk_x46_mapBindingValueExpr_lam287_1:
  .quad vuna_Vunac_x46_Frontend_x46_AstWalk_x46_mapBindingValueExpr_lam287
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_AstWalk_x46_declPats_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_AstWalk_x46_declPats_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_AstWalk_x46_declPats
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_AstWalk_x46_declExprs_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_AstWalk_x46_declExprs_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_AstWalk_x46_declExprs
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Representation_x46_unboxedInfoName_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Representation_x46_unboxedInfoName_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Representation_x46_unboxedInfoName
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedInfoOf_lam179_1
vuna_static_vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedInfoOf_lam179_1:
  .quad vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedInfoOf_lam179
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Representation_x46_unboxedCandName_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Representation_x46_unboxedCandName_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Representation_x46_unboxedCandName
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Representation_x46_unboxedCandidateOfData_2
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Representation_x46_unboxedCandidateOfData_2:
  .quad vuna_gv_Vunac_x46_Elab_x46_Representation_x46_unboxedCandidateOfData
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Representation_x46_ctorKeepFlags_lam1_1
vuna_static_vuna_Vunac_x46_Elab_x46_Representation_x46_ctorKeepFlags_lam1_1:
  .quad vuna_Vunac_x46_Elab_x46_Representation_x46_ctorKeepFlags_lam1
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtInstSym_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtInstSym_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtInstSym
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_dataCtorPairs_1
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_dataCtorPairs_1:
  .quad vuna_gv_Vunac_x46_Elab_x46_Types_x46_dataCtorPairs
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Types_x46_dataCtorPairs_lam245_1
vuna_static_vuna_Vunac_x46_Elab_x46_Types_x46_dataCtorPairs_lam245_1:
  .quad vuna_Vunac_x46_Elab_x46_Types_x46_dataCtorPairs_lam245
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_Types_x46_ctorFamilyEntryOf_lam243_1
vuna_static_vuna_Vunac_x46_Elab_x46_Types_x46_ctorFamilyEntryOf_lam243_1:
  .quad vuna_Vunac_x46_Elab_x46_Types_x46_ctorFamilyEntryOf_lam243
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_refineValue_3
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_refineValue_3:
  .quad vuna_gv_Vunac_x46_Elab_x46_Types_x46_refineValue
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_refineAlt_3
vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_refineAlt_3:
  .quad vuna_gv_Vunac_x46_Elab_x46_Types_x46_refineAlt
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Ast_x46__declCtors_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Ast_x46__declCtors_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Ast_x46__declCtors
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Ast_x46_classMethodName_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Ast_x46_classMethodName_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Ast_x46_classMethodName
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Ast_x46_ctorName_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Ast_x46_ctorName_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Ast_x46_ctorName
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Ast_x46_declTypeNames_1
vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Ast_x46_declTypeNames_1:
  .quad vuna_gv_Vunac_x46_Frontend_x46_Ast_x46_declTypeNames
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Hash_x46_hex8_1
vuna_static_vuna_gv_Vunac_x46_Base_x46_Hash_x46_hex8_1:
  .quad vuna_gv_Vunac_x46_Base_x46_Hash_x46_hex8
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Base_x46_Hash_x46_digestInt_lam1_2
vuna_static_vuna_Vunac_x46_Base_x46_Hash_x46_digestInt_lam1_2:
  .quad vuna_Vunac_x46_Base_x46_Hash_x46_digestInt_lam1
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinNames_lam90_1
vuna_static_vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinNames_lam90_1:
  .quad vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinNames_lam90
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_internalValueGlobals_lam89_1
vuna_static_vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_internalValueGlobals_lam89_1:
  .quad vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_internalValueGlobals_lam89
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinValueGlobals_lam88_1
vuna_static_vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinValueGlobals_lam88_1:
  .quad vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinValueGlobals_lam88
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinTypeGlobals_lam86_1
vuna_static_vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinTypeGlobals_lam86_1:
  .quad vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinTypeGlobals_lam86
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinTypeGlobals_lam87_1
vuna_static_vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinTypeGlobals_lam87_1:
  .quad vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinTypeGlobals_lam87
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Core_x46_Term_x46_metaAt_3
vuna_static_vuna_gv_Vunac_x46_Core_x46_Term_x46_metaAt_3:
  .quad vuna_gv_Vunac_x46_Core_x46_Term_x46_metaAt
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Core_x46_Eval_x46_tblSolvedWith_4
vuna_static_vuna_gv_Vunac_x46_Core_x46_Eval_x46_tblSolvedWith_4:
  .quad vuna_gv_Vunac_x46_Core_x46_Eval_x46_tblSolvedWith
  .quad 4
.globl vuna_static_vuna_gv_Vunac_x46_Core_x46_Eval_x46_quoteWith_3
vuna_static_vuna_gv_Vunac_x46_Core_x46_Eval_x46_quoteWith_3:
  .quad vuna_gv_Vunac_x46_Core_x46_Eval_x46_quoteWith
  .quad 3
.globl vuna_static_vuna_gv_Vunac_x46_Core_x46_Eval_x46_applyTermSpineWith_3
vuna_static_vuna_gv_Vunac_x46_Core_x46_Eval_x46_applyTermSpineWith_3:
  .quad vuna_gv_Vunac_x46_Core_x46_Eval_x46_applyTermSpineWith
  .quad 3
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1032_2
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1032_2:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1032
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1035_2
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1035_2:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1035
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1038_2
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1038_2:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1038
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1043_2
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1043_2:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1043
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1046_2
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1046_2:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1046
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1049_2
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1049_2:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1049
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1052_2
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1052_2:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1052
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1055_2
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1055_2:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1055
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1058_2
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1058_2:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1058
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1061_2
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1061_2:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1061
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1064_2
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1064_2:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1064
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1067_1
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1067_1:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1067
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1070_1
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1070_1:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1070
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1073_1
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1073_1:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1073
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1076_1
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1076_1:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1076
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1079_2
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1079_2:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1079
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1082_2
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1082_2:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1082
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1087_2
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1087_2:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1087
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1092_1
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1092_1:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1092
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1095_1
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1095_1:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1095
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1098_1
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1098_1:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1098
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1101_1
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1101_1:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1101
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1108_1
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1108_1:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1108
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1111_2
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1111_2:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1111
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1120_2
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1120_2:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1120
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1129_2
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1129_2:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1129
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1138_1
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1138_1:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1138
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1153_2
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1153_2:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1153
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1156_2
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1156_2:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1156
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1159_2
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1159_2:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1159
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1162_2
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1162_2:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1162
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1165_2
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1165_2:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1165
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1168_2
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1168_2:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1168
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1171_2
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1171_2:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1171
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1174_2
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1174_2:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1174
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1177_2
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1177_2:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1177
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1180_2
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1180_2:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1180
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1215_1
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1215_1:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1215
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1240_2
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1240_2:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1240
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1243_2
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1243_2:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1243
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1246_2
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1246_2:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1246
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1249_1
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1249_1:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1249
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1252_2
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1252_2:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1252
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1255_2
vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1255_2:
  .quad vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1255
  .quad 2
.globl vuna_static_vuna_gv_Core_x46_effPrim_1
vuna_static_vuna_gv_Core_x46_effPrim_1:
  .quad vuna_gv_Core_x46_effPrim
  .quad 1
.globl vuna_static_vuna_gv_Base_x46_Effect_x46_Core_x46_finally_2
vuna_static_vuna_gv_Base_x46_Effect_x46_Core_x46_finally_2:
  .quad vuna_gv_Base_x46_Effect_x46_Core_x46_finally
  .quad 2
.globl vuna_static_vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam6_1
vuna_static_vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam6_1:
  .quad vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsSpanEff_lam6
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Core_x46_Term_x46_negativeVarAt_2
vuna_static_vuna_gv_Vunac_x46_Core_x46_Term_x46_negativeVarAt_2:
  .quad vuna_gv_Vunac_x46_Core_x46_Term_x46_negativeVarAt
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Core_x46_Term_x46_substMetasAlt_4
vuna_static_vuna_gv_Vunac_x46_Core_x46_Term_x46_substMetasAlt_4:
  .quad vuna_gv_Vunac_x46_Core_x46_Term_x46_substMetasAlt
  .quad 4
.globl vuna_static_vuna_gv_Vunac_x46_Core_x46_Term_x46_binderOfPair_1
vuna_static_vuna_gv_Vunac_x46_Core_x46_Term_x46_binderOfPair_1:
  .quad vuna_gv_Vunac_x46_Core_x46_Term_x46_binderOfPair
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Core_x46_Term_x46_binderPair_1
vuna_static_vuna_gv_Vunac_x46_Core_x46_Term_x46_binderPair_1:
  .quad vuna_gv_Vunac_x46_Core_x46_Term_x46_binderPair
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Core_x46_Term_x46_noArgRigs_lam84_1
vuna_static_vuna_Vunac_x46_Core_x46_Term_x46_noArgRigs_lam84_1:
  .quad vuna_Vunac_x46_Core_x46_Term_x46_noArgRigs_lam84
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Model_x46_irDefName_1
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Model_x46_irDefName_1:
  .quad vuna_gv_Vuna_x46_Ir_x46_Model_x46_irDefName
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Analysis_x46_reachableDefsByRefs_lam444_1
vuna_static_vuna_Vuna_x46_Ir_x46_Analysis_x46_reachableDefsByRefs_lam444_1:
  .quad vuna_Vuna_x46_Ir_x46_Analysis_x46_reachableDefsByRefs_lam444
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irGlobalsOf_1
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irGlobalsOf_1:
  .quad vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irGlobalsOf
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_globalsOfAlt_1
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_globalsOfAlt_1:
  .quad vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_globalsOfAlt
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_globalsOfField_1
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_globalsOfField_1:
  .quad vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_globalsOfField
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irFloatLitsOf_1
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irFloatLitsOf_1:
  .quad vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irFloatLitsOf
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_floatsOfAlt_1
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_floatsOfAlt_1:
  .quad vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_floatsOfAlt
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_floatsOfField_1
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_floatsOfField_1:
  .quad vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_floatsOfField
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irStringsOf_1
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irStringsOf_1:
  .quad vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irStringsOf
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irStringsOfAlt_1
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irStringsOfAlt_1:
  .quad vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irStringsOfAlt
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irStringsOfField_1
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irStringsOfField_1:
  .quad vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irStringsOfField
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Analysis_x46_reachableDefs_lam247_1
vuna_static_vuna_Vuna_x46_Ir_x46_Analysis_x46_reachableDefs_lam247_1:
  .quad vuna_Vuna_x46_Ir_x46_Analysis_x46_reachableDefs_lam247
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Analysis_x46_orderGroups_lam212_1
vuna_static_vuna_Vuna_x46_Ir_x46_Analysis_x46_orderGroups_lam212_1:
  .quad vuna_Vuna_x46_Ir_x46_Analysis_x46_orderGroups_lam212
  .quad 1
.globl vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_neighborsOf_2
vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_neighborsOf_2:
  .quad vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_neighborsOf
  .quad 2
.globl vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf_1
vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf_1:
  .quad vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Sym_x46_symTbl_lam42_1
vuna_static_vuna_Vuna_x46_Ir_x46_Sym_x46_symTbl_lam42_1:
  .quad vuna_Vuna_x46_Ir_x46_Sym_x46_symTbl_lam42
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Sym_x46_irRtMachineSyms_lam1_1
vuna_static_vuna_Vuna_x46_Ir_x46_Sym_x46_irRtMachineSyms_lam1_1:
  .quad vuna_Vuna_x46_Ir_x46_Sym_x46_irRtMachineSyms_lam1
  .quad 1
.globl vuna_static_vuna_Vuna_x46_Ir_x46_Sym_x46_irRtContractSyms_lam0_1
vuna_static_vuna_Vuna_x46_Ir_x46_Sym_x46_irRtContractSyms_lam0_1:
  .quad vuna_Vuna_x46_Ir_x46_Sym_x46_irRtContractSyms_lam0
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgAll_lam0_1
vuna_static_vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgAll_lam0_1:
  .quad vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgAll_lam0
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldAll_lam0_1
vuna_static_vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldAll_lam0_1:
  .quad vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldAll_lam0
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_psAll_lam328_1
vuna_static_vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_psAll_lam328_1:
  .quad vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_psAll_lam328
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexAll_lam291_1
vuna_static_vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexAll_lam291_1:
  .quad vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexAll_lam291
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAll_lam409_1
vuna_static_vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAll_lam409_1:
  .quad vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAll_lam409
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnAll_lam341_1
vuna_static_vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnAll_lam341_1:
  .quad vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnAll_lam341
  .quad 1
.globl vuna_static_vuna_Vunac_x46_Base_x46_Intrinsics_x46_intrinsicTbl_lam134_1
vuna_static_vuna_Vunac_x46_Base_x46_Intrinsics_x46_intrinsicTbl_lam134_1:
  .quad vuna_Vunac_x46_Base_x46_Intrinsics_x46_intrinsicTbl_lam134
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Intrinsics_x46_intrinsicName_1
vuna_static_vuna_gv_Vunac_x46_Base_x46_Intrinsics_x46_intrinsicName_1:
  .quad vuna_gv_Vunac_x46_Base_x46_Intrinsics_x46_intrinsicName
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Intrinsics_x46_lastSegment_1
vuna_static_vuna_gv_Vunac_x46_Base_x46_Intrinsics_x46_lastSegment_1:
  .quad vuna_gv_Vunac_x46_Base_x46_Intrinsics_x46_lastSegment
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Intrinsics_x46_typeIntrinsicCtorName_1
vuna_static_vuna_gv_Vunac_x46_Base_x46_Intrinsics_x46_typeIntrinsicCtorName_1:
  .quad vuna_gv_Vunac_x46_Base_x46_Intrinsics_x46_typeIntrinsicCtorName
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Intrinsics_x46_effectRuntimeNames_1
vuna_static_vuna_gv_Vunac_x46_Base_x46_Intrinsics_x46_effectRuntimeNames_1:
  .quad vuna_gv_Vunac_x46_Base_x46_Intrinsics_x46_effectRuntimeNames
  .quad 1
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Intrinsics_x46_builtinEffectOf_1
vuna_static_vuna_gv_Vunac_x46_Base_x46_Intrinsics_x46_builtinEffectOf_1:
  .quad vuna_gv_Vunac_x46_Base_x46_Intrinsics_x46_builtinEffectOf
  .quad 1
.globl vuna_static_vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam219_1
vuna_static_vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam219_1:
  .quad vuna_Base_x46_Effect_x46_Core_x46_machineScoped_lam219
  .quad 1
.globl vuna_static_vuna_gv_Base_x46_Effect_x46_Core_x46_frameKOuter_1
vuna_static_vuna_gv_Base_x46_Effect_x46_Core_x46_frameKOuter_1:
  .quad vuna_gv_Base_x46_Effect_x46_Core_x46_frameKOuter
  .quad 1
.globl vuna_static_vuna_gv_Base_x46_Effect_x46_Core_x46_bracket_3
vuna_static_vuna_gv_Base_x46_Effect_x46_Core_x46_bracket_3:
  .quad vuna_gv_Base_x46_Effect_x46_Core_x46_bracket
  .quad 3
.globl vuna_static_vuna_Base_x46_Effect_x46_Core_x46_finally_lam49_1
vuna_static_vuna_Base_x46_Effect_x46_Core_x46_finally_lam49_1:
  .quad vuna_Base_x46_Effect_x46_Core_x46_finally_lam49
  .quad 1
.globl vuna_static_vuna_Base_x46_Effect_x46_Core_x46_popCleanup_lam2_2
vuna_static_vuna_Base_x46_Effect_x46_Core_x46_popCleanup_lam2_2:
  .quad vuna_Base_x46_Effect_x46_Core_x46_popCleanup_lam2
  .quad 2
.globl vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_withLabelFileIfEmpty_2
vuna_static_vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_withLabelFileIfEmpty_2:
  .quad vuna_gv_Vunac_x46_Base_x46_Diagnostic_x46_withLabelFileIfEmpty
  .quad 2
.globl vuna_static_rt_gv_intFromFloat_1
vuna_static_rt_gv_intFromFloat_1:
  .quad rt_gv_intFromFloat
  .quad 1
.globl vuna_static_rt_gv_floatFromInt_1
vuna_static_rt_gv_floatFromInt_1:
  .quad rt_gv_floatFromInt
  .quad 1
.globl vuna_static_vuna_Hashable_6a959e8f52297980_Core_x36_46_x36_String_lam639_1
vuna_static_vuna_Hashable_6a959e8f52297980_Core_x36_46_x36_String_lam639_1:
  .quad vuna_Hashable_6a959e8f52297980_Core_x36_46_x36_String_lam639
  .quad 1
.globl vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_MetricKindTag_lam573_2
vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_MetricKindTag_lam573_2:
  .quad vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_MetricKindTag_lam573
  .quad 2
.globl vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_MetricKindTag_lam598_2
vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_MetricKindTag_lam598_2:
  .quad vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_MetricKindTag_lam598
  .quad 2
.globl vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DeclTag_lam499_2
vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DeclTag_lam499_2:
  .quad vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DeclTag_lam499
  .quad 2
.globl vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DeclTag_lam536_2
vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DeclTag_lam536_2:
  .quad vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DeclTag_lam536
  .quad 2
.globl vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag_lam377_2
vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag_lam377_2:
  .quad vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag_lam377
  .quad 2
.globl vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag_lam438_2
vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag_lam438_2:
  .quad vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag_lam438
  .quad 2
.globl vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindSigTag_lam359_2
vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindSigTag_lam359_2:
  .quad vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindSigTag_lam359
  .quad 2
.globl vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindSigTag_lam368_2
vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindSigTag_lam368_2:
  .quad vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindSigTag_lam368
  .quad 2
.globl vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindingValueTag_lam341_2
vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindingValueTag_lam341_2:
  .quad vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindingValueTag_lam341
  .quad 2
.globl vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindingValueTag_lam350_2
vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindingValueTag_lam350_2:
  .quad vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindingValueTag_lam350
  .quad 2
.globl vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DoStmtTag_lam315_2
vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DoStmtTag_lam315_2:
  .quad vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DoStmtTag_lam315
  .quad 2
.globl vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DoStmtTag_lam328_2
vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DoStmtTag_lam328_2:
  .quad vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DoStmtTag_lam328
  .quad 2
.globl vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_PatTag_lam257_2
vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_PatTag_lam257_2:
  .quad vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_PatTag_lam257
  .quad 2
.globl vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_PatTag_lam286_2
vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_PatTag_lam286_2:
  .quad vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_PatTag_lam286
  .quad 2
.globl vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_InterpPartTag_lam239_2
vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_InterpPartTag_lam239_2:
  .quad vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_InterpPartTag_lam239
  .quad 2
.globl vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_InterpPartTag_lam248_2
vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_InterpPartTag_lam248_2:
  .quad vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_InterpPartTag_lam248
  .quad 2
.globl vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DataStyleTag_lam221_2
vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DataStyleTag_lam221_2:
  .quad vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DataStyleTag_lam221
  .quad 2
.globl vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DataStyleTag_lam230_2
vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DataStyleTag_lam230_2:
  .quad vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DataStyleTag_lam230
  .quad 2
.globl vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DataKindTag_lam203_2
vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DataKindTag_lam203_2:
  .quad vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DataKindTag_lam203
  .quad 2
.globl vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DataKindTag_lam212_2
vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DataKindTag_lam212_2:
  .quad vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DataKindTag_lam212
  .quad 2
.globl vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_QtyTag_lam177_2
vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_QtyTag_lam177_2:
  .quad vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_QtyTag_lam177
  .quad 2
.globl vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_QtyTag_lam190_2
vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_QtyTag_lam190_2:
  .quad vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_QtyTag_lam190
  .quad 2
.globl vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Base_x36_46_x36_SkipDir_x36_46_x36_SkipRole_lam143_2
vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Base_x36_46_x36_SkipDir_x36_46_x36_SkipRole_lam143_2:
  .quad vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Base_x36_46_x36_SkipDir_x36_46_x36_SkipRole_lam143
  .quad 2
.globl vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Base_x36_46_x36_SkipDir_x36_46_x36_SkipRole_lam160_2
vuna_static_vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Base_x36_46_x36_SkipDir_x36_46_x36_SkipRole_lam160_2:
  .quad vuna_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Base_x36_46_x36_SkipDir_x36_46_x36_SkipRole_lam160
  .quad 2
.globl vuna_static_vuna_Applicative_e2e0552ca939fe75_Vunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check_lam120_1
vuna_static_vuna_Applicative_e2e0552ca939fe75_Vunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check_lam120_1:
  .quad vuna_Applicative_e2e0552ca939fe75_Vunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check_lam120
  .quad 1
.globl vuna_static_vuna_Applicative_e2e0552ca939fe75_Vunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check_lam121_2
vuna_static_vuna_Applicative_e2e0552ca939fe75_Vunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check_lam121_2:
  .quad vuna_Applicative_e2e0552ca939fe75_Vunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check_lam121
  .quad 2
.globl vuna_static_vuna_Applicative_e2e0552ca939fe75_Vunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check_lam132_3
vuna_static_vuna_Applicative_e2e0552ca939fe75_Vunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check_lam132_3:
  .quad vuna_Applicative_e2e0552ca939fe75_Vunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check_lam132
  .quad 3
.globl vuna_static_vuna_Monad_5e9a06959043f60e_Vunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check_lam113_2
vuna_static_vuna_Monad_5e9a06959043f60e_Vunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check_lam113_2:
  .quad vuna_Monad_5e9a06959043f60e_Vunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check_lam113
  .quad 2
.globl vuna_static_vuna_Ord_a2c7c5ae522c2e5b_Core_x36_46_x36_String_lam109_2
vuna_static_vuna_Ord_a2c7c5ae522c2e5b_Core_x36_46_x36_String_lam109_2:
  .quad vuna_Ord_a2c7c5ae522c2e5b_Core_x36_46_x36_String_lam109
  .quad 2
.globl vuna_static_vuna_Ord_a2c7c5ae522c2e5b_Core_x36_46_x36_String_lam110_2
vuna_static_vuna_Ord_a2c7c5ae522c2e5b_Core_x36_46_x36_String_lam110_2:
  .quad vuna_Ord_a2c7c5ae522c2e5b_Core_x36_46_x36_String_lam110
  .quad 2
.globl vuna_static_vuna_Ord_a2c7c5ae522c2e5b_Core_x36_46_x36_String_lam111_2
vuna_static_vuna_Ord_a2c7c5ae522c2e5b_Core_x36_46_x36_String_lam111_2:
  .quad vuna_Ord_a2c7c5ae522c2e5b_Core_x36_46_x36_String_lam111
  .quad 2
.globl vuna_static_vuna_Ord_a2c7c5ae522c2e5b_Core_x36_46_x36_String_lam112_2
vuna_static_vuna_Ord_a2c7c5ae522c2e5b_Core_x36_46_x36_String_lam112_2:
  .quad vuna_Ord_a2c7c5ae522c2e5b_Core_x36_46_x36_String_lam112
  .quad 2
.globl vuna_static_vuna_Eq_e3b81211eb806eeb_Core_x36_46_x36_String_lam107_2
vuna_static_vuna_Eq_e3b81211eb806eeb_Core_x36_46_x36_String_lam107_2:
  .quad vuna_Eq_e3b81211eb806eeb_Core_x36_46_x36_String_lam107
  .quad 2
.globl vuna_static_vuna_Eq_e3b81211eb806eeb_Core_x36_46_x36_String_lam108_2
vuna_static_vuna_Eq_e3b81211eb806eeb_Core_x36_46_x36_String_lam108_2:
  .quad vuna_Eq_e3b81211eb806eeb_Core_x36_46_x36_String_lam108
  .quad 2
.globl vuna_static_vuna_Num_2439e30f660c6628_Core_x36_46_x36_Nat_lam77_2
vuna_static_vuna_Num_2439e30f660c6628_Core_x36_46_x36_Nat_lam77_2:
  .quad vuna_Num_2439e30f660c6628_Core_x36_46_x36_Nat_lam77
  .quad 2
.globl vuna_static_vuna_Num_2439e30f660c6628_Core_x36_46_x36_Nat_lam79_2
vuna_static_vuna_Num_2439e30f660c6628_Core_x36_46_x36_Nat_lam79_2:
  .quad vuna_Num_2439e30f660c6628_Core_x36_46_x36_Nat_lam79
  .quad 2
.globl vuna_static_vuna_Num_2439e30f660c6628_Core_x36_46_x36_Nat_lam80_2
vuna_static_vuna_Num_2439e30f660c6628_Core_x36_46_x36_Nat_lam80_2:
  .quad vuna_Num_2439e30f660c6628_Core_x36_46_x36_Nat_lam80
  .quad 2
.globl vuna_static_vuna_Num_2439e30f660c6628_Core_x36_46_x36_Nat_lam81_2
vuna_static_vuna_Num_2439e30f660c6628_Core_x36_46_x36_Nat_lam81_2:
  .quad vuna_Num_2439e30f660c6628_Core_x36_46_x36_Nat_lam81
  .quad 2
.globl vuna_static_vuna_Applicative_e2e0552ca939fe75_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_lam35_1
vuna_static_vuna_Applicative_e2e0552ca939fe75_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_lam35_1:
  .quad vuna_Applicative_e2e0552ca939fe75_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_lam35
  .quad 1
.globl vuna_static_vuna_Applicative_e2e0552ca939fe75_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_lam36_2
vuna_static_vuna_Applicative_e2e0552ca939fe75_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_lam36_2:
  .quad vuna_Applicative_e2e0552ca939fe75_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_lam36
  .quad 2
.globl vuna_static_vuna_Applicative_e2e0552ca939fe75_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_lam47_3
vuna_static_vuna_Applicative_e2e0552ca939fe75_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_lam47_3:
  .quad vuna_Applicative_e2e0552ca939fe75_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_lam47
  .quad 3
.globl vuna_static_vuna_Monad_5e9a06959043f60e_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_lam28_2
vuna_static_vuna_Monad_5e9a06959043f60e_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_lam28_2:
  .quad vuna_Monad_5e9a06959043f60e_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_lam28
  .quad 2
.globl vuna_static_vuna_Functor_1585bd5821564ec3_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_lam21_2
vuna_static_vuna_Functor_1585bd5821564ec3_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_lam21_2:
  .quad vuna_Functor_1585bd5821564ec3_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_lam21
  .quad 2
.globl vuna_static_vuna_Hashable_6a959e8f52297980_Core_x36_46_x36_Int_lam20_1
vuna_static_vuna_Hashable_6a959e8f52297980_Core_x36_46_x36_Int_lam20_1:
  .quad vuna_Hashable_6a959e8f52297980_Core_x36_46_x36_Int_lam20
  .quad 1
.globl vuna_static_vuna_Eq_e3b81211eb806eeb_Core_x36_46_x36_Bool_lam14_2
vuna_static_vuna_Eq_e3b81211eb806eeb_Core_x36_46_x36_Bool_lam14_2:
  .quad vuna_Eq_e3b81211eb806eeb_Core_x36_46_x36_Bool_lam14
  .quad 2
.globl vuna_static_vuna_Eq_e3b81211eb806eeb_Core_x36_46_x36_Bool_lam17_2
vuna_static_vuna_Eq_e3b81211eb806eeb_Core_x36_46_x36_Bool_lam17_2:
  .quad vuna_Eq_e3b81211eb806eeb_Core_x36_46_x36_Bool_lam17
  .quad 2
.globl vuna_static_vuna_Core_x46_runMain_lam58_1
vuna_static_vuna_Core_x46_runMain_lam58_1:
  .quad vuna_Core_x46_runMain_lam58
  .quad 1
.globl vuna_static_vuna_Core_x46_runEff_lam54_1
vuna_static_vuna_Core_x46_runEff_lam54_1:
  .quad vuna_Core_x46_runEff_lam54
  .quad 1
.globl vuna_static_vuna_Interp_cb964ee77653e38e_Core_x36_46_x36_String_lam7_1
vuna_static_vuna_Interp_cb964ee77653e38e_Core_x36_46_x36_String_lam7_1:
  .quad vuna_Interp_cb964ee77653e38e_Core_x36_46_x36_String_lam7
  .quad 1
.globl vuna_static_vuna_Ord_a2c7c5ae522c2e5b_Core_x36_46_x36_Int_lam3_2
vuna_static_vuna_Ord_a2c7c5ae522c2e5b_Core_x36_46_x36_Int_lam3_2:
  .quad vuna_Ord_a2c7c5ae522c2e5b_Core_x36_46_x36_Int_lam3
  .quad 2
.globl vuna_static_vuna_Ord_a2c7c5ae522c2e5b_Core_x36_46_x36_Int_lam4_2
vuna_static_vuna_Ord_a2c7c5ae522c2e5b_Core_x36_46_x36_Int_lam4_2:
  .quad vuna_Ord_a2c7c5ae522c2e5b_Core_x36_46_x36_Int_lam4
  .quad 2
.globl vuna_static_vuna_Ord_a2c7c5ae522c2e5b_Core_x36_46_x36_Int_lam5_2
vuna_static_vuna_Ord_a2c7c5ae522c2e5b_Core_x36_46_x36_Int_lam5_2:
  .quad vuna_Ord_a2c7c5ae522c2e5b_Core_x36_46_x36_Int_lam5
  .quad 2
.globl vuna_static_vuna_Ord_a2c7c5ae522c2e5b_Core_x36_46_x36_Int_lam6_2
vuna_static_vuna_Ord_a2c7c5ae522c2e5b_Core_x36_46_x36_Int_lam6_2:
  .quad vuna_Ord_a2c7c5ae522c2e5b_Core_x36_46_x36_Int_lam6
  .quad 2
.globl vuna_static_vuna_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int_lam1_2
vuna_static_vuna_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int_lam1_2:
  .quad vuna_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int_lam1
  .quad 2
.globl vuna_static_vuna_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int_lam2_2
vuna_static_vuna_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int_lam2_2:
  .quad vuna_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int_lam2
  .quad 2
.globl vuna_static_vuna_Show_3e145ddacaf73fcb_Core_x36_46_x36_Int_lam0_1
vuna_static_vuna_Show_3e145ddacaf73fcb_Core_x36_46_x36_Int_lam0_1:
  .quad vuna_Show_3e145ddacaf73fcb_Core_x36_46_x36_Int_lam0
  .quad 1
.section .bss
.globl rt_heap_seg
.align 8
rt_heap_seg:
  .zero 48
.globl rt_heap
.align 16
rt_heap:
  .zero 1048576
.globl rt_heap_end
rt_heap_end:
.globl rt_heap_cards
.align 8
rt_heap_cards:
  .zero 2048
.globl rt_heap_ptr
.align 8
rt_heap_ptr:
  .zero 8
.globl rt_arena_end
.align 8
rt_arena_end:
  .zero 8
.globl rt_segs
.align 8
rt_segs:
  .zero 8
.globl rt_cur_seg
.align 8
rt_cur_seg:
  .zero 8
.globl rt_free_tbl
.align 8
rt_free_tbl:
  .zero 256
.globl rt_huge_free
.align 8
rt_huge_free:
  .zero 8
.globl rt_stack_top
.align 8
rt_stack_top:
  .zero 8
.globl rt_alloc_sites_ptr
.align 8
rt_alloc_sites_ptr:
  .zero 8
.globl rt_alloc_fast_mode
.align 8
rt_alloc_fast_mode:
  .zero 8
.globl rt_alloc_owner
.align 8
rt_alloc_owner:
  .zero 8
.globl rt_zero_ctor
.align 8
rt_zero_ctor:
  .zero 8
.globl rt_argc
.align 8
rt_argc:
  .zero 8
.globl rt_argv
.align 8
rt_argv:
  .zero 8
.globl rt_envp
.align 8
rt_envp:
  .zero 8
.globl rt_vdso_clock
.align 8
rt_vdso_clock:
  .zero 8
.globl rt_child_pids
.align 8
rt_child_pids:
  .zero 512
.globl rt_child_count
.align 8
rt_child_count:
  .zero 8
.globl rt_child_lock
.align 8
rt_child_lock:
  .zero 8
.globl rt_session_pids
.align 8
rt_session_pids:
  .zero 512
.globl rt_session_rfds
.align 8
rt_session_rfds:
  .zero 512
.globl rt_session_wfds
.align 8
rt_session_wfds:
  .zero 512
.globl rt_timeout_armed
.align 8
rt_timeout_armed:
  .zero 8
.globl rt_sigalrm_set
.align 8
rt_sigalrm_set:
  .zero 8
.globl rt_mem_limit
.align 8
rt_mem_limit:
  .zero 8
.globl rt_cpus
.align 8
rt_cpus:
  .zero 8
.globl rt_sigact
.align 8
rt_sigact:
  .zero 32
.globl rt_itimer
.align 8
rt_itimer:
  .zero 32
.globl rt_cpu_cur
.align 16
rt_cpu_cur:
  .zero 128
.globl rt_cpu_new
.align 16
rt_cpu_new:
  .zero 128
.globl rt_cg_buf
.align 8
rt_cg_buf:
  .zero 64
.globl rt_thread_count
.align 8
rt_thread_count:
  .zero 8
.globl rt_thread_stack_bytes
.align 8
rt_thread_stack_bytes:
  .zero 8
.globl rt_heap_lock
.align 8
rt_heap_lock:
  .zero 8
.globl rt_main_tcb
.align 16
rt_main_tcb:
  .zero 128
.globl rt_thread_tab
.align 8
rt_thread_tab:
  .zero 32768
.globl rt_live_threads
.align 8
rt_live_threads:
  .zero 8
.globl rt_parked_threads
.align 8
rt_parked_threads:
  .zero 8
.globl rt_thread_hi
.align 8
rt_thread_hi:
  .zero 8
.globl rt_thread_event
.align 8
rt_thread_event:
  .zero 8
.globl rt_gc_requested
.align 8
rt_gc_requested:
  .zero 8
.globl rt_gc_epoch
.align 8
rt_gc_epoch:
  .zero 8
.globl rt_scratch_needed
.align 8
rt_scratch_needed:
  .zero 8
.globl rt_dead_stacks
.align 8
rt_dead_stacks:
  .zero 98304
.globl rt_dead_count
.align 8
rt_dead_count:
  .zero 8
.globl rt_dead_lock
.align 8
rt_dead_lock:
  .zero 8
.globl rt_fiber_stages
.align 8
rt_fiber_stages:
  .zero 64
.globl rt_fiber_iters
.align 8
rt_fiber_iters:
  .zero 8
.globl rt_fiber_count
.align 8
rt_fiber_count:
  .zero 8
.globl rt_fiber_alloc0
.align 8
rt_fiber_alloc0:
  .zero 8
.globl rt_fiber_phase
.align 8
rt_fiber_phase:
  .zero 8
.globl rt_fiber_op
.align 8
rt_fiber_op:
  .zero 8
.globl rt_fiber_result
.align 8
rt_fiber_result:
  .zero 8
.globl rt_fiber_acc
.align 8
rt_fiber_acc:
  .zero 8
.globl rt_fiber_done
.align 8
rt_fiber_done:
  .zero 8
.globl rt_fiber_alloc1
.align 8
rt_fiber_alloc1:
  .zero 8
.globl rt_fiber_handlers
.align 8
rt_fiber_handlers:
  .zero 8
.globl rt_fiber_h1
.align 8
rt_fiber_h1:
  .zero 48
.globl rt_fiber_h2
.align 8
rt_fiber_h2:
  .zero 48
.globl rt_fiber_hop_key
.align 8
rt_fiber_hop_key:
  .zero 8
.globl rt_fiber_hop_val
.align 8
rt_fiber_hop_val:
  .zero 8
.globl rt_fiber_hop_frame
.align 8
rt_fiber_hop_frame:
  .zero 8
.globl rt_fiber_hresume
.align 8
rt_fiber_hresume:
  .zero 8
.globl rt_fiber_hacc
.align 8
rt_fiber_hacc:
  .zero 8
.globl rt_fiber_hdone
.align 8
rt_fiber_hdone:
  .zero 8
.globl rt_fiber_halloc
.align 8
rt_fiber_halloc:
  .zero 8
.globl rt_d_alloc
.align 8
rt_d_alloc:
  .zero 8
.globl rt_gc_live
.align 8
rt_gc_live:
  .zero 8
.globl rt_gc_since
.align 8
rt_gc_since:
  .zero 8
.globl rt_gc_total_alloc
.align 8
rt_gc_total_alloc:
  .zero 8
.globl rt_gc_threshold
.align 8
rt_gc_threshold:
  .zero 8
.globl rt_gc_min
.align 8
rt_gc_min:
  .zero 8
.globl rt_gc_count
.align 8
rt_gc_count:
  .zero 8
.globl rt_gc_stress
.align 8
rt_gc_stress:
  .zero 8
.globl rt_gc_stress_count
.align 8
rt_gc_stress_count:
  .zero 8
.globl rt_gc_stress_next
.align 8
rt_gc_stress_next:
  .zero 8
.globl rt_gc_stress_jitter
.align 8
rt_gc_stress_jitter:
  .zero 8
.globl rt_gc_stress_rand
.align 8
rt_gc_stress_rand:
  .zero 8
.globl rt_gc_nofree
.align 8
rt_gc_nofree:
  .zero 8
.globl rt_gc_cards_all
.align 8
rt_gc_cards_all:
  .zero 8
.globl rt_gc_nopromote
.align 8
rt_gc_nopromote:
  .zero 8
.globl rt_gc_logging
.align 8
rt_gc_logging:
  .zero 8
.globl rt_heap_mapped
.align 8
rt_heap_mapped:
  .zero 8
.globl rt_gc_pace
.align 8
rt_gc_pace:
  .zero 8
.globl rt_gc_running
.align 8
rt_gc_running:
  .zero 8
.globl rt_mark_base
.align 8
rt_mark_base:
  .zero 8
.globl rt_mark_top
.align 8
rt_mark_top:
  .zero 8
.globl rt_mark_end
.align 8
rt_mark_end:
  .zero 8
.globl rt_mark_size
.align 8
rt_mark_size:
  .zero 8
.globl rt_gc_tmp
.align 8
rt_gc_tmp:
  .zero 8
.globl rt_gc_cache_lo
.align 8
rt_gc_cache_lo:
  .zero 8
.globl rt_gc_cache_hi
.align 8
rt_gc_cache_hi:
  .zero 8
.globl rt_gc_cache_seg
.align 8
rt_gc_cache_seg:
  .zero 8
.globl rt_heap_lo
.align 8
rt_heap_lo:
  .zero 8
.globl rt_heap_hi
.align 8
rt_heap_hi:
  .zero 8
.globl rt_gc_span
.align 8
rt_gc_span:
  .zero 8
.globl rt_gc_segs
.align 8
rt_gc_segs:
  .zero 8
.globl rt_gc_mapped
.align 8
rt_gc_mapped:
  .zero 8
.globl rt_gc_objs
.align 8
rt_gc_objs:
  .zero 8
.globl rt_gc_t0
.align 8
rt_gc_t0:
  .zero 8
.globl rt_gc_time
.align 8
rt_gc_time:
  .zero 8
.globl rt_gc_ts
.align 8
rt_gc_ts:
  .zero 16
.globl rt_gc_frame
.align 8
rt_gc_frame:
  .zero 8
.globl rt_fiber_tab
.align 8
rt_fiber_tab:
  .zero 262144
.globl rt_fiber_main
.align 8
rt_fiber_main:
  .zero 64
.globl rt_fiber_cur
.align 8
rt_fiber_cur:
  .zero 8
.globl rt_fiber_n
.align 8
rt_fiber_n:
  .zero 8
.globl rt_fiber_scan_i
.align 8
rt_fiber_scan_i:
  .zero 8
.globl rt_gc_bound
.align 8
rt_gc_bound:
  .zero 8
.globl rt_gc_minor
.align 8
rt_gc_minor:
  .zero 8
.globl rt_gc_minor_runs
.align 8
rt_gc_minor_runs:
  .zero 8
.globl rt_gc_force_major
.align 8
rt_gc_force_major:
  .zero 8
.globl rt_gc_cards
.align 8
rt_gc_cards:
  .zero 8
.globl rt_mem_auto
.align 8
rt_mem_auto:
  .zero 8
.globl rt_seg_idx_n
.align 8
rt_seg_idx_n:
  .zero 8
.globl rt_seg_tmp
.align 8
rt_seg_tmp:
  .zero 8
.globl rt_seg_idx
.align 8
rt_seg_idx:
  .zero 524288
.globl rt_gc_promoted
.align 8
rt_gc_promoted:
  .zero 8
.globl rt_alloc_req
.align 8
rt_alloc_req:
  .zero 8
.globl rt_gc_buf
.align 8
rt_gc_buf:
  .zero 512
.globl rt_gc_worker_gen
.align 8
rt_gc_worker_gen:
  .zero 8
.globl rt_gc_worker_done
.align 8
rt_gc_worker_done:
  .zero 8
.globl rt_gc_worker_ack
.align 64
rt_gc_worker_ack:
  .zero 4096
.globl rt_gc_workers
.align 8
rt_gc_workers:
  .zero 8
.globl rt_gc_workers_started
.align 8
rt_gc_workers_started:
  .zero 8
.globl rt_gc_worker_live
.align 64
rt_gc_worker_live:
  .zero 4096
.globl rt_gc_worker_promoted
.align 64
rt_gc_worker_promoted:
  .zero 4096
.globl rt_gc_worker_objs
.align 64
rt_gc_worker_objs:
  .zero 4096
.globl rt_gc_worker_flist
.align 64
rt_gc_worker_flist:
  .zero 24576
.globl rt_gc_wmark
.align 64
rt_gc_wmark:
  .zero 2048
.globl rt_gc_cache_w
.align 64
rt_gc_cache_w:
  .zero 2048
.globl rt_gc_seed_pos
.align 8
rt_gc_seed_pos:
  .zero 8
.globl rt_gc_seed_end
.align 8
rt_gc_seed_end:
  .zero 8
.globl rt_gc_phase
.align 8
rt_gc_phase:
  .zero 8
.globl rt_gc_sweep_mode
.align 8
rt_gc_sweep_mode:
  .zero 8
.globl rt_gc_mark_mode
.align 8
rt_gc_mark_mode:
  .zero 8
.globl rt_gc_wait_us
.align 8
rt_gc_wait_us:
  .zero 8
.globl rt_gc_wait_ts
.align 8
rt_gc_wait_ts:
  .zero 16
.globl rt_gc_par
.align 8
rt_gc_par:
  .zero 8
.globl rt_gc_check
.align 8
rt_gc_check:
  .zero 8
.globl rt_gc_bad_head
.align 8
rt_gc_bad_head:
  .zero 56
.globl rt_gc_cpu_mask
.align 8
rt_gc_cpu_mask:
  .zero 128
.globl rt_log_state_level
.align 8
rt_log_state_level:
  .zero 8
.globl rt_log_state_format
.align 8
rt_log_state_format:
  .zero 8
.globl rt_log_state_fd
.align 8
rt_log_state_fd:
  .zero 8
.globl rt_log_state_scope
.align 8
rt_log_state_scope:
  .zero 8
.globl rt_log_state_pid
.align 8
rt_log_state_pid:
  .zero 8
.globl rt_log_state_line
.align 8
rt_log_state_line:
  .zero 65536
.globl rt_log_state_path
.align 8
rt_log_state_path:
  .zero 4096
.globl rt_obs_state_level
.align 8
rt_obs_state_level:
  .zero 8
.globl rt_obs_state_fd
.align 8
rt_obs_state_fd:
  .zero 8
.globl rt_obs_state_pid
.align 8
rt_obs_state_pid:
  .zero 8
.globl rt_obs_state_seq
.align 8
rt_obs_state_seq:
  .zero 8
.globl rt_obs_state_spans
.align 8
rt_obs_state_spans:
  .zero 8192
.globl rt_obs_state_line
.align 8
rt_obs_state_line:
  .zero 4096
.globl rt_obs_state_path
.align 8
rt_obs_state_path:
  .zero 4096
.globl rt_obs_state_sample_on
.align 8
rt_obs_state_sample_on:
  .zero 8
.globl rt_obs_state_sample_seen
.align 8
rt_obs_state_sample_seen:
  .zero 8
.globl rt_obs_state_sample_mem
.align 8
rt_obs_state_sample_mem:
  .zero 8
.globl rt_obs_state_mem_seen
.align 8
rt_obs_state_mem_seen:
  .zero 8
.globl rt_obs_state_sample_ring
.align 8
rt_obs_state_sample_ring:
  .zero 589824
.globl rt_obs_state_mem_ring
.align 8
rt_obs_state_mem_ring:
  .zero 589824
.globl rt_obs_state_sample_timer
.align 8
rt_obs_state_sample_timer:
  .zero 32
.globl rt_obs_state_sample_act
.align 8
rt_obs_state_sample_act:
  .zero 32
.globl rt_obs_state_status
.align 8
rt_obs_state_status:
  .zero 4096
.globl rt_obs_state_proc_path
.align 8
rt_obs_state_proc_path:
  .zero 256
.globl rt_obs_state_bytes
.align 8
rt_obs_state_bytes:
  .zero 8
.globl rt_obs_state_trunc
.align 8
rt_obs_state_trunc:
  .zero 8
.globl rt_obs_state_max
.align 8
rt_obs_state_max:
  .zero 8
.globl rt_obs_state_peak_rss
.align 8
rt_obs_state_peak_rss:
  .zero 8
.globl rt_caf_begin
.align 8
rt_caf_begin:
.globl rt_caf_Show_3e145ddacaf73fcb_Core_x36_46_x36_Int
.align 8
rt_caf_Show_3e145ddacaf73fcb_Core_x36_46_x36_Int:
  .zero 8
.globl rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int
.align 8
rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int:
  .zero 8
.globl rt_caf_Ord_a2c7c5ae522c2e5b_Core_x36_46_x36_Int
.align 8
rt_caf_Ord_a2c7c5ae522c2e5b_Core_x36_46_x36_Int:
  .zero 8
.globl rt_caf_Interp_cb964ee77653e38e_Core_x36_46_x36_String
.align 8
rt_caf_Interp_cb964ee77653e38e_Core_x36_46_x36_String:
  .zero 8
.globl rt_caf_Core_x46_effUnit
.align 8
rt_caf_Core_x46_effUnit:
  .zero 8
.globl rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Bool
.align 8
rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Bool:
  .zero 8
.globl rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_Int
.align 8
rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_Int:
  .zero 8
.globl rt_caf_Functor_1585bd5821564ec3_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe
.align 8
rt_caf_Functor_1585bd5821564ec3_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe:
  .zero 8
.globl rt_caf_Monad_5e9a06959043f60e_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe
.align 8
rt_caf_Monad_5e9a06959043f60e_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe:
  .zero 8
.globl rt_caf_Applicative_e2e0552ca939fe75_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe
.align 8
rt_caf_Applicative_e2e0552ca939fe75_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe:
  .zero 8
.globl rt_caf_Num_2439e30f660c6628_Core_x36_46_x36_Nat
.align 8
rt_caf_Num_2439e30f660c6628_Core_x36_46_x36_Nat:
  .zero 8
.globl rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String
.align 8
rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String:
  .zero 8
.globl rt_caf_Ord_a2c7c5ae522c2e5b_Core_x36_46_x36_String
.align 8
rt_caf_Ord_a2c7c5ae522c2e5b_Core_x36_46_x36_String:
  .zero 8
.globl rt_caf_Monad_5e9a06959043f60e_Vunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check
.align 8
rt_caf_Monad_5e9a06959043f60e_Vunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check:
  .zero 8
.globl rt_caf_Applicative_e2e0552ca939fe75_Vunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check
.align 8
rt_caf_Applicative_e2e0552ca939fe75_Vunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check:
  .zero 8
.globl rt_caf_Enumerate_6f4d383ea39441f9_Vunac_x36_46_x36_Base_x36_46_x36_SkipDir_x36_46_x36_SkipDir
.align 8
rt_caf_Enumerate_6f4d383ea39441f9_Vunac_x36_46_x36_Base_x36_46_x36_SkipDir_x36_46_x36_SkipDir:
  .zero 8
.globl rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Base_x36_46_x36_SkipDir_x36_46_x36_SkipRole
.align 8
rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Base_x36_46_x36_SkipDir_x36_46_x36_SkipRole:
  .zero 8
.globl rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_QtyTag
.align 8
rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_QtyTag:
  .zero 8
.globl rt_caf_Enumerate_6f4d383ea39441f9_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_QtyTag
.align 8
rt_caf_Enumerate_6f4d383ea39441f9_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_QtyTag:
  .zero 8
.globl rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DataKindTag
.align 8
rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DataKindTag:
  .zero 8
.globl rt_caf_Enumerate_6f4d383ea39441f9_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DataKindTag
.align 8
rt_caf_Enumerate_6f4d383ea39441f9_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DataKindTag:
  .zero 8
.globl rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DataStyleTag
.align 8
rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DataStyleTag:
  .zero 8
.globl rt_caf_Enumerate_6f4d383ea39441f9_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DataStyleTag
.align 8
rt_caf_Enumerate_6f4d383ea39441f9_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DataStyleTag:
  .zero 8
.globl rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_InterpPartTag
.align 8
rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_InterpPartTag:
  .zero 8
.globl rt_caf_Enumerate_6f4d383ea39441f9_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_InterpPartTag
.align 8
rt_caf_Enumerate_6f4d383ea39441f9_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_InterpPartTag:
  .zero 8
.globl rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_PatTag
.align 8
rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_PatTag:
  .zero 8
.globl rt_caf_Enumerate_6f4d383ea39441f9_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_PatTag
.align 8
rt_caf_Enumerate_6f4d383ea39441f9_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_PatTag:
  .zero 8
.globl rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DoStmtTag
.align 8
rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DoStmtTag:
  .zero 8
.globl rt_caf_Enumerate_6f4d383ea39441f9_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DoStmtTag
.align 8
rt_caf_Enumerate_6f4d383ea39441f9_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DoStmtTag:
  .zero 8
.globl rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindingValueTag
.align 8
rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindingValueTag:
  .zero 8
.globl rt_caf_Enumerate_6f4d383ea39441f9_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindingValueTag
.align 8
rt_caf_Enumerate_6f4d383ea39441f9_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindingValueTag:
  .zero 8
.globl rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindSigTag
.align 8
rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindSigTag:
  .zero 8
.globl rt_caf_Enumerate_6f4d383ea39441f9_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindSigTag
.align 8
rt_caf_Enumerate_6f4d383ea39441f9_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindSigTag:
  .zero 8
.globl rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag
.align 8
rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag:
  .zero 8
.globl rt_caf_Enumerate_6f4d383ea39441f9_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag
.align 8
rt_caf_Enumerate_6f4d383ea39441f9_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag:
  .zero 8
.globl rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DeclTag
.align 8
rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DeclTag:
  .zero 8
.globl rt_caf_Enumerate_6f4d383ea39441f9_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DeclTag
.align 8
rt_caf_Enumerate_6f4d383ea39441f9_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DeclTag:
  .zero 8
.globl rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_MetricKindTag
.align 8
rt_caf_Eq_e3b81211eb806eeb_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_MetricKindTag:
  .zero 8
.globl rt_caf_Enumerate_6f4d383ea39441f9_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_MetricKindTag
.align 8
rt_caf_Enumerate_6f4d383ea39441f9_Vunac_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_MetricKindTag:
  .zero 8
.globl rt_caf_Enumerate_6f4d383ea39441f9_Vuna_x36_46_x36_Target_x36_46_x36_Native_x36_46_x36_Model_x36_46_x36_TrapKind
.align 8
rt_caf_Enumerate_6f4d383ea39441f9_Vuna_x36_46_x36_Target_x36_46_x36_Native_x36_46_x36_Model_x36_46_x36_TrapKind:
  .zero 8
.globl rt_caf_Enumerate_6f4d383ea39441f9_Vuna_x36_46_x36_Target_x36_46_x36_Native_x36_46_x36_Gc_x36_46_x36_GcSweepMode
.align 8
rt_caf_Enumerate_6f4d383ea39441f9_Vuna_x36_46_x36_Target_x36_46_x36_Native_x36_46_x36_Gc_x36_46_x36_GcSweepMode:
  .zero 8
.globl rt_caf_Enumerate_6f4d383ea39441f9_Vuna_x36_46_x36_Target_x36_46_x36_Native_x36_46_x36_Gc_x36_46_x36_GcMarkMode
.align 8
rt_caf_Enumerate_6f4d383ea39441f9_Vuna_x36_46_x36_Target_x36_46_x36_Native_x36_46_x36_Gc_x36_46_x36_GcMarkMode:
  .zero 8
.globl rt_caf_Base_x46_Class_x46_Hashable_x46__hashMask
.align 8
rt_caf_Base_x46_Class_x46_Hashable_x46__hashMask:
  .zero 8
.globl rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String
.align 8
rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String:
  .zero 8
.globl rt_caf_Base_x46_Data_x46_Int_x46_maxInt
.align 8
rt_caf_Base_x46_Data_x46_Int_x46_maxInt:
  .zero 8
.globl rt_caf_Base_x46_Data_x46_Int_x46_minInt
.align 8
rt_caf_Base_x46_Data_x46_Int_x46_minInt:
  .zero 8
.globl rt_caf_Base_x46_Data_x46_String_x46__minInt
.align 8
rt_caf_Base_x46_Data_x46_String_x46__minInt:
  .zero 8
.globl rt_caf_Base_x46_Data_x46_Float_x46_intToFloat
.align 8
rt_caf_Base_x46_Data_x46_Float_x46_intToFloat:
  .zero 8
.globl rt_caf_Base_x46_Data_x46_Float_x46_floatToIntTrunc
.align 8
rt_caf_Base_x46_Data_x46_Float_x46_floatToIntTrunc:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty
.align 8
rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Internal_x46_allIcCodes
.align 8
rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Internal_x46_allIcCodes:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Internal_x46_icAll
.align 8
rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Internal_x46_icAll:
  .zero 8
.globl rt_caf_Base_x46_Container_x46_HashMap_x46__smallLimit
.align 8
rt_caf_Base_x46_Container_x46_HashMap_x46__smallLimit:
  .zero 8
.globl rt_caf_Base_x46_Container_x46_HashMap_x46__smallShrink
.align 8
rt_caf_Base_x46_Container_x46_HashMap_x46__smallShrink:
  .zero 8
.globl rt_caf_Base_x46_Container_x46_HashMap_x46__fullBitmap
.align 8
rt_caf_Base_x46_Container_x46_HashMap_x46__fullBitmap:
  .zero 8
.globl rt_caf_Base_x46_Effect_x46_Core_x46_popCleanup
.align 8
rt_caf_Base_x46_Effect_x46_Core_x46_popCleanup:
  .zero 8
.globl rt_caf_Base_x46_Effect_x46_Core_x46_usedSmallLimit
.align 8
rt_caf_Base_x46_Effect_x46_Core_x46_usedSmallLimit:
  .zero 8
.globl rt_caf_Base_x46_Effect_x46_Core_x46_emptySt
.align 8
rt_caf_Base_x46_Effect_x46_Core_x46_emptySt:
  .zero 8
.globl rt_caf_Base_x46_Effect_x46_Core_x46_tailSlot
.align 8
rt_caf_Base_x46_Effect_x46_Core_x46_tailSlot:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_allTcCodes
.align 8
rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_allTcCodes:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcAll
.align 8
rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcAll:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_allWarnCodes
.align 8
rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_allWarnCodes:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnAll
.align 8
rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnAll:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_RuntimeSym_x46_irRtContractAllSyms
.align 8
rt_caf_Vunac_x46_Base_x46_RuntimeSym_x46_irRtContractAllSyms:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_arrayTypeName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_arrayTypeName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_linFunTypeName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_linFunTypeName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_unitTypeName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_unitTypeName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_unitCtorName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_unitCtorName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_discardLinFunName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_discardLinFunName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_vecTypeName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_vecTypeName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_vecGetName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_vecGetName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_vecFlatMarkerName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_vecFlatMarkerName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_cellTypeName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_cellTypeName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_marrayTypeName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_marrayTypeName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_mdynArrayTypeName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_mdynArrayTypeName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_mbufferTypeName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_mbufferTypeName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_threadTypeName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_threadTypeName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_mutexTypeName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_mutexTypeName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_condvarTypeName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_condvarTypeName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_atomicTypeName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_atomicTypeName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_typeIntrinsicArities
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_typeIntrinsicArities:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_builtinEffects
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_builtinEffects:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_runtimeContractNames
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_runtimeContractNames:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effSendCoreName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effSendCoreName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effSendCoreIdName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effSendCoreIdName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effPerformCoreName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effPerformCoreName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effSigFnName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effSigFnName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effHandleWithName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effHandleWithName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effHandleWithAtName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effHandleWithAtName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effWeakenName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effWeakenName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effRaiseName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effRaiseName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_primEraseName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_primEraseName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_mainShowDefName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_mainShowDefName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effRunName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effRunName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effMainRunName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effMainRunName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_logOnIntrinsicName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_logOnIntrinsicName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_logEmitIntrinsicName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_logEmitIntrinsicName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_obsLevelIntrinsicName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_obsLevelIntrinsicName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_obsSpanIntrinsicName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_obsSpanIntrinsicName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_obsSpanLabIntrinsicName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_obsSpanLabIntrinsicName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_obsCounterIntrinsicName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_obsCounterIntrinsicName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_obsMarkIntrinsicName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_obsMarkIntrinsicName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_obsSpanBeginIntrinsicName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_obsSpanBeginIntrinsicName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_obsSpanEndIntrinsicName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_obsSpanEndIntrinsicName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_obsSampleStartIntrinsicName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_obsSampleStartIntrinsicName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_obsSampleStopIntrinsicName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_obsSampleStopIntrinsicName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_assertIntrinsicName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_assertIntrinsicName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_todoIntrinsicName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_todoIntrinsicName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effRowFamilyName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effRowFamilyName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effRowNilCtor
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effRowNilCtor:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effRowConsCtor
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effRowConsCtor:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effNamedName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effNamedName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effRowRemName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effRowRemName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effRowAppendName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effRowAppendName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effMemberFamilyName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effMemberFamilyName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effMemberHereCtor
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effMemberHereCtor:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effMemberThereCtor
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effMemberThereCtor:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effTypeName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effTypeName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effHostOpName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effHostOpName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effUnitTypeName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effUnitTypeName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effMkCtor
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effMkCtor:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effDefaultInstance
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effDefaultInstance:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_intTypeName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_intTypeName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_strTypeName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_strTypeName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_floatTypeName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_floatTypeName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_typeIntrinsicNames
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_typeIntrinsicNames:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_coreDeclaredTypeNames
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_coreDeclaredTypeNames:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_boolTypeName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_boolTypeName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_boolTrueCtor
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_boolTrueCtor:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_boolFalseCtor
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_boolFalseCtor:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natTypeName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natTypeName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natZeroCtor
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natZeroCtor:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_finTypeName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_finTypeName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_finZeroCtor
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_finZeroCtor:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_finSuccCtor
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_finSuccCtor:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_finToNatName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_finToNatName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_finOfNatSuccName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_finOfNatSuccName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_listFamilyName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_listFamilyName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_listNilCtor
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_listNilCtor:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_listConsCtor
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_listConsCtor:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_hasFieldLabelName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_hasFieldLabelName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_hasFieldClassName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_hasFieldClassName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_hasFieldGetFieldName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_hasFieldGetFieldName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_hasFieldMethodName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_hasFieldMethodName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_canonicalFamilies
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_canonicalFamilies:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_cmpSpecializedTyNames
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_cmpSpecializedTyNames:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_interpTypeName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_interpTypeName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_interpMethodName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_interpMethodName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_fromStringTypeName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_fromStringTypeName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_fromStringMethodName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_fromStringMethodName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_fromIntTypeName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_fromIntTypeName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_fromIntMethodName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_fromIntMethodName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_fromFloatTypeName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_fromFloatTypeName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_fromFloatMethodName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_fromFloatMethodName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_baseIntrinsics
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_baseIntrinsics:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_floatIntrinsics
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_floatIntrinsics:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effIntrinsics
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effIntrinsics:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_threadIntrinsics
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_threadIntrinsics:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_logIntrinsicNames
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_logIntrinsicNames:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_obsIntrinsicNames
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_obsIntrinsicNames:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_floatIntrinsicNames
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_floatIntrinsicNames:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effIntrinsicNames
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effIntrinsicNames:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_orderingTypeName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_orderingTypeName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_builtinFamilyTypeNames
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_builtinFamilyTypeNames:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_eqClassName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_eqClassName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_ordClassName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_ordClassName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_numClassName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_numClassName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_showClassName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_showClassName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_numAddName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_numAddName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_numSubName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_numSubName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_numPlusName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_numPlusName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_numMinusName
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_numMinusName:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_typeIntrinsicCtorNames
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_typeIntrinsicCtorNames:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_intrinsicSourceTypeNames
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_intrinsicSourceTypeNames:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_builtinTypeNames
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_builtinTypeNames:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_threadIntrinsicNames
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_threadIntrinsicNames:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_hostIntrinsicNames
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_hostIntrinsicNames:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_internalIntrinsics
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_internalIntrinsics:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_internalIntrinsicNames
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_internalIntrinsicNames:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_allIntrinsics
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_allIntrinsics:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_intrinsicTbl
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_intrinsicTbl:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_userIntrinsics
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_userIntrinsics:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_builtinValueNames
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_builtinValueNames:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_builtinIntrinsicNames
.align 8
rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_builtinIntrinsicNames:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_allRnCodes
.align 8
rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_allRnCodes:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnAll
.align 8
rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnAll:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_allPkgCodes
.align 8
rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_allPkgCodes:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAll
.align 8
rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAll:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_allLexDiagCodes
.align 8
rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_allLexDiagCodes:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexAll
.align 8
rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexAll:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_allPsDiagCodes
.align 8
rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_allPsDiagCodes:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_psAll
.align 8
rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_psAll:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_allLdCodes
.align 8
rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_allLdCodes:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldAll
.align 8
rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldAll:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_allCgCodes
.align 8
rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_allCgCodes:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgAll
.align 8
rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgAll:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_allDescPairs
.align 8
rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_allDescPairs:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Sym_x46_irRtContractSyms
.align 8
rt_caf_Vuna_x46_Ir_x46_Sym_x46_irRtContractSyms:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Sym_x46_irRtMachineSyms
.align 8
rt_caf_Vuna_x46_Ir_x46_Sym_x46_irRtMachineSyms:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Sym_x46_irRtAllSyms
.align 8
rt_caf_Vuna_x46_Ir_x46_Sym_x46_irRtAllSyms:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Sym_x46_symTbl
.align 8
rt_caf_Vuna_x46_Ir_x46_Sym_x46_symTbl:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Model_x46_mkIrBinderErased
.align 8
rt_caf_Vuna_x46_Ir_x46_Model_x46_mkIrBinderErased:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffTypeName
.align 8
rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffTypeName:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffMkCtor
.align 8
rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffMkCtor:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffRaiseName
.align 8
rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffRaiseName:
  .zero 8
.globl rt_caf_Vunac_x46_Core_x46_Term_x46_noArgRigs
.align 8
rt_caf_Vunac_x46_Core_x46_Term_x46_noArgRigs:
  .zero 8
.globl rt_caf_Vunac_x46_Core_x46_Term_x46_levelZero
.align 8
rt_caf_Vunac_x46_Core_x46_Term_x46_levelZero:
  .zero 8
.globl rt_caf_Vunac_x46_Core_x46_Term_x46_defaultFuel
.align 8
rt_caf_Vunac_x46_Core_x46_Term_x46_defaultFuel:
  .zero 8
.globl rt_caf_Vunac_x46_Core_x46_Term_x46_termSizeCap
.align 8
rt_caf_Vunac_x46_Core_x46_Term_x46_termSizeCap:
  .zero 8
.globl rt_caf_Vunac_x46_Core_x46_Term_x46_solsEmpty
.align 8
rt_caf_Vunac_x46_Core_x46_Term_x46_solsEmpty:
  .zero 8
.globl rt_caf_Vunac_x46_Core_x46_Term_x46_metaScanBound
.align 8
rt_caf_Vunac_x46_Core_x46_Term_x46_metaScanBound:
  .zero 8
.globl rt_caf_Vunac_x46_Core_x46_Term_x46_substMetasFuelMax
.align 8
rt_caf_Vunac_x46_Core_x46_Term_x46_substMetasFuelMax:
  .zero 8
.globl rt_caf_Vunac_x46_Core_x46_NatView_x46_natLiteralMax
.align 8
rt_caf_Vunac_x46_Core_x46_NatView_x46_natLiteralMax:
  .zero 8
.globl rt_caf_Vunac_x46_Core_x46_Eval_x46_evalFuelMax
.align 8
rt_caf_Vunac_x46_Core_x46_Eval_x46_evalFuelMax:
  .zero 8
.globl rt_caf_Vunac_x46_Core_x46_Eval_x46_natMax
.align 8
rt_caf_Vunac_x46_Core_x46_Eval_x46_natMax:
  .zero 8
.globl rt_caf_Vunac_x46_Core_x46_Eval_x46_quoteFuelBound
.align 8
rt_caf_Vunac_x46_Core_x46_Eval_x46_quoteFuelBound:
  .zero 8
.globl rt_caf_Vunac_x46_Core_x46_Eval_x46_applyTermSpine
.align 8
rt_caf_Vunac_x46_Core_x46_Eval_x46_applyTermSpine:
  .zero 8
.globl rt_caf_Vunac_x46_Core_x46_Eval_x46_quote
.align 8
rt_caf_Vunac_x46_Core_x46_Eval_x46_quote:
  .zero 8
.globl rt_caf_Vunac_x46_Core_x46_Conv_x46_convFuelBase
.align 8
rt_caf_Vunac_x46_Core_x46_Conv_x46_convFuelBase:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_BuiltinEnv_x46_intTy
.align 8
rt_caf_Vunac_x46_Elab_x46_BuiltinEnv_x46_intTy:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_BuiltinEnv_x46_strTy
.align 8
rt_caf_Vunac_x46_Elab_x46_BuiltinEnv_x46_strTy:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_BuiltinEnv_x46_floatTy
.align 8
rt_caf_Vunac_x46_Elab_x46_BuiltinEnv_x46_floatTy:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_BuiltinEnv_x46_boolTy
.align 8
rt_caf_Vunac_x46_Elab_x46_BuiltinEnv_x46_boolTy:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_BuiltinEnv_x46_boolTyValue
.align 8
rt_caf_Vunac_x46_Elab_x46_BuiltinEnv_x46_boolTyValue:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinTypeGlobals
.align 8
rt_caf_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinTypeGlobals:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinValueGlobals
.align 8
rt_caf_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinValueGlobals:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_BuiltinEnv_x46_internalValueGlobals
.align 8
rt_caf_Vunac_x46_Elab_x46_BuiltinEnv_x46_internalValueGlobals:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_BuiltinEnv_x46_compilerHelperGlobals
.align 8
rt_caf_Vunac_x46_Elab_x46_BuiltinEnv_x46_compilerHelperGlobals:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinGlobals
.align 8
rt_caf_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinGlobals:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinNames
.align 8
rt_caf_Vunac_x46_Elab_x46_BuiltinEnv_x46_builtinNames:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_BuiltinEnv_x46_intrinsicNamesOfAll
.align 8
rt_caf_Vunac_x46_Elab_x46_BuiltinEnv_x46_intrinsicNamesOfAll:
  .zero 8
.globl rt_caf_Base_x46_Container_x46_Queue_x46_empty
.align 8
rt_caf_Base_x46_Container_x46_Queue_x46_empty:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Hash_x46_shaInit
.align 8
rt_caf_Vunac_x46_Base_x46_Hash_x46_shaInit:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Hash_x46_shaK
.align 8
rt_caf_Vunac_x46_Base_x46_Hash_x46_shaK:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Hash_x46_shaK0
.align 8
rt_caf_Vunac_x46_Base_x46_Hash_x46_shaK0:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Hash_x46_shaK1
.align 8
rt_caf_Vunac_x46_Base_x46_Hash_x46_shaK1:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Hash_x46_shaK2
.align 8
rt_caf_Vunac_x46_Base_x46_Hash_x46_shaK2:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Hash_x46_shaK3
.align 8
rt_caf_Vunac_x46_Base_x46_Hash_x46_shaK3:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Hash_x46_laneMask
.align 8
rt_caf_Vunac_x46_Base_x46_Hash_x46_laneMask:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_TupleArity_x46_tupleArities
.align 8
rt_caf_Vunac_x46_Base_x46_TupleArity_x46_tupleArities:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_TupleArity_x46_maxTupleArity
.align 8
rt_caf_Vunac_x46_Base_x46_TupleArity_x46_maxTupleArity:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_internalNamePrefix
.align 8
rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_internalNamePrefix:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsListNilText
.align 8
rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsListNilText:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsListConsText
.align 8
rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsListConsText:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsTuplePrefix
.align 8
rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsTuplePrefix:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsTuplePairLegacyText
.align 8
rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsTuplePairLegacyText:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsTupleUnitText
.align 8
rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsTupleUnitText:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsAscribeText
.align 8
rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsAscribeText:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsLocalSigText
.align 8
rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsLocalSigText:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsPerformText
.align 8
rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsPerformText:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsHandleText
.align 8
rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsHandleText:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsHandleNoRetText
.align 8
rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsHandleNoRetText:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsRowAtText
.align 8
rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsRowAtText:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsAppAtText
.align 8
rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsAppAtText:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsInstArgText
.align 8
rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsInstArgText:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsOverCtorPrefix
.align 8
rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsOverCtorPrefix:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsOverValuePrefix
.align 8
rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsOverValuePrefix:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsMacroPrefix
.align 8
rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsMacroPrefix:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsMacroRefPrefix
.align 8
rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsMacroRefPrefix:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsDoBindPrefix
.align 8
rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsDoBindPrefix:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsDoIgnorePrefix
.align 8
rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsDoIgnorePrefix:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsFieldSelPrefix
.align 8
rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_rsFieldSelPrefix:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_doPatternBinderName
.align 8
rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_doPatternBinderName:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_handleOpBinderName
.align 8
rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_handleOpBinderName:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_handleOpIndexBinderName
.align 8
rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_handleOpIndexBinderName:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_handleSigBinderName
.align 8
rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_handleSigBinderName:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_handleRetBinderName
.align 8
rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_handleRetBinderName:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_synthNamePrefix
.align 8
rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_synthNamePrefix:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_sectionBinderName
.align 8
rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_sectionBinderName:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_teleProbeBinderName
.align 8
rt_caf_Vunac_x46_Frontend_x46_Reserved_x46_teleProbeBinderName:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Ast_x46_noNodeRef
.align 8
rt_caf_Vunac_x46_Frontend_x46_Ast_x46_noNodeRef:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Ast_x46_synthNodeIdBase
.align 8
rt_caf_Vunac_x46_Frontend_x46_Ast_x46_synthNodeIdBase:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Name_x46_firstPartyPackages
.align 8
rt_caf_Vunac_x46_Frontend_x46_Name_x46_firstPartyPackages:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Name_x46_typeFormNameTypes
.align 8
rt_caf_Vunac_x46_Frontend_x46_Name_x46_typeFormNameTypes:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Name_x46_dtBuiltinNames
.align 8
rt_caf_Vunac_x46_Frontend_x46_Name_x46_dtBuiltinNames:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Types_x46_instStoreEmpty
.align 8
rt_caf_Vunac_x46_Elab_x46_Types_x46_instStoreEmpty:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Types_x46_pendingEmpty
.align 8
rt_caf_Vunac_x46_Elab_x46_Types_x46_pendingEmpty:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Types_x46_passMarkerInitial
.align 8
rt_caf_Vunac_x46_Elab_x46_Types_x46_passMarkerInitial:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Types_x46_csEmpty
.align 8
rt_caf_Vunac_x46_Elab_x46_Types_x46_csEmpty:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Types_x46_ecEmpty
.align 8
rt_caf_Vunac_x46_Elab_x46_Types_x46_ecEmpty:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Types_x46_emptyCtx
.align 8
rt_caf_Vunac_x46_Elab_x46_Types_x46_emptyCtx:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_AstWalk_x46_walkFuel
.align 8
rt_caf_Vunac_x46_Frontend_x46_AstWalk_x46_walkFuel:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Sig_x46_emptySigScan
.align 8
rt_caf_Vunac_x46_Elab_x46_Sig_x46_emptySigScan:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Meta_x46_zonkFuelMax
.align 8
rt_caf_Vunac_x46_Elab_x46_Meta_x46_zonkFuelMax:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Meta_x46_insertSigDicts
.align 8
rt_caf_Vunac_x46_Elab_x46_Meta_x46_insertSigDicts:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Dict_x46_instDepthBound
.align 8
rt_caf_Vunac_x46_Elab_x46_Dict_x46_instDepthBound:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Dict_x46_memberDomName
.align 8
rt_caf_Vunac_x46_Elab_x46_Dict_x46_memberDomName:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Dict_x46_hereCtorName
.align 8
rt_caf_Vunac_x46_Elab_x46_Dict_x46_hereCtorName:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Dict_x46_thereCtorName
.align 8
rt_caf_Vunac_x46_Elab_x46_Dict_x46_thereCtorName:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Dict_x46_eqClassName
.align 8
rt_caf_Vunac_x46_Elab_x46_Dict_x46_eqClassName:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Dict_x46_ordClassName
.align 8
rt_caf_Vunac_x46_Elab_x46_Dict_x46_ordClassName:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Dict_x46_numClassName
.align 8
rt_caf_Vunac_x46_Elab_x46_Dict_x46_numClassName:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Dict_x46_eqMethodOps
.align 8
rt_caf_Vunac_x46_Elab_x46_Dict_x46_eqMethodOps:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Dict_x46_ordMethodOps
.align 8
rt_caf_Vunac_x46_Elab_x46_Dict_x46_ordMethodOps:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Dict_x46_numMethodOps
.align 8
rt_caf_Vunac_x46_Elab_x46_Dict_x46_numMethodOps:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Lexer_x46_maxIntLiteral
.align 8
rt_caf_Vunac_x46_Frontend_x46_Lexer_x46_maxIntLiteral:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Lexer_x46_lexerFuelPerChar
.align 8
rt_caf_Vunac_x46_Frontend_x46_Lexer_x46_lexerFuelPerChar:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Lexer_x46_lexerFuelSlack
.align 8
rt_caf_Vunac_x46_Frontend_x46_Lexer_x46_lexerFuelSlack:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Cst_x46_lineCurStart
.align 8
rt_caf_Vunac_x46_Frontend_x46_Cst_x46_lineCurStart:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Cst_x46_emptyCstSurface
.align 8
rt_caf_Vunac_x46_Frontend_x46_Cst_x46_emptyCstSurface:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Cst_x46_cstWalkFuel
.align 8
rt_caf_Vunac_x46_Frontend_x46_Cst_x46_cstWalkFuel:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Cst_x46_degenerateSpan
.align 8
rt_caf_Vunac_x46_Frontend_x46_Cst_x46_degenerateSpan:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Cst_x46_emptyKey
.align 8
rt_caf_Vunac_x46_Frontend_x46_Cst_x46_emptyKey:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Cst_x46_emptyParenTable
.align 8
rt_caf_Vunac_x46_Frontend_x46_Cst_x46_emptyParenTable:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Cst_x46_emptyFixityFacts
.align 8
rt_caf_Vunac_x46_Frontend_x46_Cst_x46_emptyFixityFacts:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Cst_x46_emptyFactEntries
.align 8
rt_caf_Vunac_x46_Frontend_x46_Cst_x46_emptyFactEntries:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Parser_x46_State_x46_parserFuelPerToken
.align 8
rt_caf_Vunac_x46_Frontend_x46_Parser_x46_State_x46_parserFuelPerToken:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Parser_x46_State_x46_parserFuelScale
.align 8
rt_caf_Vunac_x46_Frontend_x46_Parser_x46_State_x46_parserFuelScale:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Parser_x46_State_x46_parserFuelSlack
.align 8
rt_caf_Vunac_x46_Frontend_x46_Parser_x46_State_x46_parserFuelSlack:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Parser_x46_emptyDeclAcc
.align 8
rt_caf_Vunac_x46_Frontend_x46_Parser_x46_emptyDeclAcc:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Parser_x46_headerBudget
.align 8
rt_caf_Vunac_x46_Frontend_x46_Parser_x46_headerBudget:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Parser_x46_emptyDeclBlock
.align 8
rt_caf_Vunac_x46_Frontend_x46_Parser_x46_emptyDeclBlock:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Parser_x46_parseHeaderSource
.align 8
rt_caf_Vunac_x46_Frontend_x46_Parser_x46_parseHeaderSource:
  .zero 8
.globl rt_caf_Base_x46_Effect_x46_Fs_x46_fsHostStatus
.align 8
rt_caf_Base_x46_Effect_x46_Fs_x46_fsHostStatus:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Manifest_x46_isDepTableSection
.align 8
rt_caf_Vunac_x46_Frontend_x46_Manifest_x46_isDepTableSection:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Manifest_x46_manifestSchema
.align 8
rt_caf_Vunac_x46_Frontend_x46_Manifest_x46_manifestSchema:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Pkg_x46_contentTag
.align 8
rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Pkg_x46_contentTag:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Pkg_x46_identityTag
.align 8
rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Pkg_x46_identityTag:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_pkgSourceDepth
.align 8
rt_caf_Vunac_x46_Frontend_x46_Packages_x46_Content_x46_pkgSourceDepth:
  .zero 8
.globl rt_caf_Base_x46_Effect_x46_Process_x46_processHostStatus
.align 8
rt_caf_Base_x46_Effect_x46_Process_x46_processHostStatus:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Store_x46_storeMagic
.align 8
rt_caf_Vunac_x46_Base_x46_Store_x46_storeMagic:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Store_x46_storeParentPathOf
.align 8
rt_caf_Vunac_x46_Base_x46_Store_x46_storeParentPathOf:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_emptyPackageMemo
.align 8
rt_caf_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_emptyPackageMemo:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_pkgFuelBound
.align 8
rt_caf_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_pkgFuelBound:
  .zero 8
.globl rt_caf_Vunac_x46_Loader_x46_Modules_x46_entryModuleName
.align 8
rt_caf_Vunac_x46_Loader_x46_Modules_x46_entryModuleName:
  .zero 8
.globl rt_caf_Vunac_x46_Loader_x46_Modules_x46_entryMainName
.align 8
rt_caf_Vunac_x46_Loader_x46_Modules_x46_entryMainName:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Fixity_x46_builtinFixityDecls
.align 8
rt_caf_Vunac_x46_Frontend_x46_Fixity_x46_builtinFixityDecls:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Fixity_x46_builtinFixityOps
.align 8
rt_caf_Vunac_x46_Frontend_x46_Fixity_x46_builtinFixityOps:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Fixity_x46_fixityFuel
.align 8
rt_caf_Vunac_x46_Frontend_x46_Fixity_x46_fixityFuel:
  .zero 8
.globl rt_caf_Vunac_x46_Loader_x46_Selectors_x46_selectorDerivingName
.align 8
rt_caf_Vunac_x46_Loader_x46_Selectors_x46_selectorDerivingName:
  .zero 8
.globl rt_caf_Vunac_x46_Loader_x46_Resolve_x46_resolveFuelBound
.align 8
rt_caf_Vunac_x46_Loader_x46_Resolve_x46_resolveFuelBound:
  .zero 8
.globl rt_caf_Vunac_x46_Loader_x46_Resolve_x46_listCtorShortNames
.align 8
rt_caf_Vunac_x46_Loader_x46_Resolve_x46_listCtorShortNames:
  .zero 8
.globl rt_caf_Vunac_x46_Loader_x46_Resolve_x46_doBindNameCandidates
.align 8
rt_caf_Vunac_x46_Loader_x46_Resolve_x46_doBindNameCandidates:
  .zero 8
.globl rt_caf_Vunac_x46_Loader_x46_Resolve_x46_implicitBinderDomainNames
.align 8
rt_caf_Vunac_x46_Loader_x46_Resolve_x46_implicitBinderDomainNames:
  .zero 8
.globl rt_caf_Vunac_x46_Loader_x46_Macro_x46_macroResolveFuel
.align 8
rt_caf_Vunac_x46_Loader_x46_Macro_x46_macroResolveFuel:
  .zero 8
.globl rt_caf_Vunac_x46_Loader_x46_Macro_x46_emptyMacroTable
.align 8
rt_caf_Vunac_x46_Loader_x46_Macro_x46_emptyMacroTable:
  .zero 8
.globl rt_caf_Vunac_x46_Loader_x46_Expand_x46_expandFuelBound
.align 8
rt_caf_Vunac_x46_Loader_x46_Expand_x46_expandFuelBound:
  .zero 8
.globl rt_caf_Vunac_x46_Builtin_x46_builtinModuleNames
.align 8
rt_caf_Vunac_x46_Builtin_x46_builtinModuleNames:
  .zero 8
.globl rt_caf_Vunac_x46_Loader_x46_Load_x46_abstractOpaquePrefix
.align 8
rt_caf_Vunac_x46_Loader_x46_Load_x46_abstractOpaquePrefix:
  .zero 8
.globl rt_caf_Vunac_x46_Loader_x46_Load_x46_loaderFuel
.align 8
rt_caf_Vunac_x46_Loader_x46_Load_x46_loaderFuel:
  .zero 8
.globl rt_caf_Vunac_x46_Loader_x46_Load_x46_desugarFuel
.align 8
rt_caf_Vunac_x46_Loader_x46_Load_x46_desugarFuel:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_AstWeight_x46_weightCap
.align 8
rt_caf_Vunac_x46_Frontend_x46_AstWeight_x46_weightCap:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Usage_x46_capCheckFuelMax
.align 8
rt_caf_Vunac_x46_Elab_x46_Usage_x46_capCheckFuelMax:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Coverage_x46_emptyPatSpan
.align 8
rt_caf_Vunac_x46_Elab_x46_Coverage_x46_emptyPatSpan:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Coverage_x46_coverageFuelMax
.align 8
rt_caf_Vunac_x46_Elab_x46_Coverage_x46_coverageFuelMax:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Case_x46_unifyErr
.align 8
rt_caf_Vunac_x46_Elab_x46_Case_x46_unifyErr:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Case_x46_idxFuelBase
.align 8
rt_caf_Vunac_x46_Elab_x46_Case_x46_idxFuelBase:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Case_x46_occursFuel
.align 8
rt_caf_Vunac_x46_Elab_x46_Case_x46_occursFuel:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Term_x46_Impl_x46_handleCandidatesHeadFirst
.align 8
rt_caf_Vunac_x46_Elab_x46_Term_x46_Impl_x46_handleCandidatesHeadFirst:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Term_x46_Impl_x46_handleCandidatesRowFirst
.align 8
rt_caf_Vunac_x46_Elab_x46_Term_x46_Impl_x46_handleCandidatesRowFirst:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Term_x46_Impl_x46_hasFieldDictName
.align 8
rt_caf_Vunac_x46_Elab_x46_Term_x46_Impl_x46_hasFieldDictName:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Term_x46_Impl_x46_intTyValue
.align 8
rt_caf_Vunac_x46_Elab_x46_Term_x46_Impl_x46_intTyValue:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Term_x46_Impl_x46_natTyValue
.align 8
rt_caf_Vunac_x46_Elab_x46_Term_x46_Impl_x46_natTyValue:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Term_x46_Impl_x46_floatTyValue
.align 8
rt_caf_Vunac_x46_Elab_x46_Term_x46_Impl_x46_floatTyValue:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Term_x46_Impl_x46_strTyValue
.align 8
rt_caf_Vunac_x46_Elab_x46_Term_x46_Impl_x46_strTyValue:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Derive_x46_showEqClassName
.align 8
rt_caf_Vunac_x46_Elab_x46_Derive_x46_showEqClassName:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Derive_x46_showOrdClassName
.align 8
rt_caf_Vunac_x46_Elab_x46_Derive_x46_showOrdClassName:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_fieldProjPrefix
.align 8
rt_caf_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_fieldProjPrefix:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_unaryHofSpec
.align 8
rt_caf_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_unaryHofSpec:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_foldLHofSpec
.align 8
rt_caf_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_foldLHofSpec:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_foldRHofSpec
.align 8
rt_caf_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_foldRHofSpec:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_weakReachBound
.align 8
rt_caf_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_weakReachBound:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_relEqual
.align 8
rt_caf_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_relEqual:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_relStrictSub
.align 8
rt_caf_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_relStrictSub:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_relStrictMinus
.align 8
rt_caf_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_relStrictMinus:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_relUnknownSize
.align 8
rt_caf_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_relUnknownSize:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_relMissingGuard
.align 8
rt_caf_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_relMissingGuard:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_relNoRelation
.align 8
rt_caf_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_relNoRelation:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_relOtherPosition
.align 8
rt_caf_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_relOtherPosition:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_relAscending
.align 8
rt_caf_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_relAscending:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Termination_x46_Visit_x46_emptyWalkAcc
.align 8
rt_caf_Vunac_x46_Elab_x46_Termination_x46_Visit_x46_emptyWalkAcc:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Termination_x46_Sct_x46_tableGraphCap
.align 8
rt_caf_Vunac_x46_Elab_x46_Termination_x46_Sct_x46_tableGraphCap:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Termination_x46_Sct_x46_sctClosureFuel
.align 8
rt_caf_Vunac_x46_Elab_x46_Termination_x46_Sct_x46_sctClosureFuel:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Termination_x46_Sct_x46_sctGaveUpDetail
.align 8
rt_caf_Vunac_x46_Elab_x46_Termination_x46_Sct_x46_sctGaveUpDetail:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Termination_x46_Sct_x46_countGraphs
.align 8
rt_caf_Vunac_x46_Elab_x46_Termination_x46_Sct_x46_countGraphs:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Termination_x46_posFactsFuelBound
.align 8
rt_caf_Vunac_x46_Elab_x46_Termination_x46_posFactsFuelBound:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Termination_x46_Input_x46_fieldVarPrefix
.align 8
rt_caf_Vunac_x46_Elab_x46_Termination_x46_Input_x46_fieldVarPrefix:
  .zero 8
.globl rt_caf_Vunac_x46_Core_x46_Canonical_x46_noSpan
.align 8
rt_caf_Vunac_x46_Core_x46_Canonical_x46_noSpan:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan
.align 8
rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_noSpan:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_qtyTags
.align 8
rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_qtyTags:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_dataKindTags
.align 8
rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_dataKindTags:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_dataStyleTags
.align 8
rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_dataStyleTags:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_interpPartTags
.align 8
rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_interpPartTags:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_patTags
.align 8
rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_patTags:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_doStmtTags
.align 8
rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_doStmtTags:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_bindingValueTags
.align 8
rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_bindingValueTags:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_bindSigTags
.align 8
rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_bindSigTags:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_exprTags
.align 8
rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_exprTags:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_declTags
.align 8
rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_declTags:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_metricKindTags
.align 8
rt_caf_Vunac_x46_Frontend_x46_Canonical_x46_Ast_x46_metricKindTags:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Class_x46_isGlobalHeadType
.align 8
rt_caf_Vunac_x46_Elab_x46_Class_x46_isGlobalHeadType:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Driver_x46_dictFixRoundLimit
.align 8
rt_caf_Vunac_x46_Elab_x46_Driver_x46_dictFixRoundLimit:
  .zero 8
.globl rt_caf_Vunac_x46_Elab_x46_Canonical_x46_encMaybeSpan
.align 8
rt_caf_Vunac_x46_Elab_x46_Canonical_x46_encMaybeSpan:
  .zero 8
.globl rt_caf_Vunac_x46_Driver_x46_Cache_x46_frozenMetaStride
.align 8
rt_caf_Vunac_x46_Driver_x46_Cache_x46_frozenMetaStride:
  .zero 8
.globl rt_caf_Vunac_x46_Driver_x46_Owner_x46_splitNoSpan
.align 8
rt_caf_Vunac_x46_Driver_x46_Owner_x46_splitNoSpan:
  .zero 8
.globl rt_caf_Vunac_x46_Driver_x46_Owner_x46_entryOwner
.align 8
rt_caf_Vunac_x46_Driver_x46_Owner_x46_entryOwner:
  .zero 8
.globl rt_caf_Vunac_x46_Driver_x46_Iface_x46_ifaceHashVersion
.align 8
rt_caf_Vunac_x46_Driver_x46_Iface_x46_ifaceHashVersion:
  .zero 8
.globl rt_caf_Vunac_x46_Driver_x46_Iface_x46_depMissingHash
.align 8
rt_caf_Vunac_x46_Driver_x46_Iface_x46_depMissingHash:
  .zero 8
.globl rt_caf_Vunac_x46_Driver_x46_Iface_x46_stateBuiltinNames
.align 8
rt_caf_Vunac_x46_Driver_x46_Iface_x46_stateBuiltinNames:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Canonical_x46_emptyBinders
.align 8
rt_caf_Vuna_x46_Ir_x46_Canonical_x46_emptyBinders:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_EffectDispatch_x46_dispatchFuelBase
.align 8
rt_caf_Vuna_x46_Ir_x46_EffectDispatch_x46_dispatchFuelBase:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_RuntimeContract_x46_irRtNatSucc
.align 8
rt_caf_Vuna_x46_Ir_x46_RuntimeContract_x46_irRtNatSucc:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_RuntimeContract_x46_irRtShowInt
.align 8
rt_caf_Vuna_x46_Ir_x46_RuntimeContract_x46_irRtShowInt:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_RuntimeContract_x46_irRtShowNat
.align 8
rt_caf_Vuna_x46_Ir_x46_RuntimeContract_x46_irRtShowNat:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_RuntimeContract_x46_irRtShowStr
.align 8
rt_caf_Vuna_x46_Ir_x46_RuntimeContract_x46_irRtShowStr:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_RuntimeContract_x46_irRtShowFloat
.align 8
rt_caf_Vuna_x46_Ir_x46_RuntimeContract_x46_irRtShowFloat:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_RuntimeContract_x46_irRtShowBool
.align 8
rt_caf_Vuna_x46_Ir_x46_RuntimeContract_x46_irRtShowBool:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_RuntimeContract_x46_irRtLocSym
.align 8
rt_caf_Vuna_x46_Ir_x46_RuntimeContract_x46_irRtLocSym:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_RuntimeContract_x46_irRtLocArity
.align 8
rt_caf_Vuna_x46_Ir_x46_RuntimeContract_x46_irRtLocArity:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_RuntimeContract_x46_irRtSyntheticNames
.align 8
rt_caf_Vuna_x46_Ir_x46_RuntimeContract_x46_irRtSyntheticNames:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_RuntimeContract_x46_irRtThreadSyms
.align 8
rt_caf_Vuna_x46_Ir_x46_RuntimeContract_x46_irRtThreadSyms:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_RuntimeContract_x46_irRtThreadNames
.align 8
rt_caf_Vuna_x46_Ir_x46_RuntimeContract_x46_irRtThreadNames:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_RuntimeContract_x46_irRtBridgedNames
.align 8
rt_caf_Vuna_x46_Ir_x46_RuntimeContract_x46_irRtBridgedNames:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_RuntimeContract_x46_irRtAllTargets
.align 8
rt_caf_Vuna_x46_Ir_x46_RuntimeContract_x46_irRtAllTargets:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_RuntimeContract_x46_irRtNames
.align 8
rt_caf_Vuna_x46_Ir_x46_RuntimeContract_x46_irRtNames:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Validate_x46_sameBinder
.align 8
rt_caf_Vuna_x46_Ir_x46_Validate_x46_sameBinder:
  .zero 8
.globl rt_caf_Vunac_x46_Lowering_x46_Checks_x46_noUseFlags
.align 8
rt_caf_Vunac_x46_Lowering_x46_Checks_x46_noUseFlags:
  .zero 8
.globl rt_caf_Vunac_x46_Lowering_x46_Checks_x46_erasureFuelMax
.align 8
rt_caf_Vunac_x46_Lowering_x46_Checks_x46_erasureFuelMax:
  .zero 8
.globl rt_caf_Vunac_x46_Lowering_x46_Context_x46_floatRenderRefName
.align 8
rt_caf_Vunac_x46_Lowering_x46_Context_x46_floatRenderRefName:
  .zero 8
.globl rt_caf_Vunac_x46_Lowering_x46_Context_x46_intrinsicUseFlagsTbl
.align 8
rt_caf_Vunac_x46_Lowering_x46_Context_x46_intrinsicUseFlagsTbl:
  .zero 8
.globl rt_caf_Vunac_x46_Lowering_x46_TypeRender_x46_tempAnnotBinderId
.align 8
rt_caf_Vunac_x46_Lowering_x46_TypeRender_x46_tempAnnotBinderId:
  .zero 8
.globl rt_caf_Vunac_x46_Lowering_x46_Program_x46_finOfNatSuccIr
.align 8
rt_caf_Vunac_x46_Lowering_x46_Program_x46_finOfNatSuccIr:
  .zero 8
.globl rt_caf_Vunac_x46_Lowering_x46_Program_x46_effUnitTyIn
.align 8
rt_caf_Vunac_x46_Lowering_x46_Program_x46_effUnitTyIn:
  .zero 8
.globl rt_caf_Vunac_x46_Lowering_x46_Program_x46_bridgingIntrinsicNames
.align 8
rt_caf_Vunac_x46_Lowering_x46_Program_x46_bridgingIntrinsicNames:
  .zero 8
.globl rt_caf_Vunac_x46_Lowering_x46_Program_x46_checkRuntimeContract
.align 8
rt_caf_Vunac_x46_Lowering_x46_Program_x46_checkRuntimeContract:
  .zero 8
.globl rt_caf_Vunac_x46_Lowering_x46_Program_x46_entryOwnerName
.align 8
rt_caf_Vunac_x46_Lowering_x46_Program_x46_entryOwnerName:
  .zero 8
.globl rt_caf_Vunac_x46_Driver_x46_Dt_x46_Seal_x46_sealSpan
.align 8
rt_caf_Vunac_x46_Driver_x46_Dt_x46_Seal_x46_sealSpan:
  .zero 8
.globl rt_caf_Vunac_x46_Driver_x46_Dt_x46_ElabStart_x46_depProgramsOf
.align 8
rt_caf_Vunac_x46_Driver_x46_Dt_x46_ElabStart_x46_depProgramsOf:
  .zero 8
.globl rt_caf_Vunac_x46_Builtin_x46_CoreState_x46_coreStateSrcDigest
.align 8
rt_caf_Vunac_x46_Builtin_x46_CoreState_x46_coreStateSrcDigest:
  .zero 8
.globl rt_caf_Vunac_x46_Builtin_x46_CoreState_x46_coreStatePayload
.align 8
rt_caf_Vunac_x46_Builtin_x46_CoreState_x46_coreStatePayload:
  .zero 8
.globl rt_caf_Vunac_x46_Driver_x46_BuiltinState_x46_builtinIfaceNames
.align 8
rt_caf_Vunac_x46_Driver_x46_BuiltinState_x46_builtinIfaceNames:
  .zero 8
.globl rt_caf_Vunac_x46_Driver_x46_BuiltinState_x46_builtinIfaces
.align 8
rt_caf_Vunac_x46_Driver_x46_BuiltinState_x46_builtinIfaces:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Synthetic_x46_effUnitBinder
.align 8
rt_caf_Vuna_x46_Ir_x46_Synthetic_x46_effUnitBinder:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Affine_x46_affZero
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Affine_x46_affZero:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Affine_x46_natSumLimit
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Affine_x46_natSumLimit:
  .zero 8
.globl rt_caf_Vunac_x46_Loader_x46_ContentAddress_x46_addrSchema
.align 8
rt_caf_Vunac_x46_Loader_x46_ContentAddress_x46_addrSchema:
  .zero 8
.globl rt_caf_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_corePkg
.align 8
rt_caf_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_corePkg:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Packages_x46_StateDir_x46_pkgStateDirName
.align 8
rt_caf_Vunac_x46_Frontend_x46_Packages_x46_StateDir_x46_pkgStateDirName:
  .zero 8
.globl rt_caf_Vunac_x46_Frontend_x46_Packages_x46_StateDir_x46_pkgStateEnv
.align 8
rt_caf_Vunac_x46_Frontend_x46_Packages_x46_StateDir_x46_pkgStateEnv:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Version_x46_vunaVersion
.align 8
rt_caf_Vunac_x46_Base_x46_Version_x46_vunaVersion:
  .zero 8
.globl rt_caf_Vunac_x46_Loader_x46_CompilerId_x46_buildIdFileName
.align 8
rt_caf_Vunac_x46_Loader_x46_CompilerId_x46_buildIdFileName:
  .zero 8
.globl rt_caf_Vunac_x46_Loader_x46_CompilerId_x46_buildIdSchema
.align 8
rt_caf_Vunac_x46_Loader_x46_CompilerId_x46_buildIdSchema:
  .zero 8
.globl rt_caf_Vunac_x46_Loader_x46_CompilerId_x46_cacheTagFileName
.align 8
rt_caf_Vunac_x46_Loader_x46_CompilerId_x46_cacheTagFileName:
  .zero 8
.globl rt_caf_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_elabUnitObjectCodec
.align 8
rt_caf_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_elabUnitObjectCodec:
  .zero 8
.globl rt_caf_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_elabUnitTagDomain
.align 8
rt_caf_Vunac_x46_Driver_x46_Compile_x46_IfaceStore_x46_elabUnitTagDomain:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_atFdCwd
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_atFdCwd:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_openWriteCreateTrunc
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_openWriteCreateTrunc:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_openObsAppend
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_openObsAppend:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_oCloexec
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_oCloexec:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_seekSet
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_seekSet:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_mmapProtReadWrite
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_mmapProtReadWrite:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_mmapFlagsAnonNoReserve
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_mmapFlagsAnonNoReserve:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_protNone
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_protNone:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_futexWaitPrivate
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_futexWaitPrivate:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_futexWakePrivate
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_futexWakePrivate:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_cloneThreadFlags
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_cloneThreadFlags:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_archSetFs
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_archSetFs:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_modeFileDefault
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_modeFileDefault:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_modeDirDefault
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_modeDirDefault:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_atSymlinkNofollow
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_atSymlinkNofollow:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_ioctlTcgets
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_ioctlTcgets:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_ioctlSptlck
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_ioctlSptlck:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_ioctlGptn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_ioctlGptn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_ioctlSctty
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_ioctlSctty:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_ioctlSwinsz
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_ioctlSwinsz:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_openPtmx
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_openPtmx:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_pollIn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_pollIn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_winsizeBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_winsizeBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_pollfdBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_pollfdBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_statBufBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_statBufBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_statOffMode
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_statOffMode:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_statOffSize
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_statOffSize:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_statOffMtime
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_statOffMtime:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_statModeTypeMask
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_statModeTypeMask:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_statModeDir
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_statModeDir:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_pathMaxBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_pathMaxBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_pathMaxUsable
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_pathMaxUsable:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_cpuSetBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_cpuSetBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_itimerBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_itimerBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_sigActBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_sigActBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_timespecBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_timespecBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_termiosBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_termiosBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEperm
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEperm:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEnoent
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEnoent:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEacces
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEacces:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEexist
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEexist:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEnotdir
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEnotdir:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEinval
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEinval:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEisdir
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEisdir:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEio
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEio:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEnospc
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_errnoEnospc:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_hostCodeOfErrno
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_hostCodeOfErrno:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_hostCodeOther
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_hostCodeOther:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_hostCodeTooMany
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Pal_x46_hostCodeTooMany:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRuntimeModule
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRuntimeModule:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeArgRegs
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeArgRegs:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxArgs
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxArgs:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeDescriptorOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeDescriptorOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinInt:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeStrHeaderBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeStrHeaderBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeBlockHeaderBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeBlockHeaderBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMarkFlag
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMarkFlag:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeFreeFlag
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeFreeFlag:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeLeafFlag
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeLeafFlag:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeOldFlag
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeOldFlag:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinBlockBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMinBlockBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxClassBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxClassBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeClassCount
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeClassCount:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeFreeTableBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeFreeTableBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeSegHeaderBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeSegHeaderBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeHeapBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeHeapBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeCardShift
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeCardShift:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeCardBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeCardBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeHeapCardsLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeHeapCardsLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeHeapCardTableBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeHeapCardTableBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeHeapSegLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeHeapSegLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeHeapLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeHeapLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeHeapEndLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeHeapEndLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeHeapPtrLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeHeapPtrLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeArenaEndLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeArenaEndLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeSegsLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeSegsLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeCurSegLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeCurSegLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeFreeTableLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeFreeTableLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeHugeFreeLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeHugeFreeLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeGcMinDefaultBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeGcMinDefaultBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMemLimitLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMemLimitLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMemSlackBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMemSlackBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeStackTopLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeStackTopLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_allocFastLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_allocFastLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_allocSitePtrLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_allocSitePtrLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_allocOwnerLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_allocOwnerLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_allocCountsLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_allocCountsLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeGcForceMajorLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeGcForceMajorLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeThreadCountLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeThreadCountLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbSelfOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbSelfOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbStackTopOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbStackTopOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbSavedRspOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbSavedRspOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbStateOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbStateOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbHostStatusOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbHostStatusOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbScratchOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbScratchOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbCleanupOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbCleanupOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbIdOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbIdOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbMagicOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbMagicOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbMagic
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbMagic:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbRetiredOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeTcbRetiredOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchPathOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchPathOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchPath2Off
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchPath2Off:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchStatOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchStatOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchDirBufOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchDirBufOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_dirNamesPointersCap
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_dirNamesPointersCap:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_dirNamesPointersBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_dirNamesPointersBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_dirNamesArenaBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_dirNamesArenaBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_dirNamesRegionBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_dirNamesRegionBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchDirNamesOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchDirNamesOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchCmdOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchCmdOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchPipeOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchPipeOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchPipe2Off
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchPipe2Off:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchSpawnArgvOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchSpawnArgvOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchSpawnBufOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchSpawnBufOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchShArgvOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchShArgvOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchReadOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchReadOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchTsOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchTsOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchTermiosOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchTermiosOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchWinsizeOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchWinsizeOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchPollOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchPollOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchPtyOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchPtyOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchAffinityOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchAffinityOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchEnvChildOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchEnvChildOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_scratchBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMainTcbLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMainTcbLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_threadSlots
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_threadSlots:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeThreadTabLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeThreadTabLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeLiveThreadsLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeLiveThreadsLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeParkedLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeParkedLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeThreadHiLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeThreadHiLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeThreadEventLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeThreadEventLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeGcRequestedLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeGcRequestedLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeGcEpochLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeGcEpochLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeCafBeginLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeCafBeginLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeCafEndLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeCafEndLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeEpilogue
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeEpilogue:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeEntryLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeEntryLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcLiveLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcLiveLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcSinceLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcSinceLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcTotalLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcTotalLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcThresholdLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcThresholdLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcMinLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcMinLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcCountLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcCountLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerCountLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerCountLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerStartedLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerStartedLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerGenLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerGenLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerDoneLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerDoneLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerAckLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerAckLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerLiveLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerLiveLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerPromotedLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerPromotedLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerObjsLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerObjsLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerFreeLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerFreeLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerFreeStride
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerFreeStride:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerFreeHuge
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerFreeHuge:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerMarkLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerMarkLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerMarkStride
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerMarkStride:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerMarkBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerMarkBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcCacheWLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcCacheWLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcSeedPosLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcSeedPosLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcSeedEndLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcSeedEndLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcPhaseLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcPhaseLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcSweepModeLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcSweepModeLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcMarkModeLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcMarkModeLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWaitUsLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWaitUsLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWaitTsLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWaitTsLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWaitDefaultMs
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWaitDefaultMs:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWaitMaxMs
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWaitMaxMs:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcCheckLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcCheckLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcBadHeadLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcBadHeadLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcParLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcParLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcCpuMaskLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcCpuMaskLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerStackBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerStackBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerMax
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerMax:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerDefaultCap
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerDefaultCap:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerMinSegs
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerMinSegs:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcStressLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcStressLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcStressCountLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcStressCountLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcStressNextLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcStressNextLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcStressJitterLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcStressJitterLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcStressRandLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcStressRandLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcNoFreeLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcNoFreeLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcCardsAllLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcCardsAllLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcNoPromoteLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcNoPromoteLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcLogLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcLogLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_heapMappedLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_heapMappedLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcPaceLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcPaceLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcRunningLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcRunningLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_markBaseLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_markBaseLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_markTopLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_markTopLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_markEndLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_markEndLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_markSizeLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_markSizeLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcTmpLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcTmpLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcCacheLoLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcCacheLoLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcCacheHiLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcCacheHiLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcCacheSegLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcCacheSegLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_heapLoLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_heapLoLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_heapHiLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_heapHiLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcSpanLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcSpanLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcSegsLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcSegsLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcMappedLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcMappedLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcObjsLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcObjsLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcT0Label
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcT0Label:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcTimeLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcTimeLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcTsLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcTsLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcFrameLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcFrameLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcBoundLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcBoundLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_fiberMainLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_fiberMainLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_fiberCurLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_fiberCurLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_fiberTabLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_fiberTabLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_fiberNLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_fiberNLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_fiberScanILabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_fiberScanILabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_fiberSlotBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_fiberSlotBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_fiberSpOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_fiberSpOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_fiberLoOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_fiberLoOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_fiberHiOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_fiberHiOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_fiberStateOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_fiberStateOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_fiberMapBaseOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_fiberMapBaseOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_fiberMapBytesOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_fiberMapBytesOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_fiberHandlersOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_fiberHandlersOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_fiberCleanupsOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_fiberCleanupsOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_fiberStateSuspended
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_fiberStateSuspended:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_fiberStateRunning
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_fiberStateRunning:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_fiberTabCapacity
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_fiberTabCapacity:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_nativeMemAutoLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_nativeMemAutoLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcMinorLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcMinorLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcMinorRunsLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcMinorRunsLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcCardsLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcCardsLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_segIdxLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_segIdxLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_segIdxCountLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_segIdxCountLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_segTmpLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_segTmpLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_segIdxCapacity
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_segIdxCapacity:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcPromotedLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcPromotedLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcMinorRunsLimit
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcMinorRunsLimit:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_allocReqLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_allocReqLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcBufLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcBufLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_nativeGcBss
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_nativeGcBss:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcSweepModeRodata
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcSweepModeRodata:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcMarkModeRodata
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcMarkModeRodata:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_nativeGcRodata
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_nativeGcRodata:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_initGcFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_initGcFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcCountCpusFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcCountCpusFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcGrowMarkFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcGrowMarkFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcTryFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcTryFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_segFindFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_segFindFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_segFindParFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_segFindParFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_segIndexAddFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_segIndexAddFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_segIndexInitFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_segIndexInitFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcScanWordsFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcScanWordsFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkersStartFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkersStartFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerEntryFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkerEntryFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkersRunFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkersRunFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcSweepSliceFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcSweepSliceFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkersMergeFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkersMergeFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkersSumFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWorkersSumFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcSweepFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcSweepFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcGrowMarkWFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcGrowMarkWFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcTryParFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcTryParFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcScanWordsParFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcScanWordsParFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcMarkSliceFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcMarkSliceFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcAppendFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcAppendFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcNowUsFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcNowUsFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcLogFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcLogFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcCollectFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcCollectFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWriteBarrierFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcWriteBarrierFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcDiagCountFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcDiagCountFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcProbeStartFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcProbeStartFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcProbeEndFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcProbeEndFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcTrapLineFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcTrapLineFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcHexFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcHexFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_trapEndLine
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_trapEndLine:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcTrapBadFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcTrapBadFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcFreeAuditFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcFreeAuditFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_trapSiteLine
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_trapSiteLine:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_trapThreadLine
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_trapThreadLine:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_trapGcLine
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_trapGcLine:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_trapBadLine
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_trapBadLine:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_trapTraceLine
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_trapTraceLine:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_trapTail
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_trapTail:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcTrapReportFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_gcTrapReportFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_nativeGcFuncs
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Gc_x46_nativeGcFuncs:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_PassTable_x46_defaultOptConfig
.align 8
rt_caf_Vuna_x46_Ir_x46_PassTable_x46_defaultOptConfig:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_PassTable_x46_irCps
.align 8
rt_caf_Vuna_x46_Ir_x46_PassTable_x46_irCps:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_PassTable_x46_irMachineHandlers
.align 8
rt_caf_Vuna_x46_Ir_x46_PassTable_x46_irMachineHandlers:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_PassTable_x46_irMachineMark
.align 8
rt_caf_Vuna_x46_Ir_x46_PassTable_x46_irMachineMark:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_PassTable_x46_irMachineApply
.align 8
rt_caf_Vuna_x46_Ir_x46_PassTable_x46_irMachineApply:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_PassTable_x46_irMachineSteps
.align 8
rt_caf_Vuna_x46_Ir_x46_PassTable_x46_irMachineSteps:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_PassTable_x46_irTailAnnotate
.align 8
rt_caf_Vuna_x46_Ir_x46_PassTable_x46_irTailAnnotate:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeCps
.align 8
rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeCps:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeIrSimplify
.align 8
rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeIrSimplify:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeIrSimplifyAgain
.align 8
rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeIrSimplifyAgain:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeSpecialize
.align 8
rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeSpecialize:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeLsr
.align 8
rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeLsr:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeInline
.align 8
rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeInline:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeInlineAgain
.align 8
rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeInlineAgain:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeDevirt
.align 8
rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeDevirt:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeLetFloat
.align 8
rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeLetFloat:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeCse
.align 8
rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeCse:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeInlineTail
.align 8
rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeInlineTail:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeSimplify
.align 8
rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeSimplify:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeMergeTailIf
.align 8
rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeMergeTailIf:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeAlias
.align 8
rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeAlias:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeFoldNatSums
.align 8
rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeFoldNatSums:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeFoldAffine
.align 8
rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeFoldAffine:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativePrune
.align 8
rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativePrune:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeAliasAgain
.align 8
rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeAliasAgain:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeFloatLets
.align 8
rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeFloatLets:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeReach
.align 8
rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeReach:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeParams
.align 8
rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeParams:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeValidate
.align 8
rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeValidate:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeEmit
.align 8
rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeEmit:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeInit
.align 8
rt_caf_Vuna_x46_Ir_x46_PassTable_x46_nativeInit:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Codec_x46_irEncoderFuel
.align 8
rt_caf_Vuna_x46_Ir_x46_Codec_x46_irEncoderFuel:
  .zero 8
.globl rt_caf_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaSchema
.align 8
rt_caf_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaSchema:
  .zero 8
.globl rt_caf_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaFileName
.align 8
rt_caf_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaFileName:
  .zero 8
.globl rt_caf_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_closureDomain
.align 8
rt_caf_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_closureDomain:
  .zero 8
.globl rt_caf_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_compilerClosureModule
.align 8
rt_caf_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_compilerClosureModule:
  .zero 8
.globl rt_caf_Vunac_x46_Driver_x46_Compile_x46_checkScopesLib
.align 8
rt_caf_Vunac_x46_Driver_x46_Compile_x46_checkScopesLib:
  .zero 8
.globl rt_caf_Vunac_x46_Driver_x46_Compile_x46_checkScopesApp
.align 8
rt_caf_Vunac_x46_Driver_x46_Compile_x46_checkScopesApp:
  .zero 8
.globl rt_caf_Vunac_x46_Driver_x46_Compile_x46_checkScopesTests
.align 8
rt_caf_Vunac_x46_Driver_x46_Compile_x46_checkScopesTests:
  .zero 8
.globl rt_caf_Vunac_x46_Driver_x46_Compile_x46_checkScopesAll
.align 8
rt_caf_Vunac_x46_Driver_x46_Compile_x46_checkScopesAll:
  .zero 8
.globl rt_caf_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitObjectCodec
.align 8
rt_caf_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitObjectCodec:
  .zero 8
.globl rt_caf_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitTagDomain
.align 8
rt_caf_Vunac_x46_Driver_x46_Compile_x46_IrStore_x46_irUnitTagDomain:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Cps_x46_irCpsPerformName
.align 8
rt_caf_Vuna_x46_Ir_x46_Cps_x46_irCpsPerformName:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Cps_x46_irCpsHandleName
.align 8
rt_caf_Vuna_x46_Ir_x46_Cps_x46_irCpsHandleName:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Cps_x46_irCpsSelfName
.align 8
rt_caf_Vuna_x46_Ir_x46_Cps_x46_irCpsSelfName:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Cps_x46_irMPerformName
.align 8
rt_caf_Vuna_x46_Ir_x46_Cps_x46_irMPerformName:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Cps_x46_irMHandleName
.align 8
rt_caf_Vuna_x46_Ir_x46_Cps_x46_irMHandleName:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Cps_x46_irMSelfName
.align 8
rt_caf_Vuna_x46_Ir_x46_Cps_x46_irMSelfName:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Cps_x46_irMApplyName
.align 8
rt_caf_Vuna_x46_Ir_x46_Cps_x46_irMApplyName:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Cps_x46_irMRunEffName
.align 8
rt_caf_Vuna_x46_Ir_x46_Cps_x46_irMRunEffName:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Cps_x46_irMRunName
.align 8
rt_caf_Vuna_x46_Ir_x46_Cps_x46_irMRunName:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Cps_x46_irMDoneName
.align 8
rt_caf_Vuna_x46_Ir_x46_Cps_x46_irMDoneName:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Cps_x46_irScopedTypeName
.align 8
rt_caf_Vuna_x46_Ir_x46_Cps_x46_irScopedTypeName:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Cps_x46_irScopedMkCtor
.align 8
rt_caf_Vuna_x46_Ir_x46_Cps_x46_irScopedMkCtor:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Cps_x46_runThunkName
.align 8
rt_caf_Vuna_x46_Ir_x46_Cps_x46_runThunkName:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Cps_x46_runPureName
.align 8
rt_caf_Vuna_x46_Ir_x46_Cps_x46_runPureName:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Cps_x46_runEffName
.align 8
rt_caf_Vuna_x46_Ir_x46_Cps_x46_runEffName:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Cps_x46_runMainName
.align 8
rt_caf_Vuna_x46_Ir_x46_Cps_x46_runMainName:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Cps_x46_runDetachedName
.align 8
rt_caf_Vuna_x46_Ir_x46_Cps_x46_runDetachedName:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Cps_x46_handleScopedName
.align 8
rt_caf_Vuna_x46_Ir_x46_Cps_x46_handleScopedName:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Cps_x46_cpsFuelBase
.align 8
rt_caf_Vuna_x46_Ir_x46_Cps_x46_cpsFuelBase:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Cps_x46_identityCont
.align 8
rt_caf_Vuna_x46_Ir_x46_Cps_x46_identityCont:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Cps_x46_isEffContLambda
.align 8
rt_caf_Vuna_x46_Ir_x46_Cps_x46_isEffContLambda:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Cps_x46_mNoResumption
.align 8
rt_caf_Vuna_x46_Ir_x46_Cps_x46_mNoResumption:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Cps_x46_mDoneCont
.align 8
rt_caf_Vuna_x46_Ir_x46_Cps_x46_mDoneCont:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Cps_x46_scopedName
.align 8
rt_caf_Vuna_x46_Ir_x46_Cps_x46_scopedName:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Cps_x46_scopedDirectName
.align 8
rt_caf_Vuna_x46_Ir_x46_Cps_x46_scopedDirectName:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Cps_x46_selfName
.align 8
rt_caf_Vuna_x46_Ir_x46_Cps_x46_selfName:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Cps_x46_scopeName
.align 8
rt_caf_Vuna_x46_Ir_x46_Cps_x46_scopeName:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Cps_x46_cleanupPushName
.align 8
rt_caf_Vuna_x46_Ir_x46_Cps_x46_cleanupPushName:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Cps_x46_cleanupPopName
.align 8
rt_caf_Vuna_x46_Ir_x46_Cps_x46_cleanupPopName:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Cps_x46_machineCtl
.align 8
rt_caf_Vuna_x46_Ir_x46_Cps_x46_machineCtl:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Cps_x46_machineRunGlobal
.align 8
rt_caf_Vuna_x46_Ir_x46_Cps_x46_machineRunGlobal:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_Cps_x46_machineSeedRoots
.align 8
rt_caf_Vuna_x46_Ir_x46_Cps_x46_machineSeedRoots:
  .zero 8
.globl rt_caf_Vuna_x46_Ir_x46_FloatLiteral_x46_irFloatOverflowMidDigits
.align 8
rt_caf_Vuna_x46_Ir_x46_FloatLiteral_x46_irFloatOverflowMidDigits:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_logLevelLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_logLevelLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_logFormatLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_logFormatLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_logFdLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_logFdLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_logScopeLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_logScopeLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_logPidLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_logPidLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_logLineLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_logLineLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_logLineBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_logLineBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_logPathLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_logPathLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_logBss
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_logBss:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_nul
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_nul:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_envLevelKey
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_envLevelKey:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_envScopeKey
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_envScopeKey:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_envFormatKey
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_envFormatKey:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_envFileKey
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_envFileKey:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_nameOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_nameOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_nameNone
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_nameNone:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_nameError
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_nameError:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_nameWarn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_nameWarn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_nameInfo
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_nameInfo:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_nameDebug
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_nameDebug:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_nameTrace
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_nameTrace:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_nameJsonl
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_nameJsonl:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_upperError
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_upperError:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_upperWarn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_upperWarn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_upperInfo
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_upperInfo:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_upperDebug
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_upperDebug:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_upperTrace
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_upperTrace:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_lowerError
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_lowerError:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_lowerWarn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_lowerWarn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_lowerInfo
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_lowerInfo:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_lowerDebug
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_lowerDebug:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_lowerTrace
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_lowerTrace:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_fragSpace
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_fragSpace:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_fragNl
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_fragNl:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_fragJsonTs
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_fragJsonTs:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_fragJsonPid
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_fragJsonPid:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_fragJsonLevel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_fragJsonLevel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_fragJsonScope
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_fragJsonScope:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_fragJsonText
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_fragJsonText:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_fragJsonClose
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_fragJsonClose:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_fragJsonEnd
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_fragJsonEnd:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_hexDigits
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_hexDigits:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_logRodata
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_logRodata:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_cstrLenFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_cstrLenFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_eqCiFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_eqCiFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_isWsFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_isWsFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_putCstrFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_putCstrFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_putRawFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_putRawFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_escFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_escFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_levelParseFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_levelParseFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_nameUpperFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_nameUpperFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_nameLowerFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_nameLowerFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_prefixFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_prefixFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_globFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_globFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_scopeMatchFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_scopeMatchFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_scopeOnFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_scopeOnFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_gateFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_gateFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_sinkFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_sinkFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_onFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_onFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_emitFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_emitFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_logRuntimeFuncs
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_LogRuntime_x46_logRuntimeFuncs:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLevelLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLevelLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsFdLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsFdLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsPidLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsPidLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSeqLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSeqLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpansLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpansLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpanSlots
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpanSlots:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpanSlotBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpanSlotBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLineBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleOnLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleOnLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleSeenLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleSeenLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleRingLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleRingLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleSlots
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleSlots:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsMemRingLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsMemRingLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleMemLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleMemLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsMemSeenLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsMemSeenLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsMemPeriodShift
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsMemPeriodShift:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleFrames
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleFrames:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleSlotBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleSlotBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleDepthOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleDepthOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleTidOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleTidOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleTimerLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleTimerLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleActLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleActLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsPathLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsPathLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsStatusBufLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsStatusBufLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsProcPathLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsProcPathLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsBytesLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsBytesLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsTruncLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsTruncLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsMaxLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsMaxLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsPeakRssLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsPeakRssLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsMaxDefault
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsMaxDefault:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_nul
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_nul:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_envLevelKey
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_envLevelKey:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_envFileKey
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_envFileKey:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_envDirKey
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_envDirKey:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragMetaHead
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragMetaHead:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragTid
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragTid:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragMetaArgs
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragMetaArgs:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragMetaEnd
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragMetaEnd:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragMarkHead
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragMarkHead:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragCounterHead
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragCounterHead:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSpanHead
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSpanHead:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragPid
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragPid:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragName
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragName:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragMarkCat
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragMarkCat:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragCounterCat
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragCounterCat:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragCounterEnd
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragCounterEnd:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragCat
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragCat:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragDur
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragDur:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSpanEnd
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSpanEnd:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragLabArgs
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragLabArgs:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragLabEnd
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragLabEnd:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSlashVuna
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSlashVuna:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragJsonl
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragJsonl:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_hexDigits
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_hexDigits:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_envIntervalKey
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_envIntervalKey:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_envSampleKey
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_envSampleKey:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSampleName
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSampleName:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSampleMemName
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSampleMemName:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSampleMid
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSampleMid:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSampleEnd
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSampleEnd:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSampleCounter
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSampleCounter:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSampleMemCounter
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragSampleMemCounter:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragHeapWords
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragHeapWords:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragAllocWords
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragAllocWords:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragRss
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragRss:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragPeakRss
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragPeakRss:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragRssNa
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragRssNa:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragTruncLine
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_fragTruncLine:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_truncLineBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_truncLineBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_envProcKey
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_envProcKey:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_envMaxKey
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_envMaxKey:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_procDefault
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_procDefault:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_procStatusSuffix
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_procStatusSuffix:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_needleRss
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_needleRss:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_needleHwm
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_needleHwm:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsRodata
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsRodata:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsBss
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsBss:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsWriteFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsWriteFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsEscFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsEscFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLevelFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsLevelFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsPathFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsPathFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsMetaFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsMetaFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSinkFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSinkFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsMarkFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsMarkFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsNamePutFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsNamePutFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsCounterFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsCounterFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpanBeginFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpanBeginFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpanEndFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpanEndFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpanFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpanFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpanLabFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSpanLabFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsHexFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsHexFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsStackFillFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsStackFillFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleEmitFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleEmitFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleCounterFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleCounterFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSigprofFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSigprofFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsMemTickFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsMemTickFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleStartFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleStartFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleStopFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsSampleStopFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsBytesLimitFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsBytesLimitFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsStatusMetricFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsStatusMetricFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsFixedMarkFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsFixedMarkFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsReadRssFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsReadRssFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsGcCountersFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsGcCountersFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsRuntimeFuncs
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_ObsRuntime_x46_obsRuntimeFuncs:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Select_x46_floatNeqCmp
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Select_x46_floatNeqCmp:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_divZeroMessage
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_divZeroMessage:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_oomMessage
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_oomMessage:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_memLimitMessage
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_memLimitMessage:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_timeoutMessage
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_timeoutMessage:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_nativeMemDefaultBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_nativeMemDefaultBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_nativeStackDefaultMb
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_nativeStackDefaultMb:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_memLimitKey
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_memLimitKey:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_stackKey
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_stackKey:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_timeoutKey
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_timeoutKey:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_cpusKey
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_cpusKey:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_inheritKey
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_inheritKey:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_nativeEnvPrefix
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_nativeEnvPrefix:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_cgroupCpuMaxPath
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_cgroupCpuMaxPath:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_memLimitLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_memLimitLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_cpuCountLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_cpuCountLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_sigActLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_sigActLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_itimerLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_itimerLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_cpuCurLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_cpuCurLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_cpuNewLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_cpuNewLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_cgBufLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_cgBufLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_errPrefix
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_errPrefix:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_assertPrefix
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_assertPrefix:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_todoPrefix
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_todoPrefix:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_impossibleMessage
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_impossibleMessage:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_unhandledMessage
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_unhandledMessage:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_arrayOobMessage
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_arrayOobMessage:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_pathTooLongMessage
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_pathTooLongMessage:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadLimitMessage
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadLimitMessage:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadTableMessage
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadTableMessage:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_joinAfterDetachMessage
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_joinAfterDetachMessage:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_detachAfterJoinMessage
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_detachAfterJoinMessage:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadJoiningMessage
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadJoiningMessage:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_rmtreeDeepMessage
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_rmtreeDeepMessage:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_nativeTrapRodata
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_nativeTrapRodata:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_argcLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_argcLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_argvLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_argvLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_envpLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_envpLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_vdsoClockPtrLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_vdsoClockPtrLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_childPidsLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_childPidsLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_childCountLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_childCountLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_childSlots
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_childSlots:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_sessionSlots
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_sessionSlots:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_sessionPidsLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_sessionPidsLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_sessionRfdsLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_sessionRfdsLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_sessionWfdsLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_sessionWfdsLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_childLockLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_childLockLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_timeoutArmedLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_timeoutArmedLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_sigalrmSetLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_sigalrmSetLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_heapLockLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_heapLockLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_nativeThreadStackBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_nativeThreadStackBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadStackBytesLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadStackBytesLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_deadStackLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_deadStackLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_deadCountLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_deadCountLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_deadLockLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_deadLockLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_scratchNeededLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_scratchNeededLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadObjStateRunning
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadObjStateRunning:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadObjStateExited
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadObjStateExited:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadObjStateJoining
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadObjStateJoining:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadObjStateCleaned
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadObjStateCleaned:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadObjStateDetached
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadObjStateDetached:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadObjStateOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadObjStateOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadObjResultOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadObjResultOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadObjBaseOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadObjBaseOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadObjSizeOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadObjSizeOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadObjClosureOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadObjClosureOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadObjTcbOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadObjTcbOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadObjSlotOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadObjSlotOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadObjScratchOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadObjScratchOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadObjBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadObjBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_tcbBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_tcbBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_bitNotFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_bitNotFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_bitShlFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_bitShlFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_bitShrFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_bitShrFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_natToIntFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_natToIntFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_divFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_divFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_natAddFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_natAddFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_natSubFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_natSubFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_natMulFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_natMulFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_natDivFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_natDivFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_natFromIntFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_natFromIntFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_natSuccFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_natSuccFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_strAllocFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_strAllocFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_strLengthFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_strLengthFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_strConcatFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_strConcatFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_bytesEqFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_bytesEqFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_strEqFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_strEqFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_strNeqFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_strNeqFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_bytesCmpFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_bytesCmpFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_strCompareFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_strCompareFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_strFromIntFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_strFromIntFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_strAtFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_strAtFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_strSubstringFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_strSubstringFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_strHashFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_strHashFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_effectIdFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_effectIdFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_strShowFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_strShowFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_floatBox
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_floatBox:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_floatFromIntFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_floatFromIntFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_intFromFloatFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_intFromFloatFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_floatAbsFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_floatAbsFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_floatSqrtFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_floatSqrtFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_stackTopLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_stackTopLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_zeroCtorLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_zeroCtorLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapRmtreeDeepFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapRmtreeDeepFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_pow2CeilFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_pow2CeilFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_mrefNewFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_mrefNewFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_mrefReadFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_mrefReadFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_mrefWriteFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_mrefWriteFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_mRunEffFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_mRunEffFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_eraseFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_eraseFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_effExitFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_effExitFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_arrayEmptyFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_arrayEmptyFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_arrayLengthFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_arrayLengthFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_arrayGetFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_arrayGetFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_arraySetFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_arraySetFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_arrayInsertAtFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_arrayInsertAtFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_arrayRemoveAtFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_arrayRemoveAtFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_arrayMakeFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_arrayMakeFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_arrayCopyFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_arrayCopyFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_marrSetFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_marrSetFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_mbufNewFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_mbufNewFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_mbufGrowFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_mbufGrowFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_mbufAppendFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_mbufAppendFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_mbufAppendRefFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_mbufAppendRefFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_mbufAppendCharFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_mbufAppendCharFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_mbufAppendCharRefFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_mbufAppendCharRefFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_mbufLenFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_mbufLenFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_mbufClearFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_mbufClearFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_mbufClearRefFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_mbufClearRefFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_mbufToStringFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_mbufToStringFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_regionNewFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_regionNewFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_regionGrowFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_regionGrowFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_regionAppendFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_regionAppendFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_regionAppendCharFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_regionAppendCharFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_regionFinishFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_regionFinishFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_regionReleaseFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_regionReleaseFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_regionClearFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_regionClearFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dynNewFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dynNewFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dynGrowFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dynGrowFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dynPushFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dynPushFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dynGetFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dynGetFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dynSetFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dynSetFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dynLenFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dynLenFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dynClearFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dynClearFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dynToArrayFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dynToArrayFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_printIntFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_printIntFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_printBoolFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_printBoolFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_printStrFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_printStrFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_allocFastSetupInstrs
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_allocFastSetupInstrs:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_allocFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_allocFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_allocFastFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_allocFastFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_allocLeafFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_allocLeafFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapImpossibleFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapImpossibleFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapImpossibleAtFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapImpossibleAtFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapCaseFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapCaseFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapUnhandledFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapUnhandledFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapDivZeroFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapDivZeroFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapArrayOobFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapArrayOobFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapArrayOobCodegenFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapArrayOobCodegenFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapOomFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapOomFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapPathLongFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapPathLongFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapThreadLimitFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapThreadLimitFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapThreadTableFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapThreadTableFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapJoinAfterDetachFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapJoinAfterDetachFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapDetachAfterJoinFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapDetachAfterJoinFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapThreadJoiningFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapThreadJoiningFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapMsgFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapMsgFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapAssertFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapAssertFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapTodoFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapTodoFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_assertFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_assertFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_primFailFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_primFailFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_todoFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_todoFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_applyFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_applyFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_applyExactFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_applyExactFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_applyShimFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_applyShimFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_strFromBytesFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_strFromBytesFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_strFromCFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_strFromCFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_strOneCharFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_strOneCharFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_strEmptyFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_strEmptyFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_getenvFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_getenvFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_getcwdFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_getcwdFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_execPathFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_execPathFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_realPathFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_realPathFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_vdsoClockHash
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_vdsoClockHash:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_initVdsoFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_initVdsoFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_nowUsFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_nowUsFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_sleepUsFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_sleepUsFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_isTtyFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_isTtyFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_hostStatusFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_hostStatusFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_cleanupPushFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_cleanupPushFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_cleanupPopFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_cleanupPopFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_hostReadLineFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_hostReadLineFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_hostReadBytesFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_hostReadBytesFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fsFailCmpInstrs
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fsFailCmpInstrs:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fsDoneLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fsDoneLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fsFailFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fsFailFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_strToCFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_strToCFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_strToC2Fn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_strToC2Fn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_strCopyIntoFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_strCopyIntoFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_cStrCpyFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_cStrCpyFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_u64ToDecFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_u64ToDecFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_statPathFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_statPathFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_lstatPathFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_lstatPathFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fileExistsFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fileExistsFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fileMtimeFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fileMtimeFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fileSizeFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fileSizeFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_tryIsDirFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_tryIsDirFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_tryReadFileFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_tryReadFileFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_tryReadFileRangeFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_tryReadFileRangeFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_tryWriteFileFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_tryWriteFileFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_tryWriteFileAtomicFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_tryWriteFileAtomicFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_tryMakeDirFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_tryMakeDirFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_tryMakeDirExclusiveFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_tryMakeDirExclusiveFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_tryRemoveFileFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_tryRemoveFileFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_tryRenameFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_tryRenameFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trySymlinkFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trySymlinkFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_removeTreeFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_removeTreeFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_tryRemoveTreeFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_tryRemoveTreeFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dirOpenFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dirOpenFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dirNamesFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dirNamesFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dirCloseFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dirCloseFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_childPushFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_childPushFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_childDropFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_childDropFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_killChildTreeFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_killChildTreeFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_sigBlockFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_sigBlockFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_sigUnblockFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_sigUnblockFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_cmdRunShFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_cmdRunShFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_spawnExecFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_spawnExecFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_waitPidFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_waitPidFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_exitWithFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_exitWithFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_sessionAddFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_sessionAddFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_sessionFindFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_sessionFindFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_sessionClearFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_sessionClearFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_execArgvPathFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_execArgvPathFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_spawnPipedFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_spawnPipedFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_spawnPtyFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_spawnPtyFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_childWriteFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_childWriteFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_childReadFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_childReadFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_childCloseFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_childCloseFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_childResizeFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_childResizeFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_envLookupFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_envLookupFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_parseU64Fn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_parseU64Fn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_initStackFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_initStackFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_initMemFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_initMemFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_cgroupCpusFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_cgroupCpusFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_initCpusFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_initCpusFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_initTimeoutFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_initTimeoutFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_sigreturnStubFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_sigreturnStubFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_sigalrmFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_sigalrmFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapMemLimitFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_trapMemLimitFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_envFilterFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_envFilterFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_heapLockFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_heapLockFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_heapUnlockFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_heapUnlockFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_childLockFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_childLockFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_childUnlockFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_childUnlockFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_initTcbBase
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_initTcbBase:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_initTcbFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_initTcbFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_initTcbScratchFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_initTcbScratchFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_initThreadsFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_initThreadsFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_wakeThreadEvent
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_wakeThreadEvent:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_safepointFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_safepointFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_blockBeginFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_blockBeginFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_blockEndFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_blockEndFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_blockBeginIfThreadedFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_blockBeginIfThreadedFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_blockEndIfThreadedFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_blockEndIfThreadedFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadRegisterFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadRegisterFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_deadStackPushFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_deadStackPushFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_deadStackPopFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_deadStackPopFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadWaitDeadFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadWaitDeadFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadSpawnFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadSpawnFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadJoinFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadJoinFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadDetachFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadDetachFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadYieldFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadYieldFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadIdFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadIdFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadParallelismFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_threadParallelismFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_mutexNewFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_mutexNewFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_mutexLockFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_mutexLockFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_mutexTryLockFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_mutexTryLockFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_mutexUnlockFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_mutexUnlockFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_condvarNewFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_condvarNewFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_condvarWaitFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_condvarWaitFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_condvarSignalFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_condvarSignalFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_condvarBroadcastFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_condvarBroadcastFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_atomicNewFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_atomicNewFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_atomicLoadFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_atomicLoadFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_atomicStoreFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_atomicStoreFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_atomicFetchAddFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_atomicFetchAddFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_atomicExchangeFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_atomicExchangeFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_atomicCasFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_atomicCasFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberStagesLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberStagesLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberItersLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberItersLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberCountLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberCountLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberAlloc0Label
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberAlloc0Label:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberPhaseLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberPhaseLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberOpLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberOpLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberResultLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberResultLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberAccLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberAccLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberDoneLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberDoneLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberAlloc1Label
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberAlloc1Label:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberPerfIters
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberPerfIters:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberEnvKey
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberEnvKey:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_nativeRodata
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_nativeRodata:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberStackBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberStackBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberIters
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberIters:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberMagicBase
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberMagicBase:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberNewFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberNewFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberFreeFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberFreeFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberSwitchFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberSwitchFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberHandlersLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberHandlersLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberH1Label
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberH1Label:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberH2Label
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberH2Label:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberHopKeyLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberHopKeyLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberHopValLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberHopValLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberHopFrameLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberHopFrameLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberHresumeLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberHresumeLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberHaccLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberHaccLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberHdoneLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberHdoneLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberEntryFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberEntryFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberHallocLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberHallocLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerKeyOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerKeyOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerNameOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerNameOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerRetOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerRetOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerOpHOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerOpHOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerPrevOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerPrevOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerCompOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerCompOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberSelftestFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberSelftestFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerFrameBytes
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerFrameBytes:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerHandlerFiberOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerHandlerFiberOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerOpValOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerOpValOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerResumeValOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerResumeValOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerResultOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerResultOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerStatusOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerStatusOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerUsedOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerUsedOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerCompClosureOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerCompClosureOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerLoopSpOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerLoopSpOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerPerfFiberOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerPerfFiberOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerResumeDepthOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerResumeDepthOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerKindOff
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerKindOff:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerKindInline
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerKindInline:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerStatusPerformed
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerStatusPerformed:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerStatusDone
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_handlerStatusDone:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dAllocLabel
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dAllocLabel:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_nativeBss
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_nativeBss:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberPerformFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberPerformFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_opDoubleFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_opDoubleFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_opAdd100Fn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_opAdd100Fn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberSwitchTailFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_fiberSwitchTailFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_restoreHandlerLoopFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_restoreHandlerLoopFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_switchToHandlerFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_switchToHandlerFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dChildEntryFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dChildEntryFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_cleanupsUnwindFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_cleanupsUnwindFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dHandleImplFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dHandleImplFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dHandleFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dHandleFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dHandleAFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dHandleAFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dHandleInlineFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dHandleInlineFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dSelfFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dSelfFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dPerformFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dPerformFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dResumeFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dResumeFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dResumeNtFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dResumeNtFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dSelftestRetFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dSelftestRetFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dSelftestOphFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dSelftestOphFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dSelftestCompFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_dSelftestCompFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_nativeRtFuncs
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Runtime_x46_nativeRtFuncs:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Audit_x46_auditCategories
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Audit_x46_auditCategories:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Devirt_x46_devirtDepth
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Devirt_x46_devirtDepth:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_directEffectIdBase
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_directEffectIdBase:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_coreHandlerNames
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_coreHandlerNames:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_coreHandlerIdNames
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_coreHandlerIdNames:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Range_x46_fullRange:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Params_x46_factRounds
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Params_x46_factRounds:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Regs_x46_maxPromoted
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Regs_x46_maxPromoted:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Regs_x46_maxExtraPromoted
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Regs_x46_maxExtraPromoted:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Regs_x46_extraPromotableRegs
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Regs_x46_extraPromotableRegs:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Regs_x46_promotableRegs
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Regs_x46_promotableRegs:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Regs_x46_straightPromoteMin
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Regs_x46_straightPromoteMin:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheCap
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheCap:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Regs_x46_callerSavedRegs
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Regs_x46_callerSavedRegs:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Regs_x46_flagCandidateRegs
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Regs_x46_flagCandidateRegs:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Specialize_x46_scalarArgSyms
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Specialize_x46_scalarArgSyms:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Specialize_x46_cloneBudget
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Specialize_x46_cloneBudget:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Specialize_x46_perDefBudget
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Specialize_x46_perDefBudget:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineSize
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineSize:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBudget
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBudget:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Inline_x46_scalarArgSyms
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Inline_x46_scalarArgSyms:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Inline_x46_scalarInlineSize
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Inline_x46_scalarInlineSize:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Inline_x46_tailInlineSize
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Inline_x46_tailInlineSize:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Inline_x46_tailInlineBudget
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Inline_x46_tailInlineBudget:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyDefs
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyDefs:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineFloatLetsDefs
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineFloatLetsDefs:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Module_x46_scalarRegs
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Module_x46_scalarRegs:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Module_x46_allocLeafToR11
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Module_x46_allocLeafToR11:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Module_x46_allocLeafToR10
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Module_x46_allocLeafToR10:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Module_x46_scalarRetryDepth
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Module_x46_scalarRetryDepth:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Module_x46_scalarDepthBudget
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Module_x46_scalarDepthBudget:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Module_x46_floatRenderName
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Module_x46_floatRenderName:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Module_x46_closureArgRegs
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Module_x46_closureArgRegs:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Module_x46_trapImpossible
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Module_x46_trapImpossible:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Module_x46_loopAlignLimit
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Module_x46_loopAlignLimit:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Module_x46_pureRtLabels
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Module_x46_pureRtLabels:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Module_x46_strArgAtFn
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Module_x46_strArgAtFn:
  .zero 8
.globl rt_caf_Vuna_x46_Target_x46_Native_x46_Module_x46_nativePipelineFull
.align 8
rt_caf_Vuna_x46_Target_x46_Native_x46_Module_x46_nativePipelineFull:
  .zero 8
.globl rt_caf_Vunac_x46_Driver_x46_Target_x46_stripLocProgram
.align 8
rt_caf_Vunac_x46_Driver_x46_Target_x46_stripLocProgram:
  .zero 8
.globl rt_caf_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_renderShort
.align 8
rt_caf_Vunac_x46_Base_x46_Diagnostic_x46_Render_x46_renderShort:
  .zero 8
.globl rt_caf_Vunac_x46_Driver_x46_CheckPolicy_x46_emptyCheckSuppression
.align 8
rt_caf_Vunac_x46_Driver_x46_CheckPolicy_x46_emptyCheckSuppression:
  .zero 8
.globl rt_caf_Vunac_x46_Driver_x46_CompilerCli_x46_fixableWarningCodes
.align 8
rt_caf_Vunac_x46_Driver_x46_CompilerCli_x46_fixableWarningCodes:
  .zero 8
.globl rt_caf_Vunac_x46_Driver_x46_CompilerCli_x46_checkFixPasses
.align 8
rt_caf_Vunac_x46_Driver_x46_CompilerCli_x46_checkFixPasses:
  .zero 8
.globl rt_caf_Vunac_x46_Driver_x46_CompilerCli_x46_testWalkFuel
.align 8
rt_caf_Vunac_x46_Driver_x46_CompilerCli_x46_testWalkFuel:
  .zero 8
.globl rt_caf_Main_x46_describeText
.align 8
rt_caf_Main_x46_describeText:
  .zero 8
.globl rt_caf_main
.align 8
rt_caf_main:
  .zero 8
.globl rt_caf_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9407
.align 8
rt_caf_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9407:
  .zero 8
.globl rt_caf_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9416
.align 8
rt_caf_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9416:
  .zero 8
.globl rt_caf_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9421
.align 8
rt_caf_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9421:
  .zero 8
.globl rt_caf_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9423
.align 8
rt_caf_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9423:
  .zero 8
.globl rt_caf_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9424
.align 8
rt_caf_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9424:
  .zero 8
.globl rt_caf_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9432
.align 8
rt_caf_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9432:
  .zero 8
.globl rt_caf_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9434
.align 8
rt_caf_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9434:
  .zero 8
.globl rt_caf_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9437
.align 8
rt_caf_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9437:
  .zero 8
.globl rt_caf_end
.align 8
rt_caf_end:
.section .text
.globl rt_strUnpack
rt_strUnpack:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  mov rdi, 24
  call rt_alloc
  mov qword ptr [rbp-24], rax
  mov qword ptr [rax], 0
  mov qword ptr [rax+8], 0
  mov qword ptr [rax+16], 0
  mov rcx, [rbp-16]
  mov rcx, [rcx]
  mov qword ptr [rbp-32], rcx
  .Lrt_bridge_unpack_loop:
  mov rcx, [rbp-32]
  test rcx, rcx
  jz .Lrt_bridge_unpack_done
  sub rcx, 1
  mov qword ptr [rbp-32], rcx
  mov rsi, [rbp-16]
  lea rsi, [rsi+8]
  movzx rdx, byte ptr [rsi+rcx]
  mov qword ptr [rbp-40], rdx
  mov rdi, 24
  call rt_alloc
  mov qword ptr [rax], 1
  mov rdx, [rbp-40]
  mov qword ptr [rax+8], rdx
  mov rdx, [rbp-24]
  mov qword ptr [rax+16], rdx
  mov qword ptr [rbp-24], rax
  jmp .Lrt_bridge_unpack_loop
  .Lrt_bridge_unpack_done:
  mov rax, [rbp-24]
  mov rsp, rbp
  pop rbp
  ret
.globl rt_strPack
rt_strPack:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rdi
  mov qword ptr [rbp-32], 0
  .Lrt_bridge_pack_count:
  mov rdx, [rbp-24]
  mov rax, [rdx]
  cmp rax, 0
  je .Lrt_bridge_pack_counted
  mov rcx, [rbp-32]
  add rcx, 1
  mov qword ptr [rbp-32], rcx
  mov rdx, [rdx+16]
  mov qword ptr [rbp-24], rdx
  jmp .Lrt_bridge_pack_count
  .Lrt_bridge_pack_counted:
  mov rdi, [rbp-32]
  call rt_str_alloc
  mov qword ptr [rbp-40], rax
  mov rcx, [rbp-32]
  mov qword ptr [rax], rcx
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-16]
  mov qword ptr [rbp-24], rdx
  .Lrt_bridge_pack_fill:
  mov rdx, [rbp-24]
  mov rax, [rdx]
  cmp rax, 0
  je .Lrt_bridge_pack_done
  mov rax, [rdx+8]
  mov rdi, [rbp-40]
  lea rdi, [rdi+8]
  mov rcx, [rbp-48]
  mov byte ptr [rdi+rcx], al
  mov rdx, [rbp-24]
  mov rdx, [rdx+16]
  mov qword ptr [rbp-24], rdx
  mov rcx, [rbp-48]
  add rcx, 1
  mov qword ptr [rbp-48], rcx
  jmp .Lrt_bridge_pack_fill
  .Lrt_bridge_pack_done:
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl rt_getArgs
rt_getArgs:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rdi, 24
  call rt_alloc
  mov qword ptr [rbp-16], rax
  mov qword ptr [rax], 0
  mov rax, [rip + rt_argc]
  sub rax, 1
  mov qword ptr [rbp-24], rax
  .Lrt_getargs_loop:
  mov rcx, [rbp-24]
  cmp rcx, 1
  jl .Lrt_getargs_done
  mov rdx, [rip + rt_argv]
  mov rax, rcx
  shl rax, 3
  add rax, rdx
  mov rdi, [rax]
  call rt_str_from_c
  mov qword ptr [rbp-32], rax
  mov rdi, 24
  call rt_alloc
  mov qword ptr [rax], 1
  mov rcx, [rbp-32]
  mov qword ptr [rax+8], rcx
  mov rcx, [rbp-16]
  mov qword ptr [rax+16], rcx
  mov qword ptr [rbp-16], rax
  mov rcx, [rbp-24]
  sub rcx, 1
  mov qword ptr [rbp-24], rcx
  jmp .Lrt_getargs_loop
  .Lrt_getargs_done:
  mov rax, [rbp-16]
  rt_getArgs_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_build_cmd
rt_build_cmd:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, qword ptr fs:[40]
  add rax, 2400512
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rdi
  mov qword ptr [rbp-32], 1
  .Lrt_bc_loop:
  mov rax, [rbp-24]
  mov rcx, [rax]
  cmp rcx, 0
  je .Lrt_bc_done
  mov rcx, [rbp-32]
  cmp rcx, 1
  je .Lrt_bc_nosep
  mov rcx, [rbp-16]
  mov byte ptr [rcx], 32
  add rcx, 1
  mov qword ptr [rbp-16], rcx
  .Lrt_bc_nosep:
  mov qword ptr [rbp-32], 0
  mov rcx, [rbp-16]
  mov byte ptr [rcx], 39
  add rcx, 1
  mov qword ptr [rbp-16], rcx
  mov rax, [rbp-24]
  mov r8, [rax+8]
  mov r9, [r8]
  xor r10, r10
  lea r11, [r8+8]
  .Lrt_bc_chars:
  cmp r10, r9
  jge .Lrt_bc_chars_done
  mov rcx, [rbp-16]
  movzx rax, byte ptr [r11+r10]
  cmp rax, 39
  je .Lrt_bc_quote
  mov byte ptr [rcx], al
  add rcx, 1
  mov qword ptr [rbp-16], rcx
  jmp .Lrt_bc_next
  .Lrt_bc_quote:
  mov byte ptr [rcx], 39
  mov byte ptr [rcx+1], 92
  mov byte ptr [rcx+2], 39
  mov byte ptr [rcx+3], 39
  add rcx, 4
  mov qword ptr [rbp-16], rcx
  .Lrt_bc_next:
  add r10, 1
  jmp .Lrt_bc_chars
  .Lrt_bc_chars_done:
  mov rcx, [rbp-16]
  mov byte ptr [rcx], 39
  add rcx, 1
  mov qword ptr [rbp-16], rcx
  mov rax, [rbp-24]
  mov rax, [rax+16]
  mov qword ptr [rbp-24], rax
  jmp .Lrt_bc_loop
  .Lrt_bc_done:
  mov rcx, [rbp-16]
  mov byte ptr [rcx], 0
  mov rax, qword ptr fs:[40]
  add rax, 2400512
  rt_build_cmd_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_tryRunIn
rt_tryRunIn:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rdi, [rbp-24]
  call rt_build_cmd
  mov rdi, [rbp-16]
  call rt_str_to_c
  mov rdi, rax
  mov rsi, qword ptr fs:[40]
  add rsi, 2400512
  call rt_cmd_run_sh
  rt_tryRunIn_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_spawn_self
rt_spawn_self:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, qword ptr fs:[40]
  add rax, 2470144
  lea rcx, [rip + rt_data_proc_self_exe]
  mov qword ptr [rax], rcx
  mov qword ptr [rbp-16], 1
  mov qword ptr [rbp-24], rdi
  mov rax, qword ptr fs:[40]
  add rax, 2472192
  mov qword ptr [rbp-32], rax
  .Lrt_spw_loop:
  mov rax, [rbp-24]
  mov rcx, [rax]
  cmp rcx, 0
  je .Lrt_spw_done
  mov rax, [rbp-24]
  mov rdi, [rax+8]
  mov rsi, [rbp-32]
  mov qword ptr [rbp-40], rsi
  call rt_str_copy_into
  add rax, 1
  mov qword ptr [rbp-32], rax
  mov rcx, [rbp-16]
  mov rdx, qword ptr fs:[40]
  add rdx, 2470144
  shl rcx, 3
  add rdx, rcx
  mov rcx, [rbp-40]
  mov qword ptr [rdx], rcx
  mov rcx, [rbp-16]
  add rcx, 1
  mov qword ptr [rbp-16], rcx
  mov rax, [rbp-24]
  mov rax, [rax+16]
  mov qword ptr [rbp-24], rax
  jmp .Lrt_spw_loop
  .Lrt_spw_done:
  mov rcx, [rbp-16]
  mov rdx, qword ptr fs:[40]
  add rdx, 2470144
  shl rcx, 3
  add rdx, rcx
  mov qword ptr [rdx], 0
  mov rdi, qword ptr fs:[40]
  add rdi, 2470144
  mov rsi, [rbp-16]
  call rt_spawn_exec
  rt_spawn_self_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_spawn_piped
rt_spawn_piped:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, qword ptr fs:[40]
  add rax, 2472192
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rdi
  .Lrt_spp_loop:
  mov rax, [rbp-24]
  mov rcx, [rax]
  cmp rcx, 0
  je .Lrt_spp_done
  mov rdi, [rax+8]
  mov rsi, [rbp-32]
  mov qword ptr [rbp-40], rsi
  call rt_str_copy_into
  add rax, 1
  mov qword ptr [rbp-32], rax
  mov rcx, [rbp-16]
  mov rdx, qword ptr fs:[40]
  add rdx, 2470144
  shl rcx, 3
  add rdx, rcx
  mov rcx, [rbp-40]
  mov qword ptr [rdx], rcx
  mov rcx, [rbp-16]
  add rcx, 1
  mov qword ptr [rbp-16], rcx
  mov rax, [rbp-24]
  mov rax, [rax+16]
  mov qword ptr [rbp-24], rax
  jmp .Lrt_spp_loop
  .Lrt_spp_done:
  mov rcx, [rbp-16]
  mov rdx, qword ptr fs:[40]
  add rdx, 2470144
  shl rcx, 3
  add rdx, rcx
  mov qword ptr [rdx], 0
  mov rdi, qword ptr fs:[40]
  add rdi, 2470144
  mov rsi, [rbp-16]
  call rt_spawn_piped_exec
  rt_spawn_piped_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_spawn_pty
rt_spawn_pty:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-40], rdi
  mov qword ptr [rbp-48], rsi
  mov rax, qword ptr fs:[40]
  add rax, 2472192
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rdx
  .Lrt_spt_loop:
  mov rax, [rbp-24]
  mov rcx, [rax]
  cmp rcx, 0
  je .Lrt_spt_done
  mov rdi, [rax+8]
  mov rsi, [rbp-32]
  mov qword ptr [rbp-56], rsi
  call rt_str_copy_into
  add rax, 1
  mov qword ptr [rbp-32], rax
  mov rcx, [rbp-16]
  mov rdx, qword ptr fs:[40]
  add rdx, 2470144
  shl rcx, 3
  add rdx, rcx
  mov rcx, [rbp-56]
  mov qword ptr [rdx], rcx
  mov rcx, [rbp-16]
  add rcx, 1
  mov qword ptr [rbp-16], rcx
  mov rax, [rbp-24]
  mov rax, [rax+16]
  mov qword ptr [rbp-24], rax
  jmp .Lrt_spt_loop
  .Lrt_spt_done:
  mov rcx, [rbp-16]
  mov rdx, qword ptr fs:[40]
  add rdx, 2470144
  shl rcx, 3
  add rdx, rcx
  mov qword ptr [rdx], 0
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, qword ptr fs:[40]
  add rdx, 2470144
  mov rcx, [rbp-16]
  call rt_spawn_pty_exec
  rt_spawn_pty_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_sort_list
rt_sort_list:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], rdi
  mov rdi, 24
  call rt_alloc
  mov qword ptr [rax], 0
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rax
  .Lrt_sl_loop:
  mov rax, [rbp-40]
  mov rcx, [rax]
  cmp rcx, 0
  je .Lrt_sl_done
  mov rcx, [rax+16]
  mov qword ptr [rbp-24], rcx
  mov rcx, [rbp-32]
  mov qword ptr [rax+16], rcx
  mov rdi, rax
  call rt_write_barrier
  mov rdi, [rbp-16]
  mov rsi, [rbp-40]
  call rt_insert_sorted
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  jmp .Lrt_sl_loop
  .Lrt_sl_done:
  mov rax, [rbp-16]
  rt_sort_list_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_insert_sorted
rt_insert_sorted:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rax, [rdi]
  cmp rax, 0
  je .Lrt_is_before
  mov rax, [rsi+8]
  mov rcx, [rdi+8]
  mov rdi, rax
  mov rsi, rcx
  call rt_str_compare
  cmp rax, 0
  jle .Lrt_is_before
  mov rcx, [rbp-16]
  mov qword ptr [rbp-32], rcx
  .Lrt_is_walk:
  mov rcx, [rbp-32]
  mov rdx, [rcx+16]
  mov rax, [rdx]
  cmp rax, 0
  je .Lrt_is_append
  mov rdi, [rbp-24]
  mov rdi, [rdi+8]
  mov rsi, [rdx+8]
  call rt_str_compare
  cmp rax, 0
  jle .Lrt_is_splice
  mov rcx, [rbp-32]
  mov rcx, [rcx+16]
  mov qword ptr [rbp-32], rcx
  jmp .Lrt_is_walk
  .Lrt_is_splice:
  mov rcx, [rbp-32]
  mov rdx, [rbp-24]
  mov r8, [rcx+16]
  mov qword ptr [rdx+16], r8
  mov qword ptr [rcx+16], rdx
  mov rdi, rcx
  call rt_write_barrier
  mov rax, [rbp-16]
  jmp rt_insert_sorted_end
  .Lrt_is_append:
  mov rcx, [rbp-32]
  mov rdx, [rbp-24]
  mov qword ptr [rcx+16], rdx
  mov rdi, rcx
  call rt_write_barrier
  mov rax, [rbp-16]
  jmp rt_insert_sorted_end
  .Lrt_is_before:
  mov rdx, [rbp-24]
  mov rcx, [rbp-16]
  mov qword ptr [rdx+16], rcx
  mov rax, rdx
  rt_insert_sorted_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_tryReadDir
rt_tryReadDir:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], 0
  xor rax, rax
  mov qword ptr fs:[32], rax
  call rt_str_to_c
  mov rdi, rax
  call rt_dir_open
  cmp rax, 0
  jl .Lrt_rd_fail
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-24]
  call rt_dir_names
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call rt_dir_close
  mov rax, [rbp-32]
  cmp rax, 0
  jl .Lrt_rd_fail
  mov rdi, 24
  call rt_alloc
  mov qword ptr [rax], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  sub rax, 1
  mov qword ptr [rbp-40], rax
  .Lrt_rd_loop:
  mov rcx, [rbp-40]
  cmp rcx, 0
  jl .Lrt_rd_built
  mov rcx, [rbp-40]
  shl rcx, 3
  mov rdx, qword ptr fs:[40]
  add rdx, 41216
  add rdx, rcx
  mov rdi, [rdx]
  call rt_str_from_c
  mov qword ptr [rbp-56], rax
  mov rdi, 24
  call rt_alloc
  mov qword ptr [rax], 1
  mov rcx, [rbp-56]
  mov qword ptr [rax+8], rcx
  mov rcx, [rbp-48]
  mov qword ptr [rax+16], rcx
  mov qword ptr [rbp-48], rax
  mov rcx, [rbp-40]
  sub rcx, 1
  mov qword ptr [rbp-40], rcx
  jmp .Lrt_rd_loop
  .Lrt_rd_built:
  mov rdi, [rbp-48]
  call rt_sort_list
  jmp rt_tryReadDir_end
  .Lrt_rd_fail:
  mov rdi, rax
  call rt_fs_fail
  mov rdi, 24
  call rt_alloc
  mov qword ptr [rax], 0
  rt_tryReadDir_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_strConcatMany
rt_strConcatMany:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rdi
  mov qword ptr [rbp-32], 0
  .Lrt_bridge_cm_count:
  mov rdx, [rbp-24]
  mov rax, [rdx]
  cmp rax, 0
  je .Lrt_bridge_cm_counted
  mov rdx, [rdx+8]
  mov rcx, [rbp-32]
  add rcx, [rdx]
  mov qword ptr [rbp-32], rcx
  mov rdx, [rbp-24]
  mov rdx, [rdx+16]
  mov qword ptr [rbp-24], rdx
  jmp .Lrt_bridge_cm_count
  .Lrt_bridge_cm_counted:
  mov rdi, [rbp-32]
  call rt_str_alloc
  mov qword ptr [rbp-40], rax
  mov rcx, [rbp-32]
  mov qword ptr [rax], rcx
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-16]
  mov qword ptr [rbp-24], rdx
  .Lrt_bridge_cm_fill:
  mov rdx, [rbp-24]
  mov rax, [rdx]
  cmp rax, 0
  je .Lrt_bridge_cm_done
  mov rdx, [rdx+8]
  mov qword ptr [rbp-56], rdx
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  lea rdi, [rdi+8]
  mov rcx, [rbp-48]
  add rdi, rcx
  mov rsi, [rbp-56]
  lea rsi, [rsi+8]
  mov rcx, [rbp-64]
  rep movsb
  mov rcx, [rbp-48]
  add rcx, [rbp-64]
  mov qword ptr [rbp-48], rcx
  mov rdx, [rbp-24]
  mov rdx, [rdx+16]
  mov qword ptr [rbp-24], rdx
  jmp .Lrt_bridge_cm_fill
  .Lrt_bridge_cm_done:
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl rt_strArgAt
rt_strArgAt:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  .Lrt_bridge_argat_loop:
  cmp rsi, 0
  jle .Lrt_bridge_argat_done
  mov rdx, [rdi+16]
  mov rdi, rdx
  sub rsi, 1
  jmp .Lrt_bridge_argat_loop
  .Lrt_bridge_argat_done:
  mov rax, [rdi+8]
  mov rsp, rbp
  pop rbp
  ret
.globl rt_strSubstTemplate
rt_strSubstTemplate:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rdx, [rdi]
  mov qword ptr [rbp-32], rdx
  mov rdx, rsi
  mov rcx, 0
  .Lrt_bridge_st_na_loop:
  mov rax, [rdx]
  cmp rax, 0
  je .Lrt_bridge_st_na_done
  add rcx, 1
  mov rdx, [rdx+16]
  jmp .Lrt_bridge_st_na_loop
  .Lrt_bridge_st_na_done:
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], 0
  .Lrt_bridge_st_c_loop:
  mov rcx, [rbp-56]
  cmp rcx, [rbp-32]
  jge .Lrt_bridge_st_c_done
  mov rdx, [rbp-16]
  lea rdx, [rdx+8]
  movzx rax, byte ptr [rdx+rcx]
  cmp rax, 60
  jne .Lrt_bridge_st_c_plain
  mov rdx, rcx
  add rdx, 1
  mov qword ptr [rbp-64], rdx
  mov qword ptr [rbp-72], 0
  .Lrt_bridge_st_c_digits:
  mov rdx, [rbp-64]
  cmp rdx, [rbp-32]
  jge .Lrt_bridge_st_c_digits_done
  mov r8, [rbp-16]
  lea r8, [r8+8]
  movzx rax, byte ptr [r8+rdx]
  cmp rax, 48
  jl .Lrt_bridge_st_c_digits_done
  cmp rax, 57
  jg .Lrt_bridge_st_c_digits_done
  mov rcx, [rbp-72]
  imul rcx, 10
  add rcx, rax
  sub rcx, 48
  mov qword ptr [rbp-72], rcx
  add rdx, 1
  mov qword ptr [rbp-64], rdx
  jmp .Lrt_bridge_st_c_digits
  .Lrt_bridge_st_c_digits_done:
  mov rdx, [rbp-64]
  cmp rdx, [rbp-32]
  jge .Lrt_bridge_st_c_plain
  mov r8, [rbp-16]
  lea r8, [r8+8]
  movzx rax, byte ptr [r8+rdx]
  cmp rax, 62
  jne .Lrt_bridge_st_c_plain
  mov rcx, [rbp-56]
  add rcx, 1
  cmp rdx, rcx
  jle .Lrt_bridge_st_c_plain
  mov rcx, [rbp-72]
  cmp rcx, [rbp-40]
  jge .Lrt_bridge_st_c_literal
  mov rdi, [rbp-24]
  mov rsi, rcx
  call rt_strArgAt
  mov rdx, [rax]
  mov rcx, [rbp-48]
  add rcx, rdx
  mov qword ptr [rbp-48], rcx
  jmp .Lrt_bridge_st_c_advance
  .Lrt_bridge_st_c_literal:
  mov rdx, [rbp-64]
  sub rdx, [rbp-56]
  add rdx, 1
  mov rcx, [rbp-48]
  add rcx, rdx
  mov qword ptr [rbp-48], rcx
  jmp .Lrt_bridge_st_c_advance
  .Lrt_bridge_st_c_advance:
  mov rdx, [rbp-64]
  add rdx, 1
  mov qword ptr [rbp-56], rdx
  jmp .Lrt_bridge_st_c_loop
  .Lrt_bridge_st_c_plain:
  mov rcx, [rbp-48]
  add rcx, 1
  mov qword ptr [rbp-48], rcx
  mov rcx, [rbp-56]
  add rcx, 1
  mov qword ptr [rbp-56], rcx
  jmp .Lrt_bridge_st_c_loop
  .Lrt_bridge_st_c_done:
  mov rdi, [rbp-48]
  call rt_str_alloc
  mov qword ptr [rbp-80], rax
  mov rcx, [rbp-48]
  mov qword ptr [rax], rcx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-56], 0
  .Lrt_bridge_st_f_loop:
  mov rcx, [rbp-56]
  cmp rcx, [rbp-32]
  jge .Lrt_bridge_st_f_done
  mov rdx, [rbp-16]
  lea rdx, [rdx+8]
  movzx rax, byte ptr [rdx+rcx]
  cmp rax, 60
  jne .Lrt_bridge_st_f_plain
  mov rdx, rcx
  add rdx, 1
  mov qword ptr [rbp-64], rdx
  mov qword ptr [rbp-72], 0
  .Lrt_bridge_st_f_digits:
  mov rdx, [rbp-64]
  cmp rdx, [rbp-32]
  jge .Lrt_bridge_st_f_digits_done
  mov r8, [rbp-16]
  lea r8, [r8+8]
  movzx rax, byte ptr [r8+rdx]
  cmp rax, 48
  jl .Lrt_bridge_st_f_digits_done
  cmp rax, 57
  jg .Lrt_bridge_st_f_digits_done
  mov rcx, [rbp-72]
  imul rcx, 10
  add rcx, rax
  sub rcx, 48
  mov qword ptr [rbp-72], rcx
  add rdx, 1
  mov qword ptr [rbp-64], rdx
  jmp .Lrt_bridge_st_f_digits
  .Lrt_bridge_st_f_digits_done:
  mov rdx, [rbp-64]
  cmp rdx, [rbp-32]
  jge .Lrt_bridge_st_f_plain
  mov r8, [rbp-16]
  lea r8, [r8+8]
  movzx rax, byte ptr [r8+rdx]
  cmp rax, 62
  jne .Lrt_bridge_st_f_plain
  mov rcx, [rbp-56]
  add rcx, 1
  cmp rdx, rcx
  jle .Lrt_bridge_st_f_plain
  mov rcx, [rbp-72]
  cmp rcx, [rbp-40]
  jge .Lrt_bridge_st_f_literal
  mov rdi, [rbp-24]
  mov rsi, rcx
  call rt_strArgAt
  mov qword ptr [rbp-96], rax
  mov rdx, [rax]
  mov qword ptr [rbp-104], rdx
  mov rdi, [rbp-80]
  lea rdi, [rdi+8]
  mov rcx, [rbp-88]
  add rdi, rcx
  mov rsi, [rbp-96]
  lea rsi, [rsi+8]
  mov rcx, [rbp-104]
  rep movsb
  mov rcx, [rbp-88]
  add rcx, [rbp-104]
  mov qword ptr [rbp-88], rcx
  jmp .Lrt_bridge_st_f_advance
  .Lrt_bridge_st_f_literal:
  mov rdx, [rbp-56]
  mov r8, [rbp-64]
  .Lrt_bridge_st_f_lit_loop:
  cmp rdx, r8
  jg .Lrt_bridge_st_f_advance
  mov rcx, [rbp-16]
  lea rcx, [rcx+8]
  movzx rax, byte ptr [rcx+rdx]
  mov rdi, [rbp-80]
  lea rdi, [rdi+8]
  mov rcx, [rbp-88]
  mov byte ptr [rdi+rcx], al
  add rdx, 1
  mov rcx, [rbp-88]
  add rcx, 1
  mov qword ptr [rbp-88], rcx
  jmp .Lrt_bridge_st_f_lit_loop
  .Lrt_bridge_st_f_plain:
  mov rcx, [rbp-56]
  mov rdx, [rbp-16]
  lea rdx, [rdx+8]
  movzx rax, byte ptr [rdx+rcx]
  mov rdi, [rbp-80]
  lea rdi, [rdi+8]
  mov rcx, [rbp-88]
  mov byte ptr [rdi+rcx], al
  mov rcx, [rbp-88]
  add rcx, 1
  mov qword ptr [rbp-88], rcx
  mov rcx, [rbp-56]
  add rcx, 1
  mov qword ptr [rbp-56], rcx
  jmp .Lrt_bridge_st_f_loop
  .Lrt_bridge_st_f_advance:
  mov rdx, [rbp-64]
  add rdx, 1
  mov qword ptr [rbp-56], rdx
  jmp .Lrt_bridge_st_f_loop
  .Lrt_bridge_st_f_done:
  mov rax, [rbp-80]
  mov rsp, rbp
  pop rbp
  ret
.globl rt_arrayFromList
rt_arrayFromList:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rdi
  mov qword ptr [rbp-32], 0
  .Lrt_bridge_afl_count:
  mov rdx, [rbp-24]
  mov rax, [rdx]
  cmp rax, 0
  je .Lrt_bridge_afl_counted
  mov rcx, [rbp-32]
  add rcx, 1
  mov qword ptr [rbp-32], rcx
  mov rdx, [rdx+16]
  mov qword ptr [rbp-24], rdx
  jmp .Lrt_bridge_afl_count
  .Lrt_bridge_afl_counted:
  mov rdi, [rbp-32]
  add rdi, 1
  shl rdi, 3
  call rt_alloc
  mov qword ptr [rbp-40], rax
  mov rcx, [rbp-32]
  mov qword ptr [rax], rcx
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-16]
  mov qword ptr [rbp-24], rdx
  .Lrt_bridge_afl_fill:
  mov rdx, [rbp-24]
  mov rax, [rdx]
  cmp rax, 0
  je .Lrt_bridge_afl_done
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  lea rdx, [rdx+8]
  mov rcx, [rbp-48]
  shl rcx, 3
  mov qword ptr [rdx+rcx], rax
  mov rcx, [rbp-48]
  add rcx, 1
  mov qword ptr [rbp-48], rcx
  mov rdx, [rbp-24]
  mov rdx, [rdx+16]
  mov qword ptr [rbp-24], rdx
  jmp .Lrt_bridge_afl_fill
  .Lrt_bridge_afl_done:
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl rt_arrayToList
rt_arrayToList:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rcx, [rdi]
  mov qword ptr [rbp-24], rcx
  mov qword ptr [rbp-32], rcx
  mov rdi, 24
  call rt_alloc
  mov qword ptr [rbp-40], rax
  mov qword ptr [rax], 0
  mov qword ptr [rax+8], 0
  mov qword ptr [rax+16], 0
  .Lrt_bridge_atl_loop:
  mov rcx, [rbp-32]
  test rcx, rcx
  jz .Lrt_bridge_atl_done
  sub rcx, 1
  mov qword ptr [rbp-32], rcx
  shl rcx, 3
  mov rdx, [rbp-16]
  lea rdx, [rdx+8]
  mov r8, [rdx+rcx]
  mov qword ptr [rbp-48], r8
  mov rdi, 24
  call rt_alloc
  mov qword ptr [rax], 1
  mov r8, [rbp-48]
  mov qword ptr [rax+8], r8
  mov rdx, [rbp-40]
  mov qword ptr [rax+16], rdx
  mov qword ptr [rbp-40], rax
  jmp .Lrt_bridge_atl_loop
  .Lrt_bridge_atl_done:
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl rt_add
rt_add:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov rax, rdi
  add rax, rsi
  rt_add_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_sub
rt_sub:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov rax, rdi
  sub rax, rsi
  rt_sub_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_mul
rt_mul:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov rax, rdi
  imul rax, rsi
  rt_mul_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_div
rt_div:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  test rsi, rsi
  jne .Lrt_div_ok
  call rt_trap_divzero
  .Lrt_div_ok:
  cmp rsi, -1
  jne .Lrt_div_go
  mov r11, 1
  shl r11, 63
  cmp rdi, r11
  jne .Lrt_div_go
  mov rax, rdi
  jmp rt_div_end
  .Lrt_div_go:
  mov rax, rdi
  cqo
  idiv rsi
  rt_div_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_bit_and
rt_bit_and:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov rax, rdi
  and rax, rsi
  rt_bit_and_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_bit_or
rt_bit_or:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov rax, rdi
  or rax, rsi
  rt_bit_or_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_bit_xor
rt_bit_xor:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov rax, rdi
  xor rax, rsi
  rt_bit_xor_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_bit_shl
rt_bit_shl:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  test rsi, rsi
  js .Lrt_bit_shl_zero
  cmp rsi, 64
  jge .Lrt_bit_shl_zero
  mov rax, rdi
  mov rcx, rsi
  shl rax, cl
  jmp rt_bit_shl_end
  .Lrt_bit_shl_zero:
  mov rax, 0
  jmp rt_bit_shl_end
  rt_bit_shl_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_bit_shr
rt_bit_shr:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  test rsi, rsi
  js .Lrt_bit_shr_zero
  cmp rsi, 64
  jge .Lrt_bit_shr_zero
  mov rax, rdi
  mov rcx, rsi
  shr rax, cl
  jmp rt_bit_shr_end
  .Lrt_bit_shr_zero:
  mov rax, 0
  jmp rt_bit_shr_end
  rt_bit_shr_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_eq_int
rt_eq_int:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  cmp rdi, rsi
  sete al
  movzx rax, al
  rt_eq_int_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_neq_int
rt_neq_int:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  cmp rdi, rsi
  setne al
  movzx rax, al
  rt_neq_int_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_lt_int
rt_lt_int:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  cmp rdi, rsi
  setl al
  movzx rax, al
  rt_lt_int_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_le_int
rt_le_int:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  cmp rdi, rsi
  setle al
  movzx rax, al
  rt_le_int_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_gt_int
rt_gt_int:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  cmp rdi, rsi
  setg al
  movzx rax, al
  rt_gt_int_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_ge_int
rt_ge_int:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  cmp rdi, rsi
  setge al
  movzx rax, al
  rt_ge_int_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_nat_add
rt_nat_add:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov rax, rdi
  mov r11, -1
  shr r11, 1
  sub r11, rsi
  cmp rax, r11
  jg .Lrt_nat_add_sat
  add rax, rsi
  jmp rt_nat_add_end
  .Lrt_nat_add_sat:
  mov rax, -1
  shr rax, 1
  rt_nat_add_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_nat_sub
rt_nat_sub:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  cmp rdi, rsi
  jle .Lrt_nat_sub_zero
  mov rax, rdi
  sub rax, rsi
  jmp rt_nat_sub_end
  .Lrt_nat_sub_zero:
  mov rax, 0
  rt_nat_sub_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_nat_mul
rt_nat_mul:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  cmp rdi, 0
  jle .Lrt_nat_mul_zero
  cmp rsi, 0
  jle .Lrt_nat_mul_zero
  mov rax, -1
  shr rax, 1
  cqo
  idiv rsi
  cmp rdi, rax
  jg .Lrt_nat_mul_sat
  mov rax, rdi
  imul rax, rsi
  jmp rt_nat_mul_end
  .Lrt_nat_mul_sat:
  mov rax, -1
  shr rax, 1
  jmp rt_nat_mul_end
  .Lrt_nat_mul_zero:
  mov rax, 0
  rt_nat_mul_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_nat_div
rt_nat_div:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  test rsi, rsi
  jne .Lrt_nat_div_ok
  call rt_trap_divzero
  .Lrt_nat_div_ok:
  mov rax, rdi
  cqo
  idiv rsi
  rt_nat_div_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_nat_to_int
rt_nat_to_int:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov rax, rdi
  rt_nat_to_int_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_nat_from_int
rt_nat_from_int:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  cmp rdi, 0
  jle .Lrt_nat_from_zero
  mov rax, rdi
  jmp rt_nat_from_int_end
  .Lrt_nat_from_zero:
  mov rax, 0
  rt_nat_from_int_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_str_alloc
rt_str_alloc:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  add rdi, 8
  call rt_alloc_leaf
  jmp rt_str_alloc_end
  rt_str_alloc_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_str_length
rt_str_length:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov rax, [rdi]
  rt_str_length_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_str_concat
rt_str_concat:
  push rbp
  mov rbp, rsp
  sub rsp, 40
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rax, [rdi]
  add rax, [rsi]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call rt_str_alloc
  mov r11, rax
  mov rax, [rbp-32]
  mov qword ptr [r11], rax
  lea rdi, [r11+8]
  mov rsi, [rbp-16]
  add rsi, 8
  mov rcx, [rsi-8]
  rep movsb
  mov rsi, [rbp-24]
  add rsi, 8
  mov rcx, [rsi-8]
  rep movsb
  mov rax, r11
  jmp rt_str_concat_end
  rt_str_concat_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_bytes_eq
rt_bytes_eq:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  .Lrt_beq_loop:
  cmp rcx, 8
  jb .Lrt_beq_tail
  mov r9, [rdi]
  cmp r9, [rsi]
  jne .Lrt_beq_no
  add rdi, 8
  add rsi, 8
  sub rcx, 8
  jmp .Lrt_beq_loop
  .Lrt_beq_tail:
  test rcx, rcx
  jz .Lrt_beq_yes
  movzx r9, byte ptr [rdi]
  movzx r10, byte ptr [rsi]
  cmp r9, r10
  jne .Lrt_beq_no
  add rdi, 1
  add rsi, 1
  sub rcx, 1
  jmp .Lrt_beq_tail
  .Lrt_beq_yes:
  mov rax, 1
  jmp rt_bytes_eq_end
  .Lrt_beq_no:
  mov rax, 0
  rt_bytes_eq_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_bytes_cmp
rt_bytes_cmp:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  .Lrt_bcmp_loop:
  cmp rcx, 8
  jb .Lrt_bcmp_tail
  mov r9, [rdi]
  mov r10, [rsi]
  cmp r9, r10
  jne .Lrt_bcmp_tail
  add rdi, 8
  add rsi, 8
  sub rcx, 8
  jmp .Lrt_bcmp_loop
  .Lrt_bcmp_tail:
  test rcx, rcx
  jz .Lrt_bcmp_eq
  movzx r9, byte ptr [rdi]
  movzx r10, byte ptr [rsi]
  cmp r9, r10
  jb .Lrt_bcmp_less
  ja .Lrt_bcmp_greater
  add rdi, 1
  add rsi, 1
  sub rcx, 1
  jmp .Lrt_bcmp_tail
  .Lrt_bcmp_eq:
  mov rax, 0
  jmp rt_bytes_cmp_end
  .Lrt_bcmp_less:
  mov rax, -1
  jmp rt_bytes_cmp_end
  .Lrt_bcmp_greater:
  mov rax, 1
  rt_bytes_cmp_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_str_eq
rt_str_eq:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov rax, [rdi]
  cmp rax, [rsi]
  jne .Lrt_seq_false
  mov rcx, [rdi]
  lea rdi, [rdi+8]
  lea rsi, [rsi+8]
  call rt_bytes_eq
  jmp rt_str_eq_end
  .Lrt_seq_false:
  mov rax, 0
  rt_str_eq_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_str_neq
rt_str_neq:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  call rt_str_eq
  xor rax, 1
  jmp rt_str_neq_end
  rt_str_neq_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_str_compare
rt_str_compare:
  push rbp
  mov rbp, rsp
  sub rsp, 24
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rax, [rdi]
  mov rcx, [rsi]
  cmp rax, rcx
  cmovle rcx, rax
  lea rdi, [rdi+8]
  lea rsi, [rsi+8]
  call rt_bytes_cmp
  cmp rax, 0
  jne .Lrt_sc_done
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rax, [rdi]
  cmp rax, [rsi]
  jl .Lrt_sc_less
  jg .Lrt_sc_greater
  mov rax, 0
  jmp .Lrt_sc_done
  .Lrt_sc_less:
  mov rax, -1
  jmp .Lrt_sc_done
  .Lrt_sc_greater:
  mov rax, 1
  .Lrt_sc_done:
  rt_str_compare_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_str_lt
rt_str_lt:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  call rt_str_compare
  cmp rax, 0
  setl al
  movzx rax, al
  jmp rt_str_lt_end
  rt_str_lt_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_str_le
rt_str_le:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  call rt_str_compare
  cmp rax, 0
  setle al
  movzx rax, al
  jmp rt_str_le_end
  rt_str_le_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_str_gt
rt_str_gt:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  call rt_str_compare
  cmp rax, 0
  setg al
  movzx rax, al
  jmp rt_str_gt_end
  rt_str_gt_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_str_ge
rt_str_ge:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  call rt_str_compare
  cmp rax, 0
  setge al
  movzx rax, al
  jmp rt_str_ge_end
  rt_str_ge_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_str_from_int
rt_str_from_int:
  push rbp
  mov rbp, rsp
  sub rsp, 40
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rax, rdi
  mov r9, 0
  test rax, rax
  jns .Lrt_fi_pos
  neg rax
  mov r9, 1
  .Lrt_fi_pos:
  mov qword ptr [rbp-40], r9
  mov qword ptr [rbp-24], rax
  mov rcx, 1
  mov r10, 10
  .Lrt_fi_count:
  cmp rax, r10
  jb .Lrt_fi_count_done
  xor rdx, rdx
  div r10
  add rcx, 1
  jmp .Lrt_fi_count
  .Lrt_fi_count_done:
  mov rax, rcx
  test r9, r9
  jz .Lrt_fi_len_ok
  add rax, 1
  .Lrt_fi_len_ok:
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call rt_str_alloc
  mov r11, rax
  mov r9, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [r11], rdx
  mov rax, [rbp-24]
  lea rdi, [r11+8]
  add rdi, [rbp-32]
  mov r10, 10
  .Lrt_fi_fill:
  xor rdx, rdx
  div r10
  sub rdi, 1
  add rdx, 48
  mov byte ptr [rdi], dl
  cmp rax, 0
  jne .Lrt_fi_fill
  test r9, r9
  jz .Lrt_fi_done
  sub rdi, 1
  mov byte ptr [rdi], 45
  .Lrt_fi_done:
  mov rax, r11
  jmp rt_str_from_int_end
  rt_str_from_int_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_str_at
rt_str_at:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  cmp rsi, 0
  jl .Lrt_sat_neg
  cmp rsi, [rdi]
  jge .Lrt_sat_neg
  lea rdx, [rdi+8]
  add rdx, rsi
  movzx rax, byte ptr [rdx]
  jmp rt_str_at_end
  .Lrt_sat_neg:
  mov rax, -1
  jmp rt_str_at_end
  rt_str_at_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_str_substring
rt_str_substring:
  push rbp
  mov rbp, rsp
  sub rsp, 40
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdx
  mov rax, [rdx]
  mov qword ptr [rbp-24], rax
  mov rax, rdi
  cmp rax, 0
  jge .Lrt_ssub_st_hi
  mov rax, 0
  .Lrt_ssub_st_hi:
  cmp rax, [rbp-24]
  jle .Lrt_ssub_st_ok
  mov rax, [rbp-24]
  .Lrt_ssub_st_ok:
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  cmp rax, 0
  jge .Lrt_ssub_ln_hi
  mov rax, 0
  .Lrt_ssub_ln_hi:
  mov rcx, [rbp-24]
  sub rcx, [rbp-32]
  cmp rax, rcx
  jle .Lrt_ssub_ln_ok
  mov rax, rcx
  .Lrt_ssub_ln_ok:
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call rt_str_alloc
  mov r11, rax
  mov rdx, [rbp-40]
  mov qword ptr [r11], rdx
  lea rdi, [r11+8]
  mov rsi, [rbp-16]
  add rsi, 8
  add rsi, [rbp-32]
  mov rcx, [rbp-40]
  rep movsb
  mov rax, r11
  jmp rt_str_substring_end
  rt_str_substring_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_str_hash
rt_str_hash:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov r8, [rdi]
  lea rsi, [rdi+8]
  mov r9, 0
  .Lrt_hash4_loop:
  cmp r8, 4
  jb .Lrt_hash_tail
  mov eax, dword ptr [rsi]
  mov rcx, rax
  and rcx, 255
  imul rcx, 2248091
  mov rdx, rax
  shr rdx, 8
  and rdx, 255
  imul rdx, 17161
  add rcx, rdx
  mov rdx, rax
  shr rdx, 16
  and rdx, 255
  imul rdx, 131
  add rcx, rdx
  shr rax, 24
  add rcx, rax
  imul r9, 294499921
  add r9, rcx
  add rsi, 4
  sub r8, 4
  jmp .Lrt_hash4_loop
  .Lrt_hash_tail:
  test r8, r8
  jz .Lrt_hash_done
  .Lrt_hash_loop:
  movzx rax, byte ptr [rsi]
  imul r9, 131
  add r9, rax
  add rsi, 1
  sub r8, 1
  jnz .Lrt_hash_loop
  .Lrt_hash_done:
  mov rax, r9
  jmp rt_str_hash_end
  rt_str_hash_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_effect_id
rt_effect_id:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov r8, [rdi]
  lea rsi, [rdi+8]
  mov r9, 2166136261
  .Lrt_effid_loop:
  test r8, r8
  jz .Lrt_effid_done
  movzx rax, byte ptr [rsi]
  add rsi, 1
  sub r8, 1
  xor r9, rax
  mov rcx, 16777619
  imul r9, rcx
  mov rcx, 4294967295
  and r9, rcx
  jmp .Lrt_effid_loop
  .Lrt_effid_done:
  mov rcx, 1073741823
  and r9, rcx
  mov rax, r9
  jmp rt_effect_id_end
  rt_effect_id_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_print_int
rt_print_int:
  push rbp
  mov rbp, rsp
  sub rsp, 72
  mov qword ptr [rbp-8], 0
  mov r8, rdi
  mov r9, 0
  test r8, r8
  jns .Lrt_pi_pos
  neg r8
  mov r9, 1
  .Lrt_pi_pos:
  mov rcx, rbp
  mov rax, r8
  mov r10, 10
  test rax, rax
  jne .Lrt_pi_loop
  sub rcx, 1
  mov rdx, 48
  mov byte ptr [rcx], dl
  jmp .Lrt_pi_sign
  .Lrt_pi_loop:
  xor rdx, rdx
  div r10
  add rdx, 48
  sub rcx, 1
  mov byte ptr [rcx], dl
  test rax, rax
  jne .Lrt_pi_loop
  .Lrt_pi_sign:
  test r9, r9
  jz .Lrt_pi_write
  sub rcx, 1
  mov rdx, 45
  mov byte ptr [rcx], dl
  .Lrt_pi_write:
  lea rdx, [rbp]
  sub rdx, rcx
  mov rsi, rcx
  mov rax, 1
  mov rdi, 1
  syscall
  mov rax, 1
  mov rdi, 1
  lea rsi, [rip + rt_data_nl]
  mov rdx, 1
  syscall
  jmp rt_print_int_end
  rt_print_int_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_prim_fail
rt_prim_fail:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  jmp rt_trap_msg
  rt_prim_fail_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_trap_msg
rt_trap_msg:
  mov rdx, rdi
  mov rdi, 15
  lea rsi, [rip + rt_data_trap_site_fail]
  xor rcx, rcx
  xor r8, r8
  jmp rt_gc_trap_report
.globl rt_alloc
rt_alloc:
  mov rcx, [rip + rt_alloc_sites_ptr]
  test rcx, rcx
  jz .Lrt_alloc_site_skip_slow
  mov rax, [rip + rt_alloc_owner]
  shl rax, 3
  mov rdx, [rcx+rax]
  add rdx, 1
  mov qword ptr [rcx+rax], rdx
  .Lrt_alloc_site_skip_slow:
  push rdi
  mov rax, [rip + rt_obs_state_sample_mem]
  test rax, rax
  jz .Lrt_alloc_obs_skip
  mov rdx, rbp
  mov rsi, [rsp+8]
  mov rdi, [rsp]
  call rt_obs_mem_tick
  .Lrt_alloc_obs_skip:
  mov r11, [rip + rt_thread_count]
  test r11, r11
  jz .Lrt_alloc_nolock
  call rt_heap_lock_acquire
  mov r11, 1
  jmp .Lrt_alloc_lockflag
  .Lrt_alloc_nolock:
  xor r11, r11
  .Lrt_alloc_lockflag:
  pop rdi
  mov [rip + rt_alloc_req], rdi
  push r11
  mov rax, [rip + rt_alloc_req]
  add rax, 23
  and rax, -16
  mov rcx, 16
  xor r8, r8
  .Lrt_alloc_class_init:
  cmp rcx, rax
  jae .Lrt_alloc_class_init_done
  shl rcx, 1
  add r8, 1
  jmp .Lrt_alloc_class_init
  .Lrt_alloc_class_init_done:
  mov r9, [rip + rt_gc_live]
  add r9, [rip + rt_gc_since]
  add r9, rcx
  mov r10, [rip + rt_mem_limit]
  test r10, r10
  jz .Lrt_alloc_budget_ok
  cmp r9, r10
  jbe .Lrt_alloc_budget_ok
  mov r11, 1
  mov [rip + rt_gc_force_major], r11
  call rt_gc_collect
  jmp .Lrt_alloc_after_gc
  .Lrt_alloc_budget_ok:
  mov r9, [rip + rt_gc_stress]
  test r9, r9
  jz .Lrt_alloc_threshold
  mov r10, [rip + rt_gc_stress_count]
  add r10, 1
  mov [rip + rt_gc_stress_count], r10
  mov r11, [rip + rt_gc_stress_next]
  cmp r10, r11
  jb .Lrt_alloc_go
  xor r10, r10
  mov [rip + rt_gc_stress_count], r10
  mov rax, [rip + rt_gc_stress_rand]
  mov r11, 1664525
  imul r11
  add rax, 1013904223
  mov [rip + rt_gc_stress_rand], rax
  mov r10, [rip + rt_gc_stress_jitter]
  and rax, r10
  mov r10, [rip + rt_gc_stress]
  sub r10, rax
  mov [rip + rt_gc_stress_next], r10
  jmp .Lrt_alloc_do_gc
  .Lrt_alloc_threshold:
  mov r9, [rip + rt_gc_since]
  cmp r9, [rip + rt_gc_threshold]
  jbe .Lrt_alloc_go
  .Lrt_alloc_do_gc:
  call rt_gc_collect
  jmp .Lrt_alloc_after_gc
  .Lrt_alloc_after_gc:
  mov rax, [rip + rt_alloc_req]
  add rax, 23
  and rax, -16
  mov rcx, 16
  xor r8, r8
  .Lrt_alloc_class_after:
  cmp rcx, rax
  jae .Lrt_alloc_class_after_done
  shl rcx, 1
  add r8, 1
  jmp .Lrt_alloc_class_after
  .Lrt_alloc_class_after_done:
  mov r10, [rip + rt_mem_limit]
  test r10, r10
  jz .Lrt_alloc_go
  mov r9, [rip + rt_gc_live]
  add r9, rcx
  cmp r9, r10
  ja .Lrt_alloc_memlimit
  .Lrt_alloc_go:
  cmp rcx, 67108864
  ja .Lrt_alloc_huge
  lea rdx, [rip + rt_free_tbl]
  mov rax, r8
  shl rax, 3
  add rdx, rax
  mov rax, [rdx]
  test rax, rax
  jz .Lrt_alloc_bump
  mov rsi, [rax+8]
  mov qword ptr [rdx], rsi
  mov qword ptr [rax], rcx
  jmp .Lrt_alloc_count
  .Lrt_alloc_bump:
  mov rax, [rip + rt_heap_ptr]
  mov rdx, rax
  add rdx, rcx
  cmp rdx, [rip + rt_arena_end]
  jbe .Lrt_alloc_bump_ok
  mov rdi, rcx
  add rdi, 63
  call rt_pow2_ceil
  cmp rax, 1048576
  jae .Lrt_alloc_seg_size
  mov rax, 1048576
  .Lrt_alloc_seg_size:
  push rax
  mov rsi, rax
  xor rdi, rdi
  mov rdx, 3
  mov r10, 34
  mov r8, -1
  xor r9, r9
  mov rax, 9
  syscall
  cmp rax, 0
  jl rt_trap_oom
  pop r8
  mov rdx, rax
  push rdx
  push r8
  mov rsi, r8
  add rsi, 511
  shr rsi, 9
  xor rdi, rdi
  mov rdx, 3
  mov r10, 34
  mov r8, -1
  xor r9, r9
  mov rax, 9
  syscall
  cmp rax, 0
  jl rt_trap_oom
  mov r11, rax
  pop r8
  pop rdx
  mov qword ptr [rdx+32], r11
  mov r9, [rip + rt_segs]
  mov qword ptr [rdx], r9
  mov [rip + rt_segs], rdx
  mov r9, rdx
  add r9, r8
  mov qword ptr [rdx+8], r9
  mov r9, rdx
  add r9, 48
  mov qword ptr [rdx+16], r9
  mov rcx, 0
  mov qword ptr [rdx+24], rcx
  mov [rip + rt_cur_seg], rdx
  mov [rip + rt_heap_ptr], r9
  mov r9, rdx
  add r9, r8
  mov [rip + rt_arena_end], r9
  mov rdi, rdx
  call rt_seg_index_add
  mov rax, [rip + rt_alloc_req]
  add rax, 23
  and rax, -16
  mov rcx, 16
  xor r8, r8
  .Lrt_alloc_class_grow:
  cmp rcx, rax
  jae .Lrt_alloc_class_grow_done
  shl rcx, 1
  add r8, 1
  jmp .Lrt_alloc_class_grow
  .Lrt_alloc_class_grow_done:
  mov rax, [rip + rt_heap_ptr]
  jmp .Lrt_alloc_bump_ok
  .Lrt_alloc_bump_ok:
  mov qword ptr [rax], rcx
  mov rdx, rax
  add rdx, rcx
  mov [rip + rt_heap_ptr], rdx
  mov r9, [rip + rt_cur_seg]
  mov qword ptr [r9+16], rdx
  jmp .Lrt_alloc_count
  .Lrt_alloc_huge:
  mov rsi, rax
  xor r11, r11
  mov rax, [rip + rt_huge_free]
  .Lrt_alloc_huge_loop:
  test rax, rax
  jz .Lrt_alloc_huge_fresh
  mov r10, [rax]
  and r10, -16
  cmp r10, rsi
  jae .Lrt_alloc_huge_found
  mov r11, rax
  mov rax, [rax+8]
  jmp .Lrt_alloc_huge_loop
  .Lrt_alloc_huge_found:
  mov rdx, [rax+8]
  test r11, r11
  jz .Lrt_alloc_huge_head
  mov qword ptr [r11+8], rdx
  jmp .Lrt_alloc_huge_got
  .Lrt_alloc_huge_head:
  mov [rip + rt_huge_free], rdx
  .Lrt_alloc_huge_got:
  mov qword ptr [rax], r10
  mov rcx, r10
  jmp .Lrt_alloc_count
  .Lrt_alloc_huge_fresh:
  mov rdi, rsi
  add rdi, 63
  call rt_pow2_ceil
  push rax
  mov rsi, rax
  xor rdi, rdi
  mov rdx, 3
  mov r10, 34
  mov r8, -1
  xor r9, r9
  mov rax, 9
  syscall
  cmp rax, 0
  jl rt_trap_oom
  pop r8
  mov rdx, rax
  push rdx
  push r8
  mov rsi, r8
  add rsi, 511
  shr rsi, 9
  xor rdi, rdi
  mov rdx, 3
  mov r10, 34
  mov r8, -1
  xor r9, r9
  mov rax, 9
  syscall
  cmp rax, 0
  jl rt_trap_oom
  mov r11, rax
  pop r8
  pop rdx
  mov qword ptr [rdx+32], r11
  mov r9, [rip + rt_segs]
  mov qword ptr [rdx], r9
  mov [rip + rt_segs], rdx
  mov r9, rdx
  add r9, r8
  mov qword ptr [rdx+8], r9
  mov qword ptr [rdx+16], r9
  mov rcx, 2
  mov qword ptr [rdx+24], rcx
  mov rax, rdx
  add rax, 48
  mov rcx, r8
  sub rcx, 48
  mov qword ptr [rax], rcx
  mov rdi, rdx
  call rt_seg_index_add
  jmp .Lrt_alloc_count
  .Lrt_alloc_count:
  mov r9, [rip + rt_gc_since]
  add r9, rcx
  mov [rip + rt_gc_since], r9
  mov r10, [rip + rt_gc_total_alloc]
  add r10, rcx
  mov [rip + rt_gc_total_alloc], r10
  .Lrt_alloc_ret:
  add rax, 8
  pop r11
  test r11, r11
  jz .Lrt_alloc_unlocked
  call rt_heap_unlock
  .Lrt_alloc_unlocked:
  ret
  .Lrt_alloc_memlimit:
  mov rdx, r9
  sub rdx, rcx
  mov r8, rcx
  mov rcx, r10
  mov rdi, 2
  lea rsi, [rip + rt_data_trap_site_alloc]
  call rt_gc_trap_report
.globl rt_alloc_fast
rt_alloc_fast:
  mov rcx, [rip + rt_alloc_sites_ptr]
  test rcx, rcx
  jz .Lrt_alloc_site_skip_af
  mov rax, [rip + rt_alloc_owner]
  shl rax, 3
  mov rdx, [rcx+rax]
  add rdx, 1
  mov qword ptr [rcx+rax], rdx
  .Lrt_alloc_site_skip_af:
  mov rax, [rip + rt_obs_state_sample_mem]
  test rax, rax
  jz .Lrt_obs_mem_hook_skip_af
  push rdi
  mov rdx, rbp
  mov rsi, [rsp+8]
  mov rcx, rsp
  mov rdi, [rsp]
  call rt_obs_mem_tick
  pop rdi
  .Lrt_obs_mem_hook_skip_af:
  mov rax, rdi
  add rax, 23
  and rax, -16
  cmp rax, 67108864
  ja .Lrt_af_slow
  mov rcx, 16
  xor r8, r8
  .Lrt_af_class:
  cmp rcx, rax
  jae .Lrt_af_class_done
  shl rcx, 1
  add r8, 1
  jmp .Lrt_af_class
  .Lrt_af_class_done:
  mov r9, [rip + rt_thread_count]
  test r9, r9
  jnz .Lrt_af_slow
  mov r9, [rip + rt_gc_stress]
  test r9, r9
  jnz .Lrt_af_slow
  mov r9, [rip + rt_gc_since]
  add r9, rcx
  cmp r9, [rip + rt_gc_threshold]
  ja .Lrt_af_slow
  mov r10, [rip + rt_mem_limit]
  test r10, r10
  jz .Lrt_af_budget_ok
  mov r9, [rip + rt_gc_live]
  add r9, [rip + rt_gc_since]
  add r9, rcx
  cmp r9, r10
  ja .Lrt_af_slow
  .Lrt_af_budget_ok:
  lea rdx, [rip + rt_free_tbl]
  mov rax, r8
  shl rax, 3
  add rdx, rax
  mov rax, [rdx]
  test rax, rax
  jz .Lrt_af_bump
  mov r9, [rax+8]
  mov qword ptr [rdx], r9
  mov qword ptr [rax], rcx
  jmp .Lrt_af_count
  .Lrt_af_bump:
  mov rax, [rip + rt_heap_ptr]
  mov rdx, rax
  add rdx, rcx
  cmp rdx, [rip + rt_arena_end]
  ja .Lrt_af_slow
  mov qword ptr [rax], rcx
  mov [rip + rt_heap_ptr], rdx
  mov r9, [rip + rt_cur_seg]
  mov qword ptr [r9+16], rdx
  .Lrt_af_count:
  mov r9, [rip + rt_gc_since]
  add r9, rcx
  mov [rip + rt_gc_since], r9
  mov r10, [rip + rt_gc_total_alloc]
  add r10, rcx
  mov [rip + rt_gc_total_alloc], r10
  add rax, 8
  ret
  .Lrt_af_slow:
  jmp rt_alloc
.globl rt_alloc16
rt_alloc16:
  mov rax, [rip + rt_heap_ptr]
  mov rdx, rax
  add rdx, 16
  cmp rdx, [rip + rt_arena_end]
  ja .Lrt_alloc16_slow
  mov r9, [rip + rt_gc_since]
  add r9, 16
  cmp r9, [rip + rt_gc_threshold]
  ja .Lrt_alloc16_slow
  mov r9, [rip + rt_alloc_fast_mode]
  test r9, r9
  jnz .Lrt_alloc16_mem
  mov rcx, [rip + rt_alloc_sites_ptr]
  test rcx, rcx
  jz .Lrt_alloc_site_skip_alloc16
  mov rax, [rip + rt_alloc_owner]
  shl rax, 3
  mov rdx, [rcx+rax]
  add rdx, 1
  mov qword ptr [rcx+rax], rdx
  .Lrt_alloc_site_skip_alloc16:
  mov rax, [rip + rt_obs_state_sample_mem]
  test rax, rax
  jz .Lrt_obs_mem_hook_skip_c16
  push rdi
  mov rdx, rbp
  mov rsi, [rsp+8]
  mov rcx, rsp
  mov rdi, 16
  call rt_obs_mem_tick
  pop rdi
  .Lrt_obs_mem_hook_skip_c16:
  mov r9, [rip + rt_thread_count]
  test r9, r9
  jnz .Lrt_alloc16_slow
  mov r9, [rip + rt_gc_stress]
  test r9, r9
  jnz .Lrt_alloc16_slow
  .Lrt_alloc16_mem:
  mov r10, [rip + rt_mem_limit]
  test r10, r10
  jz .Lrt_alloc16_budget
  mov r9, [rip + rt_gc_live]
  add r9, [rip + rt_gc_since]
  add r9, 16
  cmp r9, r10
  ja .Lrt_alloc16_slow
  .Lrt_alloc16_budget:
  lea rdx, [rip + rt_free_tbl]
  mov rax, [rdx]
  test rax, rax
  jz .Lrt_alloc16_bump
  mov r9, [rax+8]
  mov qword ptr [rdx], r9
  mov qword ptr [rax], 16
  jmp .Lrt_alloc16_count
  .Lrt_alloc16_bump:
  mov rax, [rip + rt_heap_ptr]
  mov rdx, rax
  add rdx, 16
  mov qword ptr [rax], 16
  mov [rip + rt_heap_ptr], rdx
  mov r9, [rip + rt_cur_seg]
  mov qword ptr [r9+16], rdx
  .Lrt_alloc16_count:
  mov r9, [rip + rt_gc_since]
  add r9, 16
  mov [rip + rt_gc_since], r9
  mov r10, [rip + rt_gc_total_alloc]
  add r10, 16
  mov [rip + rt_gc_total_alloc], r10
  add rax, 8
  ret
  .Lrt_alloc16_slow:
  mov rdi, 8
  jmp rt_alloc
.globl rt_alloc32
rt_alloc32:
  mov rax, [rip + rt_heap_ptr]
  mov rdx, rax
  add rdx, 32
  cmp rdx, [rip + rt_arena_end]
  ja .Lrt_alloc32_slow
  mov r9, [rip + rt_gc_since]
  add r9, 32
  cmp r9, [rip + rt_gc_threshold]
  ja .Lrt_alloc32_slow
  mov r9, [rip + rt_alloc_fast_mode]
  test r9, r9
  jnz .Lrt_alloc32_mem
  mov rcx, [rip + rt_alloc_sites_ptr]
  test rcx, rcx
  jz .Lrt_alloc_site_skip_alloc32
  mov rax, [rip + rt_alloc_owner]
  shl rax, 3
  mov rdx, [rcx+rax]
  add rdx, 1
  mov qword ptr [rcx+rax], rdx
  .Lrt_alloc_site_skip_alloc32:
  mov rax, [rip + rt_obs_state_sample_mem]
  test rax, rax
  jz .Lrt_obs_mem_hook_skip_c32
  push rdi
  mov rdx, rbp
  mov rsi, [rsp+8]
  mov rcx, rsp
  mov rdi, 32
  call rt_obs_mem_tick
  pop rdi
  .Lrt_obs_mem_hook_skip_c32:
  mov r9, [rip + rt_thread_count]
  test r9, r9
  jnz .Lrt_alloc32_slow
  mov r9, [rip + rt_gc_stress]
  test r9, r9
  jnz .Lrt_alloc32_slow
  .Lrt_alloc32_mem:
  mov r10, [rip + rt_mem_limit]
  test r10, r10
  jz .Lrt_alloc32_budget
  mov r9, [rip + rt_gc_live]
  add r9, [rip + rt_gc_since]
  add r9, 32
  cmp r9, r10
  ja .Lrt_alloc32_slow
  .Lrt_alloc32_budget:
  lea rdx, [rip + rt_free_tbl]
  mov rax, [rdx+8]
  test rax, rax
  jz .Lrt_alloc32_bump
  mov r9, [rax+8]
  mov qword ptr [rdx+8], r9
  mov qword ptr [rax], 32
  jmp .Lrt_alloc32_count
  .Lrt_alloc32_bump:
  mov rax, [rip + rt_heap_ptr]
  mov rdx, rax
  add rdx, 32
  mov qword ptr [rax], 32
  mov [rip + rt_heap_ptr], rdx
  mov r9, [rip + rt_cur_seg]
  mov qword ptr [r9+16], rdx
  .Lrt_alloc32_count:
  mov r9, [rip + rt_gc_since]
  add r9, 32
  mov [rip + rt_gc_since], r9
  mov r10, [rip + rt_gc_total_alloc]
  add r10, 32
  mov [rip + rt_gc_total_alloc], r10
  add rax, 8
  ret
  .Lrt_alloc32_slow:
  mov rdi, 24
  jmp rt_alloc
.globl rt_alloc_leaf
rt_alloc_leaf:
  call rt_alloc
  mov r11, [rax-8]
  or r11, 4
  mov qword ptr [rax-8], r11
  ret
.globl rt_apply
rt_apply:
  push rbp
  mov rbp, rsp
  sub rsp, 56
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rdi+8]
  mov qword ptr [rbp-40], rax
  cmp rsi, rax
  je .Lrt_apply_exact
  jl .Lrt_apply_partial
  jmp .Lrt_apply_over
  .Lrt_apply_exact:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  call rt_apply_exact
  jmp rt_apply_end
  .Lrt_apply_over:
  mov rdi, [rbp-16]
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  call rt_apply_exact
  mov r10, rax
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  shl rcx, 3
  add rdx, rcx
  mov rsi, [rbp-24]
  sub rsi, [rbp-40]
  mov rdi, r10
  call rt_apply
  jmp rt_apply_end
  .Lrt_apply_partial:
  mov rdi, [rbp-24]
  add rdi, 3
  shl rdi, 3
  call rt_alloc
  mov qword ptr [rbp-48], rax
  lea rcx, [rip + rt_apply_shim]
  mov qword ptr [rax], rcx
  mov rcx, [rbp-40]
  sub rcx, [rbp-24]
  mov qword ptr [rax+8], rcx
  mov rcx, [rbp-16]
  mov qword ptr [rax+16], rcx
  lea rdi, [rax+24]
  mov rsi, [rbp-32]
  mov rcx, [rbp-24]
  shl rcx, 3
  rep movsb
  mov rax, [rbp-48]
  jmp rt_apply_end
  rt_apply_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_apply_exact
rt_apply_exact:
  push rbp
  mov rbp, rsp
  sub rsp, 56
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  xor r10, r10
  mov rcx, [rbp-24]
  sub rcx, 5
  cmp rcx, 0
  jle .Lrt_ax_cleanup_done
  mov r10, rcx
  shl r10, 3
  mov r11, rcx
  and r11, 1
  shl r11, 3
  add r10, r11
  .Lrt_ax_cleanup_done:
  mov qword ptr [rbp-40], r10
  mov r8, [rbp-24]
  sub r8, 1
  cmp r8, 5
  jl .Lrt_ax_stack_done
  mov rcx, [rbp-24]
  sub rcx, 5
  and rcx, 1
  cmp rcx, 0
  je .Lrt_ax_nopad
  sub rsp, 8
  .Lrt_ax_nopad:
  .Lrt_ax_pushloop:
  mov rax, r8
  shl rax, 3
  add rax, [rbp-32]
  mov rax, [rax]
  push rax
  sub r8, 1
  cmp r8, 5
  jge .Lrt_ax_pushloop
  .Lrt_ax_stack_done:
  mov rdi, [rbp-16]
  mov rdx, [rbp-32]
  mov rsi, [rdx]
  mov rcx, [rdx+16]
  mov r8, [rdx+24]
  mov r9, [rdx+32]
  mov rax, [rdx+8]
  mov rdx, rax
  mov r11, [rdi]
  call r11
  add rsp, [rbp-40]
  jmp rt_apply_exact_end
  rt_apply_exact_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_apply_shim
rt_apply_shim:
  push rbp
  mov rbp, rsp
  sub rsp, 120
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-48], rsi
  mov qword ptr [rbp-56], rdx
  mov qword ptr [rbp-64], rcx
  mov qword ptr [rbp-72], r8
  mov qword ptr [rbp-80], r9
  mov rax, [rdi+8]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+16]
  mov qword ptr [rbp-32], rax
  mov rcx, [rax+8]
  sub rcx, [rbp-24]
  mov qword ptr [rbp-40], rcx
  mov rax, [rbp-40]
  add rax, [rbp-24]
  shl rax, 3
  add rax, 15
  and rax, -16
  sub rsp, rax
  mov qword ptr [rbp-88], rsp
  xor r8, r8
  .Lrt_sh_cap:
  cmp r8, [rbp-40]
  jge .Lrt_sh_cap_done
  mov r9, r8
  shl r9, 3
  mov rdx, [rbp-88]
  add rdx, r9
  mov rcx, [rbp-16]
  add rcx, 24
  add rcx, r9
  mov rcx, [rcx]
  mov qword ptr [rdx], rcx
  add r8, 1
  jmp .Lrt_sh_cap
  .Lrt_sh_cap_done:
  xor r8, r8
  .Lrt_sh_recv:
  cmp r8, [rbp-24]
  jge .Lrt_sh_recv_done
  mov r9, [rbp-40]
  add r9, r8
  shl r9, 3
  mov rdx, [rbp-88]
  add rdx, r9
  cmp r8, 5
  jge .Lrt_sh_from_stack
  mov rcx, r8
  shl rcx, 3
  mov rax, rbp
  add rax, -48
  sub rax, rcx
  mov rcx, [rax]
  jmp .Lrt_sh_store
  .Lrt_sh_from_stack:
  mov rcx, r8
  sub rcx, 5
  shl rcx, 3
  mov rax, rbp
  add rax, 16
  add rax, rcx
  mov rcx, [rax]
  .Lrt_sh_store:
  mov qword ptr [rdx], rcx
  add r8, 1
  jmp .Lrt_sh_recv
  .Lrt_sh_recv_done:
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  add rsi, [rbp-24]
  mov rdx, [rbp-88]
  call rt_apply
  jmp rt_apply_shim_end
  rt_apply_shim_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_str_from_bytes
rt_str_from_bytes:
  push rbp
  mov rbp, rsp
  sub rsp, 24
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  call rt_str_alloc
  mov r11, rax
  mov rcx, [rbp-24]
  mov qword ptr [r11], rcx
  lea rdi, [r11+8]
  mov rsi, [rbp-16]
  mov rcx, [rbp-24]
  rep movsb
  mov rax, r11
  jmp rt_str_from_bytes_end
  rt_str_from_bytes_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_str_from_c
rt_str_from_c:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  xor rcx, rcx
  .Lrt_sfc_scan:
  movzx rax, byte ptr [rdi+rcx]
  cmp rax, 0
  je .Lrt_sfc_done
  add rcx, 1
  jmp .Lrt_sfc_scan
  .Lrt_sfc_done:
  mov rsi, rcx
  mov rdi, [rbp-16]
  call rt_str_from_bytes
  jmp rt_str_from_c_end
  rt_str_from_c_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_str_one_char
rt_str_one_char:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rdi, 1
  call rt_str_alloc
  mov rcx, 1
  mov qword ptr [rax], rcx
  mov rcx, [rbp-16]
  mov byte ptr [rax+8], cl
  jmp rt_str_one_char_end
  rt_str_one_char_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_str_empty
rt_str_empty:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  xor rdi, rdi
  call rt_str_alloc
  mov qword ptr [rax], 0
  rt_str_empty_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_getenv
rt_getenv:
  push rbp
  mov rbp, rsp
  sub rsp, 40
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rax, [rdi]
  mov qword ptr [rbp-24], rax
  mov r8, [rip + rt_envp]
  mov qword ptr [rbp-32], r8
  xor r9, r9
  .Lrt_ge_outer:
  mov rax, r9
  shl rax, 3
  add rax, [rbp-32]
  mov r10, [rax]
  test r10, r10
  jz .Lrt_ge_none
  xor rcx, rcx
  .Lrt_ge_cmp:
  cmp rcx, [rbp-24]
  jge .Lrt_ge_eq
  mov rdx, [rbp-16]
  lea rdx, [rdx+8]
  movzx rax, byte ptr [rdx+rcx]
  movzx rsi, byte ptr [r10+rcx]
  cmp rax, rsi
  jne .Lrt_ge_next
  add rcx, 1
  jmp .Lrt_ge_cmp
  .Lrt_ge_eq:
  mov rdx, [rbp-16]
  lea rdx, [rdx+8]
  add rdx, rcx
  movzx rax, byte ptr [r10+rcx]
  cmp rax, 61
  jne .Lrt_ge_next
  mov rdi, r10
  add rdi, rcx
  add rdi, 1
  call rt_str_from_c
  jmp rt_getenv_end
  .Lrt_ge_next:
  add r9, 1
  jmp .Lrt_ge_outer
  .Lrt_ge_none:
  call rt_str_empty
  jmp rt_getenv_end
  rt_getenv_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_getcwd
rt_getcwd:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov rdi, qword ptr fs:[40]
  add rdi, 0
  mov rsi, 4096
  mov rax, 79
  syscall
  cmp rax, 0
  jl .Lrt_gcwd_fail
  mov rdi, qword ptr fs:[40]
  add rdi, 0
  call rt_str_from_c
  jmp rt_getcwd_end
  .Lrt_gcwd_fail:
  mov rdi, 46
  call rt_str_one_char
  jmp rt_getcwd_end
  rt_getcwd_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_exec_path
rt_exec_path:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  lea rdi, [rip + rt_data_proc_self_exe]
  mov rsi, qword ptr fs:[40]
  add rsi, 0
  mov rdx, 4095
  mov rax, 89
  syscall
  cmp rax, 0
  jle .Lrt_ep_fail
  mov qword ptr [rbp-16], rax
  mov rdi, qword ptr fs:[40]
  add rdi, 0
  mov rsi, [rbp-16]
  call rt_str_from_bytes
  jmp rt_exec_path_end
  .Lrt_ep_fail:
  mov rdi, 46
  call rt_str_one_char
  jmp rt_exec_path_end
  rt_exec_path_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_real_path
rt_real_path:
  push rbp
  mov rbp, rsp
  sub rsp, 72
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rcx, [rdi]
  test rcx, rcx
  jz .Lrt_rp_fail
  cmp rcx, 4095
  jge .Lrt_rp_fail
  sub rsp, 12288
  mov qword ptr [rbp-64], rsp
  mov rax, rsp
  add rax, 4096
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-40], 0
  movzx rax, byte ptr [rdi+8]
  cmp rax, 47
  jne .Lrt_rp_relative
  mov rcx, [rdi]
  lea rsi, [rdi+8]
  mov rdi, [rbp-64]
  rep movsb
  mov byte ptr [rdi], 0
  jmp .Lrt_rp_restart
  .Lrt_rp_relative:
  mov rdi, [rbp-64]
  mov rsi, 4096
  mov rax, 79
  syscall
  cmp rax, 0
  jl .Lrt_rp_fail
  mov r8, [rbp-64]
  xor rcx, rcx
  .Lrt_rp_cwdlen:
  movzx rax, byte ptr [r8+rcx]
  test rax, rax
  jz .Lrt_rp_cwdlen_done
  add rcx, 1
  jmp .Lrt_rp_cwdlen
  .Lrt_rp_cwdlen_done:
  mov rdx, [rbp-16]
  mov rdx, [rdx]
  add rdx, rcx
  add rdx, 1
  cmp rdx, 4095
  jge .Lrt_rp_fail
  mov byte ptr [r8+rcx], 47
  mov rdi, r8
  add rdi, rcx
  add rdi, 1
  mov rsi, [rbp-16]
  add rsi, 8
  mov rcx, [rbp-16]
  mov rcx, [rcx]
  rep movsb
  mov byte ptr [rdi], 0
  .Lrt_rp_restart:
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], 0
  .Lrt_rp_scan:
  mov r8, [rbp-64]
  mov rcx, [rbp-32]
  .Lrt_rp_skip:
  movzx rax, byte ptr [r8+rcx]
  cmp rax, 47
  jne .Lrt_rp_comp
  add rcx, 1
  jmp .Lrt_rp_skip
  .Lrt_rp_comp:
  cmp rax, 0
  je .Lrt_rp_done
  mov qword ptr [rbp-48], rcx
  .Lrt_rp_comp_scan:
  movzx rax, byte ptr [r8+rcx]
  cmp rax, 47
  je .Lrt_rp_comp_end
  cmp rax, 0
  je .Lrt_rp_comp_end
  add rcx, 1
  jmp .Lrt_rp_comp_scan
  .Lrt_rp_comp_end:
  mov qword ptr [rbp-32], rcx
  mov r9, rcx
  sub r9, [rbp-48]
  cmp r9, 1
  jne .Lrt_rp_maybe_dotdot
  mov rdx, [rbp-48]
  movzx rax, byte ptr [r8+rdx]
  cmp rax, 46
  je .Lrt_rp_scan
  jmp .Lrt_rp_append
  .Lrt_rp_maybe_dotdot:
  cmp r9, 2
  jne .Lrt_rp_append
  mov rdx, [rbp-48]
  movzx rax, byte ptr [r8+rdx]
  cmp rax, 46
  jne .Lrt_rp_append
  add rdx, 1
  movzx rax, byte ptr [r8+rdx]
  cmp rax, 46
  jne .Lrt_rp_append
  mov r9, [rbp-72]
  mov rcx, [rbp-24]
  test rcx, rcx
  jz .Lrt_rp_scan
  sub rcx, 1
  .Lrt_rp_pop:
  cmp rcx, 0
  je .Lrt_rp_pop_done
  movzx rax, byte ptr [r9+rcx]
  cmp rax, 47
  je .Lrt_rp_pop_done
  sub rcx, 1
  jmp .Lrt_rp_pop
  .Lrt_rp_pop_done:
  mov qword ptr [rbp-24], rcx
  jmp .Lrt_rp_scan
  .Lrt_rp_append:
  mov r9, [rbp-32]
  sub r9, [rbp-48]
  mov rdx, [rbp-24]
  mov rax, rdx
  add rax, 1
  test rdx, rdx
  jz .Lrt_rp_append_len
  add rax, 1
  .Lrt_rp_append_len:
  add rax, r9
  cmp rax, 4095
  jge .Lrt_rp_fail
  mov r10, [rbp-72]
  add r10, 4096
  mov r11, r10
  mov byte ptr [r10], 47
  add r10, 1
  mov rdi, r10
  mov rsi, [rbp-72]
  mov rcx, [rbp-24]
  rep movsb
  mov rcx, [rbp-24]
  test rcx, rcx
  jz .Lrt_rp_append_nosep
  mov byte ptr [rdi], 47
  add rdi, 1
  .Lrt_rp_append_nosep:
  mov rsi, [rbp-64]
  add rsi, [rbp-48]
  mov rcx, [rbp-32]
  sub rcx, [rbp-48]
  rep movsb
  mov byte ptr [rdi], 0
  mov rdi, r11
  mov rsi, qword ptr fs:[40]
  add rsi, 4096
  mov rdx, 4095
  mov rax, 89
  syscall
  cmp rax, 0
  jge .Lrt_rp_islink
  cmp rax, -22
  je .Lrt_rp_plain
  jmp .Lrt_rp_fail
  .Lrt_rp_islink:
  test rax, rax
  jz .Lrt_rp_fail
  cmp rax, 4095
  jge .Lrt_rp_fail
  mov rcx, qword ptr fs:[40]
  add rcx, 4096
  add rcx, rax
  mov byte ptr [rcx], 0
  mov rcx, [rbp-40]
  add rcx, 1
  mov qword ptr [rbp-40], rcx
  cmp rcx, 40
  jg .Lrt_rp_fail
  mov r10, [rbp-72]
  add r10, 4096
  mov r11, r10
  mov r8, qword ptr fs:[40]
  add r8, 4096
  movzx rax, byte ptr [r8]
  cmp rax, 47
  je .Lrt_rp_sym_abs
  mov rdi, r10
  mov rsi, [rbp-72]
  mov rcx, [rbp-24]
  rep movsb
  mov rcx, [rbp-24]
  test rcx, rcx
  jz .Lrt_rp_sym_copy
  mov byte ptr [rdi], 47
  add rdi, 1
  jmp .Lrt_rp_sym_copy
  .Lrt_rp_sym_abs:
  mov rdi, r10
  .Lrt_rp_sym_copy:
  xor rcx, rcx
  .Lrt_rp_tcopy:
  movzx rax, byte ptr [r8+rcx]
  test rax, rax
  jz .Lrt_rp_tcopy_done
  mov rdx, rdi
  sub rdx, r11
  add rdx, rcx
  cmp rdx, 4095
  jge .Lrt_rp_fail
  mov byte ptr [rdi+rcx], al
  add rcx, 1
  jmp .Lrt_rp_tcopy
  .Lrt_rp_tcopy_done:
  add rdi, rcx
  mov rsi, [rbp-64]
  add rsi, [rbp-32]
  xor rcx, rcx
  .Lrt_rp_rcopy:
  movzx rax, byte ptr [rsi+rcx]
  test rax, rax
  jz .Lrt_rp_rcopy_done
  mov rdx, rdi
  sub rdx, r11
  add rdx, rcx
  cmp rdx, 4095
  jge .Lrt_rp_fail
  mov byte ptr [rdi+rcx], al
  add rcx, 1
  jmp .Lrt_rp_rcopy
  .Lrt_rp_rcopy_done:
  add rdi, rcx
  mov byte ptr [rdi], 0
  mov rcx, rdi
  sub rcx, r11
  mov rsi, r11
  mov rdi, [rbp-64]
  rep movsb
  mov byte ptr [rdi], 0
  jmp .Lrt_rp_restart
  .Lrt_rp_plain:
  mov r9, [rbp-32]
  sub r9, [rbp-48]
  mov rcx, [rbp-24]
  mov rdx, rcx
  test rcx, rcx
  jz .Lrt_rp_plain_len
  add rdx, 1
  .Lrt_rp_plain_len:
  add rdx, r9
  cmp rdx, 4095
  jge .Lrt_rp_fail
  mov r10, [rbp-72]
  add r10, rcx
  test rcx, rcx
  jz .Lrt_rp_plain_copy
  mov byte ptr [r10], 47
  add r10, 1
  .Lrt_rp_plain_copy:
  mov rsi, [rbp-64]
  add rsi, [rbp-48]
  mov rcx, r9
  mov rdi, r10
  rep movsb
  mov rax, rdi
  sub rax, [rbp-72]
  mov qword ptr [rbp-24], rax
  jmp .Lrt_rp_scan
  .Lrt_rp_done:
  mov rcx, [rbp-24]
  test rcx, rcx
  jz .Lrt_rp_root
  mov rdi, [rbp-64]
  mov byte ptr [rdi], 47
  add rdi, 1
  mov rsi, [rbp-72]
  rep movsb
  mov byte ptr [rdi], 0
  mov rdi, [rbp-64]
  call rt_str_from_c
  jmp rt_real_path_end
  .Lrt_rp_root:
  mov rdi, 47
  call rt_str_one_char
  jmp rt_real_path_end
  .Lrt_rp_fail:
  mov rax, [rbp-16]
  jmp rt_real_path_end
  rt_real_path_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_now_us
rt_now_us:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_vdso_clock]
  test rax, rax
  jz .Lrt_now_syscall
  mov rsi, qword ptr fs:[40]
  add rsi, 10926368
  xor rdi, rdi
  call rax
  jmp .Lrt_now_read
  .Lrt_now_syscall:
  xor rdi, rdi
  mov rsi, qword ptr fs:[40]
  add rsi, 10926368
  mov rax, 228
  syscall
  .Lrt_now_read:
  mov rcx, qword ptr fs:[40]
  add rcx, 10926368
  mov rax, [rcx]
  imul rax, 1000000
  mov r8, rax
  mov rax, [rcx+8]
  xor rdx, rdx
  mov r9, 1000
  div r9
  add rax, r8
  rt_now_us_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_sleep_us
rt_sleep_us:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rax, rdi
  xor rdx, rdx
  mov rcx, 1000000
  div rcx
  mov r9, qword ptr fs:[40]
  add r9, 10926368
  mov qword ptr [r9], rax
  imul rdx, 1000
  mov qword ptr [r9+8], rdx
  call rt_block_begin_if_parallel
  mov rdi, r9
  xor rsi, rsi
  mov rax, 35
  syscall
  push rax
  call rt_block_end_if_parallel
  pop rax
  mov rax, 0
  rt_sleep_us_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_is_tty
rt_is_tty:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov rdi, 1
  mov rsi, 21505
  mov rdx, qword ptr fs:[40]
  add rdx, 10926384
  mov rax, 16
  syscall
  cmp rax, 0
  setge al
  movzx rax, al
  rt_is_tty_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_host_status_get
rt_host_status_get:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov rax, qword ptr fs:[32]
  rt_host_status_get_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_cleanups_unwind
rt_cleanups_unwind:
  push rbp
  mov rbp, rsp
  sub rsp, 72
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .Lcu_loop:
  mov rax, [rbp-16]
  mov rcx, [rax+56]
  test rcx, rcx
  jz .Lcu_done
  mov qword ptr [rbp-24], rcx
  mov rdx, [rcx]
  mov qword ptr [rbp-32], rdx
  mov rdx, [rcx+8]
  mov qword ptr [rbp-40], rdx
  mov qword ptr [rax+56], rdx
  sub rsp, 64
  mov qword ptr [rsp], 0
  mov rdi, [rbp-32]
  mov rsi, 1
  mov rdx, rsp
  call rt_apply
  add rsp, 64
  jmp .Lcu_loop
  .Lcu_done:
  mov rax, [rbp-16]
  xor rcx, rcx
  mov qword ptr [rax+56], rcx
  xor rax, rax
  rt_cleanups_unwind_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_fs_fail
rt_fs_fail:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  neg rdi
  mov rax, 9
  cmp rdi, 2
  je .Lrt_fs_e1
  cmp rdi, 1
  je .Lrt_fs_e2
  cmp rdi, 13
  je .Lrt_fs_e2
  cmp rdi, 28
  je .Lrt_fs_e3
  cmp rdi, 20
  je .Lrt_fs_e4
  cmp rdi, 21
  je .Lrt_fs_e5
  cmp rdi, 17
  je .Lrt_fs_e6
  jmp .Lrt_fs_edone
  .Lrt_fs_e1:
  mov rax, 1
  jmp .Lrt_fs_edone
  .Lrt_fs_e2:
  mov rax, 2
  jmp .Lrt_fs_edone
  .Lrt_fs_e3:
  mov rax, 3
  jmp .Lrt_fs_edone
  .Lrt_fs_e4:
  mov rax, 4
  jmp .Lrt_fs_edone
  .Lrt_fs_e5:
  mov rax, 5
  jmp .Lrt_fs_edone
  .Lrt_fs_e6:
  mov rax, 6
  .Lrt_fs_edone:
  mov qword ptr fs:[32], rax
  rt_fs_fail_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_str_to_c
rt_str_to_c:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov rcx, [rdi]
  cmp rcx, 4095
  jl .Lrt_stc_ok
  call rt_trap_path_long
  .Lrt_stc_ok:
  lea rsi, [rdi+8]
  mov rdi, qword ptr fs:[40]
  add rdi, 0
  rep movsb
  mov byte ptr [rdi], 0
  mov rax, qword ptr fs:[40]
  add rax, 0
  rt_str_to_c_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_str_to_c2
rt_str_to_c2:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov rcx, [rdi]
  cmp rcx, 4095
  jl .Lrt_stc2_ok
  call rt_trap_path_long
  .Lrt_stc2_ok:
  lea rsi, [rdi+8]
  mov rdi, qword ptr fs:[40]
  add rdi, 4096
  rep movsb
  mov byte ptr [rdi], 0
  mov rax, qword ptr fs:[40]
  add rax, 4096
  rt_str_to_c2_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_str_copy_into
rt_str_copy_into:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov rcx, [rdi]
  lea rsi, [rdi+8]
  mov rdi, [rbp-16]
  rep movsb
  mov byte ptr [rdi], 0
  mov rax, rdi
  rt_str_copy_into_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_c_strcpy
rt_c_strcpy:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  xor rcx, rcx
  .Lrt_ccpy:
  movzx rax, byte ptr [rdi]
  cmp rcx, rdx
  jae rt_trap_path_long
  mov byte ptr [rsi], al
  cmp rax, 0
  je .Lrt_ccpy_done
  add rdi, 1
  add rsi, 1
  add rcx, 1
  jmp .Lrt_ccpy
  .Lrt_ccpy_done:
  mov rax, rsi
  jmp rt_c_strcpy_end
  rt_c_strcpy_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_u64_to_dec
rt_u64_to_dec:
  push rbp
  mov rbp, rsp
  sub rsp, 40
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  cmp rdi, 0
  jne .Lrt_u64_nonzero
  mov byte ptr [rsi], 48
  mov byte ptr [rsi+1], 0
  mov rax, rsi
  add rax, 1
  jmp rt_u64_to_dec_end
  .Lrt_u64_nonzero:
  xor rcx, rcx
  mov r8, [rbp-16]
  .Lrt_u64_count:
  add rcx, 1
  mov rax, r8
  xor rdx, rdx
  mov r9, 10
  div r9
  mov r8, rax
  cmp r8, 0
  jne .Lrt_u64_count
  mov rdi, [rbp-24]
  add rdi, rcx
  mov qword ptr [rbp-32], rdi
  mov byte ptr [rdi], 0
  mov r8, [rbp-16]
  .Lrt_u64_write:
  mov rax, r8
  xor rdx, rdx
  mov r9, 10
  div r9
  mov r8, rax
  add rdx, 48
  sub rdi, 1
  mov byte ptr [rdi], dl
  cmp r8, 0
  jne .Lrt_u64_write
  mov rax, [rbp-32]
  rt_u64_to_dec_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_stat_path
rt_stat_path:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov rsi, rdi
  mov rdi, -100
  mov rdx, qword ptr fs:[40]
  add rdx, 8192
  xor r10, r10
  mov rax, 262
  syscall
  rt_stat_path_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_lstat_path
rt_lstat_path:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov rsi, rdi
  mov rdi, -100
  mov rdx, qword ptr fs:[40]
  add rdx, 8192
  mov r10, 256
  mov rax, 262
  syscall
  rt_lstat_path_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_file_exists
rt_file_exists:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  call rt_str_to_c
  mov rdi, rax
  call rt_stat_path
  cmp rax, 0
  setge al
  movzx rax, al
  rt_file_exists_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_file_mtime
rt_file_mtime:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  xor rax, rax
  mov qword ptr fs:[32], rax
  call rt_str_to_c
  mov rdi, rax
  call rt_stat_path
  cmp rax, 0
  jl .Lrt_mtime_fail
  mov rcx, qword ptr fs:[40]
  add rcx, 8192
  mov rax, [rcx+88]
  jmp rt_file_mtime_end
  .Lrt_mtime_fail:
  mov rdi, rax
  call rt_fs_fail
  mov rax, 0
  rt_file_mtime_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_file_size
rt_file_size:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  xor rax, rax
  mov qword ptr fs:[32], rax
  call rt_str_to_c
  mov rdi, rax
  call rt_stat_path
  cmp rax, 0
  jl .Lrt_fsize_fail
  mov rcx, qword ptr fs:[40]
  add rcx, 8192
  mov rax, [rcx+48]
  jmp rt_file_size_end
  .Lrt_fsize_fail:
  mov rdi, rax
  call rt_fs_fail
  mov rax, 0
  rt_file_size_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_try_is_dir
rt_try_is_dir:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  xor rax, rax
  mov qword ptr fs:[32], rax
  call rt_str_to_c
  mov rdi, rax
  call rt_stat_path
  cmp rax, 0
  jl .Lrt_isdir_fail
  mov rcx, qword ptr fs:[40]
  add rcx, 8192
  mov rax, [rcx+24]
  and rax, 61440
  cmp rax, 16384
  sete al
  movzx rax, al
  jmp rt_try_is_dir_end
  .Lrt_isdir_fail:
  mov rdi, rax
  call rt_fs_fail
  mov rax, 0
  rt_try_is_dir_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_try_read_file
rt_try_read_file:
  push rbp
  mov rbp, rsp
  sub rsp, 72
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  xor rax, rax
  mov qword ptr fs:[32], rax
  call rt_str_to_c
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call rt_stat_path
  cmp rax, 0
  jl .Lrt_rf_nostat
  mov rcx, qword ptr fs:[40]
  add rcx, 8192
  mov rcx, [rcx+48]
  jmp .Lrt_rf_cap
  .Lrt_rf_nostat:
  xor rcx, rcx
  .Lrt_rf_cap:
  mov rdx, 65536
  cmp rcx, rdx
  jge .Lrt_rf_cap_ok
  mov rcx, rdx
  .Lrt_rf_cap_ok:
  mov qword ptr [rbp-32], rcx
  mov rdi, -100
  mov rsi, [rbp-24]
  xor rdx, rdx
  xor r10, r10
  mov rax, 257
  syscall
  cmp rax, 0
  jl .Lrt_rf_fail
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], 0
  mov rdi, [rbp-32]
  call rt_str_alloc
  mov qword ptr [rbp-56], rax
  .Lrt_rf_loop:
  call rt_block_begin_if_parallel
  mov rdi, [rbp-40]
  mov rsi, [rbp-56]
  add rsi, 8
  add rsi, [rbp-48]
  mov rdx, [rbp-32]
  sub rdx, [rbp-48]
  mov rax, 0
  syscall
  push rax
  call rt_block_end_if_parallel
  pop rax
  cmp rax, 0
  jl .Lrt_rf_read_fail
  je .Lrt_rf_done
  mov rcx, [rbp-48]
  add rcx, rax
  mov qword ptr [rbp-48], rcx
  cmp rcx, [rbp-32]
  jl .Lrt_rf_loop
  mov rcx, [rbp-32]
  imul rcx, 2
  mov qword ptr [rbp-32], rcx
  mov rdi, rcx
  call rt_str_alloc
  mov qword ptr [rbp-64], rax
  mov r11, rax
  lea rdi, [r11+8]
  mov r11, [rbp-56]
  lea rsi, [r11+8]
  mov rcx, [rbp-48]
  rep movsb
  mov r11, [rbp-64]
  mov qword ptr [rbp-56], r11
  jmp .Lrt_rf_loop
  .Lrt_rf_done:
  mov rdi, [rbp-40]
  mov rax, 3
  syscall
  mov r11, [rbp-56]
  mov rcx, [rbp-48]
  mov qword ptr [r11], rcx
  mov rax, r11
  jmp rt_try_read_file_end
  .Lrt_rf_read_fail:
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rax, 3
  syscall
  mov rdi, [rbp-64]
  call rt_fs_fail
  call rt_str_empty
  jmp rt_try_read_file_end
  .Lrt_rf_fail:
  mov rdi, rax
  call rt_fs_fail
  call rt_str_empty
  jmp rt_try_read_file_end
  rt_try_read_file_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_try_read_file_range
rt_try_read_file_range:
  push rbp
  mov rbp, rsp
  sub rsp, 72
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  xor rax, rax
  mov qword ptr fs:[32], rax
  call rt_str_to_c
  mov rsi, rax
  mov rdi, -100
  xor rdx, rdx
  xor r10, r10
  mov rax, 257
  syscall
  cmp rax, 0
  jl .Lrt_rfr_fail
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-24], 0
  jge .Lrt_rfr_off_ok
  mov qword ptr [rbp-24], 0
  .Lrt_rfr_off_ok:
  cmp qword ptr [rbp-32], 0
  jge .Lrt_rfr_len_pos
  mov qword ptr [rbp-32], 0
  .Lrt_rfr_len_pos:
  cmp qword ptr [rbp-32], 8388608
  jle .Lrt_rfr_len_ok
  mov qword ptr [rbp-32], 8388608
  .Lrt_rfr_len_ok:
  cmp qword ptr [rbp-32], 0
  je .Lrt_rfr_empty
  mov rdi, [rbp-40]
  mov rsi, [rbp-24]
  mov rdx, 0
  mov rax, 8
  syscall
  cmp rax, 0
  jl .Lrt_rfr_read_fail
  mov qword ptr [rbp-48], 0
  .Lrt_rfr_loop:
  mov rcx, [rbp-48]
  cmp rcx, [rbp-32]
  jge .Lrt_rfr_done
  call rt_block_begin_if_parallel
  mov rcx, [rbp-48]
  mov rdi, [rbp-40]
  mov rsi, qword ptr fs:[40]
  add rsi, 2537760
  add rsi, rcx
  mov rdx, [rbp-32]
  sub rdx, rcx
  mov rax, 0
  syscall
  push rax
  call rt_block_end_if_parallel
  pop rax
  cmp rax, 0
  jl .Lrt_rfr_read_fail
  je .Lrt_rfr_done
  mov rcx, [rbp-48]
  add rcx, rax
  mov qword ptr [rbp-48], rcx
  jmp .Lrt_rfr_loop
  .Lrt_rfr_done:
  mov rdi, [rbp-40]
  mov rax, 3
  syscall
  mov rdi, qword ptr fs:[40]
  add rdi, 2537760
  mov rsi, [rbp-48]
  call rt_str_from_bytes
  jmp rt_try_read_file_range_end
  .Lrt_rfr_empty:
  mov rdi, [rbp-40]
  mov rax, 3
  syscall
  call rt_str_empty
  jmp rt_try_read_file_range_end
  .Lrt_rfr_read_fail:
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rax, 3
  syscall
  mov rdi, [rbp-56]
  call rt_fs_fail
  call rt_str_empty
  jmp rt_try_read_file_range_end
  .Lrt_rfr_fail:
  mov rdi, rax
  call rt_fs_fail
  call rt_str_empty
  jmp rt_try_read_file_range_end
  rt_try_read_file_range_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_try_write_file
rt_try_write_file:
  push rbp
  mov rbp, rsp
  sub rsp, 56
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rax, [rsi]
  mov qword ptr [rbp-32], rax
  xor rax, rax
  mov qword ptr fs:[32], rax
  mov rdi, [rbp-16]
  call rt_str_to_c
  mov rsi, rax
  mov rdi, -100
  mov rdx, 577
  mov r10, 438
  mov rax, 257
  syscall
  cmp rax, 0
  jl .Lrt_wf_fail
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], 0
  .Lrt_wf_loop:
  mov rcx, [rbp-48]
  cmp rcx, [rbp-32]
  jge .Lrt_wf_done
  call rt_block_begin_if_parallel
  mov rcx, [rbp-48]
  mov rdi, [rbp-40]
  mov rsi, [rbp-24]
  add rsi, 8
  add rsi, rcx
  mov rdx, [rbp-32]
  sub rdx, rcx
  mov rax, 1
  syscall
  push rax
  call rt_block_end_if_parallel
  pop rax
  cmp rax, 0
  jle .Lrt_wf_write_fail
  mov rcx, [rbp-48]
  add rcx, rax
  mov qword ptr [rbp-48], rcx
  jmp .Lrt_wf_loop
  .Lrt_wf_done:
  mov rdi, [rbp-40]
  mov rax, 3
  syscall
  mov rax, [rbp-32]
  jmp rt_try_write_file_end
  .Lrt_wf_write_fail:
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rax, 3
  syscall
  mov rdi, [rbp-56]
  call rt_fs_fail
  mov rax, 0
  jmp rt_try_write_file_end
  .Lrt_wf_fail:
  mov rdi, rax
  call rt_fs_fail
  mov rax, 0
  rt_try_write_file_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_try_write_file_atomic
rt_try_write_file_atomic:
  push rbp
  mov rbp, rsp
  sub rsp, 72
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rax, [rsi]
  mov qword ptr [rbp-32], rax
  xor rax, rax
  mov qword ptr fs:[32], rax
  mov rdi, [rbp-16]
  call rt_str_to_c
  mov rdi, qword ptr fs:[40]
  add rdi, 0
  mov rsi, qword ptr fs:[40]
  add rsi, 4096
  mov rdx, 4096
  call rt_c_strcpy
  mov qword ptr [rbp-40], rax
  mov byte ptr [rax], 46
  add rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, 39
  syscall
  mov rdi, rax
  mov rsi, [rbp-40]
  call rt_u64_to_dec
  mov byte ptr [rax], 46
  add rax, 1
  mov rdi, qword ptr fs:[56]
  mov rsi, rax
  call rt_u64_to_dec
  mov rsi, rax
  mov rdx, qword ptr fs:[40]
  add rdx, 4096
  add rdx, 4096
  sub rdx, rsi
  lea rdi, [rip + rt_data_tmp_suffix]
  call rt_c_strcpy
  mov rdi, -100
  mov rsi, qword ptr fs:[40]
  add rsi, 4096
  mov rdx, 577
  mov r10, 438
  mov rax, 257
  syscall
  cmp rax, 0
  jl .Lrt_wfa_open_fail
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], 0
  .Lrt_wfa_loop:
  mov rcx, [rbp-56]
  cmp rcx, [rbp-32]
  jge .Lrt_wfa_written
  call rt_block_begin_if_parallel
  mov rcx, [rbp-56]
  mov rdi, [rbp-48]
  mov rsi, [rbp-24]
  add rsi, 8
  add rsi, rcx
  mov rdx, [rbp-32]
  sub rdx, rcx
  mov rax, 1
  syscall
  push rax
  call rt_block_end_if_parallel
  pop rax
  cmp rax, 0
  jle .Lrt_wfa_write_fail
  mov rcx, [rbp-56]
  add rcx, rax
  mov qword ptr [rbp-56], rcx
  jmp .Lrt_wfa_loop
  .Lrt_wfa_written:
  mov rdi, [rbp-48]
  mov rax, 3
  syscall
  mov rdi, qword ptr fs:[40]
  add rdi, 4096
  mov rsi, qword ptr fs:[40]
  add rsi, 0
  mov rax, 82
  syscall
  cmp rax, 0
  jl .Lrt_wfa_rename_fail
  mov rax, [rbp-32]
  jmp rt_try_write_file_atomic_end
  .Lrt_wfa_rename_fail:
  mov qword ptr [rbp-64], rax
  mov rdi, qword ptr fs:[40]
  add rdi, 4096
  call rt_remove_tree
  mov rdi, [rbp-64]
  call rt_fs_fail
  mov rax, 0
  jmp rt_try_write_file_atomic_end
  .Lrt_wfa_write_fail:
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rax, 3
  syscall
  mov rdi, qword ptr fs:[40]
  add rdi, 4096
  call rt_remove_tree
  mov rdi, [rbp-64]
  call rt_fs_fail
  mov rax, 0
  jmp rt_try_write_file_atomic_end
  .Lrt_wfa_open_fail:
  mov rdi, rax
  call rt_fs_fail
  mov rax, 0
  rt_try_write_file_atomic_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_try_make_dir
rt_try_make_dir:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  xor rax, rax
  mov qword ptr fs:[32], rax
  call rt_str_to_c
  mov rsi, rax
  mov rdi, -100
  mov rdx, 493
  mov rax, 258
  syscall
  cmp rax, 0
  jge .Lrt_mkdir_ok
  cmp rax, -17
  je .Lrt_mkdir_ok
  mov rdi, rax
  call rt_fs_fail
  mov rax, 1
  jmp rt_try_make_dir_end
  .Lrt_mkdir_ok:
  mov rax, 0
  rt_try_make_dir_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_try_make_dir_excl
rt_try_make_dir_excl:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  xor rax, rax
  mov qword ptr fs:[32], rax
  call rt_str_to_c
  mov rsi, rax
  mov rdi, -100
  mov rdx, 493
  mov rax, 258
  syscall
  cmp rax, 0
  jge .Lrt_mkdirx_ok
  mov rdi, rax
  call rt_fs_fail
  mov rax, 1
  jmp rt_try_make_dir_excl_end
  .Lrt_mkdirx_ok:
  mov rax, 0
  rt_try_make_dir_excl_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_try_remove_file
rt_try_remove_file:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  xor rax, rax
  mov qword ptr fs:[32], rax
  call rt_str_to_c
  mov rsi, rax
  mov rdi, -100
  xor rdx, rdx
  mov rax, 263
  syscall
  cmp rax, 0
  jge .Lrt_rmf_ok
  cmp rax, -2
  je .Lrt_rmf_ok
  mov rdi, rax
  call rt_fs_fail
  mov rax, 1
  jmp rt_try_remove_file_end
  .Lrt_rmf_ok:
  mov rax, 0
  rt_try_remove_file_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_try_rename
rt_try_rename:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  xor rax, rax
  mov qword ptr fs:[32], rax
  call rt_str_to_c
  mov rdi, [rbp-16]
  call rt_str_to_c2
  mov rdi, qword ptr fs:[40]
  add rdi, 0
  mov rsi, qword ptr fs:[40]
  add rsi, 4096
  mov rax, 82
  syscall
  cmp rax, 0
  jge .Lrt_ren_ok
  mov rdi, rax
  call rt_fs_fail
  mov rax, 1
  jmp rt_try_rename_end
  .Lrt_ren_ok:
  mov rax, 0
  rt_try_rename_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_try_symlink
rt_try_symlink:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  xor rax, rax
  mov qword ptr fs:[32], rax
  call rt_str_to_c
  mov rdi, [rbp-16]
  call rt_str_to_c2
  mov rdi, qword ptr fs:[40]
  add rdi, 0
  mov rsi, -100
  mov rdx, qword ptr fs:[40]
  add rdx, 4096
  mov rax, 266
  syscall
  cmp rax, 0
  jge .Lrt_sym_ok
  mov rdi, rax
  call rt_fs_fail
  mov rax, 1
  jmp rt_try_symlink_end
  .Lrt_sym_ok:
  mov rax, 0
  rt_try_symlink_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_remove_tree
rt_remove_tree:
  push rbp
  mov rbp, rsp
  sub rsp, 104
  mov qword ptr [rbp-8], 0
  sub rsp, 12288
  mov qword ptr [rbp-72], rsp
  mov rax, rsp
  add rax, 4096
  mov qword ptr [rbp-80], rax
  mov r11, qword ptr fs:[8]
  sub r11, 4194304
  cmp rsp, r11
  jb rt_trap_rmtree_deep
  mov rsi, rsp
  mov rdx, 4096
  call rt_c_strcpy
  mov qword ptr [rbp-16], rax
  mov rdi, [rbp-72]
  call rt_lstat_path
  cmp rax, 0
  jge .Lrt_rt_stat_ok
  cmp rax, -2
  je .Lrt_rt_ok
  mov rdi, rax
  call rt_fs_fail
  mov rax, 1
  jmp rt_remove_tree_end
  .Lrt_rt_stat_ok:
  mov rcx, qword ptr fs:[40]
  add rcx, 8192
  mov rax, [rcx+24]
  and rax, 61440
  cmp rax, 16384
  jne .Lrt_rt_file
  mov rsi, [rbp-72]
  mov rdi, -100
  mov rdx, 65536
  xor r10, r10
  mov rax, 257
  syscall
  cmp rax, 0
  jl .Lrt_rt_open_fail
  mov qword ptr [rbp-24], rax
  .Lrt_rt_outer:
  call rt_block_begin_if_parallel
  mov rdi, [rbp-24]
  mov rsi, [rbp-80]
  mov rdx, 8192
  mov rax, 217
  syscall
  push rax
  call rt_block_end_if_parallel
  pop rax
  cmp rax, 0
  jl .Lrt_rt_read_fail
  je .Lrt_rt_dir_done
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-32], 0
  .Lrt_rt_entry:
  mov rcx, [rbp-32]
  cmp rcx, [rbp-40]
  jge .Lrt_rt_outer
  mov r8, [rbp-80]
  add r8, rcx
  mov rax, [r8+16]
  and rax, 65535
  mov qword ptr [rbp-48], rax
  lea r9, [r8+19]
  mov qword ptr [rbp-56], r9
  movzx rax, byte ptr [r9]
  cmp rax, 46
  jne .Lrt_rt_child
  movzx rax, byte ptr [r9+1]
  cmp rax, 0
  je .Lrt_rt_skip
  cmp rax, 46
  jne .Lrt_rt_child
  movzx rax, byte ptr [r9+2]
  cmp rax, 0
  je .Lrt_rt_skip
  .Lrt_rt_child:
  mov rdi, [rbp-72]
  mov rsi, qword ptr fs:[40]
  add rsi, 0
  mov rdx, 4096
  call rt_c_strcpy
  mov rsi, rax
  mov rcx, rsi
  sub rcx, 1
  movzx rax, byte ptr [rcx]
  cmp rax, 47
  je .Lrt_rt_sep_done
  mov byte ptr [rsi], 47
  add rsi, 1
  .Lrt_rt_sep_done:
  mov rdx, qword ptr fs:[40]
  add rdx, 0
  add rdx, 4096
  sub rdx, rsi
  mov rdi, [rbp-56]
  call rt_c_strcpy
  mov rdi, qword ptr fs:[40]
  add rdi, 0
  call rt_remove_tree
  cmp rax, 0
  jne .Lrt_rt_child_fail
  .Lrt_rt_skip:
  mov rcx, [rbp-32]
  add rcx, [rbp-48]
  mov qword ptr [rbp-32], rcx
  jmp .Lrt_rt_entry
  .Lrt_rt_child_fail:
  mov rdi, [rbp-24]
  mov rax, 3
  syscall
  mov rax, 1
  jmp rt_remove_tree_end
  .Lrt_rt_dir_done:
  mov rdi, [rbp-24]
  mov rax, 3
  syscall
  mov rdi, [rbp-72]
  mov rax, 84
  syscall
  cmp rax, 0
  jge .Lrt_rt_ok
  cmp rax, -2
  je .Lrt_rt_ok
  mov rdi, rax
  call rt_fs_fail
  mov rax, 1
  jmp rt_remove_tree_end
  .Lrt_rt_file:
  mov rsi, [rbp-72]
  mov rdi, -100
  xor rdx, rdx
  mov rax, 263
  syscall
  cmp rax, 0
  jge .Lrt_rt_ok
  cmp rax, -2
  je .Lrt_rt_ok
  mov rdi, rax
  call rt_fs_fail
  mov rax, 1
  jmp rt_remove_tree_end
  .Lrt_rt_read_fail:
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-24]
  mov rax, 3
  syscall
  mov rdi, [rbp-64]
  call rt_fs_fail
  mov rax, 1
  jmp rt_remove_tree_end
  .Lrt_rt_open_fail:
  mov rdi, rax
  call rt_fs_fail
  mov rax, 1
  jmp rt_remove_tree_end
  .Lrt_rt_ok:
  mov rax, 0
  rt_remove_tree_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_try_remove_tree
rt_try_remove_tree:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  xor rax, rax
  mov qword ptr fs:[32], rax
  call rt_str_to_c
  mov rdi, rax
  call rt_remove_tree
  rt_try_remove_tree_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_dir_open
rt_dir_open:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov rsi, rdi
  mov rdi, -100
  mov rdx, 65536
  xor r10, r10
  mov rax, 257
  syscall
  rt_dir_open_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_dir_names
rt_dir_names:
  push rbp
  mov rbp, rsp
  sub rsp, 72
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], 0
  .Lrt_dn_outer:
  call rt_block_begin_if_parallel
  mov rdi, [rbp-16]
  mov rsi, qword ptr fs:[40]
  add rsi, 8448
  mov rdx, 32768
  mov rax, 217
  syscall
  push rax
  call rt_block_end_if_parallel
  pop rax
  cmp rax, 0
  jl .Lrt_dn_ret
  je .Lrt_dn_done
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-32], 0
  .Lrt_dn_entry:
  mov rcx, [rbp-32]
  cmp rcx, [rbp-40]
  jge .Lrt_dn_outer
  mov r8, qword ptr fs:[40]
  add r8, 8448
  add r8, rcx
  mov rax, [r8+16]
  and rax, 65535
  mov qword ptr [rbp-48], rax
  lea r9, [r8+19]
  mov qword ptr [rbp-56], r9
  movzx rax, byte ptr [r9]
  cmp rax, 46
  jne .Lrt_dn_take
  movzx rax, byte ptr [r9+1]
  cmp rax, 0
  je .Lrt_dn_skip
  cmp rax, 46
  jne .Lrt_dn_take
  movzx rax, byte ptr [r9+2]
  cmp rax, 0
  je .Lrt_dn_skip
  .Lrt_dn_take:
  mov rcx, [rbp-24]
  cmp rcx, 32768
  jge .Lrt_dn_toomany
  mov rdx, qword ptr fs:[40]
  add rdx, 41216
  add rdx, 262144
  add rdx, [rbp-64]
  mov qword ptr [rbp-72], rdx
  xor r10, r10
  .Lrt_dn_copy:
  movzx rax, byte ptr [r9+r10]
  cmp rax, 0
  je .Lrt_dn_copy_done
  mov r11, [rbp-64]
  add r11, r10
  add r11, 1
  cmp r11, 2097152
  jge .Lrt_dn_toomany
  mov byte ptr [rdx+r10], al
  add r10, 1
  jmp .Lrt_dn_copy
  .Lrt_dn_copy_done:
  mov byte ptr [rdx+r10], 0
  mov rcx, [rbp-24]
  shl rcx, 3
  mov r11, qword ptr fs:[40]
  add r11, 41216
  add r11, rcx
  mov rdx, [rbp-72]
  mov qword ptr [r11], rdx
  mov rcx, [rbp-24]
  add rcx, 1
  mov qword ptr [rbp-24], rcx
  mov r11, [rbp-64]
  add r11, r10
  add r11, 1
  mov qword ptr [rbp-64], r11
  .Lrt_dn_skip:
  mov rcx, [rbp-32]
  add rcx, [rbp-48]
  mov qword ptr [rbp-32], rcx
  jmp .Lrt_dn_entry
  .Lrt_dn_done:
  mov rax, [rbp-24]
  jmp rt_dir_names_end
  .Lrt_dn_toomany:
  mov rax, -5
  .Lrt_dn_ret:
  jmp rt_dir_names_end
  rt_dir_names_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_dir_close
rt_dir_close:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov rax, 3
  syscall
  mov rax, 0
  rt_dir_close_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_child_push
rt_child_push:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  push rdi
  call rt_child_lock_acquire
  pop rdi
  mov rax, [rip + rt_child_count]
  cmp rax, 64
  jae .Lrt_cp_full
  mov rcx, rax
  shl rcx, 3
  lea rdx, [rip + rt_child_pids]
  mov qword ptr [rdx+rcx], rdi
  add rax, 1
  mov [rip + rt_child_count], rax
  call rt_child_unlock
  xor rax, rax
  jmp rt_child_push_end
  .Lrt_cp_full:
  call rt_child_unlock
  mov rax, 1
  jmp rt_child_push_end
  rt_child_push_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_child_drop
rt_child_drop:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  push rdi
  call rt_child_lock_acquire
  pop rdi
  mov r9, [rip + rt_child_count]
  test r9, r9
  jz .Lrt_cd_done
  lea r10, [rip + rt_child_pids]
  xor rcx, rcx
  .Lrt_cd_loop:
  cmp rcx, r9
  jge .Lrt_cd_done
  mov rax, rcx
  shl rax, 3
  mov rdx, [r10+rax]
  cmp rdx, rdi
  je .Lrt_cd_hit
  add rcx, 1
  jmp .Lrt_cd_loop
  .Lrt_cd_hit:
  sub r9, 1
  mov rdx, r9
  shl rdx, 3
  mov r8, [r10+rdx]
  mov qword ptr [r10+rax], r8
  mov [rip + rt_child_count], r9
  .Lrt_cd_done:
  call rt_child_unlock
  jmp rt_child_drop_end
  rt_child_drop_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_kill_child_tree
rt_kill_child_tree:
  test rdi, rdi
  jz .Lrt_kct_done
  mov rax, 121
  syscall
  cmp rax, rdi
  jne .Lrt_kct_one
  neg rdi
  mov rsi, 9
  mov rax, 62
  syscall
  jmp .Lrt_kct_done
  .Lrt_kct_one:
  mov rsi, 9
  mov rax, 62
  syscall
  .Lrt_kct_done:
  ret
.globl rt_sig_block
rt_sig_block:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  xor rdi, rdi
  lea rsi, [rip + rt_sigalrm_set]
  xor rdx, rdx
  mov r10, 8
  mov rax, 14
  syscall
  jmp rt_sig_block_end
  rt_sig_block_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_sig_unblock
rt_sig_unblock:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov rdi, 1
  lea rsi, [rip + rt_sigalrm_set]
  xor rdx, rdx
  mov r10, 8
  mov rax, 14
  syscall
  jmp rt_sig_unblock_end
  rt_sig_unblock_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_cmd_run_sh
rt_cmd_run_sh:
  push rbp
  mov rbp, rsp
  sub rsp, 40
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  xor rax, rax
  mov qword ptr fs:[32], rax
  mov rdi, qword ptr fs:[40]
  add rdi, 2466048
  mov rsi, 524288
  mov rax, 293
  syscall
  cmp rax, 0
  jl .Lrt_sh_nopipe
  lea rcx, [rip + rt_data_sh_path]
  mov rdx, qword ptr fs:[40]
  add rdx, 2537728
  mov qword ptr [rdx], rcx
  lea rcx, [rip + rt_data_sh_dash_c]
  mov qword ptr [rdx+8], rcx
  mov rcx, [rbp-24]
  mov qword ptr [rdx+16], rcx
  mov qword ptr [rdx+24], 0
  mov rax, [rip + rt_timeout_armed]
  test rax, rax
  jz .Lrt_sh_noblk
  call rt_sig_block
  .Lrt_sh_noblk:
  mov rax, 57
  syscall
  cmp rax, 0
  jl .Lrt_sh_fork_fail
  je .Lrt_sh_child
  mov qword ptr [rbp-40], rax
  mov rcx, qword ptr fs:[40]
  add rcx, 2466048
  mov edi, dword ptr [rcx+4]
  mov rax, 3
  syscall
  mov rax, [rip + rt_timeout_armed]
  test rax, rax
  jz .Lrt_sh_wait
  mov rdi, [rbp-40]
  mov rsi, rdi
  mov rax, 109
  syscall
  mov rdi, [rbp-40]
  call rt_child_push
  mov qword ptr [rbp-32], rax
  call rt_sig_unblock
  mov rax, [rbp-32]
  test rax, rax
  jnz .Lrt_sh_push_full
  .Lrt_sh_wait:
  call rt_block_begin_if_parallel
  mov rdi, [rbp-40]
  mov rsi, qword ptr fs:[40]
  add rsi, 8192
  xor rdx, rdx
  xor r10, r10
  mov rax, 61
  syscall
  push rax
  call rt_block_end_if_parallel
  pop rax
  mov rdi, [rbp-40]
  call rt_child_drop
  mov rcx, qword ptr fs:[40]
  add rcx, 2466048
  mov edi, dword ptr [rcx]
  mov rsi, qword ptr fs:[40]
  add rsi, 2537728
  mov rdx, 8
  mov rax, 0
  syscall
  push rax
  mov rcx, qword ptr fs:[40]
  add rcx, 2466048
  mov edi, dword ptr [rcx]
  mov rax, 3
  syscall
  pop rax
  cmp rax, 0
  jle .Lrt_sh_status
  mov rcx, qword ptr fs:[40]
  add rcx, 2537728
  mov rdi, [rcx]
  call rt_fs_fail
  mov rax, -1
  jmp rt_cmd_run_sh_end
  .Lrt_sh_status:
  mov rcx, qword ptr fs:[40]
  add rcx, 8192
  mov rax, [rcx]
  mov rcx, rax
  and rcx, 127
  cmp rcx, 0
  jne .Lrt_sh_signaled
  shr rax, 8
  and rax, 255
  jmp rt_cmd_run_sh_end
  .Lrt_sh_signaled:
  mov rax, 1
  jmp rt_cmd_run_sh_end
  .Lrt_sh_push_full:
  mov rdi, [rbp-40]
  call rt_kill_child_tree
  mov rdi, [rbp-40]
  xor rsi, rsi
  xor rdx, rdx
  xor r10, r10
  mov rax, 61
  syscall
  mov rcx, qword ptr fs:[40]
  add rcx, 2466048
  mov edi, dword ptr [rcx]
  mov rax, 3
  syscall
  mov rax, 10
  mov qword ptr fs:[32], rax
  mov rax, -1
  jmp rt_cmd_run_sh_end
  .Lrt_sh_child:
  mov rcx, qword ptr fs:[40]
  add rcx, 2466048
  mov edi, dword ptr [rcx]
  mov rax, 3
  syscall
  mov rdi, [rbp-16]
  mov rax, 80
  syscall
  cmp rax, 0
  jge .Lrt_sh_cd_ok
  mov rcx, qword ptr fs:[40]
  add rcx, 2537728
  mov qword ptr [rcx], rax
  mov rcx, qword ptr fs:[40]
  add rcx, 2466048
  mov edi, dword ptr [rcx+4]
  mov rsi, qword ptr fs:[40]
  add rsi, 2537728
  mov rdx, 8
  mov rax, 1
  syscall
  mov rdi, 125
  mov rax, 231
  syscall
  .Lrt_sh_cd_ok:
  mov rax, [rip + rt_timeout_armed]
  test rax, rax
  jz .Lrt_sh_pg
  xor rdi, rdi
  xor rsi, rsi
  mov rax, 109
  syscall
  call rt_sig_unblock
  .Lrt_sh_pg:
  call rt_env_filter
  mov rdx, rax
  lea rdi, [rip + rt_data_sh_path]
  mov rsi, qword ptr fs:[40]
  add rsi, 2537728
  mov rax, 59
  syscall
  mov rdi, 127
  mov rax, 231
  syscall
  .Lrt_sh_nopipe:
  mov rdi, rax
  call rt_fs_fail
  mov rax, -1
  jmp rt_cmd_run_sh_end
  .Lrt_sh_fork_fail:
  mov qword ptr [rbp-32], rax
  call rt_sig_unblock
  mov rcx, qword ptr fs:[40]
  add rcx, 2466048
  mov edi, dword ptr [rcx]
  mov rax, 3
  syscall
  mov rcx, qword ptr fs:[40]
  add rcx, 2466048
  mov edi, dword ptr [rcx+4]
  mov rax, 3
  syscall
  mov rdi, [rbp-32]
  call rt_fs_fail
  mov rax, -1
  jmp rt_cmd_run_sh_end
  rt_cmd_run_sh_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_spawn_exec
rt_spawn_exec:
  push rbp
  mov rbp, rsp
  sub rsp, 40
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  xor rax, rax
  mov qword ptr fs:[32], rax
  mov rax, [rip + rt_timeout_armed]
  test rax, rax
  jz .Lrt_sp_noblk
  call rt_sig_block
  .Lrt_sp_noblk:
  mov rax, 57
  syscall
  cmp rax, 0
  jl .Lrt_sp_fail
  je .Lrt_sp_child
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_timeout_armed]
  test rax, rax
  jz .Lrt_sp_ret
  mov rdi, [rbp-32]
  mov rsi, rdi
  mov rax, 109
  syscall
  mov rdi, [rbp-32]
  call rt_child_push
  mov qword ptr [rbp-40], rax
  call rt_sig_unblock
  mov rax, [rbp-40]
  test rax, rax
  jz .Lrt_sp_ret
  mov rdi, [rbp-32]
  call rt_kill_child_tree
  mov rdi, [rbp-32]
  xor rsi, rsi
  xor rdx, rdx
  xor r10, r10
  mov rax, 61
  syscall
  mov rax, 10
  mov qword ptr fs:[32], rax
  mov rax, -1
  jmp rt_spawn_exec_end
  .Lrt_sp_ret:
  mov rax, [rbp-32]
  jmp rt_spawn_exec_end
  .Lrt_sp_child:
  mov rax, [rip + rt_timeout_armed]
  test rax, rax
  jz .Lrt_sp_pg
  xor rdi, rdi
  xor rsi, rsi
  mov rax, 109
  syscall
  call rt_sig_unblock
  .Lrt_sp_pg:
  call rt_env_filter
  mov rdx, rax
  lea rdi, [rip + rt_data_proc_self_exe]
  mov rsi, [rbp-16]
  mov rax, 59
  syscall
  mov rdi, 127
  mov rax, 231
  syscall
  .Lrt_sp_fail:
  mov qword ptr [rbp-40], rax
  call rt_sig_unblock
  mov rdi, [rbp-40]
  call rt_fs_fail
  mov rax, -1
  rt_spawn_exec_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_spawn_piped_exec
rt_spawn_piped_exec:
  push rbp
  mov rbp, rsp
  sub rsp, 56
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  xor rax, rax
  mov qword ptr fs:[32], rax
  mov rdi, qword ptr fs:[40]
  add rdi, 2466048
  mov rsi, 524288
  mov rax, 293
  syscall
  cmp rax, 0
  jl .Lrt_sp_p_pipe1_fail
  mov rdi, qword ptr fs:[40]
  add rdi, 2466056
  mov rsi, 524288
  mov rax, 293
  syscall
  cmp rax, 0
  jl .Lrt_sp_p_pipe2_fail
  mov rax, [rip + rt_timeout_armed]
  test rax, rax
  jz .Lrt_sp_p_noblk
  call rt_sig_block
  .Lrt_sp_p_noblk:
  mov rax, 57
  syscall
  cmp rax, 0
  jl .Lrt_sp_p_forkfail
  je .Lrt_sp_p_child
  mov qword ptr [rbp-32], rax
  mov rcx, qword ptr fs:[40]
  add rcx, 2466048
  mov edi, dword ptr [rcx]
  mov rax, 3
  syscall
  mov rcx, qword ptr fs:[40]
  add rcx, 2466056
  mov edi, dword ptr [rcx+4]
  mov rax, 3
  syscall
  mov rax, [rip + rt_timeout_armed]
  test rax, rax
  jz .Lrt_sp_p_wait
  mov rdi, [rbp-32]
  mov rsi, rdi
  mov rax, 109
  syscall
  .Lrt_sp_p_wait:
  mov rdi, [rbp-32]
  call rt_child_push
  mov qword ptr [rbp-40], rax
  call rt_sig_unblock
  mov rax, [rbp-40]
  test rax, rax
  jnz .Lrt_sp_p_full
  mov rdi, [rbp-32]
  mov rcx, qword ptr fs:[40]
  add rcx, 2466056
  mov esi, dword ptr [rcx]
  mov rcx, qword ptr fs:[40]
  add rcx, 2466048
  mov edx, dword ptr [rcx+4]
  call rt_session_add
  test rax, rax
  jnz .Lrt_sp_p_full
  mov rax, [rbp-32]
  jmp rt_spawn_piped_exec_end
  .Lrt_sp_p_full:
  mov rcx, qword ptr fs:[40]
  add rcx, 2466056
  mov edi, dword ptr [rcx]
  mov rax, 3
  syscall
  mov rcx, qword ptr fs:[40]
  add rcx, 2466048
  mov edi, dword ptr [rcx+4]
  mov rax, 3
  syscall
  mov rdi, [rbp-32]
  call rt_kill_child_tree
  mov rdi, [rbp-32]
  xor rsi, rsi
  xor rdx, rdx
  xor r10, r10
  mov rax, 61
  syscall
  mov rdi, [rbp-32]
  call rt_child_drop
  mov rax, 10
  mov qword ptr fs:[32], rax
  mov rax, -1
  jmp rt_spawn_piped_exec_end
  .Lrt_sp_p_child:
  mov rcx, qword ptr fs:[40]
  add rcx, 2466048
  mov edi, dword ptr [rcx+4]
  mov rax, 3
  syscall
  mov rcx, qword ptr fs:[40]
  add rcx, 2466056
  mov edi, dword ptr [rcx]
  mov rax, 3
  syscall
  mov rcx, qword ptr fs:[40]
  add rcx, 2466048
  mov edi, dword ptr [rcx]
  xor rsi, rsi
  mov rax, 33
  syscall
  mov rcx, qword ptr fs:[40]
  add rcx, 2466056
  mov edi, dword ptr [rcx+4]
  mov rsi, 1
  mov rax, 33
  syscall
  mov rcx, qword ptr fs:[40]
  add rcx, 2466048
  mov edi, dword ptr [rcx]
  mov rax, 3
  syscall
  mov rcx, qword ptr fs:[40]
  add rcx, 2466056
  mov edi, dword ptr [rcx+4]
  mov rax, 3
  syscall
  mov rax, [rip + rt_timeout_armed]
  test rax, rax
  jz .Lrt_sp_p_cpg
  xor rdi, rdi
  xor rsi, rsi
  mov rax, 109
  syscall
  .Lrt_sp_p_cpg:
  call rt_sig_unblock
  call rt_env_filter
  mov rsi, rax
  mov rdi, [rbp-16]
  call rt_exec_argv_path
  mov rdi, 127
  mov rax, 231
  syscall
  .Lrt_sp_p_forkfail:
  mov qword ptr [rbp-40], rax
  call rt_sig_unblock
  mov rdi, [rbp-40]
  call rt_fs_fail
  mov rcx, qword ptr fs:[40]
  add rcx, 2466048
  mov edi, dword ptr [rcx]
  mov rax, 3
  syscall
  mov rcx, qword ptr fs:[40]
  add rcx, 2466048
  mov edi, dword ptr [rcx+4]
  mov rax, 3
  syscall
  mov rcx, qword ptr fs:[40]
  add rcx, 2466056
  mov edi, dword ptr [rcx]
  mov rax, 3
  syscall
  mov rcx, qword ptr fs:[40]
  add rcx, 2466056
  mov edi, dword ptr [rcx+4]
  mov rax, 3
  syscall
  mov rax, -1
  jmp rt_spawn_piped_exec_end
  .Lrt_sp_p_pipe1_fail:
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
  call rt_fs_fail
  mov rax, -1
  jmp rt_spawn_piped_exec_end
  .Lrt_sp_p_pipe2_fail:
  mov qword ptr [rbp-40], rax
  mov rcx, qword ptr fs:[40]
  add rcx, 2466048
  mov edi, dword ptr [rcx]
  mov rax, 3
  syscall
  mov rcx, qword ptr fs:[40]
  add rcx, 2466048
  mov edi, dword ptr [rcx+4]
  mov rax, 3
  syscall
  mov rdi, [rbp-40]
  call rt_fs_fail
  mov rax, -1
  jmp rt_spawn_piped_exec_end
  rt_spawn_piped_exec_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_spawn_pty_exec
rt_spawn_pty_exec:
  push rbp
  mov rbp, rsp
  sub rsp, 72
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  xor rax, rax
  mov qword ptr fs:[32], rax
  mov rdi, -100
  lea rsi, [rip + rt_data_dev_ptmx]
  mov rdx, 258
  xor r10, r10
  mov rax, 257
  syscall
  cmp rax, 0
  jl .Lrt_pt_open_fail
  mov qword ptr [rbp-56], rax
  mov r8, qword ptr fs:[40]
  add r8, 10926464
  mov r9, 0
  mov dword ptr [r8], r9d
  mov rdi, [rbp-56]
  mov rsi, 1074025521
  mov rdx, qword ptr fs:[40]
  add rdx, 10926464
  mov rax, 16
  syscall
  cmp rax, 0
  jl .Lrt_pt_master_fail
  mov rdi, [rbp-56]
  mov rsi, 2147767344
  mov rdx, qword ptr fs:[40]
  add rdx, 10926464
  mov rax, 16
  syscall
  cmp rax, 0
  jl .Lrt_pt_master_fail
  lea rdi, [rip + rt_data_dev_pts]
  mov rsi, qword ptr fs:[40]
  add rsi, 0
  mov rdx, 4095
  call rt_c_strcpy
  mov rdi, qword ptr fs:[40]
  add rdi, 10926464
  mov rdi, [rdi]
  mov rsi, rax
  call rt_u64_to_dec
  mov rdi, -100
  mov rsi, qword ptr fs:[40]
  add rsi, 0
  mov rdx, 258
  xor r10, r10
  mov rax, 257
  syscall
  cmp rax, 0
  jl .Lrt_pt_master_fail
  mov qword ptr [rbp-64], rax
  mov r8, qword ptr fs:[40]
  add r8, 10926448
  mov r9, [rbp-16]
  shl r9, 16
  mov r10, [rbp-24]
  or r9, r10
  mov dword ptr [r8], r9d
  mov rdi, [rbp-56]
  mov rsi, 21524
  mov rdx, r8
  mov rax, 16
  syscall
  mov rax, [rip + rt_timeout_armed]
  test rax, rax
  jz .Lrt_pt_noblk
  call rt_sig_block
  .Lrt_pt_noblk:
  mov rax, 57
  syscall
  cmp rax, 0
  jl .Lrt_pt_fork_fail
  je .Lrt_pt_child
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-64]
  mov rax, 3
  syscall
  mov rdi, [rbp-48]
  call rt_child_push
  mov qword ptr [rbp-72], rax
  call rt_sig_unblock
  mov rax, [rbp-72]
  test rax, rax
  jnz .Lrt_pt_full
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-56]
  call rt_session_add
  test rax, rax
  jnz .Lrt_pt_full
  mov rax, [rbp-48]
  jmp rt_spawn_pty_exec_end
  .Lrt_pt_full:
  mov rdi, [rbp-56]
  mov rax, 3
  syscall
  mov rdi, [rbp-48]
  call rt_kill_child_tree
  mov rdi, [rbp-48]
  xor rsi, rsi
  xor rdx, rdx
  xor r10, r10
  mov rax, 61
  syscall
  mov rdi, [rbp-48]
  call rt_child_drop
  mov rax, 10
  mov qword ptr fs:[32], rax
  mov rax, -1
  jmp rt_spawn_pty_exec_end
  .Lrt_pt_child:
  mov rdi, [rbp-56]
  mov rax, 3
  syscall
  mov rax, 112
  syscall
  mov rdi, [rbp-64]
  mov rsi, 21518
  xor rdx, rdx
  mov rax, 16
  syscall
  mov rdi, [rbp-64]
  xor rsi, rsi
  mov rax, 33
  syscall
  mov rdi, [rbp-64]
  mov rsi, 1
  mov rax, 33
  syscall
  mov rdi, [rbp-64]
  mov rsi, 2
  mov rax, 33
  syscall
  mov rdi, [rbp-64]
  mov rax, 3
  syscall
  call rt_sig_unblock
  call rt_env_filter
  mov rsi, rax
  mov rdi, [rbp-32]
  call rt_exec_argv_path
  mov rdi, 127
  mov rax, 231
  syscall
  .Lrt_pt_fork_fail:
  mov qword ptr [rbp-72], rax
  call rt_sig_unblock
  mov rdi, [rbp-72]
  call rt_fs_fail
  mov rdi, [rbp-56]
  mov rax, 3
  syscall
  mov rdi, [rbp-64]
  mov rax, 3
  syscall
  mov rax, -1
  jmp rt_spawn_pty_exec_end
  .Lrt_pt_master_fail:
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rax, 3
  syscall
  mov rdi, [rbp-72]
  call rt_fs_fail
  mov rax, -1
  jmp rt_spawn_pty_exec_end
  .Lrt_pt_open_fail:
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-72]
  call rt_fs_fail
  mov rax, -1
  jmp rt_spawn_pty_exec_end
  rt_spawn_pty_exec_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_child_write
rt_child_write:
  push rbp
  mov rbp, rsp
  sub rsp, 56
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  xor rax, rax
  mov qword ptr fs:[32], rax
  call rt_session_find
  mov qword ptr [rbp-48], rdx
  cmp rax, -1
  je .Lrt_cw_bad
  mov rcx, [rbp-24]
  mov rcx, [rcx]
  mov qword ptr [rbp-32], rcx
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], 0
  .Lrt_cw_loop:
  mov rcx, [rbp-40]
  cmp rcx, [rbp-32]
  jge .Lrt_cw_done
  mov rdi, [rbp-48]
  mov rsi, [rbp-24]
  add rsi, 8
  add rsi, rcx
  mov rdx, [rbp-32]
  sub rdx, rcx
  mov rax, 1
  syscall
  cmp rax, 0
  jl .Lrt_cw_err
  je .Lrt_cw_done
  mov rcx, [rbp-40]
  add rcx, rax
  mov qword ptr [rbp-40], rcx
  jmp .Lrt_cw_loop
  .Lrt_cw_done:
  mov rax, [rbp-40]
  jmp rt_child_write_end
  .Lrt_cw_err:
  mov rdi, rax
  call rt_fs_fail
  mov rax, -1
  jmp rt_child_write_end
  .Lrt_cw_bad:
  mov rax, 9
  mov qword ptr fs:[32], rax
  mov rax, -1
  jmp rt_child_write_end
  rt_child_write_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_child_read
rt_child_read:
  push rbp
  mov rbp, rsp
  sub rsp, 72
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  xor rax, rax
  mov qword ptr fs:[32], rax
  call rt_session_find
  mov qword ptr [rbp-40], rax
  cmp rax, -1
  je .Lrt_cr_bad
  mov rcx, [rbp-24]
  cmp rcx, 0
  jle .Lrt_cr_empty
  cmp rcx, 8388608
  jle .Lrt_cr_cap_ok
  mov qword ptr [rbp-24], 8388608
  .Lrt_cr_cap_ok:
  mov r8, qword ptr fs:[40]
  add r8, 10926456
  mov r9, [rbp-40]
  mov dword ptr [r8], r9d
  mov r9, 1
  mov dword ptr [r8+4], r9d
  mov rdx, [rbp-32]
  test rdx, rdx
  js .Lrt_cr_inf
  add rdx, 999
  mov rax, rdx
  xor rdx, rdx
  mov rcx, 1000
  div rcx
  mov rdx, rax
  jmp .Lrt_cr_poll
  .Lrt_cr_inf:
  mov rdx, -1
  .Lrt_cr_poll:
  call rt_block_begin_if_parallel
  mov rdi, qword ptr fs:[40]
  add rdi, 10926456
  mov rsi, 1
  mov rax, 7
  syscall
  push rax
  call rt_block_end_if_parallel
  pop rax
  cmp rax, 0
  je .Lrt_cr_timeout
  jl .Lrt_cr_pollfail
  call rt_block_begin_if_parallel
  mov rdi, [rbp-40]
  mov rsi, qword ptr fs:[40]
  add rsi, 2537760
  mov rdx, [rbp-24]
  mov rax, 0
  syscall
  push rax
  call rt_block_end_if_parallel
  pop rax
  cmp rax, 0
  je .Lrt_cr_eof
  jl .Lrt_cr_readfail
  mov qword ptr [rbp-48], rax
  mov rdi, qword ptr fs:[40]
  add rdi, 2537760
  mov rsi, [rbp-48]
  call rt_str_from_bytes
  jmp rt_child_read_end
  .Lrt_cr_timeout:
  mov rax, 2
  mov qword ptr fs:[32], rax
  jmp .Lrt_cr_empty
  .Lrt_cr_pollfail:
  mov rdi, rax
  call rt_fs_fail
  jmp .Lrt_cr_empty
  .Lrt_cr_readfail:
  mov rcx, rax
  neg rcx
  cmp rcx, 5
  je .Lrt_cr_eof
  mov rdi, rax
  call rt_fs_fail
  jmp .Lrt_cr_empty
  .Lrt_cr_eof:
  mov rax, 1
  mov qword ptr fs:[32], rax
  jmp .Lrt_cr_empty
  .Lrt_cr_empty:
  call rt_str_empty
  jmp rt_child_read_end
  .Lrt_cr_bad:
  mov rax, 9
  mov qword ptr fs:[32], rax
  call rt_str_empty
  jmp rt_child_read_end
  rt_child_read_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_child_close
rt_child_close:
  push rbp
  mov rbp, rsp
  sub rsp, 40
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  xor rax, rax
  mov qword ptr fs:[32], rax
  call rt_session_find
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rdx
  cmp rax, -1
  je .Lrt_cc_done
  mov rdi, [rbp-24]
  mov rax, 3
  syscall
  mov rcx, [rbp-32]
  cmp rcx, [rbp-24]
  je .Lrt_cc_clear
  mov rdi, [rbp-32]
  mov rax, 3
  syscall
  .Lrt_cc_clear:
  mov rdi, [rbp-16]
  call rt_session_clear
  .Lrt_cc_done:
  xor rax, rax
  jmp rt_child_close_end
  rt_child_close_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_child_resize
rt_child_resize:
  push rbp
  mov rbp, rsp
  sub rsp, 40
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  xor rax, rax
  mov qword ptr fs:[32], rax
  call rt_session_find
  mov qword ptr [rbp-40], rdx
  cmp rax, -1
  je .Lrt_cz_bad
  mov r8, qword ptr fs:[40]
  add r8, 10926448
  mov r9, [rbp-24]
  shl r9, 16
  mov r10, [rbp-32]
  or r9, r10
  mov dword ptr [r8], r9d
  mov rdi, [rbp-40]
  mov rsi, 21524
  mov rdx, r8
  mov rax, 16
  syscall
  cmp rax, 0
  jl .Lrt_cz_fail
  xor rax, rax
  jmp rt_child_resize_end
  .Lrt_cz_fail:
  mov rdi, rax
  call rt_fs_fail
  mov rax, -1
  jmp rt_child_resize_end
  .Lrt_cz_bad:
  mov rax, 9
  mov qword ptr fs:[32], rax
  mov rax, -1
  jmp rt_child_resize_end
  rt_child_resize_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_session_add
rt_session_add:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  push rdi
  push rsi
  push rdx
  call rt_child_lock_acquire
  pop rdx
  pop rsi
  pop rdi
  lea r9, [rip + rt_session_pids]
  xor rcx, rcx
  .Lrt_ses_a_loop:
  cmp rcx, 64
  jge .Lrt_ses_a_full
  mov r8, rcx
  shl r8, 3
  mov rax, [r9+r8]
  test rax, rax
  jz .Lrt_ses_a_hit
  add rcx, 1
  jmp .Lrt_ses_a_loop
  .Lrt_ses_a_hit:
  lea r10, [rip + rt_session_rfds]
  mov qword ptr [r10+r8], rsi
  lea r10, [rip + rt_session_wfds]
  mov qword ptr [r10+r8], rdx
  mov qword ptr [r9+r8], rdi
  call rt_child_unlock
  xor rax, rax
  jmp rt_session_add_end
  .Lrt_ses_a_full:
  call rt_child_unlock
  mov rax, 1
  jmp rt_session_add_end
  rt_session_add_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_session_find
rt_session_find:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  lea r9, [rip + rt_session_pids]
  xor rcx, rcx
  .Lrt_ses_f_loop:
  cmp rcx, 64
  jge .Lrt_ses_f_miss
  mov r8, rcx
  shl r8, 3
  mov rax, [r9+r8]
  cmp rax, rdi
  je .Lrt_ses_f_hit
  add rcx, 1
  jmp .Lrt_ses_f_loop
  .Lrt_ses_f_hit:
  lea r10, [rip + rt_session_rfds]
  mov rax, [r10+r8]
  lea r10, [rip + rt_session_wfds]
  mov rdx, [r10+r8]
  jmp rt_session_find_end
  .Lrt_ses_f_miss:
  mov rax, -1
  mov rdx, -1
  jmp rt_session_find_end
  rt_session_find_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_session_clear
rt_session_clear:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  lea r9, [rip + rt_session_pids]
  xor rcx, rcx
  .Lrt_ses_c_loop:
  cmp rcx, 64
  jge .Lrt_ses_c_done
  mov r8, rcx
  shl r8, 3
  mov rax, [r9+r8]
  cmp rax, rdi
  je .Lrt_ses_c_hit
  add rcx, 1
  jmp .Lrt_ses_c_loop
  .Lrt_ses_c_hit:
  mov qword ptr [r9+r8], 0
  jmp rt_session_clear_end
  .Lrt_ses_c_done:
  jmp rt_session_clear_end
  rt_session_clear_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_exec_argv_path
rt_exec_argv_path:
  push rbp
  mov rbp, rsp
  sub rsp, 56
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov r8, [rdi]
  xor rcx, rcx
  .Lrt_xp_scan:
  movzx rax, byte ptr [r8+rcx]
  test rax, rax
  jz .Lrt_xp_noslash
  cmp rax, 47
  je .Lrt_xp_direct
  add rcx, 1
  jmp .Lrt_xp_scan
  .Lrt_xp_noslash:
  lea rdi, [rip + rt_data_path_env]
  call rt_env_lookup
  test rax, rax
  jz .Lrt_xp_direct
  mov qword ptr [rbp-32], rax
  .Lrt_xp_seg:
  mov r8, [rbp-32]
  mov r9, qword ptr fs:[40]
  add r9, 0
  mov qword ptr [rbp-40], r9
  mov qword ptr [rbp-48], r9
  .Lrt_xp_copy:
  mov rcx, r8
  movzx rax, byte ptr [rcx]
  test rax, rax
  jz .Lrt_xp_copy_done
  cmp rax, 58
  je .Lrt_xp_copy_done
  mov rdx, [rbp-48]
  mov byte ptr [rdx], al
  add r8, 1
  add rdx, 1
  mov qword ptr [rbp-48], rdx
  jmp .Lrt_xp_copy
  .Lrt_xp_copy_done:
  mov qword ptr [rbp-32], r8
  mov rdx, [rbp-48]
  mov rcx, [rbp-40]
  cmp rdx, rcx
  jne .Lrt_xp_slash
  mov byte ptr [rdx], 46
  add rdx, 1
  .Lrt_xp_slash:
  mov byte ptr [rdx], 47
  add rdx, 1
  mov qword ptr [rbp-48], rdx
  mov rsi, [rbp-16]
  mov rsi, [rsi]
  xor rcx, rcx
  .Lrt_xp_app:
  movzx rax, byte ptr [rsi+rcx]
  test rax, rax
  jz .Lrt_xp_app_done
  mov rdx, [rbp-48]
  add rdx, rcx
  mov byte ptr [rdx], al
  add rcx, 1
  jmp .Lrt_xp_app
  .Lrt_xp_app_done:
  mov rdx, [rbp-48]
  add rdx, rcx
  mov byte ptr [rdx], 0
  mov rdi, [rbp-40]
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rax, 59
  syscall
  mov r8, [rbp-32]
  movzx rcx, byte ptr [r8]
  test rcx, rcx
  jz .Lrt_xp_direct
  add r8, 1
  mov qword ptr [rbp-32], r8
  jmp .Lrt_xp_seg
  .Lrt_xp_direct:
  mov rsi, [rbp-16]
  mov rdi, [rsi]
  mov rdx, [rbp-24]
  mov rax, 59
  syscall
  jmp rt_exec_argv_path_end
  rt_exec_argv_path_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_wait_pid
rt_wait_pid:
  push rbp
  mov rbp, rsp
  sub rsp, 24
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  xor rax, rax
  mov qword ptr fs:[32], rax
  call rt_block_begin_if_parallel
  mov rdi, [rbp-16]
  mov rsi, qword ptr fs:[40]
  add rsi, 8192
  xor rdx, rdx
  xor r10, r10
  mov rax, 61
  syscall
  push rax
  call rt_block_end_if_parallel
  pop rax
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call rt_child_drop
  mov rax, [rbp-24]
  cmp rax, 0
  jl .Lrt_wp_fail
  mov rcx, qword ptr fs:[40]
  add rcx, 8192
  mov rax, [rcx]
  mov rcx, rax
  and rcx, 127
  cmp rcx, 0
  jne .Lrt_wp_signaled
  shr rax, 8
  and rax, 255
  jmp rt_wait_pid_end
  .Lrt_wp_signaled:
  mov rax, 1
  jmp rt_wait_pid_end
  .Lrt_wp_fail:
  mov rdi, rax
  call rt_fs_fail
  mov rax, 1
  rt_wait_pid_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_exit_with
rt_exit_with:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov rax, 231
  syscall
  rt_exit_with_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_trap_impossible_at
rt_trap_impossible_at:
  mov rsi, rdi
  mov rdx, -1
  xor rcx, rcx
  xor r8, r8
  mov rdi, 0
  jmp rt_gc_trap_report
.globl rt_trap_case
rt_trap_case:
  mov r8, rdx
  mov rcx, rsi
  mov rdx, rcx
  mov rcx, r8
  xor r8, r8
  mov rsi, rdi
  mov rdi, 0
  jmp rt_gc_trap_report
.globl rt_trap_divzero
rt_trap_divzero:
  mov rdx, rdi
  mov rcx, rsi
  mov rdi, 3
  lea rsi, [rip + rt_data_trap_site_div]
  xor r8, r8
  jmp rt_gc_trap_report
.globl rt_trap_array_oob
rt_trap_array_oob:
  mov rdx, rsi
  mov rcx, [rdi]
  mov r8, rdi
  mov rdi, 4
  lea rsi, [rip + rt_data_trap_site_array]
  jmp rt_gc_trap_report
.globl rt_trap_array_oob_codegen
rt_trap_array_oob_codegen:
  mov rdi, 4
  lea rsi, [rip + rt_data_trap_site_array]
  xor rdx, rdx
  xor rcx, rcx
  xor r8, r8
  jmp rt_gc_trap_report
.globl rt_trap_oom
rt_trap_oom:
  xor rdx, rdx
  mov rcx, [rip + rt_gc_live]
  mov r8, [rip + rt_mem_limit]
  mov rdi, 1
  lea rsi, [rip + rt_data_trap_site_alloc]
  jmp rt_gc_trap_report
.globl rt_trap_path_long
rt_trap_path_long:
  mov rdx, rcx
  mov rcx, 4095
  mov rdi, 11
  lea rsi, [rip + rt_data_trap_site_path]
  xor r8, r8
  jmp rt_gc_trap_report
.globl rt_trap_thread_table
rt_trap_thread_table:
  mov rdx, r9
  mov rcx, r10
  xor r8, r8
  mov rdi, 7
  lea rsi, [rip + rt_data_trap_site_thread_table]
  jmp rt_gc_trap_report
.globl rt_init_stack
rt_init_stack:
  lea rdi, [rip + rt_data_env_stack]
  call rt_env_lookup
  test rax, rax
  jz .Lrt_is_default
  mov rdi, rax
  call rt_parse_u64
  test rdx, rdx
  jz .Lrt_is_default
  test rax, rax
  jz .Lrt_is_none
  shl rax, 20
  jmp .Lrt_is_alloc
  .Lrt_is_default:
  mov rax, 536870912
  .Lrt_is_alloc:
  xor rdi, rdi
  mov rsi, rax
  mov rdx, 3
  mov r10, 16418
  mov r8, -1
  xor r9, r9
  mov rax, 9
  syscall
  test rax, rax
  jl .Lrt_is_none
  mov r10, rax
  add r10, rsi
  and r10, -16
  mov rdi, rax
  mov rsi, 4096
  mov rdx, 0
  mov rax, 10
  syscall
  mov rax, r10
  ret
  .Lrt_is_none:
  xor rax, rax
  ret
.globl rt_init_mem
rt_init_mem:
  lea rdi, [rip + rt_data_env_mem_limit]
  call rt_env_lookup
  test rax, rax
  jz .Lrt_im_default
  mov rdi, rax
  call rt_parse_u64
  test rdx, rdx
  jz .Lrt_im_default
  mov [rip + rt_mem_limit], rax
  ret
  .Lrt_im_default:
  mov rax, 1073741824
  mov [rip + rt_mem_limit], rax
  mov rcx, 1
  mov [rip + rt_mem_auto], rcx
  ret
.globl rt_init_cpus
rt_init_cpus:
  xor rdi, rdi
  mov rsi, 128
  lea rdx, [rip + rt_cpu_cur]
  mov rax, 204
  syscall
  cmp rax, 0
  jl .Lrt_ic_done
  lea r8, [rip + rt_cpu_cur]
  xor r11, r11
  xor r9, r9
  .Lrt_ic_cnt_byte:
  movzx r10, byte ptr [r8+r9]
  xor rcx, rcx
  .Lrt_ic_cnt_bit:
  shr r10, 1
  jnc .Lrt_ic_cnt_next
  add r11, 1
  .Lrt_ic_cnt_next:
  add rcx, 1
  cmp rcx, 8
  jl .Lrt_ic_cnt_bit
  add r9, 1
  cmp r9, 128
  jl .Lrt_ic_cnt_byte
  test r11, r11
  jz .Lrt_ic_done
  mov [rip + rt_cpus], r11
  lea rdi, [rip + rt_data_env_cpus]
  call rt_env_lookup
  test rax, rax
  jz .Lrt_ic_auto
  movzx rdx, byte ptr [rax]
  cmp rdx, 48
  jne .Lrt_ic_parse
  movzx rdx, byte ptr [rax+1]
  test rdx, rdx
  jz .Lrt_ic_unlimited
  .Lrt_ic_parse:
  mov rdi, rax
  call rt_parse_u64
  test rdx, rdx
  jz .Lrt_ic_auto
  test rax, rax
  jz .Lrt_ic_unlimited
  mov r10, rax
  jmp .Lrt_ic_apply
  .Lrt_ic_auto:
  mov r10, r11
  cmp r11, 1
  jle .Lrt_ic_done
  call rt_cgroup_cpus
  test rax, rax
  jz .Lrt_ic_apply
  cmp rax, r10
  jae .Lrt_ic_apply
  mov r10, rax
  .Lrt_ic_apply:
  mov [rip + rt_cpus], r10
  cmp r10, r11
  jae .Lrt_ic_done
  xor rax, rax
  xor r11, r11
  lea r8, [rip + rt_cpu_cur]
  lea r9, [rip + rt_cpu_new]
  .Lrt_ic_sel:
  cmp r11, r10
  jae .Lrt_ic_sel_done
  cmp rax, 1024
  jae .Lrt_ic_sel_done
  mov rdx, rax
  shr rdx, 3
  mov rcx, rax
  and rcx, 7
  movzx rsi, byte ptr [r8+rdx]
  shr rsi, cl
  and rsi, 1
  test rsi, rsi
  jz .Lrt_ic_sel_next
  movzx rdi, byte ptr [r9+rdx]
  mov rsi, 1
  shl rsi, cl
  or rdi, rsi
  mov byte ptr [r9+rdx], dil
  add r11, 1
  .Lrt_ic_sel_next:
  add rax, 1
  jmp .Lrt_ic_sel
  .Lrt_ic_sel_done:
  xor rdi, rdi
  mov rsi, 128
  lea rdx, [rip + rt_cpu_new]
  mov rax, 203
  syscall
  ret
  .Lrt_ic_unlimited:
  mov [rip + rt_cpus], r11
  .Lrt_ic_done:
  ret
.globl rt_init_timeout
rt_init_timeout:
  lea rdi, [rip + rt_data_env_timeout]
  call rt_env_lookup
  test rax, rax
  jz .Lrt_it_done
  mov rdi, rax
  call rt_parse_u64
  test rdx, rdx
  jz .Lrt_it_done
  test rax, rax
  jz .Lrt_it_done
  xor rdx, rdx
  mov rcx, 1000
  div rcx
  lea r10, [rip + rt_itimer]
  mov qword ptr [r10], 0
  mov qword ptr [r10+8], 0
  mov qword ptr [r10+16], rax
  imul rdx, 1000
  mov qword ptr [r10+24], rdx
  lea r10, [rip + rt_sigact]
  lea rax, [rip + rt_sigalrm]
  mov qword ptr [r10], rax
  mov rax, 67108864
  mov qword ptr [r10+8], rax
  lea rax, [rip + rt_sigreturn_stub]
  mov qword ptr [r10+16], rax
  mov qword ptr [r10+24], 0
  mov rdi, 14
  mov rsi, r10
  xor rdx, rdx
  mov r10, 8
  mov rax, 13
  syscall
  xor rdi, rdi
  lea rsi, [rip + rt_itimer]
  xor rdx, rdx
  mov rax, 38
  syscall
  mov rax, 8192
  mov [rip + rt_sigalrm_set], rax
  mov rax, 1
  mov [rip + rt_timeout_armed], rax
  .Lrt_it_done:
  ret
.globl rt_init_vdso
rt_init_vdso:
  push rbx
  push r12
  push r13
  push r14
  push r15
  sub rsp, 32
  lea rdi, [rip + rt_data_env_no_vdso]
  call rt_env_lookup
  test rax, rax
  jnz .Lrt_vdso_done
  mov rdi, [rip + rt_envp]
  .Lrt_vdso_env:
  mov rax, [rdi]
  test rax, rax
  jz .Lrt_vdso_aux
  add rdi, 8
  jmp .Lrt_vdso_env
  .Lrt_vdso_aux:
  add rdi, 8
  .Lrt_vdso_aux_loop:
  mov rax, [rdi]
  test rax, rax
  jz .Lrt_vdso_done
  cmp rax, 33
  je .Lrt_vdso_found
  add rdi, 16
  jmp .Lrt_vdso_aux_loop
  .Lrt_vdso_found:
  mov rbx, [rdi+8]
  mov rax, [rbx+32]
  lea r12, [rbx]
  add r12, rax
  mov eax, dword ptr [rbx+56]
  and rax, 65535
  mov r13, rax
  .Lrt_vdso_ph:
  test r13, r13
  jz .Lrt_vdso_done
  mov eax, dword ptr [r12]
  cmp rax, 2
  je .Lrt_vdso_dyn
  add r12, 56
  sub r13, 1
  jmp .Lrt_vdso_ph
  .Lrt_vdso_dyn:
  mov r15, [r12+16]
  add r15, rbx
  xor r12, r12
  xor r13, r13
  xor r14, r14
  .Lrt_vdso_dyn_loop:
  mov rax, [r15]
  test rax, rax
  jz .Lrt_vdso_dyn_done
  mov rdx, [r15+8]
  cmp rax, 5
  je .Lrt_vdso_dt_str
  cmp rax, 6
  je .Lrt_vdso_dt_sym
  cmp rax, 1879047925
  je .Lrt_vdso_dt_gnu
  jmp .Lrt_vdso_dyn_next
  .Lrt_vdso_dt_str:
  lea r12, [rbx]
  add r12, rdx
  jmp .Lrt_vdso_dyn_next
  .Lrt_vdso_dt_sym:
  lea r13, [rbx]
  add r13, rdx
  jmp .Lrt_vdso_dyn_next
  .Lrt_vdso_dt_gnu:
  lea r14, [rbx]
  add r14, rdx
  jmp .Lrt_vdso_dyn_next
  .Lrt_vdso_dyn_next:
  add r15, 16
  jmp .Lrt_vdso_dyn_loop
  .Lrt_vdso_dyn_done:
  test r12, r12
  jz .Lrt_vdso_done
  test r13, r13
  jz .Lrt_vdso_done
  test r14, r14
  jz .Lrt_vdso_done
  mov r8d, dword ptr [r14]
  test r8, r8
  jz .Lrt_vdso_done
  mov r9d, dword ptr [r14+4]
  mov r10d, dword ptr [r14+8]
  lea r11, [r14+16]
  mov rax, r10
  shl rax, 3
  add r11, rax
  mov r10, r8
  shl r10, 2
  add r10, r11
  xor rdx, rdx
  mov rax, 1910330751
  div r8
  mov eax, dword ptr [r11+rdx*4]
  test rax, rax
  jz .Lrt_vdso_done
  cmp rax, r9
  jb .Lrt_vdso_done
  mov rcx, rax
  sub rax, r9
  shl rax, 2
  add r10, rax
  mov r9, 256
  .Lrt_vdso_chain:
  test r9, r9
  jz .Lrt_vdso_done
  sub r9, 1
  mov eax, dword ptr [r10]
  mov r8, rax
  or r8, 1
  cmp r8, 1910330751
  jne .Lrt_vdso_chain_restore
  mov r8, rcx
  imul r8, 24
  add r8, r13
  mov qword ptr [rsp], rcx
  mov qword ptr [rsp+8], r10
  mov qword ptr [rsp+16], rax
  mov eax, dword ptr [r8]
  lea rsi, [r12]
  add rsi, rax
  lea rdi, [rip + rt_data_vdso_clock]
  mov rcx, 14
  repe cmpsb
  jne .Lrt_vdso_chain_restore
  mov rax, [r8+8]
  add rax, rbx
  mov [rip + rt_vdso_clock], rax
  jmp .Lrt_vdso_done
  .Lrt_vdso_chain_restore:
  mov rcx, [rsp]
  mov r10, [rsp+8]
  mov rax, [rsp+16]
  and rax, 1
  test rax, rax
  jnz .Lrt_vdso_done
  add rcx, 1
  add r10, 4
  jmp .Lrt_vdso_chain
  .Lrt_vdso_done:
  add rsp, 32
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl rt_env_lookup
rt_env_lookup:
  mov r11, rdi
  mov r8, [rip + rt_envp]
  xor r9, r9
  .Lrt_env_outer:
  mov rcx, r9
  shl rcx, 3
  mov r10, [r8+rcx]
  test r10, r10
  jz .Lrt_env_none
  xor rcx, rcx
  .Lrt_env_cmp:
  movzx rax, byte ptr [r11+rcx]
  test rax, rax
  jz .Lrt_env_eq
  movzx rdx, byte ptr [r10+rcx]
  cmp rax, rdx
  jne .Lrt_env_next
  add rcx, 1
  jmp .Lrt_env_cmp
  .Lrt_env_eq:
  movzx rdx, byte ptr [r10+rcx]
  cmp rdx, 61
  jne .Lrt_env_next
  mov rax, r10
  add rax, rcx
  add rax, 1
  ret
  .Lrt_env_next:
  add r9, 1
  jmp .Lrt_env_outer
  .Lrt_env_none:
  xor rax, rax
  ret
.globl rt_parse_u64
rt_parse_u64:
  xor rax, rax
  xor r9, r9
  xor r8, r8
  .Lrt_pu_loop:
  movzx rdx, byte ptr [rdi+r8]
  cmp rdx, 48
  jb .Lrt_pu_done
  cmp rdx, 57
  ja .Lrt_pu_done
  cmp r8, 18
  jae .Lrt_pu_done
  imul rax, 10
  sub rdx, 48
  add rax, rdx
  mov r9, 1
  add r8, 1
  jmp .Lrt_pu_loop
  .Lrt_pu_done:
  mov rdx, r9
  ret
.globl rt_cgroup_cpus
rt_cgroup_cpus:
  mov rdi, -100
  lea rsi, [rip + rt_data_cg_cpu_max]
  xor rdx, rdx
  xor r10, r10
  mov rax, 257
  syscall
  cmp rax, 0
  jl .Lrt_cg_none
  mov r8, rax
  mov rdi, r8
  lea rsi, [rip + rt_cg_buf]
  mov rdx, 63
  mov rax, 0
  syscall
  mov r9, rax
  mov rdi, r8
  mov rax, 3
  syscall
  cmp r9, 0
  jle .Lrt_cg_none
  lea r10, [rip + rt_cg_buf]
  mov byte ptr [r10+r9], 0
  movzx rax, byte ptr [r10]
  cmp rax, 109
  je .Lrt_cg_none
  mov rdi, r10
  call rt_parse_u64
  test rdx, rdx
  jz .Lrt_cg_none
  mov r11, rax
  xor rcx, rcx
  .Lrt_cg_scan:
  movzx rax, byte ptr [r10+rcx]
  cmp rax, 32
  je .Lrt_cg_space
  test rax, rax
  jz .Lrt_cg_none
  add rcx, 1
  jmp .Lrt_cg_scan
  .Lrt_cg_space:
  add rcx, 1
  mov rdi, r10
  add rdi, rcx
  call rt_parse_u64
  test rdx, rdx
  jz .Lrt_cg_none
  test rax, rax
  jz .Lrt_cg_none
  mov rcx, rax
  mov rax, r11
  add rax, rcx
  sub rax, 1
  xor rdx, rdx
  div rcx
  test rax, rax
  jz .Lrt_cg_none
  ret
  .Lrt_cg_none:
  xor rax, rax
  ret
.globl rt_env_filter
rt_env_filter:
  lea rdi, [rip + rt_data_env_inherit]
  call rt_env_lookup
  test rax, rax
  jz .Lrt_ef_filter
  movzx rdx, byte ptr [rax]
  cmp rdx, 49
  jne .Lrt_ef_filter
  movzx rdx, byte ptr [rax+1]
  test rdx, rdx
  jnz .Lrt_ef_filter
  mov rax, [rip + rt_envp]
  ret
  .Lrt_ef_filter:
  mov r8, [rip + rt_envp]
  mov r9, qword ptr fs:[40]
  add r9, 10926600
  lea r10, [rip + rt_data_env_prefix]
  xor r11, r11
  xor rax, rax
  .Lrt_ef_outer:
  mov rcx, r11
  shl rcx, 3
  mov rdx, [r8+rcx]
  test rdx, rdx
  jz .Lrt_ef_done
  xor rcx, rcx
  .Lrt_ef_pfx:
  cmp rcx, 12
  jae .Lrt_ef_skip
  movzx rdi, byte ptr [r10+rcx]
  movzx rsi, byte ptr [rdx+rcx]
  cmp rdi, rsi
  jne .Lrt_ef_keep
  add rcx, 1
  jmp .Lrt_ef_pfx
  .Lrt_ef_skip:
  add r11, 1
  jmp .Lrt_ef_outer
  .Lrt_ef_keep:
  cmp rax, 1000
  jae .Lrt_ef_done
  mov rcx, rax
  shl rcx, 3
  mov qword ptr [r9+rcx], rdx
  add rax, 1
  add r11, 1
  jmp .Lrt_ef_outer
  .Lrt_ef_done:
  mov rcx, rax
  shl rcx, 3
  mov qword ptr [r9+rcx], 0
  mov rax, r9
  ret
.globl rt_sigreturn_stub
rt_sigreturn_stub:
  mov rax, 15
  syscall
.globl rt_sigalrm
rt_sigalrm:
  mov r8, [rip + rt_child_count]
  lea r9, [rip + rt_child_pids]
  xor r10, r10
  .Lrt_sa_loop:
  cmp r10, r8
  jge .Lrt_sa_write
  mov rax, r10
  shl rax, 3
  mov rdi, [r9+rax]
  call rt_kill_child_tree
  add r10, 1
  jmp .Lrt_sa_loop
  .Lrt_sa_write:
  mov rax, 1
  mov rdi, 2
  lea rsi, [rip + rt_data_timeout]
  mov rdx, 38
  syscall
  mov rax, 231
  mov rdi, 2
  syscall
.globl rt_array_empty
rt_array_empty:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov rdi, 8
  call rt_alloc
  mov qword ptr [rax], 0
  rt_array_empty_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_array_length
rt_array_length:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov rax, [rdi]
  rt_array_length_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_array_get
rt_array_get:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  cmp rsi, 0
  jl rt_trap_array_oob
  cmp rsi, [rdi]
  jge rt_trap_array_oob
  shl rsi, 3
  lea rdx, [rdi+8]
  mov rax, [rdx+rsi]
  rt_array_get_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_array_set
rt_array_set:
  push rbp
  mov rbp, rsp
  sub rsp, 72
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  cmp rsi, 0
  jl rt_trap_array_oob
  cmp rsi, [rdi]
  jge rt_trap_array_oob
  mov rcx, [rdi]
  mov qword ptr [rbp-40], rcx
  mov rdi, rcx
  add rdi, 1
  shl rdi, 3
  call rt_alloc
  mov qword ptr [rbp-48], rax
  mov rcx, [rbp-40]
  mov qword ptr [rax], rcx
  lea rdi, [rax+8]
  mov rsi, [rbp-16]
  lea rsi, [rsi+8]
  shl rcx, 3
  rep movsb
  mov rax, [rbp-48]
  mov rdx, [rbp-32]
  mov rcx, [rbp-24]
  shl rcx, 3
  lea rax, [rax+8]
  mov qword ptr [rax+rcx], rdx
  mov rax, [rbp-48]
  rt_array_set_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_array_insert_at
rt_array_insert_at:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  cmp rsi, 0
  jl rt_trap_array_oob
  cmp rsi, [rdi]
  jg rt_trap_array_oob
  mov rcx, [rdi]
  mov qword ptr [rbp-40], rcx
  mov rdi, rcx
  add rdi, 2
  shl rdi, 3
  call rt_alloc
  mov qword ptr [rbp-48], rax
  mov rcx, [rbp-40]
  add rcx, 1
  mov qword ptr [rax], rcx
  lea rdi, [rax+8]
  mov rsi, [rbp-16]
  lea rsi, [rsi+8]
  mov rcx, [rbp-24]
  shl rcx, 3
  rep movsb
  mov rax, [rbp-48]
  mov rdx, [rbp-32]
  mov rcx, [rbp-24]
  shl rcx, 3
  mov qword ptr [rax+rcx+8], rdx
  lea rdi, [rax+16]
  add rdi, rcx
  mov rsi, [rbp-16]
  lea rsi, [rsi+8]
  add rsi, rcx
  mov rcx, [rbp-40]
  sub rcx, [rbp-24]
  shl rcx, 3
  rep movsb
  mov rax, [rbp-48]
  rt_array_insert_at_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_array_remove_at
rt_array_remove_at:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  cmp rsi, 0
  jl rt_trap_array_oob
  cmp rsi, [rdi]
  jge rt_trap_array_oob
  mov rcx, [rdi]
  mov qword ptr [rbp-32], rcx
  mov rdi, rcx
  shl rdi, 3
  call rt_alloc
  mov qword ptr [rbp-40], rax
  mov rcx, [rbp-32]
  sub rcx, 1
  mov qword ptr [rax], rcx
  lea rdi, [rax+8]
  mov rsi, [rbp-16]
  lea rsi, [rsi+8]
  mov rcx, [rbp-24]
  shl rcx, 3
  rep movsb
  mov rax, [rbp-40]
  mov rcx, [rbp-24]
  shl rcx, 3
  lea rdi, [rax+8]
  add rdi, rcx
  mov rsi, [rbp-16]
  lea rsi, [rsi+8]
  add rsi, rcx
  add rsi, 8
  mov rcx, [rbp-32]
  sub rcx, 1
  sub rcx, [rbp-24]
  shl rcx, 3
  rep movsb
  mov rax, [rbp-40]
  rt_array_remove_at_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_trap_rmtree_deep
rt_trap_rmtree_deep:
  mov rdi, 12
  lea rsi, [rip + rt_data_trap_site_rmtree]
  xor rdx, rdx
  xor rcx, rcx
  xor r8, r8
  jmp rt_gc_trap_report
.globl rt_m_run_eff
rt_m_run_eff:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  sub rsp, 16
  mov qword ptr [rsp], 0
  mov rdi, [rbp-16]
  mov rsi, 1
  mov rdx, rsp
  call rt_apply
  add rsp, 16
  mov r8, rax
  sub rsp, 16
  mov r9, [rbp-24]
  mov qword ptr [rsp], r9
  mov rdi, r8
  mov rsi, 1
  mov rdx, rsp
  call rt_apply
  add rsp, 16
  rt_m_run_eff_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_pow2_ceil
rt_pow2_ceil:
  mov rax, 64
  .Lrt_pow2_loop:
  cmp rax, rdi
  jae .Lrt_pow2_done
  shl rax, 1
  jmp .Lrt_pow2_loop
  .Lrt_pow2_done:
  ret
.globl rt_mref_new
rt_mref_new:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rdi, 8
  call rt_alloc
  mov rdx, [rbp-16]
  mov qword ptr [rax], rdx
  rt_mref_new_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_mref_read
rt_mref_read:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov rax, [rdi]
  rt_mref_read_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_mref_write
rt_mref_write:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov qword ptr [rdi], rsi
  call rt_write_barrier
  mov rax, 0
  rt_mref_write_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_prim_eff_print
rt_prim_eff_print:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov rdx, [rdi]
  lea rsi, [rdi+8]
  mov rdi, 1
  mov rax, 1
  syscall
  rt_prim_eff_print_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_prim_eff_eprint
rt_prim_eff_eprint:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov rdx, [rdi]
  lea rsi, [rdi+8]
  mov rdi, 2
  mov rax, 1
  syscall
  rt_prim_eff_eprint_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_prim_eff_exit
rt_prim_eff_exit:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov rax, 231
  syscall
  jmp rt_prim_eff_exit_end
  rt_prim_eff_exit_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_float_from_int
rt_float_from_int:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  cvtsi2sd xmm0, rdi
  mov rdi, 8
  call rt_alloc_leaf
  movsd qword ptr [rax], xmm0
  rt_float_from_int_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_int_from_float
rt_int_from_float:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  movsd xmm0, qword ptr [rdi]
  cvttsd2si rax, xmm0
  rt_int_from_float_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_float_mul
rt_float_mul:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  movsd xmm0, qword ptr [rdi]
  movsd xmm1, qword ptr [rsi]
  mulsd xmm0, xmm1
  mov rdi, 8
  call rt_alloc_leaf
  movsd qword ptr [rax], xmm0
  rt_float_mul_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_float_div
rt_float_div:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  movsd xmm0, qword ptr [rdi]
  movsd xmm1, qword ptr [rsi]
  divsd xmm0, xmm1
  mov rdi, 8
  call rt_alloc_leaf
  movsd qword ptr [rax], xmm0
  rt_float_div_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_float_eq
rt_float_eq:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  movsd xmm0, qword ptr [rdi]
  movsd xmm1, qword ptr [rsi]
  ucomisd xmm0, xmm1
  setnp al
  movzx rax, al
  sete dl
  and rdx, 1
  and rax, rdx
  rt_float_eq_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_float_lt
rt_float_lt:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  movsd xmm0, qword ptr [rdi]
  movsd xmm1, qword ptr [rsi]
  ucomisd xmm0, xmm1
  setnp al
  movzx rax, al
  setb dl
  and rdx, 1
  and rax, rdx
  rt_float_lt_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_heap_lock_acquire
rt_heap_lock_acquire:
  xor rax, rax
  mov rdx, 1
  lock cmpxchg dword ptr [rip + rt_heap_lock], edx
  je .Lfut_done1
  mov rax, 2
  xchg dword ptr [rip + rt_heap_lock], eax
  test rax, rax
  jz .Lfut_done1
  .Lfut_wait1:
  call rt_block_begin
  lea rdi, [rip + rt_heap_lock]
  mov rsi, 128
  mov rdx, 2
  xor r10, r10
  mov rax, 202
  syscall
  call rt_block_end
  call rt_safepoint
  mov rax, 2
  xchg dword ptr [rip + rt_heap_lock], eax
  test rax, rax
  jnz .Lfut_wait1
  .Lfut_done1:
  ret
.globl rt_heap_unlock
rt_heap_unlock:
  push rax
  xor rax, rax
  xchg dword ptr [rip + rt_heap_lock], eax
  cmp rax, 2
  jne .Lfun_done1
  lea rdi, [rip + rt_heap_lock]
  mov rsi, 129
  mov rdx, 1
  mov rax, 202
  syscall
  .Lfun_done1:
  pop rax
  ret
.globl rt_child_lock_acquire
rt_child_lock_acquire:
  xor rax, rax
  mov rdx, 1
  lock cmpxchg dword ptr [rip + rt_child_lock], edx
  je .Lfut_done2
  mov rax, 2
  xchg dword ptr [rip + rt_child_lock], eax
  test rax, rax
  jz .Lfut_done2
  .Lfut_wait2:
  call rt_block_begin
  lea rdi, [rip + rt_child_lock]
  mov rsi, 128
  mov rdx, 2
  xor r10, r10
  mov rax, 202
  syscall
  call rt_block_end
  call rt_safepoint
  mov rax, 2
  xchg dword ptr [rip + rt_child_lock], eax
  test rax, rax
  jnz .Lfut_wait2
  .Lfut_done2:
  ret
.globl rt_child_unlock
rt_child_unlock:
  push rax
  xor rax, rax
  xchg dword ptr [rip + rt_child_lock], eax
  cmp rax, 2
  jne .Lfun_done2
  lea rdi, [rip + rt_child_lock]
  mov rsi, 129
  mov rdx, 1
  mov rax, 202
  syscall
  .Lfun_done2:
  pop rax
  ret
.globl rt_init_tcb_scratch
rt_init_tcb_scratch:
  lea rsi, [rip + rt_main_tcb]
  mov rdi, 4098
  mov rax, 158
  syscall
  mov rax, rsi
  mov qword ptr [rax], rax
  mov rdx, [rip + rt_stack_top]
  mov qword ptr [rax+8], rdx
  lea rcx, [rip + rt_fiber_main]
  mov qword ptr [rcx+16], rdx
  mov qword ptr [rax+16], rsp
  xor rdx, rdx
  mov qword ptr [rax+24], rdx
  mov rcx, 1413697057
  mov qword ptr [rax+64], rcx
  mov qword ptr fs:[32], rdx
  mov qword ptr fs:[56], rdx
  xor rdi, rdi
  mov rsi, 10934792
  mov rdx, 3
  mov r10, 16418
  mov r8, -1
  xor r9, r9
  mov rax, 9
  syscall
  cmp rax, 0
  jl rt_trap_oom
  mov qword ptr fs:[40], rax
  mov rax, 1
  mov [rip + rt_scratch_needed], rax
  ret
.globl rt_safepoint
rt_safepoint:
  push rax
  mov rax, [rip + rt_gc_requested]
  test rax, rax
  jz .Lrt_sp_fast
  mov qword ptr fs:[16], rsp
  mov rax, 2
  mov qword ptr fs:[24], rax
  lock inc qword ptr [rip + rt_parked_threads]
  lock inc qword ptr [rip + rt_thread_event]
  lea rdi, [rip + rt_thread_event]
  mov rsi, 129
  mov rdx, 2147483647
  mov rax, 202
  syscall
  .Lrt_gw_waitsp0:
  mov rdx, [rip + rt_gc_epoch]
  mov rax, [rip + rt_gc_requested]
  test rax, rax
  jz .Lrt_gw_donesp0
  lea rdi, [rip + rt_gc_epoch]
  mov rsi, 128
  xor r10, r10
  mov rax, 202
  syscall
  jmp .Lrt_gw_waitsp0
  .Lrt_gw_donesp0:
  .Lrt_sp_publish:
  lock dec qword ptr [rip + rt_parked_threads]
  xor rax, rax
  mov qword ptr fs:[24], rax
  lock inc qword ptr [rip + rt_thread_event]
  lea rdi, [rip + rt_thread_event]
  mov rsi, 129
  mov rdx, 2147483647
  mov rax, 202
  syscall
  mov rax, [rip + rt_gc_requested]
  test rax, rax
  jnz .Lrt_pub_repark_sp
  jmp .Lrt_sp_fast
  .Lrt_pub_repark_sp:
  mov rax, 2
  mov qword ptr fs:[24], rax
  lock inc qword ptr [rip + rt_parked_threads]
  lock inc qword ptr [rip + rt_thread_event]
  lea rdi, [rip + rt_thread_event]
  mov rsi, 129
  mov rdx, 2147483647
  mov rax, 202
  syscall
  .Lrt_gw_wait_sp:
  mov rdx, [rip + rt_gc_epoch]
  mov rax, [rip + rt_gc_requested]
  test rax, rax
  jz .Lrt_gw_done_sp
  lea rdi, [rip + rt_gc_epoch]
  mov rsi, 128
  xor r10, r10
  mov rax, 202
  syscall
  jmp .Lrt_gw_wait_sp
  .Lrt_gw_done_sp:
  jmp .Lrt_sp_publish
  .Lrt_sp_fast:
  pop rax
  ret
.globl rt_block_begin
rt_block_begin:
  mov qword ptr fs:[16], rsp
  mov rax, 1
  mov qword ptr fs:[24], rax
  lock inc qword ptr [rip + rt_parked_threads]
  lock inc qword ptr [rip + rt_thread_event]
  lea rdi, [rip + rt_thread_event]
  mov rsi, 129
  mov rdx, 2147483647
  mov rax, 202
  syscall
  ret
.globl rt_block_end
rt_block_end:
  mov rax, [rip + rt_gc_requested]
  test rax, rax
  jz .Lrt_be_publish
  mov qword ptr fs:[16], rsp
  mov rax, 2
  mov qword ptr fs:[24], rax
  lock inc qword ptr [rip + rt_thread_event]
  lea rdi, [rip + rt_thread_event]
  mov rsi, 129
  mov rdx, 2147483647
  mov rax, 202
  syscall
  .Lrt_gw_waitbe0:
  mov rdx, [rip + rt_gc_epoch]
  mov rax, [rip + rt_gc_requested]
  test rax, rax
  jz .Lrt_gw_donebe0
  lea rdi, [rip + rt_gc_epoch]
  mov rsi, 128
  xor r10, r10
  mov rax, 202
  syscall
  jmp .Lrt_gw_waitbe0
  .Lrt_gw_donebe0:
  .Lrt_be_publish:
  lock dec qword ptr [rip + rt_parked_threads]
  xor rax, rax
  mov qword ptr fs:[24], rax
  lock inc qword ptr [rip + rt_thread_event]
  lea rdi, [rip + rt_thread_event]
  mov rsi, 129
  mov rdx, 2147483647
  mov rax, 202
  syscall
  mov rax, [rip + rt_gc_requested]
  test rax, rax
  jnz .Lrt_pub_repark_be
  ret
  .Lrt_pub_repark_be:
  mov rax, 2
  mov qword ptr fs:[24], rax
  lock inc qword ptr [rip + rt_parked_threads]
  lock inc qword ptr [rip + rt_thread_event]
  lea rdi, [rip + rt_thread_event]
  mov rsi, 129
  mov rdx, 2147483647
  mov rax, 202
  syscall
  .Lrt_gw_wait_be:
  mov rdx, [rip + rt_gc_epoch]
  mov rax, [rip + rt_gc_requested]
  test rax, rax
  jz .Lrt_gw_done_be
  lea rdi, [rip + rt_gc_epoch]
  mov rsi, 128
  xor r10, r10
  mov rax, 202
  syscall
  jmp .Lrt_gw_wait_be
  .Lrt_gw_done_be:
  jmp .Lrt_be_publish
.globl rt_block_begin_if_parallel
rt_block_begin_if_parallel:
  mov rax, [rip + rt_thread_count]
  test rax, rax
  jz .Lrt_bt_skip
  call rt_block_begin
  .Lrt_bt_skip:
  ret
.globl rt_block_end_if_parallel
rt_block_end_if_parallel:
  mov rax, qword ptr fs:[24]
  test rax, rax
  jz .Lrt_bt2_skip
  call rt_block_end
  .Lrt_bt2_skip:
  ret
.globl rt_fiber_new
rt_fiber_new:
  push rbp
  mov rbp, rsp
  sub rsp, 72
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  xor r8, r8
  .Lfn_find:
  cmp r8, [rip + rt_fiber_n]
  jae .Lfn_fresh
  mov r9, r8
  imul r9, 64
  lea r10, [rip + rt_fiber_tab]
  add r9, r10
  cmp qword ptr [r9+24], 0
  je .Lfn_reuse
  add r8, 1
  jmp .Lfn_find
  .Lfn_fresh:
  cmp r8, 4096
  jae .Lfn_fail
  mov r9, r8
  imul r9, 64
  lea r10, [rip + rt_fiber_tab]
  add r9, r10
  mov r10, 1
  mov qword ptr [rbp-64], r10
  jmp .Lfn_slot
  .Lfn_reuse:
  xor r10, r10
  mov qword ptr [rbp-64], r10
  .Lfn_slot:
  mov qword ptr [rbp-56], r9
  xor rcx, rcx
  mov qword ptr [r9+48], rcx
  mov qword ptr [rbp-72], r8
  cmp qword ptr [r9+32], 0
  jne .Lfn_cached
  mov rdi, [rbp-16]
  add rdi, 4096
  mov qword ptr [rbp-40], rdi
  xor rdi, rdi
  mov rsi, [rbp-40]
  mov rdx, 3
  mov r10, 16418
  mov r8, -1
  xor r9, r9
  mov rax, 9
  syscall
  test rax, rax
  jl .Lfn_fail
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsi, 4096
  mov rdx, 0
  mov rax, 10
  syscall
  mov rcx, [rbp-48]
  add rcx, 4096
  mov rdx, rcx
  add rdx, [rbp-16]
  and rdx, -16
  mov r9, [rbp-56]
  mov qword ptr [r9+8], rcx
  mov qword ptr [r9+16], rdx
  mov r10, [rbp-48]
  mov qword ptr [r9+32], r10
  mov r10, [rbp-40]
  mov qword ptr [r9+40], r10
  jmp .Lfn_init
  .Lfn_cached:
  .Lfn_init:
  mov r9, [rbp-56]
  mov rdx, [r9+16]
  xor rcx, rcx
  mov qword ptr [r9+56], rcx
  mov qword ptr [r9+24], 1
  mov r10, [rbp-24]
  mov qword ptr [rdx-8], r10
  xor r10, r10
  mov qword ptr [rdx-16], r10
  mov qword ptr [rdx-24], r10
  mov qword ptr [rdx-32], r10
  mov r10, [rbp-32]
  mov qword ptr [rdx-40], r10
  xor r10, r10
  mov qword ptr [rdx-48], r10
  mov qword ptr [rdx-56], r10
  mov r10, rdx
  sub r10, 56
  mov qword ptr [r9], r10
  mov rax, [rbp-64]
  test rax, rax
  jz .Lfn_no_grow
  mov rax, [rbp-72]
  add rax, 1
  mov [rip + rt_fiber_n], rax
  .Lfn_no_grow:
  mov rax, [rbp-56]
  jmp .Lfn_done
  .Lfn_fail:
  xor rax, rax
  .Lfn_done:
  rt_fiber_new_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_fiber_free
rt_fiber_free:
  push rbp
  mov rbp, rsp
  sub rsp, 40
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rax, [rbp-16]
  mov qword ptr [rax+24], 0
  mov qword ptr [rax], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rax+56], 0
  xor rax, rax
  rt_fiber_free_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_fiber_switch
rt_fiber_switch:
  push rbp
  push rbx
  push r12
  push r13
  push r14
  push r15
  mov qword ptr [rdi], rsp
  mov qword ptr [rdi+24], 1
  mov qword ptr [rsi+24], 2
  mov [rip + rt_fiber_cur], rsi
  mov rsp, [rsi]
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  pop rbp
  ret
.globl rt_fiber_switch_tail
rt_fiber_switch_tail:
  mov qword ptr [rdi+24], 1
  mov qword ptr [rsi+24], 2
  mov [rip + rt_fiber_cur], rsi
  mov rsp, [rsi]
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  pop rbp
  ret
.globl rt_restore_handler_loop
rt_restore_handler_loop:
  mov rcx, [rdi+104]
  mov rdx, [rdi+112]
  mov qword ptr [rcx], rdx
  mov rdx, [rdi+120]
  mov qword ptr [rcx+8], rdx
  mov rdx, [rdi+128]
  mov qword ptr [rcx+16], rdx
  mov rdx, [rdi+136]
  mov qword ptr [rcx+24], rdx
  mov rdx, [rdi+144]
  mov qword ptr [rcx+32], rdx
  mov rdx, [rdi+152]
  mov qword ptr [rcx+40], rdx
  mov rdx, [rdi+160]
  mov qword ptr [rcx+48], rdx
  mov rax, [rdi+48]
  mov qword ptr [rax], rcx
  mov qword ptr [rax+24], 2
  mov [rip + rt_fiber_cur], rax
  mov rsp, rcx
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  pop rbp
  ret
.globl rt_switch_to_handler
rt_switch_to_handler:
  mov rax, [rip + rt_fiber_cur]
  push rbp
  push rbx
  push r12
  push r13
  push r14
  push r15
  mov qword ptr [rax], rsp
  mov qword ptr [rax+24], 1
  jmp rt_restore_handler_loop
.globl rt_fiber_entry
rt_fiber_entry:
  .Lfe_loop:
  mov rax, [rip + rt_fiber_count]
  add rax, 1
  mov [rip + rt_fiber_count], rax
  mov rax, [rip + rt_fiber_phase]
  cmp rax, 1
  je .Lfe_phase1
  cmp rax, 2
  je .Lfe_phase2
  cmp rax, 3
  je .Lfe_phase3
  cmp rax, 4
  je .Lfe_phase4
  jmp .Lfe_switch
  .Lfe_phase1:
  mov rcx, r13
  shl rcx, 3
  lea r8, [rip + rt_fiber_stages]
  add rcx, r8
  mov rax, [rcx]
  test rax, rax
  jnz .Lfe_switch
  mov rdi, 16
  call rt_alloc
  mov rdx, 10000
  add rdx, r13
  mov qword ptr [rax], rdx
  mov r12, rax
  mov rcx, r13
  shl rcx, 3
  lea r8, [rip + rt_fiber_stages]
  add rcx, r8
  mov qword ptr [rcx], 1
  jmp .Lfe_switch
  .Lfe_phase2:
  mov rcx, r13
  shl rcx, 3
  lea r8, [rip + rt_fiber_stages]
  add rcx, r8
  cmp qword ptr [rcx], 2
  jne .Lfe_switch
  mov rax, [r12]
  mov rdx, 10000
  add rdx, r13
  cmp rax, rdx
  jne .Lfe_fail
  mov qword ptr [rcx], 3
  jmp .Lfe_switch
  .Lfe_phase3:
  mov rax, [rip + rt_fiber_done]
  test rax, rax
  jnz .Lfe_switch
  mov rdi, r13
  imul rdi, 64
  lea r8, [rip + rt_fiber_tab]
  add rdi, r8
  lea rsi, [rip + rt_fiber_main]
  call rt_fiber_switch
  mov rax, [rip + rt_fiber_acc]
  add rax, [rip + rt_fiber_result]
  mov [rip + rt_fiber_acc], rax
  mov rax, [rip + rt_fiber_op]
  add rax, 1
  mov [rip + rt_fiber_op], rax
  cmp rax, 100001
  jge .Lfe_p3_done
  jmp .Lfe_phase3
  .Lfe_p3_done:
  mov rax, 1
  mov [rip + rt_fiber_done], rax
  jmp .Lfe_switch
  .Lfe_phase4:
  lea rax, [rip + rt_fiber_h2]
  mov [rip + rt_fiber_handlers], rax
  lea rdi, [rip + rt_fiber_tab]
  mov rsi, 2
  mov rdx, 5
  call rt_fiber_perform
  mov [rip + rt_fiber_hacc], rax
  lea rax, [rip + rt_fiber_h1]
  mov [rip + rt_fiber_handlers], rax
  lea rdi, [rip + rt_fiber_tab]
  mov rsi, 1
  mov rdx, 7
  call rt_fiber_perform
  mov rcx, [rip + rt_fiber_hacc]
  add rcx, rax
  mov [rip + rt_fiber_hacc], rcx
  mov rax, 1
  mov [rip + rt_fiber_hdone], rax
  jmp .Lfe_switch
  .Lfe_switch:
  mov rdi, r13
  imul rdi, 64
  lea r8, [rip + rt_fiber_tab]
  add rdi, r8
  lea rsi, [rip + rt_fiber_main]
  call rt_fiber_switch
  jmp .Lfe_loop
  .Lfe_fail:
  mov rax, 231
  mov rdi, 1
  syscall
.globl rt_fiber_perform
rt_fiber_perform:
  push rbp
  mov rbp, rsp
  sub rsp, 40
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rip + rt_fiber_handlers]
  .Lfp_find:
  test rax, rax
  jz .Lfp_none
  mov rcx, [rbp-24]
  cmp qword ptr [rax], rcx
  je .Lfp_found
  mov rax, [rax+32]
  jmp .Lfp_find
  .Lfp_found:
  mov [rip + rt_fiber_hop_frame], rax
  mov rcx, [rbp-24]
  mov [rip + rt_fiber_hop_key], rcx
  mov rcx, [rbp-32]
  mov [rip + rt_fiber_hop_val], rcx
  mov rdi, [rbp-16]
  lea rsi, [rip + rt_fiber_main]
  call rt_fiber_switch
  mov rax, [rip + rt_fiber_hresume]
  jmp rt_fiber_perform_end
  .Lfp_none:
  lea rdi, [rip + rt_data_site_fperform_none]
  call rt_trap_impossible_at
  rt_fiber_perform_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_d_child_entry
rt_d_child_entry:
  sub rsp, 64
  mov qword ptr [rsp+16], r13
  mov rcx, [rsp+16]
  mov qword ptr [rsp], 0
  mov rdi, [rcx+96]
  mov rsi, 1
  mov rdx, rsp
  call rt_apply
  mov rcx, [rsp+16]
  mov qword ptr [rcx+72], rax
  mov rdi, rcx
  call rt_write_barrier
  mov rcx, [rsp+16]
  mov qword ptr [rcx+80], 2
  mov rcx, [rsp+16]
  mov rdx, [rcx+176]
  test rdx, rdx
  jnz .Ldc_plain
  cmp qword ptr [rcx+104], 0
  jne .Ldc_snapshot
  .Ldc_plain:
  mov rdi, [rip + rt_fiber_cur]
  mov rsi, [rcx+48]
  call rt_fiber_switch_tail
  .Ldc_snapshot:
  mov rdi, rcx
  mov rax, [rip + rt_fiber_cur]
  mov qword ptr [rax+24], 1
  call rt_restore_handler_loop
.globl rt_d_handle_impl
rt_d_handle_impl:
  push rbp
  mov rbp, rsp
  sub rsp, 136
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-88], r9
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov rcx, [rip + rt_fiber_cur]
  mov rcx, [rcx+48]
  mov qword ptr [rbp-64], rcx
  mov rdi, 192
  call rt_alloc
  mov qword ptr [rbp-56], rax
  mov rcx, [rbp-16]
  mov qword ptr [rax], rcx
  mov rcx, [rbp-24]
  mov qword ptr [rax+8], rcx
  mov rcx, [rbp-32]
  mov qword ptr [rax+16], rcx
  mov rcx, [rbp-40]
  mov qword ptr [rax+24], rcx
  mov rcx, [rbp-64]
  mov qword ptr [rax+32], rcx
  mov rcx, [rbp-48]
  mov qword ptr [rax+96], rcx
  mov rcx, [rip + rt_fiber_cur]
  mov qword ptr [rax+48], rcx
  xor rcx, rcx
  mov qword ptr [rax+40], rcx
  mov qword ptr [rax+56], rcx
  mov qword ptr [rax+64], rcx
  mov qword ptr [rax+72], rcx
  mov qword ptr [rax+80], rcx
  mov qword ptr [rax+88], rcx
  mov qword ptr [rax+168], rcx
  mov qword ptr [rax+176], rcx
  mov qword ptr [rax+184], rcx
  mov qword ptr [rax+104], rcx
  mov qword ptr [rax+112], rcx
  mov qword ptr [rax+120], rcx
  mov qword ptr [rax+128], rcx
  mov qword ptr [rax+136], rcx
  mov qword ptr [rax+144], rcx
  mov qword ptr [rax+152], rcx
  mov qword ptr [rax+160], rcx
  mov rcx, [rip + rt_fiber_cur]
  mov rdx, [rbp-56]
  mov qword ptr [rcx+48], rdx
  mov rdi, 16777216
  lea rsi, [rip + rt_d_child_entry]
  mov rdx, [rbp-56]
  call rt_fiber_new
  test rax, rax
  jz rt_trap_oom
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rbp-72]
  mov qword ptr [rdx+40], rax
  mov qword ptr [rax+48], rdx
  .Ldh_loop:
  mov rdi, [rip + rt_fiber_cur]
  mov rsi, [rbp-72]
  call rt_fiber_switch
  mov rcx, [rip + rt_fiber_cur]
  mov rdx, [rcx]
  mov rax, [rbp-56]
  mov qword ptr [rax+104], rdx
  mov rcx, [rdx]
  mov qword ptr [rax+112], rcx
  mov rcx, [rdx+8]
  mov qword ptr [rax+120], rcx
  mov rcx, [rdx+16]
  mov qword ptr [rax+128], rcx
  mov rcx, [rdx+24]
  mov qword ptr [rax+136], rcx
  mov rcx, [rdx+32]
  mov qword ptr [rax+144], rcx
  mov rcx, [rdx+40]
  mov qword ptr [rax+152], rcx
  mov rcx, [rdx+48]
  mov qword ptr [rax+160], rcx
  mov rax, [rbp-56]
  mov rcx, [rax+80]
  cmp rcx, 2
  je .Ldh_done
  cmp rcx, 1
  je .Ldh_perf
  lea rdi, [rip + rt_data_site_dhandle_status]
  call rt_trap_impossible_at
  .Ldh_perf:
  mov rax, [rbp-56]
  mov rdx, [rax+56]
  sub rsp, 64
  mov qword ptr [rsp], rdx
  mov qword ptr [rsp+8], rax
  mov rdi, [rax+24]
  mov rsi, 2
  mov rdx, rsp
  call rt_apply
  add rsp, 64
  mov qword ptr [rbp-80], rax
  jmp .Ldh_unwind
  .Ldh_done:
  mov rax, [rbp-56]
  mov rdx, [rax+72]
  mov qword ptr [rbp-80], rdx
  mov rcx, [rip + rt_fiber_cur]
  mov rdx, [rax+32]
  mov qword ptr [rcx+48], rdx
  mov rdi, [rax+40]
  call rt_cleanups_unwind
  mov rax, [rbp-56]
  mov rdi, [rax+16]
  mov rdx, [rbp-80]
  sub rsp, 64
  mov qword ptr [rsp], rdx
  mov rsi, 1
  mov rdx, rsp
  call rt_apply
  add rsp, 64
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-88]
  test rax, rax
  jz .Ldh_done_a
  sub rsp, 64
  mov qword ptr [rsp], 0
  mov rdi, [rbp-80]
  mov rsi, 1
  mov rdx, rsp
  call rt_apply
  add rsp, 64
  mov qword ptr [rbp-80], rax
  .Ldh_done_a:
  jmp .Ldh_free
  .Ldh_unwind:
  mov rax, [rbp-88]
  test rax, rax
  jz .Ldh_unwind_pop
  sub rsp, 64
  mov qword ptr [rsp], 0
  mov rdi, [rbp-80]
  mov rsi, 1
  mov rdx, rsp
  call rt_apply
  add rsp, 64
  mov qword ptr [rbp-80], rax
  .Ldh_unwind_pop:
  mov rax, [rbp-56]
  mov rcx, [rip + rt_fiber_cur]
  mov rdx, [rax+32]
  mov qword ptr [rcx+48], rdx
  mov rdi, [rax+40]
  call rt_cleanups_unwind
  .Ldh_free:
  mov rax, [rbp-56]
  mov rdi, [rax+40]
  call rt_fiber_free
  mov rax, [rbp-80]
  rt_d_handle_impl_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_d_handle
rt_d_handle:
  mov r9, 0
  jmp rt_d_handle_impl
.globl rt_d_perform
rt_d_perform:
  push rbp
  mov rbp, rsp
  sub rsp, 72
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rcx, [rip + rt_fiber_cur]
  mov rax, [rcx+48]
  .Ldp_loop:
  test rax, rax
  jz .Ldp_unhandled
  mov rdx, [rbp-16]
  cmp qword ptr [rax], rdx
  jne .Ldp_next
  mov rdx, [rbp-24]
  cmp qword ptr [rax+8], rdx
  jne .Ldp_next
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov qword ptr [rax+56], rdx
  mov qword ptr [rax+80], 1
  xor rcx, rcx
  mov qword ptr [rax+88], rcx
  mov rcx, [rip + rt_fiber_cur]
  mov qword ptr [rax+168], rcx
  mov rax, [rbp-40]
  mov rdi, rax
  call rt_write_barrier
  mov rax, [rbp-40]
  mov rcx, [rax+184]
  cmp rcx, 1
  je .Ldp_inline
  mov rcx, [rax+176]
  test rcx, rcx
  jnz .Ldp_plain
  cmp qword ptr [rax+104], 0
  jne .Ldp_snapshot
  .Ldp_plain:
  mov rdi, [rip + rt_fiber_cur]
  mov rsi, [rax+48]
  call rt_fiber_switch
  jmp .Ldp_after
  .Ldp_snapshot:
  mov rdi, rax
  call rt_switch_to_handler
  .Ldp_after:
  mov rax, [rbp-40]
  mov rax, [rax+64]
  jmp .Ldp_ret
  .Ldp_next:
  mov rax, [rax+32]
  jmp .Ldp_loop
  .Ldp_unhandled:
  mov rdx, [rbp-16]
  mov rcx, [rbp-24]
  mov rdi, 5
  lea rsi, [rip + rt_data_trap_site_perform]
  xor r8, r8
  call rt_gc_trap_report
  .Ldp_inline:
  mov rdx, [rbp-32]
  sub rsp, 64
  mov qword ptr [rsp], rdx
  mov qword ptr [rsp+8], rax
  mov rdi, [rax+24]
  mov rsi, 2
  mov rdx, rsp
  call rt_apply
  add rsp, 64
  .Ldp_ret:
  rt_d_perform_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_d_resume
rt_d_resume:
  push rbp
  mov rbp, rsp
  sub rsp, 40
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rax, [rbp-16]
  cmp qword ptr [rax+88], 0
  jne .Ldr_used
  mov rcx, 1
  mov qword ptr [rax+88], rcx
  cmp qword ptr [rax+184], 1
  je .Ldr_inline
  mov rcx, [rbp-24]
  mov qword ptr [rax+64], rcx
  mov rdi, rax
  call rt_write_barrier
  mov rax, [rbp-16]
  mov rdi, [rip + rt_fiber_cur]
  mov rsi, [rax+168]
  call rt_fiber_switch_tail
  lea rdi, [rip + rt_data_site_dresume_tail]
  call rt_trap_impossible_at
  .Ldr_inline:
  mov rax, [rbp-24]
  jmp rt_d_resume_end
  .Ldr_used:
  lea rdi, [rip + rt_data_site_dresume_used]
  call rt_trap_impossible_at
  rt_d_resume_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_d_selftest_ret
rt_d_selftest_ret:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov rax, rsi
  rt_d_selftest_ret_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_d_selftest_oph
rt_d_selftest_oph:
  push rbp
  mov rbp, rsp
  sub rsp, 40
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  call rt_gc_collect
  mov rax, [rbp-16]
  add rax, 100
  mov qword ptr [rbp-16], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_d_resume
  lea rdi, [rip + rt_data_site_fselftest_resume]
  call rt_trap_impossible_at
  rt_d_selftest_oph_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_d_selftest_comp
rt_d_selftest_comp:
  push rbp
  mov rbp, rsp
  sub rsp, 40
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_heap_ptr]
  mov [rip + rt_d_alloc], rax
  mov rdi, 1
  mov rsi, 1
  mov rdx, 5
  call rt_d_perform
  mov rcx, [rip + rt_d_alloc]
  mov rdx, [rip + rt_heap_ptr]
  sub rdx, rcx
  test rdx, rdx
  jnz .Ldsc_fail
  jmp .Ldsc_ret
  .Ldsc_fail:
  mov rax, 231
  mov rdi, 8
  syscall
  .Ldsc_ret:
  rt_d_selftest_comp_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_op_double
rt_op_double:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov rax, rdi
  add rax, rdi
  rt_op_double_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_op_add100
rt_op_add100:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov rax, rdi
  add rax, 100
  rt_op_add100_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_fiber_selftest
rt_fiber_selftest:
  push rbp
  mov rbp, rsp
  sub rsp, 40
  mov qword ptr [rbp-8], 0
  lea rdi, [rip + rt_data_env_fiber_selftest]
  call rt_env_lookup
  test rax, rax
  jz .Lfs_off
  xor rax, rax
  mov [rip + rt_fiber_n], rax
  mov rdi, 16777216
  lea rsi, [rip + rt_fiber_entry]
  xor rdx, rdx
  call rt_fiber_new
  test rax, rax
  jz .Lfs_fail
  mov rdi, 16777216
  lea rsi, [rip + rt_fiber_entry]
  mov rdx, 1
  call rt_fiber_new
  test rax, rax
  jz .Lfs_fail
  xor rax, rax
  mov [rip + rt_fiber_count], rax
  mov rax, [rip + rt_heap_ptr]
  mov [rip + rt_fiber_alloc0], rax
  mov rax, 100000
  mov [rip + rt_fiber_iters], rax
  .Lfs_loop:
  mov rax, [rip + rt_fiber_iters]
  test rax, rax
  jz .Lfs_check
  sub rax, 1
  mov [rip + rt_fiber_iters], rax
  lea rdi, [rip + rt_fiber_main]
  lea rsi, [rip + rt_fiber_tab]
  call rt_fiber_switch
  jmp .Lfs_loop
  .Lfs_check:
  mov rax, [rip + rt_fiber_count]
  cmp rax, 100000
  jne .Lfs_fail
  mov rax, [rip + rt_heap_ptr]
  sub rax, [rip + rt_fiber_alloc0]
  test rax, rax
  jnz .Lfs_fail
  mov rax, 1
  mov [rip + rt_fiber_phase], rax
  lea rcx, [rip + rt_fiber_stages]
  xor rax, rax
  mov qword ptr [rcx], rax
  mov qword ptr [rcx+8], rax
  lea rdi, [rip + rt_fiber_main]
  lea rsi, [rip + rt_fiber_tab]
  call rt_fiber_switch
  lea rdi, [rip + rt_fiber_main]
  lea rsi, [rip + rt_fiber_tab]
  add rsi, 64
  call rt_fiber_switch
  lea rcx, [rip + rt_fiber_stages]
  cmp qword ptr [rcx], 1
  jne .Lfs_fail
  cmp qword ptr [rcx+8], 1
  jne .Lfs_fail
  mov rax, 2
  mov [rip + rt_fiber_phase], rax
  mov qword ptr [rcx], 2
  mov qword ptr [rcx+8], 2
  call rt_gc_collect
  lea rdi, [rip + rt_fiber_main]
  lea rsi, [rip + rt_fiber_tab]
  call rt_fiber_switch
  lea rdi, [rip + rt_fiber_main]
  lea rsi, [rip + rt_fiber_tab]
  add rsi, 64
  call rt_fiber_switch
  lea rcx, [rip + rt_fiber_stages]
  cmp qword ptr [rcx], 3
  jne .Lfs_fail
  cmp qword ptr [rcx+8], 3
  jne .Lfs_fail
  lea rdi, [rip + rt_fiber_tab]
  add rdi, 64
  call rt_fiber_free
  mov rdi, 16777216
  lea rsi, [rip + rt_fiber_entry]
  mov rdx, 1
  call rt_fiber_new
  lea rcx, [rip + rt_fiber_tab]
  add rcx, 64
  cmp rax, rcx
  jne .Lfs_fail
  mov rax, [rip + rt_fiber_n]
  cmp rax, 2
  jne .Lfs_fail
  mov rax, 3
  mov [rip + rt_fiber_phase], rax
  mov rax, 1
  mov [rip + rt_fiber_op], rax
  xor rax, rax
  mov [rip + rt_fiber_acc], rax
  mov [rip + rt_fiber_done], rax
  mov [rip + rt_fiber_result], rax
  mov rax, [rip + rt_heap_ptr]
  mov [rip + rt_fiber_alloc1], rax
  lea rdi, [rip + rt_fiber_main]
  lea rsi, [rip + rt_fiber_tab]
  call rt_fiber_switch
  .Lfs_perf_loop:
  mov rax, [rip + rt_fiber_done]
  test rax, rax
  jnz .Lfs_perf_check
  mov rax, [rip + rt_fiber_op]
  add rax, rax
  mov [rip + rt_fiber_result], rax
  lea rdi, [rip + rt_fiber_main]
  lea rsi, [rip + rt_fiber_tab]
  call rt_fiber_switch
  jmp .Lfs_perf_loop
  .Lfs_perf_check:
  mov rax, [rip + rt_fiber_acc]
  mov rcx, 100000
  mov rdx, rcx
  add rdx, 1
  imul rcx, rdx
  cmp rax, rcx
  jne .Lfs_fail_acc
  mov rax, [rip + rt_heap_ptr]
  sub rax, [rip + rt_fiber_alloc1]
  test rax, rax
  jnz .Lfs_fail_heap
  mov rax, 4
  mov [rip + rt_fiber_phase], rax
  xor rax, rax
  mov [rip + rt_fiber_hacc], rax
  mov [rip + rt_fiber_hdone], rax
  lea rax, [rip + rt_fiber_h1]
  mov qword ptr [rax], 1
  mov qword ptr [rax+8], 1
  mov qword ptr [rax+16], 0
  lea rcx, [rip + rt_op_add100]
  mov qword ptr [rax+24], rcx
  mov qword ptr [rax+32], 0
  lea rcx, [rip + rt_fiber_tab]
  mov qword ptr [rax+40], rcx
  lea rax, [rip + rt_fiber_h2]
  mov qword ptr [rax], 2
  mov qword ptr [rax+8], 1
  mov qword ptr [rax+16], 0
  lea rcx, [rip + rt_op_double]
  mov qword ptr [rax+24], rcx
  lea rcx, [rip + rt_fiber_h1]
  mov qword ptr [rax+32], rcx
  lea rcx, [rip + rt_fiber_tab]
  mov qword ptr [rax+40], rcx
  mov rax, [rip + rt_heap_ptr]
  mov [rip + rt_fiber_halloc], rax
  lea rdi, [rip + rt_fiber_main]
  lea rsi, [rip + rt_fiber_tab]
  call rt_fiber_switch
  .Lfs_h_loop:
  mov rax, [rip + rt_fiber_hdone]
  test rax, rax
  jnz .Lfs_h_check
  mov rax, [rip + rt_fiber_hop_frame]
  mov rax, [rax+24]
  mov rdi, [rip + rt_fiber_hop_val]
  call rax
  mov [rip + rt_fiber_hresume], rax
  lea rdi, [rip + rt_fiber_main]
  lea rsi, [rip + rt_fiber_tab]
  call rt_fiber_switch
  jmp .Lfs_h_loop
  .Lfs_h_check:
  mov rax, [rip + rt_fiber_hacc]
  cmp rax, 117
  jne .Lfs_fail_acc
  mov rax, [rip + rt_heap_ptr]
  sub rax, [rip + rt_fiber_halloc]
  test rax, rax
  jnz .Lfs_fail_heap
  mov rdi, 48
  call rt_alloc
  mov qword ptr [rbp-16], rax
  mov rcx, rax
  lea rdx, [rip + rt_d_selftest_ret]
  mov qword ptr [rcx], rdx
  mov qword ptr [rcx+8], 1
  mov rcx, rax
  add rcx, 16
  lea rdx, [rip + rt_d_selftest_oph]
  mov qword ptr [rcx], rdx
  mov qword ptr [rcx+8], 2
  mov rcx, rax
  add rcx, 32
  lea rdx, [rip + rt_d_selftest_comp]
  mov qword ptr [rcx], rdx
  mov qword ptr [rcx+8], 1
  mov rdx, [rbp-16]
  mov rcx, rdx
  add rcx, 16
  mov r8, rdx
  add r8, 32
  mov rdi, 1
  mov rsi, 1
  call rt_d_handle
  cmp rax, 105
  jne .Lfs_fail_acc
  lea rcx, [rip + rt_fiber_main]
  cmp qword ptr [rcx+48], 0
  jne .Lfs_fail
  mov rax, [rip + rt_fiber_cur]
  lea rcx, [rip + rt_fiber_main]
  cmp rax, rcx
  jne .Lfs_fail
  .Lfs_ok:
  mov rax, 231
  xor rdi, rdi
  syscall
  .Lfs_fail:
  mov rax, 231
  mov rdi, 1
  syscall
  .Lfs_fail_acc:
  mov rax, 231
  mov rdi, 7
  syscall
  .Lfs_fail_heap:
  mov rax, 231
  mov rdi, 8
  syscall
  .Lfs_off:
  jmp rt_fiber_selftest_end
  rt_fiber_selftest_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_init_gc
rt_init_gc:
  lea rax, [rip + rt_fiber_main]
  mov qword ptr [rax+16], rsp
  mov qword ptr [rax+8], 0
  mov qword ptr [rax+24], 2
  xor rcx, rcx
  mov qword ptr [rax], rcx
  mov qword ptr [rax+48], rcx
  mov qword ptr [rax+56], rcx
  mov [rip + rt_fiber_cur], rax
  lea rdi, [rip + rt_data_env_gc_min]
  call rt_env_lookup
  test rax, rax
  jz .Lgc_init_def
  mov rdi, rax
  call rt_parse_u64
  test rdx, rdx
  jnz .Lgc_init_min
  .Lgc_init_def:
  mov rax, 4194304
  .Lgc_init_min:
  cmp rax, 16
  jae .Lgc_init_min_ok
  mov rax, 16
  .Lgc_init_min_ok:
  mov [rip + rt_gc_min], rax
  mov [rip + rt_gc_threshold], rax
  lea rdi, [rip + rt_data_env_gc_log]
  call rt_env_lookup
  test rax, rax
  jz .Lgc_init_nolog
  mov rcx, 1
  mov [rip + rt_gc_logging], rcx
  .Lgc_init_nolog:
  lea rdi, [rip + rt_data_env_gc_stress]
  call rt_env_lookup
  test rax, rax
  jz .Lgc_init_nostress
  mov rdi, rax
  call rt_parse_u64
  test rdx, rdx
  jz .Lgc_init_stress_default
  test rax, rax
  jz .Lgc_init_nostress
  jmp .Lgc_init_stress_set
  .Lgc_init_stress_default:
  mov rax, 1
  .Lgc_init_stress_set:
  mov [rip + rt_gc_stress], rax
  mov [rip + rt_gc_stress_next], rax
  mov rcx, rax
  shr rcx, 3
  test rcx, rcx
  jz .Lgc_init_stress_nojitter
  sub rcx, 1
  jmp .Lgc_init_stress_jitter
  .Lgc_init_stress_nojitter:
  xor rcx, rcx
  .Lgc_init_stress_jitter:
  mov [rip + rt_gc_stress_jitter], rcx
  mov rcx, 1000003
  mov [rip + rt_gc_stress_rand], rcx
  .Lgc_init_nostress:
  xor rcx, rcx
  mov [rip + rt_gc_par], rcx
  lea rdi, [rip + rt_data_env_gc_par]
  call rt_env_lookup
  test rax, rax
  jz .Lgc_init_nopar
  mov rdi, rax
  call rt_parse_u64
  test rdx, rdx
  jz .Lgc_init_nopar
  mov [rip + rt_gc_par], rax
  .Lgc_init_nopar:
  mov rcx, 1
  mov [rip + rt_gc_pace], rcx
  lea rdi, [rip + rt_data_env_gc_pace]
  call rt_env_lookup
  test rax, rax
  jz .Lgc_init_nopace
  mov rdi, rax
  call rt_parse_u64
  test rdx, rdx
  jz .Lgc_init_nopace
  mov [rip + rt_gc_pace], rax
  .Lgc_init_nopace:
  lea rdi, [rip + rt_data_env_gc_nofree]
  call rt_env_lookup
  test rax, rax
  jz .Lgc_init_nonofree
  mov rcx, 1
  mov [rip + rt_gc_nofree], rcx
  .Lgc_init_nonofree:
  lea rdi, [rip + rt_data_env_gc_cards_all]
  call rt_env_lookup
  test rax, rax
  jz .Lgc_init_nocardsall
  mov rcx, 1
  mov [rip + rt_gc_cards_all], rcx
  .Lgc_init_nocardsall:
  lea rdi, [rip + rt_data_env_gc_nopromote]
  call rt_env_lookup
  test rax, rax
  jz .Lgc_init_nopromo
  mov rcx, 1
  mov [rip + rt_gc_nopromote], rcx
  .Lgc_init_nopromo:
  lea rdi, [rip + rt_data_env_gc_workers]
  call rt_env_lookup
  test rax, rax
  jz .Lgc_init_workers_auto
  mov rdi, rax
  call rt_parse_u64
  test rdx, rdx
  jz .Lgc_init_workers_auto
  mov r8, rax
  jmp .Lgc_init_workers_have
  .Lgc_init_workers_auto:
  call rt_gc_count_cpus
  mov r8, rax
  cmp r8, 4
  jbe .Lgc_init_workers_have
  mov r8, 4
  .Lgc_init_workers_have:
  cmp r8, 64
  jbe .Lgc_init_workers_cap
  mov r8, 64
  .Lgc_init_workers_cap:
  mov [rip + rt_gc_workers], r8
  lea rdi, [rip + rt_data_env_gc_check]
  call rt_env_lookup
  test rax, rax
  jz .Lgc_init_nocheck
  mov rcx, 1
  mov [rip + rt_gc_check], rcx
  .Lgc_init_nocheck:
  lea rdi, [rip + rt_data_env_gc_wait]
  call rt_env_lookup
  test rax, rax
  jz .Lgc_init_wait_default
  mov rdi, rax
  call rt_parse_u64
  test rdx, rdx
  jz .Lgc_init_wait_default
  jmp .Lgc_init_wait_cap
  .Lgc_init_wait_default:
  mov rax, 30000
  .Lgc_init_wait_cap:
  cmp rax, 86400000
  jbe .Lgc_init_wait_us
  mov rax, 86400000
  .Lgc_init_wait_us:
  mov rcx, 1000
  imul rcx
  mov [rip + rt_gc_wait_us], rax
  ret
.globl rt_gc_collect
rt_gc_collect:
  push rbp
  mov rbp, rsp
  sub rsp, 264
  mov qword ptr [rbp-8], 0
  xor r11, r11
  mov [rip + rt_gc_mark_mode], r11
  push rax
  push rcx
  push rdi
  lea rdi, [rbp-256]
  mov rcx, 32
  xor rax, rax
  .Lgc_zero:
  mov qword ptr [rdi], rax
  add rdi, 8
  sub rcx, 1
  cmp rcx, 0
  jne .Lgc_zero
  pop rdi
  pop rcx
  pop rax
  mov r10, [rip + rt_gc_logging]
  test r10, r10
  jz .Lgc_no_t0
  call rt_gc_now_us
  mov [rip + rt_gc_t0], rax
  .Lgc_no_t0:
  mov r10, [rip + rt_gc_running]
  test r10, r10
  jnz .Lgc_ret
  mov r10, [rip + rt_live_threads]
  cmp r10, 1
  jbe .Lgc_no_stw
  mov r10, 1
  mov [rip + rt_gc_requested], r10
  mov rax, [rip + rt_gc_wait_us]
  test rax, rax
  jz .Lgc_park_nodeadline
  call rt_gc_now_us
  add rax, [rip + rt_gc_wait_us]
  mov qword ptr [rbp-168], rax
  .Lgc_park_nodeadline:
  .Lgc_wait_park:
  mov r9, [rip + rt_thread_event]
  mov qword ptr [rbp-152], r9
  xor r9, r9
  mov qword ptr [rbp-160], r9
  .Lgc_poll_loop:
  mov r9, [rbp-160]
  cmp r9, [rip + rt_thread_hi]
  jae .Lgc_poll_none
  lea r8, [rip + rt_thread_tab]
  mov r10, [r8+r9*8]
  test r10, r10
  jz .Lgc_poll_next
  cmp qword ptr [r10+64], 1413697057
  jne rt_trap_thread_table
  cmp qword ptr [r10+72], 0
  jne .Lgc_poll_next
  cmp qword ptr [r10+24], 0
  jne .Lgc_poll_next
  mov rax, qword ptr fs:[0]
  cmp rax, r10
  je .Lgc_poll_next
  mov qword ptr [rbp-176], r9
  mov qword ptr [rbp-184], r10
  mov rax, [rip + rt_gc_wait_us]
  test rax, rax
  jz .Lgc_park_wait_inf
  call rt_gc_now_us
  mov rcx, [rbp-168]
  cmp rax, rcx
  jae .Lgc_park_timeout
  sub rcx, rax
  mov rax, rcx
  xor rdx, rdx
  mov rcx, 1000000
  div rcx
  lea r10, [rip + rt_gc_wait_ts]
  mov qword ptr [r10], rax
  mov rax, rdx
  imul rax, 1000
  mov qword ptr [r10+8], rax
  mov rdx, [rbp-152]
  lea rdi, [rip + rt_thread_event]
  mov rsi, 128
  mov rax, 202
  syscall
  jmp .Lgc_wait_park
  .Lgc_park_wait_inf:
  mov rdx, [rbp-152]
  lea rdi, [rip + rt_thread_event]
  mov rsi, 128
  xor r10, r10
  mov rax, 202
  syscall
  jmp .Lgc_wait_park
  .Lgc_park_timeout:
  mov r9, [rbp-176]
  mov r10, [rbp-184]
  mov rdx, r9
  mov rcx, [r10+56]
  mov r8, [r10+16]
  mov rdi, 19
  lea rsi, [rip + rt_data_trap_site_gc_park]
  jmp rt_gc_trap_report
  .Lgc_poll_next:
  mov r9, [rbp-160]
  add r9, 1
  mov qword ptr [rbp-160], r9
  jmp .Lgc_poll_loop
  .Lgc_poll_none:
  mov rax, [rip + rt_thread_event]
  cmp rax, [rbp-152]
  jne .Lgc_wait_park
  .Lgc_parked:
  .Lgc_no_stw:
  mov r10, 1
  mov [rip + rt_gc_running], r10
  mov r10, [rip + rt_gc_force_major]
  test r10, r10
  jnz .Lgc_full
  mov r10, [rip + rt_gc_minor_runs]
  cmp r10, 8
  jb .Lgc_minor
  .Lgc_full:
  xor r10, r10
  mov [rip + rt_gc_minor], r10
  mov [rip + rt_gc_force_major], r10
  jmp .Lgc_mode_ok
  .Lgc_minor:
  mov r10, 1
  mov [rip + rt_gc_minor], r10
  .Lgc_mode_ok:
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rcx
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rsi
  mov qword ptr [rbp-48], rdi
  mov qword ptr [rbp-56], r8
  mov qword ptr [rbp-64], r9
  mov qword ptr [rbp-72], r10
  mov qword ptr [rbp-80], r11
  mov qword ptr [rbp-88], r15
  xor r11, r11
  mov [rip + rt_gc_cards], r11
  mov r10, [rip + rt_gc_requested]
  test r10, r10
  jz .Lgc_span_global
  mov rax, qword ptr fs:[8]
  jmp .Lgc_span_ready
  .Lgc_span_global:
  mov rax, [rip + rt_fiber_cur]
  mov rax, [rax+16]
  .Lgc_span_ready:
  sub rax, rsp
  mov [rip + rt_gc_span], rax
  mov r10, [rip + rt_gc_requested]
  test r10, r10
  jz .Lgc_rbp_scan
  mov rdi, rsp
  mov rsi, qword ptr fs:[8]
  call rt_gc_scan_words
  xor r9, r9
  mov qword ptr [rbp-144], r9
  .Lgc_tab_loop:
  mov r9, [rbp-144]
  cmp r9, [rip + rt_thread_hi]
  jae .Lgc_tab_done
  lea r8, [rip + rt_thread_tab]
  mov r10, [r8+r9*8]
  test r10, r10
  jz .Lgc_tab_next
  cmp qword ptr [r10+64], 1413697057
  jne rt_trap_thread_table
  cmp qword ptr [r10+24], 3
  je .Lgc_tab_next
  mov rax, qword ptr fs:[0]
  cmp rax, r10
  je .Lgc_tab_next
  mov rdi, [r10+16]
  mov rsi, [r10+8]
  cmp rdi, rsi
  jae .Lgc_tab_next
  call rt_gc_scan_words
  .Lgc_tab_next:
  mov r9, [rbp-144]
  add r9, 1
  mov qword ptr [rbp-144], r9
  jmp .Lgc_tab_loop
  .Lgc_tab_done:
  jmp .Lgc_walk_done
  .Lgc_rbp_scan:
  mov [rip + rt_gc_frame], rbp
  mov [rip + rt_gc_bound], rsp
  .Lgc_walk:
  mov r10, [rip + rt_gc_frame]
  test r10, r10
  jz .Lgc_walk_done
  mov rdi, [rip + rt_gc_bound]
  mov rsi, r10
  add rsi, 16
  call rt_gc_scan_words
  .Lgc_walk_next:
  mov r10, [rip + rt_gc_frame]
  add r10, 16
  mov [rip + rt_gc_bound], r10
  mov r10, [rip + rt_gc_frame]
  mov r10, [r10]
  mov [rip + rt_gc_frame], r10
  jmp .Lgc_walk
  .Lgc_walk_done:
  xor rax, rax
  mov [rip + rt_fiber_scan_i], rax
  .Lgc_fiber_loop:
  mov rax, [rip + rt_fiber_scan_i]
  cmp rax, [rip + rt_fiber_n]
  jae .Lgc_fiber_done
  mov rdx, rax
  imul rdx, 64
  lea rcx, [rip + rt_fiber_tab]
  add rcx, rdx
  cmp qword ptr [rcx+24], 1
  jne .Lgc_fiber_next
  mov rdi, [rcx]
  mov rsi, [rcx+16]
  test rdi, rdi
  jz .Lgc_fiber_next
  cmp rdi, rsi
  jae .Lgc_fiber_next
  call rt_gc_scan_words
  .Lgc_fiber_next:
  mov rdx, [rip + rt_fiber_scan_i]
  imul rdx, 64
  lea rcx, [rip + rt_fiber_tab]
  add rcx, rdx
  mov rdi, rcx
  add rdi, 48
  mov rsi, rdi
  add rsi, 16
  call rt_gc_scan_words
  mov rax, [rip + rt_fiber_scan_i]
  add rax, 1
  mov [rip + rt_fiber_scan_i], rax
  jmp .Lgc_fiber_loop
  .Lgc_fiber_done:
  lea rcx, [rip + rt_fiber_main]
  mov rdi, rcx
  add rdi, 48
  mov rsi, rdi
  add rsi, 16
  call rt_gc_scan_words
  lea rcx, [rip + rt_fiber_main]
  cmp qword ptr [rcx+24], 1
  jne .Lgc_main_done
  mov rdi, [rcx]
  mov rsi, [rcx+16]
  cmp rdi, rsi
  jae .Lgc_main_done
  call rt_gc_scan_words
  .Lgc_main_done:
  lea rdi, [rip + rt_caf_begin]
  lea rsi, [rip + rt_caf_end]
  call rt_gc_scan_words
  mov rdi, qword ptr fs:[48]
  call rt_gc_try
  mov r10, [rip + rt_gc_requested]
  test r10, r10
  jz .Lgc_cleanup_done
  xor r9, r9
  mov qword ptr [rbp-144], r9
  .Lgc_cl_loop:
  mov r9, [rbp-144]
  cmp r9, [rip + rt_thread_hi]
  jae .Lgc_cleanup_done
  lea r8, [rip + rt_thread_tab]
  mov r10, [r8+r9*8]
  test r10, r10
  jz .Lgc_cl_next
  cmp qword ptr [r10+64], 1413697057
  jne rt_trap_thread_table
  cmp qword ptr [r10+24], 3
  je .Lgc_cl_next
  mov rdi, [r10+48]
  call rt_gc_try
  .Lgc_cl_next:
  mov r9, [rbp-144]
  add r9, 1
  mov qword ptr [rbp-144], r9
  jmp .Lgc_cl_loop
  .Lgc_cleanup_done:
  mov r10, [rip + rt_gc_minor]
  test r10, r10
  jz .Lgc_mark
  mov r10, [rip + rt_segs]
  mov qword ptr [rbp-96], r10
  .Lgc_card_seg:
  mov r10, [rbp-96]
  test r10, r10
  jz .Lgc_mark
  mov r11, r10
  add r11, 48
  mov qword ptr [rbp-104], r11
  mov r9, [r10+8]
  mov qword ptr [rbp-112], r9
  mov r8, [r10+32]
  mov qword ptr [rbp-120], r8
  mov rax, r9
  sub rax, r11
  add rax, 511
  shr rax, 9
  mov qword ptr [rbp-128], rax
  xor r10, r10
  mov qword ptr [rbp-136], r10
  .Lgc_card_loop:
  mov r10, [rbp-136]
  mov r9, [rbp-128]
  cmp r10, r9
  jae .Lgc_card_next_seg
  mov r8, [rbp-120]
  mov rax, [rip + rt_gc_cards_all]
  test rax, rax
  jnz .Lgc_card_dirty
  movzx rax, byte ptr [r8+r10]
  test rax, rax
  jz .Lgc_card_adv
  .Lgc_card_dirty:
  mov byte ptr [r8+r10], 0
  mov r9, [rip + rt_gc_cards]
  add r9, 1
  mov [rip + rt_gc_cards], r9
  mov rdi, r10
  shl rdi, 9
  add rdi, [rbp-104]
  mov rsi, rdi
  add rsi, 512
  mov rcx, [rbp-112]
  cmp rsi, rcx
  jbe .Lgc_card_scan
  mov rsi, rcx
  .Lgc_card_scan:
  call rt_gc_scan_words
  .Lgc_card_adv:
  mov r10, [rbp-136]
  add r10, 1
  mov qword ptr [rbp-136], r10
  jmp .Lgc_card_loop
  .Lgc_card_next_seg:
  mov r10, [rbp-96]
  mov r10, [r10]
  mov qword ptr [rbp-96], r10
  jmp .Lgc_card_seg
  .Lgc_mark:
  mov r10, [rip + rt_gc_minor]
  test r10, r10
  jz .Lgc_mark_workers
  mov r11, 1
  mov [rip + rt_gc_mark_mode], r11
  jmp .Lgc_mark_seq
  .Lgc_mark_workers:
  mov r10, [rip + rt_gc_workers]
  cmp r10, 1
  ja .Lgc_mark_started
  mov r11, 2
  mov [rip + rt_gc_mark_mode], r11
  jmp .Lgc_mark_seq
  .Lgc_mark_started:
  mov r10, [rip + rt_gc_workers_started]
  test r10, r10
  jnz .Lgc_mark_parflag
  mov r11, 2
  mov [rip + rt_gc_mark_mode], r11
  jmp .Lgc_mark_seq
  .Lgc_mark_parflag:
  mov r10, [rip + rt_gc_par]
  test r10, r10
  jnz .Lgc_mark_par
  mov r11, 3
  mov [rip + rt_gc_mark_mode], r11
  jmp .Lgc_mark_seq
  .Lgc_mark_par:
  mov rax, [rip + rt_mark_base]
  mov rcx, [rip + rt_mark_top]
  cmp rax, rcx
  jae .Lgc_mark_par_none
  mov [rip + rt_gc_seed_pos], rax
  mov [rip + rt_gc_seed_end], rcx
  mov rcx, 1
  mov [rip + rt_gc_phase], rcx
  mov rdi, 1
  call rt_gc_workers_run
  xor rcx, rcx
  mov [rip + rt_gc_phase], rcx
  mov rax, [rip + rt_mark_base]
  mov [rip + rt_mark_top], rax
  jmp .Lgc_mark_done
  .Lgc_mark_par_none:
  mov [rip + rt_mark_top], rax
  jmp .Lgc_mark_done
  .Lgc_mark_seq:
  mov rax, [rip + rt_mark_base]
  mov rcx, [rip + rt_mark_top]
  cmp rax, rcx
  jae .Lgc_mark_done
  sub rcx, 8
  mov [rip + rt_mark_top], rcx
  mov rdi, [rcx]
  mov rdx, [rdi-8]
  mov r8, rdx
  and r8, 4
  test r8, r8
  jnz .Lgc_mark
  and rdx, -16
  mov rsi, rdi
  add rsi, rdx
  sub rsi, 8
  call rt_gc_scan_words
  jmp .Lgc_mark
  .Lgc_mark_done:
  call rt_gc_sweep
  mov rax, [rip + rt_gc_count]
  add rax, 1
  mov [rip + rt_gc_count], rax
  call rt_gc_log
  mov r10, [rip + rt_mem_auto]
  test r10, r10
  jz .Lgc_budget_ok
  mov r10, [rip + rt_gc_live]
  shl r10, 1
  add r10, 268435456
  mov r11, [rip + rt_mem_limit]
  cmp r10, r11
  jbe .Lgc_budget_ok
  mov [rip + rt_mem_limit], r10
  .Lgc_budget_ok:
  xor rax, rax
  mov [rip + rt_gc_since], rax
  mov rax, [rip + rt_gc_minor]
  test rax, rax
  jz .Lgc_after_full
  mov rax, [rip + rt_gc_minor_runs]
  add rax, 1
  mov [rip + rt_gc_minor_runs], rax
  mov rax, [rip + rt_gc_live]
  mov rcx, [rip + rt_gc_pace]
  test rcx, rcx
  jz .Lgc_thr_minor_nopace
  mov r8, [rip + rt_heap_mapped]
  shr r8, cl
  cmp r8, 268435456
  jbe .Lgc_thr_minor_pace_ok
  mov r8, 268435456
  .Lgc_thr_minor_pace_ok:
  cmp rax, r8
  jae .Lgc_thr_minor_nopace
  mov rax, r8
  .Lgc_thr_minor_nopace:
  mov rcx, [rip + rt_gc_min]
  cmp rax, rcx
  jae .Lgc_thr_minor_span
  mov rax, rcx
  .Lgc_thr_minor_span:
  mov rcx, [rip + rt_gc_span]
  cmp rax, rcx
  jae .Lgc_thr_minor_ok
  mov rax, rcx
  .Lgc_thr_minor_ok:
  mov [rip + rt_gc_threshold], rax
  mov rcx, [rip + rt_gc_promoted]
  shl rcx, 1
  cmp rcx, rax
  jbe .Lgc_ret_running
  mov rcx, 8
  mov [rip + rt_gc_minor_runs], rcx
  jmp .Lgc_ret_running
  .Lgc_after_full:
  xor rax, rax
  mov [rip + rt_gc_minor_runs], rax
  mov rax, [rip + rt_gc_live]
  mov rcx, [rip + rt_gc_min]
  cmp rax, rcx
  jae .Lgc_thr_full_span
  mov rax, rcx
  .Lgc_thr_full_span:
  mov rcx, [rip + rt_gc_span]
  cmp rax, rcx
  jae .Lgc_thr_full_ok
  mov rax, rcx
  .Lgc_thr_full_ok:
  mov [rip + rt_gc_threshold], rax
  .Lgc_ret_running:
  mov r10, [rip + rt_gc_requested]
  test r10, r10
  jz .Lgc_no_wake
  xor r10, r10
  mov [rip + rt_gc_requested], r10
  lock inc qword ptr [rip + rt_gc_epoch]
  lea rdi, [rip + rt_gc_epoch]
  mov rsi, 129
  mov rdx, 2147483647
  mov rax, 202
  syscall
  .Lgc_no_wake:
  xor rax, rax
  mov [rip + rt_gc_running], rax
  .Lgc_ret:
  jmp rt_gc_collect_end
  rt_gc_collect_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_gc_count_cpus
rt_gc_count_cpus:
  xor rdi, rdi
  mov rsi, 128
  lea rdx, [rip + rt_gc_cpu_mask]
  mov rax, 204
  syscall
  cmp rax, 0
  jl .Lgc_cpu_one
  mov rcx, 128
  lea rdi, [rip + rt_gc_cpu_mask]
  xor rax, rax
  .Lgc_cpu_byte:
  movzx r8, byte ptr [rdi]
  xor r9, r9
  mov r10, 8
  .Lgc_cpu_bit:
  mov r11, r8
  and r11, r9
  xor r11, 1
  add r11, 1
  and r11, 1
  add rax, r11
  add r9, 1
  shr r8, 1
  sub r10, 1
  test r10, r10
  jnz .Lgc_cpu_bit
  add rdi, 1
  sub rcx, 1
  test rcx, rcx
  jnz .Lgc_cpu_byte
  cmp rax, 1
  jae .Lgc_cpu_ret
  .Lgc_cpu_one:
  mov rax, 1
  .Lgc_cpu_ret:
  ret
.globl rt_gc_workers_start
rt_gc_workers_start:
  push r13
  push r14
  push r15
  mov r8, [rip + rt_gc_workers]
  mov r9, 1
  .Lgc_ws_loop:
  cmp r9, r8
  jae .Lgc_ws_done
  push r8
  push r9
  xor rdi, rdi
  mov rsi, 1048576
  mov rdx, 3
  mov r10, 16418
  mov r8, -1
  xor r9, r9
  mov rax, 9
  syscall
  cmp rax, 0
  jl .Lgc_ws_fail_pop
  mov r13, rax
  mov rdi, rax
  mov rsi, 4096
  mov rdx, 0
  mov rax, 10
  syscall
  mov rax, r13
  add rax, 1048576
  and rax, -16
  mov r14, rax
  sub r14, 512
  mov r15, rax
  sub r15, 256
  mov qword ptr [r15], r15
  mov rcx, 1413697057
  mov qword ptr [r15+64], rcx
  mov qword ptr [r15+8], r14
  pop r9
  pop r8
  push r8
  push r9
  mov qword ptr [r15+56], r9
  mov r9, r15
  mov rsi, r14
  mov r8, r15
  mov rdi, 855808
  xor rdx, rdx
  xor r10, r10
  mov rax, 56
  syscall
  pop r9
  pop r8
  test rax, rax
  jz .Lgc_ws_child
  cmp rax, 0
  jl .Lgc_ws_fail
  add r9, 1
  jmp .Lgc_ws_loop
  .Lgc_ws_child:
  xor rbp, rbp
  and rsp, -16
  push rbp
  mov rbp, rsp
  sub rsp, 24
  lea rax, [rip + rt_gc_worker_entry]
  mov rdi, [r15+56]
  call rax
  xor rdi, rdi
  mov rax, 60
  syscall
  .Lgc_ws_fail_pop:
  pop r9
  pop r8
  jmp .Lgc_ws_fail
  .Lgc_ws_fail:
  mov r9, 1
  mov [rip + rt_gc_workers], r9
  .Lgc_ws_done:
  pop r15
  pop r14
  pop r13
  ret
.globl rt_gc_worker_entry
rt_gc_worker_entry:
  push r12
  push r13
  push r14
  push r15
  mov r12, rdi
  xor r13, r13
  .Lgc_we_loop:
  mov r14, [rip + rt_gc_worker_gen]
  cmp r13, r14
  jne .Lgc_we_work
  lea rdi, [rip + rt_gc_worker_gen]
  mov rsi, 128
  mov rdx, r14
  xor r10, r10
  mov rax, 202
  syscall
  jmp .Lgc_we_loop
  .Lgc_we_work:
  mov r13, r14
  mov rdi, r12
  mov rsi, [rip + rt_gc_workers]
  mov rax, [rip + rt_gc_phase]
  test rax, rax
  jz .Lgc_we_sweep
  call rt_gc_mark_slice
  jmp .Lgc_we_ack
  .Lgc_we_sweep:
  call rt_gc_sweep_slice
  .Lgc_we_ack:
  mov rax, r12
  shl rax, 6
  lea rdx, [rip + rt_gc_worker_ack]
  add rdx, rax
  mov qword ptr [rdx], r13
  mov rdi, rdx
  mov rsi, 129
  mov rdx, 2147483647
  mov rax, 202
  syscall
  jmp .Lgc_we_loop
.globl rt_gc_workers_run
rt_gc_workers_run:
  push rbp
  mov rbp, rsp
  sub rsp, 72
  mov qword ptr [rbp-8], 0
  mov r8, [rip + rt_gc_workers]
  cmp r8, 1
  jbe .Lgc_wr_none
  mov qword ptr [rbp-24], r8
  lock inc qword ptr [rip + rt_gc_worker_gen]
  mov r9, [rip + rt_gc_worker_gen]
  mov qword ptr [rbp-16], r9
  lea rdi, [rip + rt_gc_worker_gen]
  mov rsi, 129
  mov rdx, 2147483647
  mov rax, 202
  syscall
  xor rdi, rdi
  mov rsi, [rbp-24]
  mov rax, [rip + rt_gc_phase]
  test rax, rax
  jz .Lgc_wr_sweep
  call rt_gc_mark_slice
  jmp .Lgc_wr_own_done
  .Lgc_wr_sweep:
  call rt_gc_sweep_slice
  .Lgc_wr_own_done:
  mov r10, 1
  mov qword ptr [rbp-32], r10
  mov rax, [rip + rt_gc_wait_us]
  test rax, rax
  jz .Lgc_wr_nodeadline
  call rt_gc_now_us
  add rax, [rip + rt_gc_wait_us]
  mov qword ptr [rbp-40], rax
  .Lgc_wr_nodeadline:
  .Lgc_wr_i:
  mov r10, [rbp-32]
  cmp r10, [rbp-24]
  jae .Lgc_wr_done
  mov rax, r10
  shl rax, 6
  lea rdx, [rip + rt_gc_worker_ack]
  add rdx, rax
  mov rcx, [rdx]
  cmp rcx, [rbp-16]
  je .Lgc_wr_next
  mov rax, [rip + rt_gc_wait_us]
  test rax, rax
  jz .Lgc_wr_wait_inf
  mov qword ptr [rbp-48], rdx
  mov qword ptr [rbp-56], rcx
  call rt_gc_now_us
  mov rcx, [rbp-40]
  cmp rax, rcx
  jae .Lgc_wr_timeout
  sub rcx, rax
  mov rax, rcx
  xor rdx, rdx
  mov rcx, 1000000
  div rcx
  lea r10, [rip + rt_gc_wait_ts]
  mov qword ptr [r10], rax
  mov rax, rdx
  imul rax, 1000
  mov qword ptr [r10+8], rax
  mov rdx, [rbp-56]
  mov rdi, [rbp-48]
  mov rsi, 128
  mov rax, 202
  syscall
  jmp .Lgc_wr_i
  .Lgc_wr_wait_inf:
  mov rdi, rdx
  mov rsi, 128
  mov rdx, rcx
  xor r10, r10
  mov rax, 202
  syscall
  jmp .Lgc_wr_i
  .Lgc_wr_timeout:
  mov rdi, 18
  lea rsi, [rip + rt_data_trap_site_gc_worker]
  mov rdx, [rbp-32]
  mov rcx, [rbp-16]
  mov r8, [rbp-56]
  jmp rt_gc_trap_report
  .Lgc_wr_next:
  add r10, 1
  mov qword ptr [rbp-32], r10
  jmp .Lgc_wr_i
  .Lgc_wr_done:
  jmp rt_gc_workers_run_end
  .Lgc_wr_none:
  jmp rt_gc_workers_run_end
  rt_gc_workers_run_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_gc_workers_merge
rt_gc_workers_merge:
  push rbp
  mov rbp, rsp
  sub rsp, 40
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  xor r10, r10
  mov qword ptr [rbp-24], r10
  .Lgc_gm_wid:
  mov r10, [rbp-24]
  cmp r10, [rbp-16]
  jae .Lgc_gm_done
  xor r11, r11
  mov qword ptr [rbp-32], r11
  .Lgc_gm_cls:
  mov r11, [rbp-32]
  cmp r11, 24
  jae .Lgc_gm_next_wid
  mov r10, [rbp-24]
  mov rax, r10
  mov r9, 384
  imul r9
  lea r8, [rip + rt_gc_worker_flist]
  add r8, rax
  mov r9, r11
  shl r9, 4
  add r8, r9
  mov r9, [r8]
  test r9, r9
  jz .Lgc_gm_next_cls
  mov rcx, [r8+8]
  xor rdx, rdx
  mov qword ptr [r8], rdx
  mov qword ptr [r8+8], rdx
  mov r8, [rip + rt_heap_lo]
  cmp r9, r8
  jb .Lgc_gm_bad
  mov r8, [rip + rt_heap_hi]
  cmp r9, r8
  jae .Lgc_gm_bad
  mov r8, r9
  and r8, 15
  test r8, r8
  jnz .Lgc_gm_bad
  mov r8, rcx
  and r8, 15
  test r8, r8
  jnz .Lgc_gm_bad
  mov r8, [rcx+8]
  test r8, r8
  jnz .Lgc_gm_bad
  mov r8, [rcx]
  and r8, 2
  test r8, r8
  jz .Lgc_gm_bad
  mov r8, [r9]
  and r8, 2
  test r8, r8
  jz .Lgc_gm_bad
  cmp r11, 23
  jae .Lgc_gm_huge
  lea rdx, [rip + rt_free_tbl]
  mov rax, r11
  shl rax, 3
  add rdx, rax
  mov rax, [rdx]
  mov qword ptr [rcx+8], rax
  mov qword ptr [rdx], r9
  jmp .Lgc_gm_next_cls
  .Lgc_gm_huge:
  lea rdx, [rip + rt_huge_free]
  mov rax, [rdx]
  mov qword ptr [rcx+8], rax
  mov qword ptr [rdx], r9
  .Lgc_gm_next_cls:
  mov r11, [rbp-32]
  add r11, 1
  mov qword ptr [rbp-32], r11
  jmp .Lgc_gm_cls
  .Lgc_gm_next_wid:
  mov r10, [rbp-24]
  add r10, 1
  mov qword ptr [rbp-24], r10
  jmp .Lgc_gm_wid
  .Lgc_gm_done:
  jmp rt_gc_workers_merge_end
  .Lgc_gm_bad:
  lea r14, [rip + rt_gc_bad_head]
  mov r8, [r14]
  add r8, 1
  mov qword ptr [r14], r8
  mov r8, 2
  mov qword ptr [r14+8], r8
  mov qword ptr [r14+16], r10
  mov qword ptr [r14+48], r11
  xor r8, r8
  mov qword ptr [r14+24], r8
  mov qword ptr [r14+32], rcx
  xor r8, r8
  mov qword ptr [r14+40], r8
  call rt_gc_trap_bad
  rt_gc_workers_merge_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_gc_sweep_slice
rt_gc_sweep_slice:
  push rbp
  mov rbp, rsp
  sub rsp, 72
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rax, rdi
  shl rax, 6
  xor r8, r8
  lea rdx, [rip + rt_gc_worker_live]
  add rdx, rax
  mov qword ptr [rdx], r8
  lea rdx, [rip + rt_gc_worker_promoted]
  add rdx, rax
  mov qword ptr [rdx], r8
  lea rdx, [rip + rt_gc_worker_objs]
  add rdx, rax
  mov qword ptr [rdx], r8
  mov r10, [rip + rt_segs]
  mov qword ptr [rbp-32], r10
  mov qword ptr [rbp-40], r8
  .Lgc_ss_seg:
  mov r10, [rbp-32]
  test r10, r10
  jz .Lgc_ss_done
  mov rax, [rbp-40]
  xor rdx, rdx
  mov rcx, [rbp-24]
  div rcx
  cmp rdx, [rbp-16]
  jne .Lgc_ss_nextseg
  mov r11, r10
  add r11, 48
  mov qword ptr [rbp-48], r11
  mov r9, [r10+16]
  mov qword ptr [rbp-56], r9
  .Lgc_ss_blk:
  mov r11, [rbp-48]
  mov r9, [rbp-56]
  cmp r11, r9
  jae .Lgc_ss_nextseg
  mov r8, [r11]
  mov rcx, r8
  and rcx, -16
  mov qword ptr [rbp-64], rcx
  cmp rcx, 16
  jb .Lgc_ss_bad
  mov rdx, r8
  and rdx, 15
  mov r10, rdx
  and r10, 2
  test r10, r10
  jnz .Lgc_ss_adv
  mov r10, [rip + rt_gc_minor]
  test r10, r10
  jz .Lgc_ss_major
  mov r10, rdx
  and r10, 8
  test r10, r10
  jnz .Lgc_ss_count
  mov r10, rdx
  and r10, 1
  test r10, r10
  jz .Lgc_ss_free
  jmp .Lgc_ss_promote
  .Lgc_ss_major:
  mov r10, rdx
  and r10, 1
  test r10, r10
  jz .Lgc_ss_free
  .Lgc_ss_promote:
  mov r8, rcx
  and rdx, 4
  or r8, rdx
  mov r10, [rip + rt_gc_nopromote]
  test r10, r10
  jnz .Lgc_ss_promoted
  or r8, 8
  .Lgc_ss_promoted:
  mov qword ptr [r11], r8
  mov r10, [rip + rt_gc_minor]
  test r10, r10
  jz .Lgc_ss_count
  mov r9, [rbp-16]
  shl r9, 6
  lea rdx, [rip + rt_gc_worker_promoted]
  add rdx, r9
  mov r10, [rdx]
  add r10, rcx
  mov qword ptr [rdx], r10
  .Lgc_ss_count:
  mov r9, [rbp-16]
  shl r9, 6
  lea rdx, [rip + rt_gc_worker_objs]
  add rdx, r9
  mov r10, [rdx]
  add r10, 1
  mov qword ptr [rdx], r10
  mov r9, [rbp-16]
  shl r9, 6
  lea rdx, [rip + rt_gc_worker_live]
  add rdx, r9
  mov r10, [rdx]
  add r10, rcx
  mov qword ptr [rdx], r10
  jmp .Lgc_ss_adv
  .Lgc_ss_free:
  mov r10, [rip + rt_gc_nofree]
  test r10, r10
  jnz .Lgc_ss_adv
  mov r10, rcx
  or r10, 2
  mov qword ptr [r11], r10
  cmp rcx, 67108864
  ja .Lgc_ss_free_huge
  mov r9, 16
  xor r8, r8
  .Lgc_ss_free_idx:
  cmp r9, rcx
  jae .Lgc_ss_free_idx_done
  shl r9, 1
  add r8, 1
  jmp .Lgc_ss_free_idx
  .Lgc_ss_free_idx_done:
  jmp .Lgc_ss_free_push
  .Lgc_ss_free_huge:
  mov r8, 23
  .Lgc_ss_free_push:
  mov rax, [rbp-16]
  mov r9, 384
  imul r9
  shl r8, 4
  add rax, r8
  lea rdx, [rip + rt_gc_worker_flist]
  add rdx, rax
  mov rax, [rdx]
  mov qword ptr [r11+8], rax
  test rax, rax
  jnz .Lgc_ss_free_head
  mov qword ptr [rdx+8], r11
  .Lgc_ss_free_head:
  mov qword ptr [rdx], r11
  jmp .Lgc_ss_adv
  .Lgc_ss_bad:
  mov qword ptr [rbp-72], r10
  lea r9, [rip + rt_gc_bad_head]
  mov r10, [r9]
  add r10, 1
  mov qword ptr [r9], r10
  mov r10, 1
  mov qword ptr [r9+8], r10
  mov r10, [rbp-16]
  mov qword ptr [r9+16], r10
  mov qword ptr [r9+24], r8
  mov qword ptr [r9+32], r11
  mov r10, [rbp-72]
  mov qword ptr [r9+40], r10
  xor r10, r10
  mov qword ptr [r9+48], r10
  mov r10, [rip + rt_gc_check]
  test r10, r10
  jz .Lgc_ss_nextseg
  call rt_gc_trap_bad
  jmp .Lgc_ss_nextseg
  .Lgc_ss_adv:
  mov r11, [rbp-48]
  mov rcx, [rbp-64]
  add r11, rcx
  mov qword ptr [rbp-48], r11
  jmp .Lgc_ss_blk
  .Lgc_ss_nextseg:
  mov r10, [rbp-32]
  mov r10, [r10]
  mov qword ptr [rbp-32], r10
  mov r8, [rbp-40]
  add r8, 1
  mov qword ptr [rbp-40], r8
  jmp .Lgc_ss_seg
  .Lgc_ss_done:
  jmp rt_gc_sweep_slice_end
  rt_gc_sweep_slice_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_gc_workers_sum
rt_gc_workers_sum:
  push rbp
  mov rbp, rsp
  sub rsp, 24
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  xor r8, r8
  xor r9, r9
  xor r10, r10
  xor r11, r11
  .Lgc_gs_loop:
  cmp r11, [rbp-16]
  jae .Lgc_gs_done
  mov rax, r11
  shl rax, 6
  lea rcx, [rip + rt_gc_worker_live]
  add rcx, rax
  add r8, [rcx]
  lea rcx, [rip + rt_gc_worker_promoted]
  add rcx, rax
  add r9, [rcx]
  lea rcx, [rip + rt_gc_worker_objs]
  add rcx, rax
  add r10, [rcx]
  add r11, 1
  jmp .Lgc_gs_loop
  .Lgc_gs_done:
  mov [rip + rt_gc_live], r8
  mov [rip + rt_gc_promoted], r9
  mov [rip + rt_gc_objs], r10
  mov rax, [rip + rt_gc_live]
  jmp rt_gc_workers_sum_end
  rt_gc_workers_sum_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_gc_grow_mark_w
rt_gc_grow_mark_w:
  push r12
  push r13
  mov rax, rdi
  mov r9, 32
  imul r9
  lea r13, [rip + rt_gc_wmark]
  add r13, rax
  mov r12, [r13+24]
  test r12, r12
  jnz .Lgc_gmw_have
  mov r12, 1048576
  jmp .Lgc_gmw_size
  .Lgc_gmw_have:
  shl r12, 1
  .Lgc_gmw_size:
  mov qword ptr [r13+24], r12
  mov rdi, [r13+8]
  sub rdi, [r13]
  push rdi
  xor rdi, rdi
  mov rsi, r12
  mov rdx, 3
  mov r10, 16418
  mov r8, -1
  xor r9, r9
  mov rax, 9
  syscall
  cmp rax, 0
  jl rt_trap_oom
  mov r9, rax
  pop rcx
  mov r8, [r13]
  test r8, r8
  jz .Lgc_gmw_nocopy
  mov rdi, r9
  mov rsi, r8
  rep movsb
  .Lgc_gmw_nocopy:
  mov qword ptr [r13], r9
  mov r10, r9
  add r10, rcx
  mov qword ptr [r13+8], r10
  mov r10, r9
  add r10, r12
  mov qword ptr [r13+16], r10
  pop r13
  pop r12
  ret
.globl rt_gc_try_par
rt_gc_try_par:
  test rdi, rdi
  jz .Lgc_tp_ret
  mov r10, rdi
  and r10, 7
  test r10, r10
  jnz .Lgc_tp_ret
  mov rax, rdi
  sub rax, 8
  mov r10, rax
  and r10, 15
  test r10, r10
  jnz .Lgc_tp_ret
  mov r10, rax
  mov rdi, r10
  call rt_seg_find_par
  test rax, rax
  jz .Lgc_tp_ret
  mov rcx, rax
  mov r9, [rcx+16]
  mov rax, r10
  mov rdi, r10
  add rdi, 8
  mov r8, [rax]
  mov r10, r8
  and r10, 15
  mov r11, r10
  and r11, 2
  test r11, r11
  jnz .Lgc_tp_ret
  mov r11, [rip + rt_gc_minor]
  test r11, r11
  jz .Lgc_tp_any_gen
  mov r11, r10
  and r11, 8
  test r11, r11
  jnz .Lgc_tp_ret
  .Lgc_tp_any_gen:
  mov r11, r8
  and r11, -16
  cmp r11, 16
  jb .Lgc_tp_ret
  mov rdx, rax
  add rdx, r11
  cmp rdx, r9
  ja .Lgc_tp_ret
  lock bts qword ptr [rax], 0
  jc .Lgc_tp_ret
  mov rax, rbx
  mov r9, 32
  imul r9
  lea r11, [rip + rt_gc_wmark]
  add r11, rax
  mov rcx, [r11+8]
  mov r8, [r11+16]
  cmp rcx, r8
  jae .Lgc_tp_grow
  mov qword ptr [rcx], rdi
  add rcx, 8
  mov qword ptr [r11+8], rcx
  .Lgc_tp_ret:
  ret
  .Lgc_tp_grow:
  push rdi
  mov rdi, rbx
  call rt_gc_grow_mark_w
  pop rdi
  mov rax, rbx
  mov r9, 32
  imul r9
  lea r11, [rip + rt_gc_wmark]
  add r11, rax
  mov rcx, [r11+8]
  mov qword ptr [rcx], rdi
  add rcx, 8
  mov qword ptr [r11+8], rcx
  ret
.globl rt_gc_scan_words_par
rt_gc_scan_words_par:
  push rbx
  push r12
  push r13
  push r14
  push r15
  mov rbx, rdx
  mov r12, rdi
  mov r13, rsi
  mov r14, [rip + rt_heap_lo]
  mov r15, [rip + rt_heap_hi]
  cmp r12, r13
  jae .Lgc_scanp_done
  .Lgc_scanpw_loop:
  mov rdi, [r12]
  mov rax, rdi
  cmp rax, r14
  jb .Lgc_scanpw_next
  cmp rax, r15
  jae .Lgc_scanpw_next
  call rt_gc_try_par
  .Lgc_scanpw_next:
  add r12, 8
  cmp r12, r13
  jb .Lgc_scanpw_loop
  .Lgc_scanp_done:
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl rt_gc_mark_slice
rt_gc_mark_slice:
  push rbp
  mov rbp, rsp
  sub rsp, 40
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rax, rdi
  mov r9, 32
  imul r9
  lea r11, [rip + rt_gc_wmark]
  add r11, rax
  mov r8, [r11]
  test r8, r8
  jnz .Lgc_ms_ready
  call rt_gc_grow_mark_w
  .Lgc_ms_ready:
  .Lgc_ms_loop:
  mov r10, [rbp-16]
  mov rax, r10
  mov r9, 32
  imul r9
  lea r11, [rip + rt_gc_wmark]
  add r11, rax
  mov rcx, [r11+8]
  mov r8, [r11]
  cmp rcx, r8
  jbe .Lgc_ms_seed
  sub rcx, 8
  mov qword ptr [r11+8], rcx
  mov rdi, [rcx]
  jmp .Lgc_ms_scan
  .Lgc_ms_seed:
  .Lgc_ms_seed_retry:
  mov rax, [rip + rt_gc_seed_pos]
  mov rcx, rax
  add rcx, 8
  lock cmpxchg qword ptr [rip + rt_gc_seed_pos], rcx
  jne .Lgc_ms_seed_retry
  cmp rax, [rip + rt_gc_seed_end]
  jae .Lgc_ms_done
  mov rdi, [rax]
  .Lgc_ms_scan:
  mov rdx, [rdi-8]
  mov r8, rdx
  and r8, 4
  test r8, r8
  jnz .Lgc_ms_loop
  and rdx, -16
  mov rsi, rdi
  add rsi, rdx
  sub rsi, 8
  mov rdx, [rbp-16]
  call rt_gc_scan_words_par
  jmp .Lgc_ms_loop
  .Lgc_ms_done:
  jmp rt_gc_mark_slice_end
  rt_gc_mark_slice_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_gc_try
rt_gc_try:
  test rdi, rdi
  jz .Lgc_try_ret
  mov r10, rdi
  and r10, 7
  test r10, r10
  jnz .Lgc_try_ret
  mov rax, rdi
  sub rax, 8
  mov r10, rax
  and r10, 15
  test r10, r10
  jnz .Lgc_try_ret
  mov r10, rax
  mov rdi, r10
  call rt_seg_find
  test rax, rax
  jz .Lgc_try_ret
  mov rcx, rax
  mov r9, [rcx+16]
  mov rax, r10
  mov rdi, r10
  add rdi, 8
  mov r8, [rax]
  mov r10, r8
  and r10, 15
  mov r11, r10
  and r11, 2
  test r11, r11
  jnz .Lgc_try_ret
  mov r11, [rip + rt_gc_minor]
  test r11, r11
  jz .Lgc_try_any_gen
  mov r11, r10
  and r11, 8
  test r11, r11
  jnz .Lgc_try_ret
  .Lgc_try_any_gen:
  mov r11, r8
  and r11, -16
  cmp r11, 16
  jb .Lgc_try_ret
  mov r10, r11
  sub r10, 1
  test r11, r10
  jnz .Lgc_try_ret
  mov rdx, rax
  add rdx, r11
  cmp rdx, r9
  ja .Lgc_try_ret
  mov r10, r8
  and r10, 1
  test r10, r10
  jnz .Lgc_try_ret
  or r8, 1
  mov qword ptr [rax], r8
  mov rcx, [rip + rt_mark_top]
  mov rdx, [rip + rt_mark_end]
  cmp rcx, rdx
  jae .Lgc_try_grow
  mov qword ptr [rcx], rdi
  add rcx, 8
  mov [rip + rt_mark_top], rcx
  .Lgc_try_ret:
  ret
  .Lgc_try_grow:
  mov [rip + rt_gc_tmp], rdi
  call rt_gc_grow_mark
  ret
.globl rt_write_barrier
rt_write_barrier:
  test rdi, rdi
  jz .Lwb_done
  mov r10, [rdi-8]
  mov r11, r10
  and r11, 8
  test r11, r11
  jz .Lwb_done
  and r10, -16
  sub rdi, 8
  call rt_seg_find
  test rax, rax
  jz .Lwb_done
  mov r9, rdi
  sub r9, rax
  sub r9, 48
  shr r9, 9
  mov rcx, rdi
  add rcx, r10
  sub rcx, 1
  sub rcx, rax
  sub rcx, 48
  shr rcx, 9
  mov r8, [rax+32]
  .Lwb_card:
  mov byte ptr [r8+r9], 1
  cmp r9, rcx
  jae .Lwb_done
  add r9, 1
  jmp .Lwb_card
  .Lwb_done:
  ret
.globl rt_gc_scan_words
rt_gc_scan_words:
  push r12
  push r13
  push r14
  push r15
  mov r12, rdi
  mov r13, rsi
  mov r14, [rip + rt_heap_lo]
  mov r15, [rip + rt_heap_hi]
  cmp r12, r13
  jae .Lgc_scan_done
  .Lgc_scanw_loop:
  mov rdi, [r12]
  mov rax, rdi
  cmp rax, r14
  jb .Lgc_scanw_next
  cmp rax, r15
  jae .Lgc_scanw_next
  call rt_gc_try
  .Lgc_scanw_next:
  add r12, 8
  cmp r12, r13
  jb .Lgc_scanw_loop
  .Lgc_scan_done:
  pop r15
  pop r14
  pop r13
  pop r12
  ret
.globl rt_seg_find
rt_seg_find:
  mov rax, [rip + rt_gc_cache_seg]
  test rax, rax
  jz .Lsf_slow
  cmp rdi, [rip + rt_gc_cache_lo]
  jb .Lsf_slow
  cmp rdi, [rip + rt_gc_cache_hi]
  jb .Lsf_hit
  .Lsf_slow:
  mov r8, [rip + rt_seg_idx_n]
  test r8, r8
  jz .Lsf_miss
  xor rcx, rcx
  mov r9, r8
  .Lsf_loop:
  cmp rcx, r9
  jae .Lsf_before
  mov r11, rcx
  add r11, r9
  shr r11, 1
  mov rsi, r11
  shl rsi, 4
  lea rdx, [rip + rt_seg_idx]
  add rdx, rsi
  cmp rdi, [rdx]
  jb .Lsf_upper
  mov rcx, r11
  add rcx, 1
  jmp .Lsf_loop
  .Lsf_upper:
  mov r9, r11
  jmp .Lsf_loop
  .Lsf_before:
  test rcx, rcx
  jz .Lsf_miss
  sub rcx, 1
  mov rsi, rcx
  shl rsi, 4
  lea rdx, [rip + rt_seg_idx]
  add rdx, rsi
  mov rax, [rdx+8]
  cmp rdi, [rax+16]
  jae .Lsf_miss
  mov rcx, rax
  add rcx, 48
  mov [rip + rt_gc_cache_lo], rcx
  mov rcx, [rax+16]
  mov [rip + rt_gc_cache_hi], rcx
  mov [rip + rt_gc_cache_seg], rax
  ret
  .Lsf_hit:
  ret
  .Lsf_miss:
  xor rax, rax
  ret
.globl rt_seg_find_par
rt_seg_find_par:
  mov r8, rbx
  shl r8, 5
  lea r9, [rip + rt_gc_cache_w]
  add r9, r8
  mov rax, [r9+16]
  test rax, rax
  jz .Lsfp_slow
  cmp rdi, [r9]
  jb .Lsfp_slow
  cmp rdi, [r9+8]
  jb .Lsfp_hit
  .Lsfp_slow:
  mov r8, [rip + rt_seg_idx_n]
  test r8, r8
  jz .Lsfp_miss
  xor rcx, rcx
  mov r9, r8
  .Lsfp_loop:
  cmp rcx, r9
  jae .Lsfp_before
  mov r11, rcx
  add r11, r9
  shr r11, 1
  mov rsi, r11
  shl rsi, 4
  lea rdx, [rip + rt_seg_idx]
  add rdx, rsi
  cmp rdi, [rdx]
  jb .Lsfp_upper
  mov rcx, r11
  add rcx, 1
  jmp .Lsfp_loop
  .Lsfp_upper:
  mov r9, r11
  jmp .Lsfp_loop
  .Lsfp_before:
  test rcx, rcx
  jz .Lsfp_miss
  sub rcx, 1
  mov rsi, rcx
  shl rsi, 4
  lea rdx, [rip + rt_seg_idx]
  add rdx, rsi
  mov rax, [rdx+8]
  cmp rdi, [rax+16]
  jae .Lsfp_miss
  mov r8, rbx
  shl r8, 5
  lea r9, [rip + rt_gc_cache_w]
  add r9, r8
  mov rcx, rax
  add rcx, 48
  mov qword ptr [r9], rcx
  mov rcx, [rax+16]
  mov qword ptr [r9+8], rcx
  mov qword ptr [r9+16], rax
  ret
  .Lsfp_hit:
  ret
  .Lsfp_miss:
  xor rax, rax
  ret
.globl rt_seg_index_add
rt_seg_index_add:
  push rax
  push rcx
  push rdx
  push rsi
  push rdi
  push r8
  push r9
  push r10
  push r11
  mov r8, [rip + rt_seg_idx_n]
  cmp r8, 32768
  jae rt_trap_oom
  mov rcx, rdi
  add rcx, 48
  xor rdx, rdx
  .Lsa_find:
  cmp rdx, r8
  jae .Lsa_pos
  mov r9, rdx
  shl r9, 4
  lea r10, [rip + rt_seg_idx]
  add r10, r9
  cmp rcx, [r10]
  jb .Lsa_pos
  add rdx, 1
  jmp .Lsa_find
  .Lsa_pos:
  mov r9, r8
  .Lsa_shift:
  cmp r9, rdx
  jbe .Lsa_shift_done
  mov r10, r9
  shl r10, 4
  lea r11, [rip + rt_seg_idx]
  add r11, r10
  mov r10, [r11-16]
  mov qword ptr [r11], r10
  mov r10, [r11-8]
  mov qword ptr [r11+8], r10
  sub r9, 1
  jmp .Lsa_shift
  .Lsa_shift_done:
  mov r10, rdx
  shl r10, 4
  lea r11, [rip + rt_seg_idx]
  add r11, r10
  mov qword ptr [r11], rcx
  mov qword ptr [r11+8], rdi
  mov r9, [rip + rt_heap_lo]
  test r9, r9
  jz .Lsa_lo_set
  cmp rcx, r9
  jae .Lsa_lo_keep
  .Lsa_lo_set:
  mov [rip + rt_heap_lo], rcx
  .Lsa_lo_keep:
  mov r10, [rdi+8]
  mov r9, r10
  sub r9, rcx
  mov r11, [rip + rt_heap_mapped]
  add r11, r9
  mov [rip + rt_heap_mapped], r11
  mov r10, [rdi+8]
  mov r9, [rip + rt_heap_hi]
  cmp r10, r9
  jbe .Lsa_hi_keep
  mov [rip + rt_heap_hi], r10
  .Lsa_hi_keep:
  add r8, 1
  mov [rip + rt_seg_idx_n], r8
  pop r11
  pop r10
  pop r9
  pop r8
  pop rdi
  pop rsi
  pop rdx
  pop rcx
  pop rax
  ret
.globl rt_seg_index_init
rt_seg_index_init:
  xor rax, rax
  mov [rip + rt_seg_idx_n], rax
  mov [rip + rt_heap_lo], rax
  mov [rip + rt_heap_hi], rax
  mov r10, [rip + rt_segs]
  .Lsi_loop:
  test r10, r10
  jz .Lsi_done
  mov r11, r10
  mov r10, [r10]
  mov [rip + rt_seg_tmp], r10
  mov rdi, r11
  call rt_seg_index_add
  mov r10, [rip + rt_seg_tmp]
  jmp .Lsi_loop
  .Lsi_done:
  ret
.globl rt_gc_grow_mark
rt_gc_grow_mark:
  mov r8, [rip + rt_mark_size]
  test r8, r8
  jnz .Lgc_mark_have
  mov r8, 1048576
  jmp .Lgc_mark_size
  .Lgc_mark_have:
  shl r8, 1
  .Lgc_mark_size:
  mov [rip + rt_mark_size], r8
  xor rdi, rdi
  mov rsi, r8
  mov rdx, 3
  mov r10, 34
  mov r8, -1
  xor r9, r9
  mov rax, 9
  syscall
  cmp rax, 0
  jl rt_trap_oom
  mov r10, rax
  mov r11, [rip + rt_mark_base]
  test r11, r11
  jz .Lgc_mark_no_copy
  mov rcx, [rip + rt_mark_top]
  sub rcx, r11
  mov rdi, r10
  mov rsi, r11
  rep movsb
  .Lgc_mark_no_copy:
  mov rcx, [rip + rt_mark_top]
  mov rdx, [rip + rt_mark_base]
  sub rcx, rdx
  add rcx, r10
  mov [rip + rt_mark_top], rcx
  mov [rip + rt_mark_base], r10
  mov r9, r10
  add r9, [rip + rt_mark_size]
  mov [rip + rt_mark_end], r9
  mov rax, [rip + rt_gc_tmp]
  mov qword ptr [rcx], rax
  add rcx, 8
  mov [rip + rt_mark_top], rcx
  ret
.globl rt_gc_now_us
rt_gc_now_us:
  mov rdi, 1
  lea rsi, [rip + rt_gc_ts]
  mov rax, 228
  syscall
  mov r10, rsi
  mov rax, [r10]
  imul rax, 1000000
  mov r11, rax
  mov rax, [r10+8]
  xor rdx, rdx
  mov r10, 1000
  div r10
  add rax, r11
  ret
.globl rt_gc_log
rt_gc_log:
  mov rax, [rip + rt_gc_logging]
  test rax, rax
  jz .Lgc_log_done
  call rt_gc_now_us
  mov r10, [rip + rt_gc_t0]
  sub rax, r10
  mov r10, [rip + rt_gc_time]
  add r10, rax
  mov [rip + rt_gc_time], r10
  mov r10, [rip + rt_segs]
  xor r8, r8
  xor r9, r9
  .Lgc_log_seg:
  test r10, r10
  jz .Lgc_log_seg_done
  mov rcx, [r10+8]
  mov rsi, r10
  add rsi, 48
  sub rcx, rsi
  add r9, rcx
  add r8, 1
  mov r10, [r10]
  jmp .Lgc_log_seg
  .Lgc_log_seg_done:
  mov [rip + rt_gc_segs], r8
  mov [rip + rt_gc_mapped], r9
  lea rsi, [rip + rt_data_gc_n]
  lea rdi, [rip + rt_gc_buf]
  call rt_gc_append
  mov r10, rax
  mov rdi, [rip + rt_gc_count]
  mov rsi, r10
  call rt_u64_to_dec
  mov r10, rax
  lea rdi, [rip + rt_gc_buf]
  mov rdi, r10
  lea rsi, [rip + rt_data_gc_live]
  call rt_gc_append
  mov r10, rax
  mov rdi, [rip + rt_gc_live]
  mov rsi, r10
  call rt_u64_to_dec
  mov r10, rax
  lea rdi, [rip + rt_gc_buf]
  mov rdi, r10
  lea rsi, [rip + rt_data_gc_alloc]
  call rt_gc_append
  mov r10, rax
  mov rdi, [rip + rt_gc_since]
  mov rsi, r10
  call rt_u64_to_dec
  mov r10, rax
  lea rdi, [rip + rt_gc_buf]
  mov rdi, r10
  lea rsi, [rip + rt_data_gc_cards]
  call rt_gc_append
  mov r10, rax
  mov rdi, [rip + rt_gc_cards]
  mov rsi, r10
  call rt_u64_to_dec
  mov r10, rax
  mov rax, [rip + rt_gc_minor]
  test rax, rax
  jz .Lgc_log_gen_full
  lea rsi, [rip + rt_data_gc_gen_minor]
  jmp .Lgc_log_gen
  .Lgc_log_gen_full:
  lea rsi, [rip + rt_data_gc_gen_full]
  .Lgc_log_gen:
  mov rdi, r10
  call rt_gc_append
  mov r10, rax
  lea rsi, [rip + rt_data_gc_span]
  mov rdi, r10
  call rt_gc_append
  mov r10, rax
  mov rdi, [rip + rt_gc_span]
  mov rsi, r10
  call rt_u64_to_dec
  mov r10, rax
  lea rsi, [rip + rt_data_gc_segs]
  mov rdi, r10
  call rt_gc_append
  mov r10, rax
  mov rdi, [rip + rt_gc_segs]
  mov rsi, r10
  call rt_u64_to_dec
  mov r10, rax
  lea rsi, [rip + rt_data_gc_mapped]
  mov rdi, r10
  call rt_gc_append
  mov r10, rax
  mov rdi, [rip + rt_gc_mapped]
  mov rsi, r10
  call rt_u64_to_dec
  mov r10, rax
  lea rsi, [rip + rt_data_gc_objs]
  mov rdi, r10
  call rt_gc_append
  mov r10, rax
  mov rdi, [rip + rt_gc_objs]
  mov rsi, r10
  call rt_u64_to_dec
  mov r10, rax
  lea rsi, [rip + rt_data_gc_gcus]
  mov rdi, r10
  call rt_gc_append
  mov r10, rax
  mov rdi, [rip + rt_gc_time]
  mov rsi, r10
  call rt_u64_to_dec
  mov r10, rax
  lea rsi, [rip + rt_data_gc_workers_kv]
  mov rdi, r10
  call rt_gc_append
  mov r10, rax
  mov rdi, [rip + rt_gc_workers]
  mov rsi, r10
  call rt_u64_to_dec
  mov r10, rax
  mov rdi, r10
  lea rsi, [rip + rt_data_gc_sweep_kv]
  call rt_gc_append
  mov r10, rax
  mov r11, [rip + rt_gc_sweep_mode]
  cmp r11, 0
  je .Lgc_mode_sweep_par
  cmp r11, 1
  je .Lgc_mode_sweep_serial_stress
  cmp r11, 2
  je .Lgc_mode_sweep_serial_workers
  cmp r11, 3
  je .Lgc_mode_sweep_serial_segs
  jmp .Lgc_mode_sweep_unknown
  .Lgc_mode_sweep_par:
  mov rdi, r10
  lea rsi, [rip + rt_data_gc_sweep_par]
  call rt_gc_append
  mov r10, rax
  jmp .Lgc_mode_sweep_done
  .Lgc_mode_sweep_serial_stress:
  mov rdi, r10
  lea rsi, [rip + rt_data_gc_sweep_serial_stress]
  call rt_gc_append
  mov r10, rax
  jmp .Lgc_mode_sweep_done
  .Lgc_mode_sweep_serial_workers:
  mov rdi, r10
  lea rsi, [rip + rt_data_gc_sweep_serial_workers]
  call rt_gc_append
  mov r10, rax
  jmp .Lgc_mode_sweep_done
  .Lgc_mode_sweep_serial_segs:
  mov rdi, r10
  lea rsi, [rip + rt_data_gc_sweep_serial_segs]
  call rt_gc_append
  mov r10, rax
  jmp .Lgc_mode_sweep_done
  .Lgc_mode_sweep_unknown:
  mov rdi, r10
  lea rsi, [rip + rt_data_gc_mode_unknown]
  call rt_gc_append
  mov r10, rax
  .Lgc_mode_sweep_done:
  mov rdi, r10
  lea rsi, [rip + rt_data_gc_mark_kv]
  call rt_gc_append
  mov r10, rax
  mov r11, [rip + rt_gc_mark_mode]
  cmp r11, 0
  je .Lgc_mode_mark_par
  cmp r11, 1
  je .Lgc_mode_mark_serial_minor
  cmp r11, 2
  je .Lgc_mode_mark_serial_workers
  cmp r11, 3
  je .Lgc_mode_mark_serial_paroff
  jmp .Lgc_mode_mark_unknown
  .Lgc_mode_mark_par:
  mov rdi, r10
  lea rsi, [rip + rt_data_gc_mark_par]
  call rt_gc_append
  mov r10, rax
  jmp .Lgc_mode_mark_done
  .Lgc_mode_mark_serial_minor:
  mov rdi, r10
  lea rsi, [rip + rt_data_gc_mark_serial_minor]
  call rt_gc_append
  mov r10, rax
  jmp .Lgc_mode_mark_done
  .Lgc_mode_mark_serial_workers:
  mov rdi, r10
  lea rsi, [rip + rt_data_gc_mark_serial_workers]
  call rt_gc_append
  mov r10, rax
  jmp .Lgc_mode_mark_done
  .Lgc_mode_mark_serial_paroff:
  mov rdi, r10
  lea rsi, [rip + rt_data_gc_mark_serial_paroff]
  call rt_gc_append
  mov r10, rax
  jmp .Lgc_mode_mark_done
  .Lgc_mode_mark_unknown:
  mov rdi, r10
  lea rsi, [rip + rt_data_gc_mode_unknown]
  call rt_gc_append
  mov r10, rax
  .Lgc_mode_mark_done:
  lea rsi, [rip + rt_data_gc_nl]
  mov rdi, r10
  call rt_gc_append
  mov r10, rax
  lea rdx, [rip + rt_gc_buf]
  sub r10, rdx
  mov rdx, r10
  lea rsi, [rip + rt_gc_buf]
  mov rdi, 2
  mov rax, 1
  syscall
  .Lgc_log_done:
  ret
.globl rt_gc_probe_start
rt_gc_probe_start:
  mov rax, [rip + rt_gc_logging]
  test rax, rax
  jz .Lgc_probe_start_done
  lea rsi, [rip + rt_data_gc_start]
  lea rdi, [rip + rt_gc_buf]
  call rt_gc_append
  mov r10, rax
  lea rsi, [rip + rt_data_gc_total]
  mov rdi, r10
  call rt_gc_append
  mov r10, rax
  mov rdi, [rip + rt_gc_total_alloc]
  mov rsi, r10
  call rt_u64_to_dec
  mov r10, rax
  lea rsi, [rip + rt_data_gc_count]
  mov rdi, r10
  call rt_gc_append
  mov r10, rax
  mov rdi, [rip + rt_gc_count]
  mov rsi, r10
  call rt_u64_to_dec
  mov r10, rax
  lea rsi, [rip + rt_data_gc_gcus]
  mov rdi, r10
  call rt_gc_append
  mov r10, rax
  mov rdi, [rip + rt_gc_time]
  mov rsi, r10
  call rt_u64_to_dec
  mov r10, rax
  lea rsi, [rip + rt_data_gc_nl]
  mov rdi, r10
  call rt_gc_append
  mov r10, rax
  lea rdx, [rip + rt_gc_buf]
  sub r10, rdx
  mov rdx, r10
  lea rsi, [rip + rt_gc_buf]
  mov rdi, 2
  mov rax, 1
  syscall
  .Lgc_probe_start_done:
  ret
.globl rt_gc_probe_end
rt_gc_probe_end:
  mov rax, [rip + rt_gc_logging]
  test rax, rax
  jz .Lgc_probe_end_done
  lea rsi, [rip + rt_data_gc_end]
  lea rdi, [rip + rt_gc_buf]
  call rt_gc_append
  mov r10, rax
  lea rsi, [rip + rt_data_gc_total]
  mov rdi, r10
  call rt_gc_append
  mov r10, rax
  mov rdi, [rip + rt_gc_total_alloc]
  mov rsi, r10
  call rt_u64_to_dec
  mov r10, rax
  lea rsi, [rip + rt_data_gc_count]
  mov rdi, r10
  call rt_gc_append
  mov r10, rax
  mov rdi, [rip + rt_gc_count]
  mov rsi, r10
  call rt_u64_to_dec
  mov r10, rax
  lea rsi, [rip + rt_data_gc_gcus]
  mov rdi, r10
  call rt_gc_append
  mov r10, rax
  mov rdi, [rip + rt_gc_time]
  mov rsi, r10
  call rt_u64_to_dec
  mov r10, rax
  lea rsi, [rip + rt_data_gc_nl]
  mov rdi, r10
  call rt_gc_append
  mov r10, rax
  lea rdx, [rip + rt_gc_buf]
  sub r10, rdx
  mov rdx, r10
  lea rsi, [rip + rt_gc_buf]
  mov rdi, 2
  mov rax, 1
  syscall
  .Lgc_probe_end_done:
  ret
.globl rt_gc_sweep
rt_gc_sweep:
  push rbp
  mov rbp, rsp
  sub rsp, 72
  mov qword ptr [rbp-8], 0
  xor r11, r11
  mov [rip + rt_gc_sweep_mode], r11
  mov r8, [rip + rt_gc_stress]
  test r8, r8
  jz .Lgc_sw_nostress
  mov r11, 1
  mov [rip + rt_gc_sweep_mode], r11
  jmp .Lgc_sw_serial
  .Lgc_sw_nostress:
  mov r8, [rip + rt_gc_workers]
  cmp r8, 1
  ja .Lgc_sw_workers_ok
  mov r11, 2
  mov [rip + rt_gc_sweep_mode], r11
  jmp .Lgc_sw_serial
  .Lgc_sw_workers_ok:
  mov r9, r8
  shl r9, 1
  cmp r9, 32
  jae .Lgc_sw_gate_ok
  mov r9, 32
  .Lgc_sw_gate_ok:
  mov r10, [rip + rt_segs]
  xor rax, rax
  .Lgc_sw_count_seg:
  test r10, r10
  jz .Lgc_sw_count_done
  cmp rax, r9
  jae .Lgc_sw_count_done
  mov r10, [r10]
  add rax, 1
  jmp .Lgc_sw_count_seg
  .Lgc_sw_count_done:
  cmp rax, r9
  jae .Lgc_sw_segs_ok
  mov r11, 3
  mov [rip + rt_gc_sweep_mode], r11
  jmp .Lgc_sw_serial
  .Lgc_sw_segs_ok:
  mov r9, [rip + rt_gc_workers_started]
  test r9, r9
  jnz .Lgc_sw_started
  call rt_gc_workers_start
  mov r9, 1
  mov [rip + rt_gc_workers_started], r9
  .Lgc_sw_started:
  mov r8, [rip + rt_gc_workers]
  cmp r8, 1
  ja .Lgc_sw_workers_ok2
  mov r11, 2
  mov [rip + rt_gc_sweep_mode], r11
  jmp .Lgc_sw_serial
  .Lgc_sw_workers_ok2:
  mov rdi, 1
  call rt_gc_workers_run
  mov rdi, [rip + rt_gc_workers]
  call rt_gc_workers_merge
  mov rdi, [rip + rt_gc_workers]
  call rt_gc_workers_sum
  jmp rt_gc_sweep_end
  .Lgc_sw_serial:
  xor rax, rax
  mov [rip + rt_gc_live], rax
  mov [rip + rt_gc_promoted], rax
  mov qword ptr [rbp-48], rax
  mov r10, [rip + rt_segs]
  mov qword ptr [rbp-16], r10
  .Lgc_sw_seg:
  mov r10, [rbp-16]
  test r10, r10
  jz .Lgc_sw_done
  mov r11, r10
  add r11, 48
  mov qword ptr [rbp-24], r11
  mov r9, [r10+16]
  mov qword ptr [rbp-32], r9
  .Lgc_sw_blk:
  mov r11, [rbp-24]
  mov r9, [rbp-32]
  cmp r11, r9
  jae .Lgc_sw_next_seg
  mov r8, [r11]
  mov rcx, r8
  and rcx, -16
  mov qword ptr [rbp-40], rcx
  cmp rcx, 16
  jb .Lgc_sw_bad
  mov rdx, r8
  and rdx, 15
  mov rax, rdx
  and rax, 2
  test rax, rax
  jnz .Lgc_sw_adv
  mov r10, [rip + rt_gc_minor]
  test r10, r10
  jz .Lgc_sw_major
  mov r10, rdx
  and r10, 8
  test r10, r10
  jnz .Lgc_sw_count
  mov r10, rdx
  and r10, 1
  test r10, r10
  jz .Lgc_sw_free
  jmp .Lgc_sw_promote
  .Lgc_sw_major:
  mov r10, rdx
  and r10, 1
  test r10, r10
  jz .Lgc_sw_free
  .Lgc_sw_promote:
  mov r8, rcx
  and rdx, 4
  or r8, rdx
  mov r10, [rip + rt_gc_nopromote]
  test r10, r10
  jnz .Lgc_sw_promoted
  or r8, 8
  .Lgc_sw_promoted:
  mov qword ptr [r11], r8
  mov r10, [rip + rt_gc_minor]
  test r10, r10
  jz .Lgc_sw_count
  mov r10, [rip + rt_gc_promoted]
  add r10, rcx
  mov [rip + rt_gc_promoted], r10
  .Lgc_sw_count:
  mov r10, [rbp-48]
  add r10, 1
  mov qword ptr [rbp-48], r10
  mov r10, [rip + rt_gc_live]
  add r10, rcx
  mov [rip + rt_gc_live], r10
  jmp .Lgc_sw_adv
  .Lgc_sw_free:
  mov r10, [rip + rt_gc_nofree]
  test r10, r10
  jnz .Lgc_sw_adv
  mov r8, rcx
  or r8, 2
  mov qword ptr [r11], r8
  cmp rcx, 67108864
  ja .Lgc_sw_huge
  mov r8, 16
  xor r9, r9
  .Lgc_sw_idx:
  cmp r8, rcx
  jae .Lgc_sw_idx_done
  shl r8, 1
  add r9, 1
  jmp .Lgc_sw_idx
  .Lgc_sw_idx_done:
  mov rax, r9
  shl rax, 3
  lea rdx, [rip + rt_free_tbl]
  add rdx, rax
  mov rax, [rdx]
  mov qword ptr [r11+8], rax
  mov qword ptr [rdx], r11
  jmp .Lgc_sw_adv
  .Lgc_sw_huge:
  mov rax, [rip + rt_huge_free]
  mov qword ptr [r11+8], rax
  mov [rip + rt_huge_free], r11
  .Lgc_sw_adv:
  mov r11, [rbp-24]
  mov rcx, [rbp-40]
  add r11, rcx
  mov qword ptr [rbp-24], r11
  jmp .Lgc_sw_blk
  .Lgc_sw_bad:
  mov qword ptr [rbp-72], r10
  lea r9, [rip + rt_gc_bad_head]
  mov r10, [r9]
  add r10, 1
  mov qword ptr [r9], r10
  mov r10, 1
  mov qword ptr [r9+8], r10
  xor r10, r10
  mov qword ptr [r9+16], r10
  mov qword ptr [r9+24], r8
  mov qword ptr [r9+32], r11
  mov r10, [rbp-72]
  mov qword ptr [r9+40], r10
  xor r10, r10
  mov qword ptr [r9+48], r10
  mov r10, [rip + rt_gc_check]
  test r10, r10
  jz .Lgc_sw_next_seg
  call rt_gc_trap_bad
  .Lgc_sw_next_seg:
  mov r10, [rbp-16]
  mov r10, [r10]
  mov qword ptr [rbp-16], r10
  jmp .Lgc_sw_seg
  .Lgc_sw_done:
  mov r10, [rip + rt_gc_check]
  test r10, r10
  jz .Lgc_sw_noaudit2
  call rt_gc_free_audit
  .Lgc_sw_noaudit2:
  mov r10, [rbp-48]
  mov [rip + rt_gc_objs], r10
  mov rax, [rip + rt_gc_live]
  jmp rt_gc_sweep_end
  rt_gc_sweep_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_gc_append
rt_gc_append:
  .Lgc_ap_loop:
  movzx rax, byte ptr [rsi]
  test rax, rax
  jz .Lgc_ap_done
  mov byte ptr [rdi], al
  add rdi, 1
  add rsi, 1
  jmp .Lgc_ap_loop
  .Lgc_ap_done:
  mov rax, rdi
  ret
.globl rt_gc_trap_line
rt_gc_trap_line:
  mov rdx, rdi
  sub rdx, rsi
  mov rdi, 2
  mov rax, 1
  syscall
  ret
.globl rt_gc_hex
rt_gc_hex:
  mov r8, rdi
  mov rcx, 60
  .Lghex_find:
  mov rax, r8
  shr rax, cl
  and rax, 15
  test rax, rax
  jnz .Lghex_emit
  cmp rcx, 0
  je .Lghex_zero
  sub rcx, 4
  jmp .Lghex_find
  .Lghex_zero:
  mov byte ptr [rsi], 48
  add rsi, 1
  mov rax, rsi
  ret
  .Lghex_emit:
  lea r10, [rip + rt_data_gc_hex_digits]
  .Lghex_loop:
  mov rax, r8
  shr rax, cl
  and rax, 15
  movzx rax, byte ptr [r10+rax]
  mov byte ptr [rsi], al
  add rsi, 1
  sub rcx, 4
  cmp rcx, -4
  jne .Lghex_loop
  mov rax, rsi
  ret
.globl rt_gc_trap_bad
rt_gc_trap_bad:
  lea r14, [rip + rt_gc_bad_head]
  mov r10, [r14+8]
  cmp r10, 2
  je .Lgtb_free
  mov rdi, 16
  jmp .Lgtb_common
  .Lgtb_free:
  mov rdi, 17
  .Lgtb_common:
  lea rsi, [rip + rt_data_trap_site_gc]
  xor rdx, rdx
  xor rcx, rcx
  xor r8, r8
  jmp rt_gc_trap_report
.globl rt_gc_free_audit
rt_gc_free_audit:
  push rbp
  mov rbp, rsp
  sub rsp, 136
  mov qword ptr [rbp-8], 0
  xor r10, r10
  mov qword ptr [rbp-16], r10
  mov qword ptr [rbp-32], r10
  .Lgfa_class:
  mov r10, [rbp-16]
  cmp r10, 24
  jae .Lgfa_done
  cmp r10, 23
  je .Lgfa_huge
  mov r11, 16
  mov rcx, r10
  shl r11, cl
  mov qword ptr [rbp-40], r11
  lea r11, [rip + rt_free_tbl]
  shl r10, 3
  add r11, r10
  mov r11, [r11]
  jmp .Lgfa_have
  .Lgfa_huge:
  xor r11, r11
  mov qword ptr [rbp-40], r11
  lea r11, [rip + rt_huge_free]
  mov r11, [r11]
  .Lgfa_have:
  test r11, r11
  jz .Lgfa_next
  mov qword ptr [rbp-24], r11
  .Lgfa_node:
  mov r10, [rbp-32]
  add r10, 1
  mov qword ptr [rbp-32], r10
  cmp r10, 1048576
  ja .Lgfa_bad
  mov r11, [rbp-24]
  mov r10, r11
  and r10, 15
  test r10, r10
  jnz .Lgfa_bad
  mov qword ptr [rbp-56], r11
  mov r10, r11
  and r10, 15
  test r10, r10
  jnz .Lgfa_bad
  mov r8, [r11]
  mov qword ptr [rbp-48], r8
  mov r10, r8
  and r10, 2
  test r10, r10
  jz .Lgfa_bad
  mov r9, r8
  and r9, -16
  mov qword ptr [rbp-72], r9
  cmp r9, 16
  jb .Lgfa_bad
  mov r10, r9
  sub r10, 1
  and r10, r9
  test r10, r10
  jnz .Lgfa_bad
  mov r10, [rbp-16]
  cmp r10, 23
  je .Lgfa_huge_size
  mov r11, [rbp-40]
  cmp r9, r11
  jne .Lgfa_bad
  jmp .Lgfa_seg
  .Lgfa_huge_size:
  cmp r9, 67108864
  jbe .Lgfa_bad
  .Lgfa_seg:
  mov rdi, [rbp-56]
  call rt_seg_find
  test rax, rax
  jz .Lgfa_bad
  mov qword ptr [rbp-64], rax
  mov r10, [rax+8]
  mov r11, [rbp-56]
  mov r9, [rbp-72]
  add r11, r9
  cmp r11, r10
  ja .Lgfa_bad
  mov r10, [rbp-24]
  mov r10, [r10+8]
  test r10, r10
  jz .Lgfa_next
  mov qword ptr [rbp-24], r10
  jmp .Lgfa_node
  .Lgfa_next:
  mov r10, [rbp-16]
  add r10, 1
  mov qword ptr [rbp-16], r10
  jmp .Lgfa_class
  .Lgfa_done:
  jmp rt_gc_free_audit_end
  .Lgfa_bad:
  lea r14, [rip + rt_gc_bad_head]
  mov r10, [r14]
  add r10, 1
  mov qword ptr [r14], r10
  mov r10, 2
  mov qword ptr [r14+8], r10
  mov r10, [rbp-16]
  mov qword ptr [r14+48], r10
  xor r10, r10
  mov qword ptr [r14+16], r10
  mov r10, [rbp-48]
  mov qword ptr [r14+24], r10
  mov r10, [rbp-56]
  mov qword ptr [r14+32], r10
  mov r10, [rbp-64]
  mov qword ptr [r14+40], r10
  call rt_gc_trap_bad
  rt_gc_free_audit_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_gc_trap_report
rt_gc_trap_report:
  push rbp
  mov rbp, rsp
  sub rsp, 1168
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov rax, [rbp+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp]
  mov qword ptr [rbp-64], rax
  add rax, 16
  mov qword ptr [rbp-72], rax
  lea r12, [rbp-1160]
  mov r13, r12
  cmp qword ptr [rbp-16], 0
  je .Ltrap_head_impossible
  cmp qword ptr [rbp-16], 1
  je .Ltrap_head_oom
  cmp qword ptr [rbp-16], 2
  je .Ltrap_head_mem_limit
  cmp qword ptr [rbp-16], 3
  je .Ltrap_head_divzero
  cmp qword ptr [rbp-16], 4
  je .Ltrap_head_array_oob
  cmp qword ptr [rbp-16], 5
  je .Ltrap_head_unhandled
  cmp qword ptr [rbp-16], 6
  je .Ltrap_head_thread_limit
  cmp qword ptr [rbp-16], 7
  je .Ltrap_head_thread_table
  cmp qword ptr [rbp-16], 8
  je .Ltrap_head_join_after_detach
  cmp qword ptr [rbp-16], 9
  je .Ltrap_head_detach_after_join
  cmp qword ptr [rbp-16], 10
  je .Ltrap_head_thread_joining
  cmp qword ptr [rbp-16], 11
  je .Ltrap_head_path_long
  cmp qword ptr [rbp-16], 12
  je .Ltrap_head_rmtree_deep
  cmp qword ptr [rbp-16], 13
  je .Ltrap_head_assert
  cmp qword ptr [rbp-16], 14
  je .Ltrap_head_todo
  cmp qword ptr [rbp-16], 15
  je .Ltrap_head_fail
  cmp qword ptr [rbp-16], 16
  je .Ltrap_head_gc_bad_header
  cmp qword ptr [rbp-16], 17
  je .Ltrap_head_gc_free_list
  cmp qword ptr [rbp-16], 18
  je .Ltrap_head_gc_worker_wait
  cmp qword ptr [rbp-16], 19
  je .Ltrap_head_gc_park
  jmp .Ltrap_head_unknown
  .Ltrap_head_impossible:
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_msg_impossible]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_site
  .Ltrap_head_oom:
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_msg_oom]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_site
  .Ltrap_head_mem_limit:
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_msg_mem_limit]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_site
  .Ltrap_head_divzero:
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_msg_divzero]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_site
  .Ltrap_head_array_oob:
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_msg_array_oob]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_site
  .Ltrap_head_unhandled:
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_msg_unhandled]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_site
  .Ltrap_head_thread_limit:
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_msg_thread_limit]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_site
  .Ltrap_head_thread_table:
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_msg_thread_table]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_site
  .Ltrap_head_join_after_detach:
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_msg_join_after_detach]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_site
  .Ltrap_head_detach_after_join:
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_msg_detach_after_join]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_site
  .Ltrap_head_thread_joining:
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_msg_thread_joining]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_site
  .Ltrap_head_path_long:
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_msg_path_long]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_site
  .Ltrap_head_rmtree_deep:
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_msg_rmtree_deep]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_site
  .Ltrap_head_assert:
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_prefix_err]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_prefix_assert]
  call rt_gc_append
  mov r13, rax
  mov rsi, [rbp-32]
  mov rcx, [rsi]
  mov r11, 900
  cmp rcx, r11
  cmovae rcx, r11
  lea rsi, [rsi+8]
  mov rdi, r13
  rep movsb
  mov r13, rdi
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_nl]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_site
  .Ltrap_head_todo:
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_prefix_err]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_prefix_todo]
  call rt_gc_append
  mov r13, rax
  mov rsi, [rbp-32]
  mov rcx, [rsi]
  mov r11, 900
  cmp rcx, r11
  cmovae rcx, r11
  lea rsi, [rsi+8]
  mov rdi, r13
  rep movsb
  mov r13, rdi
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_nl]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_site
  .Ltrap_head_fail:
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_prefix_err]
  call rt_gc_append
  mov r13, rax
  mov rsi, [rbp-32]
  mov rcx, [rsi]
  mov r11, 900
  cmp rcx, r11
  cmovae rcx, r11
  lea rsi, [rsi+8]
  mov rdi, r13
  rep movsb
  mov r13, rdi
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_nl]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_site
  .Ltrap_head_gc_bad_header:
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_corrupt_header]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_site
  .Ltrap_head_gc_free_list:
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_corrupt_free]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_site
  .Ltrap_head_gc_worker_wait:
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_msg_gc_worker_wait]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_site
  .Ltrap_head_gc_park:
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_msg_gc_park]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_site
  .Ltrap_head_unknown:
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_msg_unknown_kind]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_site
  .Ltrap_site:
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_site]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, [rbp-24]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_nl]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  cmp qword ptr [rbp-16], 0
  je .Ltrap_fields_impossible
  cmp qword ptr [rbp-16], 1
  je .Ltrap_fields_oom
  cmp qword ptr [rbp-16], 2
  je .Ltrap_fields_mem_limit
  cmp qword ptr [rbp-16], 3
  je .Ltrap_fields_divzero
  cmp qword ptr [rbp-16], 4
  je .Ltrap_fields_array_oob
  cmp qword ptr [rbp-16], 5
  je .Ltrap_fields_unhandled
  cmp qword ptr [rbp-16], 6
  je .Ltrap_fields_thread_limit
  cmp qword ptr [rbp-16], 7
  je .Ltrap_fields_thread_table
  cmp qword ptr [rbp-16], 8
  je .Ltrap_fields_join_after_detach
  cmp qword ptr [rbp-16], 9
  je .Ltrap_fields_detach_after_join
  cmp qword ptr [rbp-16], 10
  je .Ltrap_fields_thread_joining
  cmp qword ptr [rbp-16], 11
  je .Ltrap_fields_path_long
  cmp qword ptr [rbp-16], 12
  je .Ltrap_fields_rmtree_deep
  cmp qword ptr [rbp-16], 13
  je .Ltrap_fields_assert
  cmp qword ptr [rbp-16], 14
  je .Ltrap_fields_todo
  cmp qword ptr [rbp-16], 15
  je .Ltrap_fields_fail
  cmp qword ptr [rbp-16], 16
  je .Ltrap_fields_gc_bad_header
  cmp qword ptr [rbp-16], 17
  je .Ltrap_fields_gc_free_list
  cmp qword ptr [rbp-16], 18
  je .Ltrap_fields_gc_worker_wait
  cmp qword ptr [rbp-16], 19
  je .Ltrap_fields_gc_park
  jmp .Ltrap_fields_unknown
  .Ltrap_fields_impossible:
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_tag]
  call rt_gc_append
  mov r13, rax
  mov r10, [rbp-32]
  cmp r10, -1
  je .Ltrap_imp_tag_none
  mov rdi, r10
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  jmp .Ltrap_imp_tag_done
  .Ltrap_imp_tag_none:
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_dash]
  call rt_gc_append
  mov r13, rax
  .Ltrap_imp_tag_done:
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_obj]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-40]
  mov rsi, r13
  call rt_gc_hex
  mov r13, rax
  mov r10, [rbp-40]
  cmp r10, 0
  je .Ltrap_imp_obj_none
  mov r11, r10
  and r11, 15
  cmp r11, 8
  jne .Ltrap_imp_obj_none
  mov r11, [rip + rt_heap_lo]
  cmp r10, r11
  jb .Ltrap_imp_obj_none
  mov r11, [rip + rt_heap_hi]
  test r11, r11
  jz .Ltrap_imp_obj_none
  cmp r10, r11
  jae .Ltrap_imp_obj_none
  mov r10, [r10-8]
  mov qword ptr [rbp-96], r10
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_header]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-96]
  mov rsi, r13
  call rt_gc_hex
  mov r13, rax
  mov r10, [rbp-96]
  and r10, -16
  mov qword ptr [rbp-112], r10
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_size]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-112]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov r10, [rbp-96]
  and r10, 15
  mov qword ptr [rbp-104], r10
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_flags]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-104]
  mov rsi, r13
  call rt_gc_hex
  mov r13, rax
  mov r10, [rbp-104]
  and r10, 2
  test r10, r10
  jz .Ltrap_imp_f_free
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_free_flag]
  call rt_gc_append
  mov r13, rax
  .Ltrap_imp_f_free:
  mov r10, [rbp-104]
  and r10, 8
  test r10, r10
  jz .Ltrap_imp_f_old
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_old_flag]
  call rt_gc_append
  mov r13, rax
  .Ltrap_imp_f_old:
  mov r10, [rbp-104]
  and r10, 1
  test r10, r10
  jz .Ltrap_imp_f_mark
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_mark_flag]
  call rt_gc_append
  mov r13, rax
  .Ltrap_imp_f_mark:
  mov r10, [rbp-104]
  and r10, 4
  test r10, r10
  jz .Ltrap_imp_f_leaf
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_leaf_flag]
  call rt_gc_append
  mov r13, rax
  .Ltrap_imp_f_leaf:
  jmp .Ltrap_imp_obj_done
  .Ltrap_imp_obj_none:
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_not_heap]
  call rt_gc_append
  mov r13, rax
  .Ltrap_imp_obj_done:
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_nl]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_tail
  .Ltrap_fields_oom:
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_field_requested]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-32]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_field_live]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-40]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_field_limit]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-48]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_nl]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_tail
  .Ltrap_fields_mem_limit:
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_field_live]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-32]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_field_limit]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-40]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_field_requested]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-48]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_nl]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_tail
  .Ltrap_fields_divzero:
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_field_lhs]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-32]
  mov rsi, r13
  call rt_gc_hex
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_field_rhs]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-40]
  mov rsi, r13
  call rt_gc_hex
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_nl]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_tail
  .Ltrap_fields_array_oob:
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_field_index]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-32]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_field_length]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-40]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_field_array]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-48]
  mov rsi, r13
  call rt_gc_hex
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_nl]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_tail
  .Ltrap_fields_unhandled:
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_field_effect_key]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-32]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_field_effect_name]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-40]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_nl]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_tail
  .Ltrap_fields_thread_limit:
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_field_limit]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-32]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_field_live]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-40]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_nl]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_tail
  .Ltrap_fields_thread_table:
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_field_slot]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-32]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_field_tcb]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-40]
  mov rsi, r13
  call rt_gc_hex
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_field_magic]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-48]
  mov rsi, r13
  call rt_gc_hex
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_nl]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_tail
  .Ltrap_fields_join_after_detach:
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_field_thread]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-32]
  mov rsi, r13
  call rt_gc_hex
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_field_state]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-40]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_nl]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_tail
  .Ltrap_fields_detach_after_join:
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_field_thread]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-32]
  mov rsi, r13
  call rt_gc_hex
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_field_state]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-40]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_nl]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_tail
  .Ltrap_fields_thread_joining:
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_field_thread]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-32]
  mov rsi, r13
  call rt_gc_hex
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_field_state]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-40]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_nl]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_tail
  .Ltrap_fields_path_long:
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_field_len]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-32]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_field_cap]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-40]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_nl]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_tail
  .Ltrap_fields_rmtree_deep:
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_field_path]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-32]
  mov rsi, r13
  call rt_gc_hex
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_field_stack_left]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-40]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_nl]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_tail
  .Ltrap_fields_assert:
  jmp .Ltrap_tail
  .Ltrap_fields_todo:
  jmp .Ltrap_tail
  .Ltrap_fields_fail:
  jmp .Ltrap_tail
  .Ltrap_fields_gc_bad_header:
  lea r14, [rip + rt_gc_bad_head]
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_field_class]
  call rt_gc_append
  mov r13, rax
  mov rdi, [r14+48]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_field_wid]
  call rt_gc_append
  mov r13, rax
  mov rdi, [r14+16]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_header]
  call rt_gc_append
  mov r13, rax
  mov rdi, [r14+24]
  mov rsi, r13
  call rt_gc_hex
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_blk]
  call rt_gc_append
  mov r13, rax
  mov rdi, [r14+32]
  mov rsi, r13
  call rt_gc_hex
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_nl]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_tail
  .Ltrap_fields_gc_free_list:
  lea r14, [rip + rt_gc_bad_head]
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_field_class]
  call rt_gc_append
  mov r13, rax
  mov rdi, [r14+48]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_field_wid]
  call rt_gc_append
  mov r13, rax
  mov rdi, [r14+16]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_header]
  call rt_gc_append
  mov r13, rax
  mov rdi, [r14+24]
  mov rsi, r13
  call rt_gc_hex
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_blk]
  call rt_gc_append
  mov r13, rax
  mov rdi, [r14+32]
  mov rsi, r13
  call rt_gc_hex
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_nl]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_tail
  .Ltrap_fields_gc_worker_wait:
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_field_wid]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-32]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_field_gen]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-40]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_field_ack]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-48]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_nl]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_tail
  .Ltrap_fields_gc_park:
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_field_slot]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-32]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_trap_field_tid]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-40]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_rsp]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-48]
  mov rsi, r13
  call rt_gc_hex
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_nl]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  jmp .Ltrap_tail
  .Ltrap_fields_unknown:
  jmp .Ltrap_tail
  .Ltrap_tail:
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_thread]
  call rt_gc_append
  mov r13, rax
  mov r10, qword ptr fs:[64]
  cmp r10, 1413697057
  jne .Ltrap_tid_none
  mov r10, qword ptr fs:[56]
  jmp .Ltrap_tid_done
  .Ltrap_tid_none:
  xor r10, r10
  .Ltrap_tid_done:
  mov qword ptr [rbp-80], r10
  mov rdi, [rbp-80]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_pc]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-56]
  mov rsi, r13
  call rt_gc_hex
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_rsp]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-72]
  mov rsi, r13
  call rt_gc_hex
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_rbp]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-64]
  mov rsi, r13
  call rt_gc_hex
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_nl]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_state]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rip + rt_gc_running]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_phase]
  call rt_gc_append
  mov r13, rax
  mov r10, [rip + rt_gc_running]
  test r10, r10
  jz .Ltrap_phase_idle
  mov r10, [rip + rt_gc_phase]
  test r10, r10
  jnz .Ltrap_phase_mark
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_phase_sweep]
  call rt_gc_append
  mov r13, rax
  jmp .Ltrap_phase_done
  .Ltrap_phase_idle:
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_phase_idle]
  call rt_gc_append
  mov r13, rax
  jmp .Ltrap_phase_done
  .Ltrap_phase_mark:
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_phase_mark]
  call rt_gc_append
  mov r13, rax
  .Ltrap_phase_done:
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_last]
  call rt_gc_append
  mov r13, rax
  mov r10, [rip + rt_gc_minor]
  test r10, r10
  jz .Ltrap_last_full
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_last_minor]
  call rt_gc_append
  mov r13, rax
  jmp .Ltrap_last_done
  .Ltrap_last_full:
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_last_full]
  call rt_gc_append
  mov r13, rax
  .Ltrap_last_done:
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_count_kv]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rip + rt_gc_count]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_workers_kv]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rip + rt_gc_workers]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_live_kv]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rip + rt_gc_live]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_mapped_kv]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rip + rt_heap_mapped]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  xor r10, r10
  mov r11, [rip + rt_segs]
  .Ltrap_seg_loop:
  test r11, r11
  jz .Ltrap_seg_done
  add r10, 1
  mov r11, [r11]
  cmp r10, 1048576
  jb .Ltrap_seg_loop
  .Ltrap_seg_done:
  mov qword ptr [rbp-88], r10
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_segs_kv]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-88]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_threads_kv]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rip + rt_live_threads]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_parked_kv]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rip + rt_parked_threads]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_nl]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  lea r14, [rip + rt_gc_bad_head]
  mov r11, [r14]
  test r11, r11
  jz .Ltrap_no_bad
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_bad]
  call rt_gc_append
  mov r13, rax
  mov rdi, [r14+8]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_bad_count]
  call rt_gc_append
  mov r13, rax
  mov rdi, [r14]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_bad_class]
  call rt_gc_append
  mov r13, rax
  mov rdi, [r14+48]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_bad_wid]
  call rt_gc_append
  mov r13, rax
  mov rdi, [r14+16]
  mov rsi, r13
  call rt_u64_to_dec
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_header]
  call rt_gc_append
  mov r13, rax
  mov rdi, [r14+24]
  mov rsi, r13
  call rt_gc_hex
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_blk]
  call rt_gc_append
  mov r13, rax
  mov rdi, [r14+32]
  mov rsi, r13
  call rt_gc_hex
  mov r13, rax
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_nl]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  .Ltrap_no_bad:
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_trace]
  call rt_gc_append
  mov r13, rax
  mov r10, qword ptr fs:[64]
  cmp r10, 1413697057
  jne .Ltrap_tr_na
  mov r10, qword ptr fs:[8]
  test r10, r10
  jz .Ltrap_tr_na
  mov qword ptr [rbp-120], r10
  mov r10, [rbp-64]
  mov qword ptr [rbp-96], r10
  xor r10, r10
  mov qword ptr [rbp-104], r10
  .Ltrap_tr_loop:
  mov r10, [rbp-96]
  test r10, r10
  jz .Ltrap_tr_done
  cmp r10, rsp
  jbe .Ltrap_tr_done
  cmp r10, [rbp-120]
  jae .Ltrap_tr_done
  mov r11, r10
  and r11, 7
  test r11, r11
  jnz .Ltrap_tr_done
  mov r11, [r10+8]
  test r11, r11
  jz .Ltrap_tr_done
  mov qword ptr [rbp-128], r11
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_space]
  call rt_gc_append
  mov r13, rax
  mov rdi, [rbp-128]
  mov rsi, r13
  call rt_gc_hex
  mov r13, rax
  mov r10, [rbp-96]
  mov r10, [r10]
  mov qword ptr [rbp-96], r10
  mov r10, [rbp-104]
  add r10, 1
  mov qword ptr [rbp-104], r10
  cmp r10, 8
  jb .Ltrap_tr_loop
  jmp .Ltrap_tr_done
  .Ltrap_tr_na:
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_trace_na]
  call rt_gc_append
  mov r13, rax
  .Ltrap_tr_done:
  mov rdi, r13
  lea rsi, [rip + rt_data_gc_nl]
  call rt_gc_append
  mov r13, rax
  mov rdi, r13
  mov rsi, r12
  call rt_gc_trap_line
  mov r13, r12
  mov rax, 231
  mov rdi, 2
  syscall
  rt_gc_trap_report_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_obs_write
rt_obs_write:
  push rbp
  mov rbp, rsp
  sub rsp, 24
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  call rt_block_begin_if_parallel
  mov rdx, rdi
  lea rsi, [rip + rt_obs_state_line]
  sub rdx, rsi
  cmp rdx, 0
  jle .Lrt_obs_wr_done
  mov qword ptr [rbp-24], rdx
  call rt_obs_bytes_limit
  mov rcx, [rip + rt_obs_state_bytes]
  add rcx, [rbp-24]
  cmp rcx, rax
  ja .Lrt_obs_wr_trunc
  mov [rip + rt_obs_state_bytes], rcx
  mov rdi, [rip + rt_obs_state_fd]
  sub rdi, 2
  lea rsi, [rip + rt_obs_state_line]
  mov rdx, [rbp-24]
  mov rax, 1
  syscall
  jmp .Lrt_obs_wr_done
  .Lrt_obs_wr_trunc:
  mov [rip + rt_obs_state_bytes], rax
  mov rax, [rip + rt_obs_state_trunc]
  test rax, rax
  jnz .Lrt_obs_wr_done
  mov rcx, 1
  mov [rip + rt_obs_state_trunc], rcx
  mov rdi, [rip + rt_obs_state_fd]
  sub rdi, 2
  lea rsi, [rip + rt_data_obs_x46_trunc_x46_line]
  mov rdx, 91
  mov rax, 1
  syscall
  .Lrt_obs_wr_done:
  call rt_block_end_if_parallel
  mov rax, 0
  rt_obs_write_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_obs_esc
rt_obs_esc:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  .Lrt_esc_loop:
  test rcx, rcx
  jz .Lrt_esc_done
  mov r8, rsi
  add r8, 8
  cmp r8, rdx
  jge .Lrt_esc_done
  movzx rax, byte ptr [rdi]
  cmp rax, 34
  je .Lrt_esc_quote
  cmp rax, 92
  je .Lrt_esc_slash
  cmp rax, 10
  je .Lrt_esc_nl
  cmp rax, 13
  je .Lrt_esc_cr
  cmp rax, 9
  je .Lrt_esc_tab
  cmp rax, 32
  jl .Lrt_esc_ctrl
  mov byte ptr [rsi], al
  add rsi, 1
  jmp .Lrt_esc_next
  .Lrt_esc_quote:
  mov byte ptr [rsi], 92
  mov byte ptr [rsi+1], 34
  add rsi, 2
  jmp .Lrt_esc_next
  .Lrt_esc_slash:
  mov byte ptr [rsi], 92
  mov byte ptr [rsi+1], 92
  add rsi, 2
  jmp .Lrt_esc_next
  .Lrt_esc_nl:
  mov byte ptr [rsi], 92
  mov byte ptr [rsi+1], 110
  add rsi, 2
  jmp .Lrt_esc_next
  .Lrt_esc_cr:
  mov byte ptr [rsi], 92
  mov byte ptr [rsi+1], 114
  add rsi, 2
  jmp .Lrt_esc_next
  .Lrt_esc_tab:
  mov byte ptr [rsi], 92
  mov byte ptr [rsi+1], 116
  add rsi, 2
  jmp .Lrt_esc_next
  .Lrt_esc_ctrl:
  mov r8, rax
  shr r8, 4
  and r8, 15
  and rax, 15
  lea r9, [rip + rt_data_obs_x46_hex]
  mov byte ptr [rsi], 92
  mov byte ptr [rsi+1], 117
  mov byte ptr [rsi+2], 48
  mov byte ptr [rsi+3], 48
  movzx r8, byte ptr [r9+r8]
  mov byte ptr [rsi+4], r8b
  movzx r8, byte ptr [r9+rax]
  mov byte ptr [rsi+5], r8b
  add rsi, 6
  jmp .Lrt_esc_next
  .Lrt_esc_next:
  add rdi, 1
  sub rcx, 1
  jmp .Lrt_esc_loop
  .Lrt_esc_done:
  mov rax, rsi
  rt_obs_esc_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_obs_name_put
rt_obs_name_put:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov rcx, [rdi]
  lea rdi, [rdi+8]
  mov rsi, [rbp-16]
  lea rdx, [rip + rt_obs_state_line]
  add rdx, 4096
  call rt_obs_esc
  rt_obs_name_put_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_obs_level
rt_obs_level:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_obs_state_level]
  test rax, rax
  jnz .Lrt_obs_lv_cached
  lea rdi, [rip + rt_data_obs_x46_env_x46_level]
  call rt_env_lookup
  test rax, rax
  jz .Lrt_obs_lv_off
  mov rdi, rax
  call rt_parse_u64
  test rdx, rdx
  jz .Lrt_obs_lv_off
  cmp rax, 3
  jle .Lrt_obs_lv_store
  mov rax, 3
  jmp .Lrt_obs_lv_store
  .Lrt_obs_lv_off:
  xor rax, rax
  .Lrt_obs_lv_store:
  mov rcx, rax
  add rcx, 1
  mov [rip + rt_obs_state_level], rcx
  mov qword ptr [rbp-16], rax
  mov rax, 39
  syscall
  mov [rip + rt_obs_state_pid], rax
  mov rax, [rbp-16]
  jmp rt_obs_level_end
  .Lrt_obs_lv_cached:
  sub rax, 1
  rt_obs_level_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_obs_path
rt_obs_path:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  lea rdi, [rip + rt_data_obs_x46_env_x46_file]
  call rt_env_lookup
  test rax, rax
  jz .Lrt_obs_path_dir
  mov rdi, rax
  lea rsi, [rip + rt_obs_state_path]
  mov rdx, 4095
  call rt_c_strcpy
  lea rax, [rip + rt_obs_state_path]
  jmp rt_obs_path_end
  .Lrt_obs_path_dir:
  lea rdi, [rip + rt_data_obs_x46_env_x46_dir]
  call rt_env_lookup
  test rax, rax
  jz .Lrt_obs_path_none
  mov qword ptr [rbp-16], rax
  mov rdi, -100
  mov rsi, rax
  mov rdx, 493
  mov rax, 258
  syscall
  mov rdi, [rbp-16]
  lea rsi, [rip + rt_obs_state_path]
  mov rdx, 4095
  call rt_c_strcpy
  mov qword ptr [rbp-16], rax
  lea rdi, [rip + rt_data_obs_x46_slash_x46_vuna]
  mov rsi, [rbp-16]
  mov rdx, 4095
  call rt_c_strcpy
  mov qword ptr [rbp-16], rax
  mov rdi, [rip + rt_obs_state_pid]
  mov rsi, [rbp-16]
  call rt_u64_to_dec
  mov rsi, rax
  lea rdi, [rip + rt_data_obs_x46_jsonl]
  mov rdx, 4095
  call rt_c_strcpy
  lea rax, [rip + rt_obs_state_path]
  jmp rt_obs_path_end
  .Lrt_obs_path_none:
  mov rax, 0
  rt_obs_path_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_obs_meta
rt_obs_meta:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  lea rdi, [rip + rt_data_obs_x46_meta_x46_head]
  lea rsi, [rip + rt_obs_state_line]
  mov rdx, 4096
  call rt_c_strcpy
  mov rdi, [rip + rt_obs_state_pid]
  mov rsi, rax
  call rt_u64_to_dec
  mov qword ptr [rbp-16], rax
  lea rdi, [rip + rt_data_obs_x46_tid]
  mov rsi, [rbp-16]
  mov rdx, 4096
  call rt_c_strcpy
  mov rdi, 0
  mov rsi, rax
  call rt_u64_to_dec
  mov qword ptr [rbp-16], rax
  lea rdi, [rip + rt_data_obs_x46_meta_x46_args]
  mov rsi, [rbp-16]
  mov rdx, 4096
  call rt_c_strcpy
  mov rdi, [rip + rt_obs_state_level]
  sub rdi, 1
  mov rsi, rax
  call rt_u64_to_dec
  mov qword ptr [rbp-16], rax
  lea rdi, [rip + rt_data_obs_x46_meta_x46_end]
  mov rsi, [rbp-16]
  mov rdx, 4096
  call rt_c_strcpy
  mov rdi, rax
  call rt_obs_write
  mov rax, 0
  rt_obs_meta_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_obs_sink
rt_obs_sink:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  call rt_obs_level
  test rax, rax
  jz .Lrt_obs_sink_zero
  mov rax, [rip + rt_obs_state_fd]
  test rax, rax
  jnz .Lrt_obs_sink_cached
  call rt_obs_path
  test rax, rax
  jz .Lrt_obs_sink_off
  mov rsi, rax
  mov rdi, -100
  mov rdx, 525377
  mov r10, 438
  mov rax, 257
  syscall
  cmp rax, 0
  jl .Lrt_obs_sink_off
  mov rcx, rax
  add rcx, 2
  mov [rip + rt_obs_state_fd], rcx
  call rt_obs_meta
  mov rax, [rip + rt_obs_state_fd]
  sub rax, 2
  jmp rt_obs_sink_end
  .Lrt_obs_sink_off:
  mov rcx, 1
  mov [rip + rt_obs_state_fd], rcx
  mov rax, 0
  jmp rt_obs_sink_end
  .Lrt_obs_sink_cached:
  sub rax, 2
  cmp rax, 0
  jge .Lrt_obs_sink_done
  xor rax, rax
  .Lrt_obs_sink_done:
  jmp rt_obs_sink_end
  .Lrt_obs_sink_zero:
  xor rax, rax
  rt_obs_sink_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_obs_mark
rt_obs_mark:
  push rbp
  mov rbp, rsp
  sub rsp, 24
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  call rt_obs_sink
  test rax, rax
  jz .Lrt_obs_mark_zero
  lea rdi, [rip + rt_data_obs_x46_mark_x46_head]
  lea rsi, [rip + rt_obs_state_line]
  mov rdx, 4096
  call rt_c_strcpy
  mov qword ptr [rbp-24], rax
  call rt_now_us
  mov rdi, rax
  mov rsi, [rbp-24]
  call rt_u64_to_dec
  mov qword ptr [rbp-24], rax
  lea rdi, [rip + rt_data_obs_x46_pid]
  mov rsi, [rbp-24]
  mov rdx, 4096
  call rt_c_strcpy
  mov qword ptr [rbp-24], rax
  mov rdi, [rip + rt_obs_state_pid]
  mov rsi, [rbp-24]
  call rt_u64_to_dec
  mov qword ptr [rbp-24], rax
  lea rdi, [rip + rt_data_obs_x46_tid]
  mov rsi, [rbp-24]
  mov rdx, 4096
  call rt_c_strcpy
  mov qword ptr [rbp-24], rax
  mov rdi, qword ptr fs:[56]
  mov rsi, [rbp-24]
  call rt_u64_to_dec
  mov qword ptr [rbp-24], rax
  lea rdi, [rip + rt_data_obs_x46_name]
  mov rsi, [rbp-24]
  mov rdx, 4096
  call rt_c_strcpy
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call rt_obs_name_put
  mov qword ptr [rbp-24], rax
  lea rdi, [rip + rt_data_obs_x46_mark_x46_cat]
  mov rsi, [rbp-24]
  mov rdx, 4096
  call rt_c_strcpy
  mov rdi, rax
  call rt_obs_write
  mov rax, 0
  jmp rt_obs_mark_end
  .Lrt_obs_mark_zero:
  mov rax, 0
  rt_obs_mark_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_obs_counter
rt_obs_counter:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-32], rsi
  call rt_obs_sink
  test rax, rax
  jz .Lrt_obs_cnt_zero
  lea rdi, [rip + rt_data_obs_x46_counter_x46_head]
  lea rsi, [rip + rt_obs_state_line]
  mov rdx, 4096
  call rt_c_strcpy
  mov qword ptr [rbp-24], rax
  call rt_now_us
  mov rdi, rax
  mov rsi, [rbp-24]
  call rt_u64_to_dec
  mov qword ptr [rbp-24], rax
  lea rdi, [rip + rt_data_obs_x46_pid]
  mov rsi, [rbp-24]
  mov rdx, 4096
  call rt_c_strcpy
  mov qword ptr [rbp-24], rax
  mov rdi, [rip + rt_obs_state_pid]
  mov rsi, [rbp-24]
  call rt_u64_to_dec
  mov qword ptr [rbp-24], rax
  lea rdi, [rip + rt_data_obs_x46_tid]
  mov rsi, [rbp-24]
  mov rdx, 4096
  call rt_c_strcpy
  mov qword ptr [rbp-24], rax
  mov rdi, qword ptr fs:[56]
  mov rsi, [rbp-24]
  call rt_u64_to_dec
  mov qword ptr [rbp-24], rax
  lea rdi, [rip + rt_data_obs_x46_name]
  mov rsi, [rbp-24]
  mov rdx, 4096
  call rt_c_strcpy
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call rt_obs_name_put
  mov qword ptr [rbp-24], rax
  lea rdi, [rip + rt_data_obs_x46_counter_x46_cat]
  mov rsi, [rbp-24]
  mov rdx, 4096
  call rt_c_strcpy
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-24]
  call rt_u64_to_dec
  mov qword ptr [rbp-24], rax
  lea rdi, [rip + rt_data_obs_x46_counter_x46_end]
  mov rsi, [rbp-24]
  mov rdx, 4096
  call rt_c_strcpy
  mov rdi, rax
  call rt_obs_write
  mov rax, 0
  jmp rt_obs_counter_end
  .Lrt_obs_cnt_zero:
  mov rax, 0
  rt_obs_counter_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_obs_span_begin
rt_obs_span_begin:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  call rt_obs_sink
  test rax, rax
  jz .Lrt_obs_sb_zero
  call rt_now_us
  mov qword ptr [rbp-32], rax
  mov rcx, [rip + rt_obs_state_seq]
  mov r8, rcx
  and r8, 255
  shl r8, 5
  lea r9, [rip + rt_obs_state_spans]
  add r9, r8
  mov r10, [rbp-32]
  mov qword ptr [r9], r10
  mov r10, [rbp-16]
  mov qword ptr [r9+8], r10
  mov r10, [rbp-24]
  mov qword ptr [r9+16], r10
  mov r10, 0
  mov qword ptr [r9+24], r10
  mov rax, rcx
  add rax, 1
  mov [rip + rt_obs_state_seq], rax
  jmp rt_obs_span_begin_end
  .Lrt_obs_sb_zero:
  mov rax, 0
  rt_obs_span_begin_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_obs_span_end
rt_obs_span_end:
  push rbp
  mov rbp, rsp
  sub rsp, 56
  mov qword ptr [rbp-8], 0
  cmp rdi, 0
  je .Lrt_obs_se_zero
  mov r8, rdi
  sub r8, 1
  mov [rip + rt_obs_state_seq], r8
  and r8, 255
  shl r8, 5
  lea r9, [rip + rt_obs_state_spans]
  add r9, r8
  mov r10, [r9+8]
  mov qword ptr [rbp-24], r10
  mov r10, [r9+16]
  mov qword ptr [rbp-32], r10
  mov r10, [r9]
  mov qword ptr [rbp-40], r10
  mov r10, [r9+24]
  mov qword ptr [rbp-56], r10
  call rt_now_us
  mov rcx, rax
  sub rcx, [rbp-40]
  cmp rcx, 0
  jge .Lrt_obs_se_dur
  xor rcx, rcx
  .Lrt_obs_se_dur:
  mov qword ptr [rbp-48], rcx
  lea rdi, [rip + rt_data_obs_x46_span_x46_head]
  lea rsi, [rip + rt_obs_state_line]
  mov rdx, 4096
  call rt_c_strcpy
  mov qword ptr [rbp-16], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-16]
  call rt_u64_to_dec
  mov qword ptr [rbp-16], rax
  lea rdi, [rip + rt_data_obs_x46_pid]
  mov rsi, [rbp-16]
  mov rdx, 4096
  call rt_c_strcpy
  mov qword ptr [rbp-16], rax
  mov rdi, [rip + rt_obs_state_pid]
  mov rsi, [rbp-16]
  call rt_u64_to_dec
  mov qword ptr [rbp-16], rax
  lea rdi, [rip + rt_data_obs_x46_tid]
  mov rsi, [rbp-16]
  mov rdx, 4096
  call rt_c_strcpy
  mov qword ptr [rbp-16], rax
  mov rdi, qword ptr fs:[56]
  mov rsi, [rbp-16]
  call rt_u64_to_dec
  mov qword ptr [rbp-16], rax
  lea rdi, [rip + rt_data_obs_x46_name]
  mov rsi, [rbp-16]
  mov rdx, 4096
  call rt_c_strcpy
  mov qword ptr [rbp-16], rax
  mov rdi, [rbp-24]
  call rt_obs_name_put
  mov qword ptr [rbp-16], rax
  lea rdi, [rip + rt_data_obs_x46_cat]
  mov rsi, [rbp-16]
  mov rdx, 4096
  call rt_c_strcpy
  mov qword ptr [rbp-16], rax
  mov rdi, [rbp-32]
  call rt_obs_name_put
  mov qword ptr [rbp-16], rax
  lea rdi, [rip + rt_data_obs_x46_dur]
  mov rsi, [rbp-16]
  mov rdx, 4096
  call rt_c_strcpy
  mov qword ptr [rbp-16], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-16]
  call rt_u64_to_dec
  mov qword ptr [rbp-16], rax
  cmp qword ptr [rbp-56], 0
  je .Lrt_obs_se_nolab
  lea rdi, [rip + rt_data_obs_x46_lab_x46_args]
  mov rsi, [rbp-16]
  mov rdx, 4096
  call rt_c_strcpy
  mov qword ptr [rbp-16], rax
  mov rdi, [rbp-56]
  call rt_obs_name_put
  mov qword ptr [rbp-16], rax
  lea rdi, [rip + rt_data_obs_x46_lab_x46_end]
  mov rsi, [rbp-16]
  mov rdx, 4096
  call rt_c_strcpy
  mov rdi, rax
  call rt_obs_write
  mov rax, 0
  jmp rt_obs_span_end_end
  .Lrt_obs_se_nolab:
  lea rdi, [rip + rt_data_obs_x46_span_x46_end]
  mov rsi, [rbp-16]
  mov rdx, 4096
  call rt_c_strcpy
  mov rdi, rax
  call rt_obs_write
  mov rax, 0
  jmp rt_obs_span_end_end
  .Lrt_obs_se_zero:
  mov rax, 0
  rt_obs_span_end_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_obs_span_run
rt_obs_span_run:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdx
  mov qword ptr [rbp-24], rdi
  mov qword ptr [rbp-32], rsi
  call rt_obs_level
  test rax, rax
  jz .Lrt_obs_sp_call
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call rt_obs_span_begin
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  xor rsi, rsi
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call rt_obs_span_end
  mov rax, [rbp-48]
  jmp rt_obs_span_run_end
  .Lrt_obs_sp_call:
  mov rdi, [rbp-16]
  xor rsi, rsi
  mov r11, [rdi]
  call r11
  jmp rt_obs_span_run_end
  rt_obs_span_run_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_obs_span_lab_run
rt_obs_span_lab_run:
  push rbp
  mov rbp, rsp
  sub rsp, 56
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rcx
  mov qword ptr [rbp-24], rdi
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  call rt_obs_level
  test rax, rax
  jz .Lrt_obs_spl_call
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call rt_obs_span_begin
  mov qword ptr [rbp-48], rax
  cmp rax, 0
  je .Lrt_obs_spl_no_lab
  mov r8, rax
  sub r8, 1
  and r8, 255
  shl r8, 5
  lea r9, [rip + rt_obs_state_spans]
  add r9, r8
  mov r10, [rbp-40]
  mov qword ptr [r9+24], r10
  .Lrt_obs_spl_no_lab:
  mov rdi, [rbp-16]
  xor rsi, rsi
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call rt_obs_span_end
  mov rax, [rbp-56]
  jmp rt_obs_span_lab_run_end
  .Lrt_obs_spl_call:
  mov rdi, [rbp-16]
  xor rsi, rsi
  mov r11, [rdi]
  call r11
  jmp rt_obs_span_lab_run_end
  rt_obs_span_lab_run_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_obs_hex
rt_obs_hex:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov byte ptr [rsi], 48
  mov byte ptr [rsi+1], 120
  add rsi, 2
  mov rcx, 44
  lea r8, [rip + rt_data_obs_x46_hex]
  .Lrt_obs_hex_loop:
  mov rax, rdi
  shr rax, cl
  and rax, 15
  movzx r9, byte ptr [r8+rax]
  mov byte ptr [rsi], r9b
  add rsi, 1
  sub rcx, 4
  jge .Lrt_obs_hex_loop
  mov rax, rsi
  rt_obs_hex_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_obs_stack_fill
rt_obs_stack_fill:
  push rbp
  mov rbp, rsp
  sub rsp, 56
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rdx
  mov qword ptr [rbp-32], rcx
  mov qword ptr [rdi], rsi
  mov r9, 1
  mov qword ptr [rbp-40], r9
  xor r9, r9
  mov qword ptr [rbp-56], r9
  mov r8, [rbp-24]
  .Lrt_obs_sf_loop:
  mov r9, [rbp-56]
  cmp r9, 32
  jge .Lrt_obs_sf_done
  mov r9, [rbp-40]
  cmp r9, 16
  jge .Lrt_obs_sf_done
  test r8, r8
  jz .Lrt_obs_sf_done
  mov r10, [rbp-32]
  cmp r8, r10
  jl .Lrt_obs_sf_done
  mov r11, r8
  sub r11, r10
  cmp r11, 8388608
  ja .Lrt_obs_sf_done
  mov r11, r8
  and r11, 7
  test r11, r11
  jnz .Lrt_obs_sf_done
  mov r9, [rbp-56]
  add r9, 1
  mov qword ptr [rbp-56], r9
  mov r11, [r8+8]
  test r11, r11
  jz .Lrt_obs_sf_skip
  sub r11, 1
  mov r9, [rbp-40]
  mov r10, [rbp-16]
  mov rcx, r9
  shl rcx, 3
  mov qword ptr [r10+rcx], r11
  add r9, 1
  mov qword ptr [rbp-40], r9
  .Lrt_obs_sf_skip:
  mov r8, [r8]
  jmp .Lrt_obs_sf_loop
  .Lrt_obs_sf_done:
  mov r9, [rbp-40]
  mov r10, [rbp-16]
  mov qword ptr [r10+128], r9
  mov rax, r9
  rt_obs_stack_fill_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_obs_sample_emit
rt_obs_sample_emit:
  push rbp
  mov rbp, rsp
  sub rsp, 72
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], 0
  .Lrt_obs_sme_loop:
  lea rdi, [rip + rt_data_obs_x46_mark_x46_head]
  lea rsi, [rip + rt_obs_state_line]
  mov rdx, 4096
  call rt_c_strcpy
  mov qword ptr [rbp-56], rax
  call rt_now_us
  mov rdi, rax
  mov rsi, [rbp-56]
  call rt_u64_to_dec
  mov qword ptr [rbp-56], rax
  lea rdi, [rip + rt_data_obs_x46_pid]
  mov rsi, [rbp-56]
  mov rdx, 4096
  call rt_c_strcpy
  mov qword ptr [rbp-56], rax
  mov rdi, [rip + rt_obs_state_pid]
  mov rsi, [rbp-56]
  call rt_u64_to_dec
  mov qword ptr [rbp-56], rax
  lea rdi, [rip + rt_data_obs_x46_tid]
  mov rsi, [rbp-56]
  mov rdx, 4096
  call rt_c_strcpy
  mov qword ptr [rbp-56], rax
  mov rdi, qword ptr fs:[56]
  mov rsi, [rbp-56]
  call rt_u64_to_dec
  mov qword ptr [rbp-56], rax
  mov r8, [rbp-40]
  cmp r8, [rbp-24]
  jge .Lrt_obs_sme_done
  mov r10, r8
  shl r10, 7
  mov r11, r8
  shl r11, 4
  add r10, r11
  mov r9, [rbp-16]
  add r9, r10
  mov qword ptr [rbp-48], r9
  mov rdi, [rbp-32]
  mov rsi, [rbp-56]
  mov rdx, 4096
  call rt_c_strcpy
  mov qword ptr [rbp-56], rax
  mov r9, [rbp-48]
  mov r9, [r9+128]
  cmp r9, 16
  jle .Lrt_obs_sme_depth_ok
  mov r9, 16
  .Lrt_obs_sme_depth_ok:
  mov qword ptr [rbp-64], r9
  mov qword ptr [rbp-72], 0
  .Lrt_obs_sme_frame:
  mov r8, [rbp-72]
  cmp r8, [rbp-64]
  jge .Lrt_obs_sme_after
  cmp r8, 0
  je .Lrt_obs_sme_nocomma
  mov rsi, [rbp-56]
  mov byte ptr [rsi], 34
  mov byte ptr [rsi+1], 44
  mov byte ptr [rsi+2], 34
  add rsi, 3
  mov qword ptr [rbp-56], rsi
  .Lrt_obs_sme_nocomma:
  mov r9, [rbp-48]
  mov r8, [rbp-72]
  shl r8, 3
  mov rdi, [r9+r8]
  mov rsi, [rbp-56]
  call rt_obs_hex
  mov qword ptr [rbp-56], rax
  mov r8, [rbp-72]
  add r8, 1
  mov qword ptr [rbp-72], r8
  jmp .Lrt_obs_sme_frame
  .Lrt_obs_sme_after:
  lea rdi, [rip + rt_data_obs_x46_sample_x46_mid]
  mov rsi, [rbp-56]
  mov rdx, 4096
  call rt_c_strcpy
  mov qword ptr [rbp-56], rax
  mov r9, [rbp-48]
  mov rdi, [r9+136]
  mov rsi, [rbp-56]
  call rt_u64_to_dec
  mov qword ptr [rbp-56], rax
  lea rdi, [rip + rt_data_obs_x46_sample_x46_end]
  mov rsi, [rbp-56]
  mov rdx, 4096
  call rt_c_strcpy
  mov rdi, rax
  call rt_obs_write
  mov r8, [rbp-40]
  add r8, 1
  mov qword ptr [rbp-40], r8
  jmp .Lrt_obs_sme_loop
  .Lrt_obs_sme_done:
  xor rax, rax
  rt_obs_sample_emit_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_obs_sample_counter
rt_obs_sample_counter:
  push rbp
  mov rbp, rsp
  sub rsp, 40
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  lea rdi, [rip + rt_data_obs_x46_counter_x46_head]
  lea rsi, [rip + rt_obs_state_line]
  mov rdx, 4096
  call rt_c_strcpy
  mov qword ptr [rbp-32], rax
  call rt_now_us
  mov rdi, rax
  mov rsi, [rbp-32]
  call rt_u64_to_dec
  mov qword ptr [rbp-32], rax
  lea rdi, [rip + rt_data_obs_x46_pid]
  mov rsi, [rbp-32]
  mov rdx, 4096
  call rt_c_strcpy
  mov qword ptr [rbp-32], rax
  mov rdi, [rip + rt_obs_state_pid]
  mov rsi, [rbp-32]
  call rt_u64_to_dec
  mov qword ptr [rbp-32], rax
  lea rdi, [rip + rt_data_obs_x46_tid]
  mov rsi, [rbp-32]
  mov rdx, 4096
  call rt_c_strcpy
  mov qword ptr [rbp-32], rax
  mov rdi, qword ptr fs:[56]
  mov rsi, [rbp-32]
  call rt_u64_to_dec
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  mov rdx, 4096
  call rt_c_strcpy
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call rt_u64_to_dec
  mov qword ptr [rbp-32], rax
  lea rdi, [rip + rt_data_obs_x46_counter_x46_end]
  mov rsi, [rbp-32]
  mov rdx, 4096
  call rt_c_strcpy
  mov rdi, rax
  call rt_obs_write
  xor rax, rax
  rt_obs_sample_counter_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_obs_sigprof
rt_obs_sigprof:
  mov rax, [rip + rt_obs_state_sample_on]
  test rax, rax
  jz .Lrt_obs_sig_done
  mov r8, rdx
  mov rax, [rip + rt_obs_state_sample_seen]
  .Lrt_obs_sig_retry:
  mov r9, rax
  add r9, 1
  lock cmpxchg qword ptr [rip + rt_obs_state_sample_seen], r9
  jne .Lrt_obs_sig_retry
  mov r10, rax
  and r10, 4095
  mov r11, r10
  shl r11, 7
  mov rcx, r10
  shl rcx, 4
  add r11, rcx
  lea r9, [rip + rt_obs_state_sample_ring]
  add r9, r11
  mov r12, qword ptr fs:[56]
  mov r13, r9
  mov rdi, r9
  mov rsi, [r8+168]
  mov rdx, [r8+120]
  mov rcx, [r8+160]
  call rt_obs_stack_fill
  mov qword ptr [r13+136], r12
  .Lrt_obs_sig_done:
  ret
.globl rt_obs_mem_tick
rt_obs_mem_tick:
  push rbp
  mov rbp, rsp
  sub rsp, 72
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_obs_state_sample_mem]
  test rax, rax
  jz .Lrt_obs_mt_zero
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov rax, [rip + rt_obs_state_mem_seen]
  .Lrt_obs_mt_retry:
  mov r9, rax
  add r9, [rbp-16]
  lock cmpxchg qword ptr [rip + rt_obs_state_mem_seen], r9
  jne .Lrt_obs_mt_retry
  mov r8, rax
  shr r8, 16
  mov r10, r9
  shr r10, 16
  cmp r8, r10
  je .Lrt_obs_mt_zero
  and r8, 4095
  mov r11, r8
  shl r11, 7
  mov r10, r8
  shl r10, 4
  add r11, r10
  lea r9, [rip + rt_obs_state_mem_ring]
  add r9, r11
  mov qword ptr [rbp-48], r9
  mov rsi, [rbp-24]
  sub rsi, 1
  mov rdi, r9
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  call rt_obs_stack_fill
  mov r9, [rbp-48]
  mov r10, qword ptr fs:[56]
  mov qword ptr [r9+136], r10
  .Lrt_obs_mt_zero:
  xor rax, rax
  rt_obs_mem_tick_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_obs_sample_start
rt_obs_sample_start:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  call rt_obs_sink
  test rax, rax
  jz .Lrt_obs_ss_zero
  mov r8, 0
  mov r9, 1
  mov rdi, [rbp-16]
  mov rcx, [rdi]
  test rcx, rcx
  jz .Lrt_obs_ss_env
  cmp rcx, 3
  jne .Lrt_obs_ss_check_both
  movzx rax, byte ptr [rdi+8]
  cmp rax, 109
  jne .Lrt_obs_ss_both
  movzx rax, byte ptr [rdi+9]
  cmp rax, 101
  jne .Lrt_obs_ss_both
  movzx rax, byte ptr [rdi+10]
  cmp rax, 109
  jne .Lrt_obs_ss_both
  jmp .Lrt_obs_ss_mem_only
  .Lrt_obs_ss_check_both:
  cmp rcx, 4
  jne .Lrt_obs_ss_both
  movzx rax, byte ptr [rdi+8]
  cmp rax, 98
  jne .Lrt_obs_ss_both
  movzx rax, byte ptr [rdi+9]
  cmp rax, 111
  jne .Lrt_obs_ss_both
  movzx rax, byte ptr [rdi+10]
  cmp rax, 116
  jne .Lrt_obs_ss_both
  movzx rax, byte ptr [rdi+11]
  cmp rax, 104
  jne .Lrt_obs_ss_both
  mov r8, 1
  mov r9, 1
  jmp .Lrt_obs_ss_both
  .Lrt_obs_ss_env:
  lea rdi, [rip + rt_data_obs_x46_env_x46_sample]
  call rt_env_lookup
  test rax, rax
  jz .Lrt_obs_ss_both
  movzx rcx, byte ptr [rax]
  cmp rcx, 109
  jne .Lrt_obs_ss_env_both
  movzx rcx, byte ptr [rax+1]
  cmp rcx, 101
  jne .Lrt_obs_ss_both
  movzx rcx, byte ptr [rax+2]
  cmp rcx, 109
  jne .Lrt_obs_ss_both
  movzx rcx, byte ptr [rax+3]
  test rcx, rcx
  jz .Lrt_obs_ss_mem_only
  jmp .Lrt_obs_ss_both
  .Lrt_obs_ss_env_both:
  cmp rcx, 98
  jne .Lrt_obs_ss_both
  movzx rcx, byte ptr [rax+1]
  cmp rcx, 111
  jne .Lrt_obs_ss_both
  movzx rcx, byte ptr [rax+2]
  cmp rcx, 116
  jne .Lrt_obs_ss_both
  movzx rcx, byte ptr [rax+3]
  cmp rcx, 104
  jne .Lrt_obs_ss_both
  movzx rcx, byte ptr [rax+4]
  test rcx, rcx
  jnz .Lrt_obs_ss_both
  mov r8, 1
  mov r9, 1
  jmp .Lrt_obs_ss_both
  .Lrt_obs_ss_mem_only:
  mov r9, 0
  mov r8, 1
  .Lrt_obs_ss_both:
  mov qword ptr [rbp-32], r8
  mov qword ptr [rbp-40], r9
  mov rax, 0
  mov [rip + rt_obs_state_sample_seen], rax
  mov [rip + rt_obs_state_mem_seen], rax
  mov rax, [rbp-40]
  mov [rip + rt_obs_state_sample_on], rax
  mov rax, [rbp-32]
  mov [rip + rt_obs_state_sample_mem], rax
  xor r9, r9
  mov [rip + rt_alloc_fast_mode], r9
  mov rax, [rbp-40]
  test rax, rax
  jz .Lrt_obs_ss_zero
  mov rdi, [rbp-24]
  cmp rdi, 0
  jg .Lrt_obs_ss_iv_ok
  lea rdi, [rip + rt_data_obs_x46_env_x46_interval]
  call rt_env_lookup
  test rax, rax
  jz .Lrt_obs_ss_iv_default
  mov rdi, rax
  call rt_parse_u64
  test rdx, rdx
  jz .Lrt_obs_ss_iv_default
  cmp rax, 0
  jnz .Lrt_obs_ss_iv_ok
  .Lrt_obs_ss_iv_default:
  mov rax, 1000
  .Lrt_obs_ss_iv_ok:
  mov qword ptr [rbp-48], rax
  xor rdx, rdx
  mov rcx, 1000000
  div rcx
  lea r10, [rip + rt_obs_state_sample_timer]
  mov qword ptr [r10], rax
  mov qword ptr [r10+8], rdx
  mov qword ptr [r10+16], rax
  mov qword ptr [r10+24], rdx
  lea r10, [rip + rt_obs_state_sample_act]
  lea rax, [rip + rt_obs_sigprof]
  mov qword ptr [r10], rax
  mov rax, 67108868
  mov qword ptr [r10+8], rax
  lea rax, [rip + rt_sigreturn_stub]
  mov qword ptr [r10+16], rax
  mov rax, 0
  mov qword ptr [r10+24], rax
  mov rdi, 27
  mov rsi, r10
  xor rdx, rdx
  mov r10, 8
  mov rax, 13
  syscall
  mov rdi, 2
  lea rsi, [rip + rt_obs_state_sample_timer]
  xor rdx, rdx
  mov rax, 38
  syscall
  .Lrt_obs_ss_zero:
  xor rax, rax
  rt_obs_sample_start_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_obs_sample_stop
rt_obs_sample_stop:
  push rbp
  mov rbp, rsp
  sub rsp, 56
  mov qword ptr [rbp-8], 0
  call rt_obs_sink
  test rax, rax
  jz .Lrt_obs_sst_zero
  mov rax, [rip + rt_obs_state_sample_on]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_obs_state_sample_mem]
  mov qword ptr [rbp-24], rax
  xor rax, rax
  mov [rip + rt_obs_state_sample_on], rax
  mov [rip + rt_obs_state_sample_mem], rax
  mov rdi, 2
  lea rsi, [rip + rt_obs_state_sample_timer]
  xor rdx, rdx
  mov rax, 38
  syscall
  mov r8, [rbp-16]
  test r8, r8
  jz .Lrt_obs_sst_mem
  mov rax, [rip + rt_obs_state_sample_seen]
  mov qword ptr [rbp-32], rax
  mov rcx, 4096
  cmp rax, rcx
  jle .Lrt_obs_sst_cpu_cap
  mov rax, rcx
  .Lrt_obs_sst_cpu_cap:
  mov qword ptr [rbp-40], rax
  lea rdi, [rip + rt_obs_state_sample_ring]
  mov rsi, [rbp-40]
  lea rdx, [rip + rt_data_obs_x46_sample_x46_name]
  call rt_obs_sample_emit
  lea rdi, [rip + rt_data_obs_x46_sample_x46_counter]
  mov rsi, [rbp-32]
  call rt_obs_sample_counter
  .Lrt_obs_sst_mem:
  mov r8, [rbp-24]
  test r8, r8
  jz .Lrt_obs_sst_zero
  mov rax, [rip + rt_obs_state_mem_seen]
  shr rax, 16
  mov qword ptr [rbp-32], rax
  mov rcx, 4096
  cmp rax, rcx
  jle .Lrt_obs_sst_mem_cap
  mov rax, rcx
  .Lrt_obs_sst_mem_cap:
  mov qword ptr [rbp-40], rax
  lea rdi, [rip + rt_obs_state_mem_ring]
  mov rsi, [rbp-40]
  lea rdx, [rip + rt_data_obs_x46_sample_x46_mem_x46_name]
  call rt_obs_sample_emit
  lea rdi, [rip + rt_data_obs_x46_sample_x46_mem_x46_counter]
  mov rsi, [rbp-32]
  call rt_obs_sample_counter
  call rt_obs_read_rss
  call rt_obs_gc_counters
  .Lrt_obs_sst_zero:
  xor rax, rax
  rt_obs_sample_stop_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_obs_bytes_limit
rt_obs_bytes_limit:
  push rbp
  mov rbp, rsp
  sub rsp, 24
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_obs_state_max]
  test rax, rax
  jnz .Lrt_obs_max_cached
  lea rdi, [rip + rt_data_obs_x46_env_x46_maxbytes]
  call rt_env_lookup
  test rax, rax
  jz .Lrt_obs_max_default
  mov rdi, rax
  call rt_parse_u64
  test rdx, rdx
  jz .Lrt_obs_max_default
  jmp .Lrt_obs_max_store
  .Lrt_obs_max_default:
  mov rax, 67108864
  .Lrt_obs_max_store:
  mov rcx, rax
  add rcx, 1
  mov [rip + rt_obs_state_max], rcx
  .Lrt_obs_max_cached:
  sub rax, 1
  rt_obs_bytes_limit_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_obs_status_metric
rt_obs_status_metric:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  xor r9, r9
  .Lrt_obs_metric_scan:
  mov rcx, r9
  add rcx, 6
  cmp rcx, [rbp-24]
  jg .Lrt_obs_metric_none
  movzx r8, byte ptr [rdi+r9]
  movzx r11, byte ptr [rdx]
  cmp r8, r11
  jne .Lrt_obs_metric_next
  movzx r8, byte ptr [rdi+r9+1]
  movzx r11, byte ptr [rdx+1]
  cmp r8, r11
  jne .Lrt_obs_metric_next
  movzx r8, byte ptr [rdi+r9+2]
  movzx r11, byte ptr [rdx+2]
  cmp r8, r11
  jne .Lrt_obs_metric_next
  movzx r8, byte ptr [rdi+r9+3]
  movzx r11, byte ptr [rdx+3]
  cmp r8, r11
  jne .Lrt_obs_metric_next
  movzx r8, byte ptr [rdi+r9+4]
  movzx r11, byte ptr [rdx+4]
  cmp r8, r11
  jne .Lrt_obs_metric_next
  movzx r8, byte ptr [rdi+r9+5]
  movzx r11, byte ptr [rdx+5]
  cmp r8, r11
  jne .Lrt_obs_metric_next
  mov rcx, r9
  add rcx, 6
  .Lrt_obs_metric_space:
  cmp rcx, [rbp-24]
  jge .Lrt_obs_metric_none
  movzx r8, byte ptr [rdi+rcx]
  cmp r8, 32
  jg .Lrt_obs_metric_digits
  add rcx, 1
  jmp .Lrt_obs_metric_space
  .Lrt_obs_metric_digits:
  xor r10, r10
  .Lrt_obs_metric_digit:
  cmp rcx, [rbp-24]
  jge .Lrt_obs_metric_ret
  movzx r8, byte ptr [rdi+rcx]
  cmp r8, 48
  jl .Lrt_obs_metric_ret
  cmp r8, 57
  jg .Lrt_obs_metric_ret
  sub r8, 48
  imul r10, 10
  add r10, r8
  add rcx, 1
  jmp .Lrt_obs_metric_digit
  .Lrt_obs_metric_ret:
  mov rax, r10
  jmp rt_obs_status_metric_end
  .Lrt_obs_metric_next:
  add r9, 1
  jmp .Lrt_obs_metric_scan
  .Lrt_obs_metric_none:
  xor rax, rax
  rt_obs_status_metric_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_obs_fixed_mark
rt_obs_fixed_mark:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  call rt_obs_sink
  test rax, rax
  jz .Lrt_obs_fm_zero
  lea rdi, [rip + rt_data_obs_x46_mark_x46_head]
  lea rsi, [rip + rt_obs_state_line]
  mov rdx, 4096
  call rt_c_strcpy
  mov qword ptr [rbp-24], rax
  call rt_now_us
  mov rdi, rax
  mov rsi, [rbp-24]
  call rt_u64_to_dec
  mov qword ptr [rbp-24], rax
  lea rdi, [rip + rt_data_obs_x46_pid]
  mov rsi, [rbp-24]
  mov rdx, 4096
  call rt_c_strcpy
  mov qword ptr [rbp-24], rax
  mov rdi, [rip + rt_obs_state_pid]
  mov rsi, [rbp-24]
  call rt_u64_to_dec
  mov qword ptr [rbp-24], rax
  lea rdi, [rip + rt_data_obs_x46_tid]
  mov rsi, [rbp-24]
  mov rdx, 4096
  call rt_c_strcpy
  mov qword ptr [rbp-24], rax
  mov rdi, qword ptr fs:[56]
  mov rsi, [rbp-24]
  call rt_u64_to_dec
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, 4096
  call rt_c_strcpy
  mov rdi, rax
  call rt_obs_write
  mov rax, 0
  jmp rt_obs_fixed_mark_end
  .Lrt_obs_fm_zero:
  xor rax, rax
  rt_obs_fixed_mark_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_obs_read_rss
rt_obs_read_rss:
  push rbp
  mov rbp, rsp
  sub rsp, 56
  mov qword ptr [rbp-8], 0
  lea rdi, [rip + rt_data_obs_x46_env_x46_proc]
  call rt_env_lookup
  test rax, rax
  jnz .Lrt_obs_rss_root
  lea rax, [rip + rt_data_obs_x46_proc_x46_default]
  .Lrt_obs_rss_root:
  mov rdi, rax
  lea rsi, [rip + rt_obs_state_proc_path]
  mov rdx, 256
  call rt_c_strcpy
  mov rsi, rax
  lea rdi, [rip + rt_data_obs_x46_proc_x46_status]
  mov rdx, 256
  call rt_c_strcpy
  mov rdi, -100
  lea rsi, [rip + rt_obs_state_proc_path]
  mov rdx, 524288
  xor r10, r10
  mov rax, 257
  syscall
  cmp rax, 0
  jl .Lrt_obs_rss_na
  mov qword ptr [rbp-16], rax
  mov rdi, [rbp-16]
  lea rsi, [rip + rt_obs_state_status]
  mov rdx, 4095
  mov rax, 0
  syscall
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rax, 3
  syscall
  mov r8, [rbp-24]
  cmp r8, 0
  jle .Lrt_obs_rss_na
  lea rdi, [rip + rt_obs_state_status]
  mov rsi, [rbp-24]
  lea rdx, [rip + rt_data_obs_x46_needle_x46_rss]
  call rt_obs_status_metric
  mov qword ptr [rbp-32], rax
  lea rdi, [rip + rt_obs_state_status]
  mov rsi, [rbp-24]
  lea rdx, [rip + rt_data_obs_x46_needle_x46_hwm]
  call rt_obs_status_metric
  mov qword ptr [rbp-40], rax
  mov r8, [rbp-32]
  or r8, [rbp-40]
  test r8, r8
  jz .Lrt_obs_rss_na
  mov r8, [rbp-32]
  shl r8, 10
  mov r9, [rbp-40]
  shl r9, 10
  cmp r9, r8
  jge .Lrt_obs_peak_ge_rss
  mov r9, r8
  .Lrt_obs_peak_ge_rss:
  mov r10, [rip + rt_obs_state_peak_rss]
  cmp r9, r10
  jge .Lrt_obs_peak_ge_prev
  mov r9, r10
  .Lrt_obs_peak_ge_prev:
  mov [rip + rt_obs_state_peak_rss], r9
  mov qword ptr [rbp-48], r9
  test r8, r8
  jz .Lrt_obs_rss_skip
  lea rdi, [rip + rt_data_obs_x46_counter_x46_rss]
  mov rsi, r8
  call rt_obs_sample_counter
  .Lrt_obs_rss_skip:
  lea rdi, [rip + rt_data_obs_x46_counter_x46_peak_x46_rss]
  mov rsi, [rbp-48]
  call rt_obs_sample_counter
  xor rax, rax
  jmp rt_obs_read_rss_end
  .Lrt_obs_rss_na:
  lea rdi, [rip + rt_data_obs_x46_rss_x46_na]
  call rt_obs_fixed_mark
  xor rax, rax
  rt_obs_read_rss_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_obs_gc_counters
rt_obs_gc_counters:
  push rbp
  mov rbp, rsp
  sub rsp, 24
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_gc_live]
  shr rax, 3
  lea rdi, [rip + rt_data_obs_x46_counter_x46_heap_x46_words]
  mov rsi, rax
  call rt_obs_sample_counter
  mov rax, [rip + rt_gc_total_alloc]
  shr rax, 3
  lea rdi, [rip + rt_data_obs_x46_counter_x46_alloc_x46_words]
  mov rsi, rax
  call rt_obs_sample_counter
  xor rax, rax
  rt_obs_gc_counters_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_log_cstr_len
rt_log_cstr_len:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  xor rax, rax
  .Lrt_log_len_loop:
  cmp rax, 4096
  jae .Lrt_log_len_done
  movzx r8, byte ptr [rdi+rax]
  test r8, r8
  jz .Lrt_log_len_done
  add rax, 1
  jmp .Lrt_log_len_loop
  .Lrt_log_len_done:
  jmp rt_log_cstr_len_end
  rt_log_cstr_len_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_log_eq_ci
rt_log_eq_ci:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  .Lrt_log_ci_loop:
  movzx r8, byte ptr [rdi]
  movzx r9, byte ptr [rsi]
  cmp r8, 65
  jl .Lrt_log_ci_a_low
  cmp r8, 90
  jg .Lrt_log_ci_a_low
  add r8, 32
  .Lrt_log_ci_a_low:
  cmp r9, 65
  jl .Lrt_log_ci_b_low
  cmp r9, 90
  jg .Lrt_log_ci_b_low
  add r9, 32
  .Lrt_log_ci_b_low:
  cmp r8, r9
  jne .Lrt_log_ci_no
  test r8, r8
  jz .Lrt_log_ci_yes
  add rdi, 1
  add rsi, 1
  jmp .Lrt_log_ci_loop
  .Lrt_log_ci_yes:
  mov rax, 1
  jmp rt_log_eq_ci_end
  .Lrt_log_ci_no:
  xor rax, rax
  jmp rt_log_eq_ci_end
  rt_log_eq_ci_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_log_is_ws
rt_log_is_ws:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov rax, 1
  cmp rdi, 32
  je .Lrt_log_ws_ret
  cmp rdi, 9
  je .Lrt_log_ws_ret
  cmp rdi, 10
  je .Lrt_log_ws_ret
  cmp rdi, 13
  je .Lrt_log_ws_ret
  cmp rdi, 12
  je .Lrt_log_ws_ret
  xor rax, rax
  .Lrt_log_ws_ret:
  jmp rt_log_is_ws_end
  rt_log_is_ws_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_log_put_cstr
rt_log_put_cstr:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  .Lrt_log_pcs_loop:
  cmp rsi, rdx
  jae .Lrt_log_pcs_done
  movzx rax, byte ptr [rdi]
  test rax, rax
  jz .Lrt_log_pcs_done
  mov byte ptr [rsi], al
  add rdi, 1
  add rsi, 1
  jmp .Lrt_log_pcs_loop
  .Lrt_log_pcs_done:
  mov rax, rsi
  jmp rt_log_put_cstr_end
  rt_log_put_cstr_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_log_put_raw
rt_log_put_raw:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov rcx, [rdi]
  lea r9, [rdi+8]
  mov r11, rdx
  sub r11, rsi
  cmp rcx, r11
  jbe .Lrt_log_praw_fit
  mov rcx, r11
  .Lrt_log_praw_fit:
  xor r10, r10
  .Lrt_log_praw_loop:
  cmp r10, rcx
  jae .Lrt_log_praw_done
  movzx r8, byte ptr [r9+r10]
  mov byte ptr [rsi+r10], r8b
  add r10, 1
  jmp .Lrt_log_praw_loop
  .Lrt_log_praw_done:
  mov rax, rsi
  add rax, rcx
  jmp rt_log_put_raw_end
  rt_log_put_raw_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_log_esc
rt_log_esc:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  .Lrt_log_esc_loop:
  test rcx, rcx
  jz .Lrt_log_esc_done
  mov r8, rsi
  add r8, 8
  cmp r8, rdx
  jge .Lrt_log_esc_done
  movzx rax, byte ptr [rdi]
  cmp rax, 34
  je .Lrt_log_esc_quote
  cmp rax, 92
  je .Lrt_log_esc_slash
  cmp rax, 10
  je .Lrt_log_esc_nl
  cmp rax, 13
  je .Lrt_log_esc_cr
  cmp rax, 9
  je .Lrt_log_esc_tab
  cmp rax, 32
  jl .Lrt_log_esc_ctrl
  mov byte ptr [rsi], al
  add rsi, 1
  jmp .Lrt_log_esc_next
  .Lrt_log_esc_quote:
  mov byte ptr [rsi], 92
  mov byte ptr [rsi+1], 34
  add rsi, 2
  jmp .Lrt_log_esc_next
  .Lrt_log_esc_slash:
  mov byte ptr [rsi], 92
  mov byte ptr [rsi+1], 92
  add rsi, 2
  jmp .Lrt_log_esc_next
  .Lrt_log_esc_nl:
  mov byte ptr [rsi], 92
  mov byte ptr [rsi+1], 110
  add rsi, 2
  jmp .Lrt_log_esc_next
  .Lrt_log_esc_cr:
  mov byte ptr [rsi], 92
  mov byte ptr [rsi+1], 114
  add rsi, 2
  jmp .Lrt_log_esc_next
  .Lrt_log_esc_tab:
  mov byte ptr [rsi], 92
  mov byte ptr [rsi+1], 116
  add rsi, 2
  jmp .Lrt_log_esc_next
  .Lrt_log_esc_ctrl:
  mov r8, rax
  shr r8, 4
  and r8, 15
  and rax, 15
  lea r10, [rip + rt_data_log_x46_hex]
  mov byte ptr [rsi], 92
  mov byte ptr [rsi+1], 117
  mov byte ptr [rsi+2], 48
  mov byte ptr [rsi+3], 48
  movzx r8, byte ptr [r10+r8]
  mov byte ptr [rsi+4], r8b
  movzx r8, byte ptr [r10+rax]
  mov byte ptr [rsi+5], r8b
  add rsi, 6
  jmp .Lrt_log_esc_next
  .Lrt_log_esc_next:
  add rdi, 1
  sub rcx, 1
  jmp .Lrt_log_esc_loop
  .Lrt_log_esc_done:
  mov rax, rsi
  jmp rt_log_esc_end
  rt_log_esc_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_log_level_parse
rt_log_level_parse:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  movzx r8, byte ptr [rdi]
  test r8, r8
  jz .Lrt_log_lp_warn
  mov rdi, [rbp-16]
  lea rsi, [rip + rt_data_log_x46_name_x46_off]
  call rt_log_eq_ci
  test rax, rax
  jnz .Lrt_log_lp_off
  mov rdi, [rbp-16]
  lea rsi, [rip + rt_data_log_x46_name_x46_none]
  call rt_log_eq_ci
  test rax, rax
  jnz .Lrt_log_lp_off
  mov rdi, [rbp-16]
  lea rsi, [rip + rt_data_log_x46_name_x46_error]
  call rt_log_eq_ci
  test rax, rax
  jnz .Lrt_log_lp_zero
  mov rdi, [rbp-16]
  lea rsi, [rip + rt_data_log_x46_name_x46_warn]
  call rt_log_eq_ci
  test rax, rax
  jnz .Lrt_log_lp_warn
  mov rdi, [rbp-16]
  lea rsi, [rip + rt_data_log_x46_name_x46_info]
  call rt_log_eq_ci
  test rax, rax
  jnz .Lrt_log_lp_info
  mov rdi, [rbp-16]
  lea rsi, [rip + rt_data_log_x46_name_x46_debug]
  call rt_log_eq_ci
  test rax, rax
  jnz .Lrt_log_lp_debug
  mov rdi, [rbp-16]
  lea rsi, [rip + rt_data_log_x46_name_x46_trace]
  call rt_log_eq_ci
  test rax, rax
  jnz .Lrt_log_lp_trace
  mov rdi, [rbp-16]
  xor r8, r8
  movzx rax, byte ptr [rdi]
  cmp rax, 45
  jne .Lrt_log_lp_plus
  mov r8, 1
  add rdi, 1
  jmp .Lrt_log_lp_digits
  .Lrt_log_lp_plus:
  cmp rax, 43
  jne .Lrt_log_lp_digits
  add rdi, 1
  .Lrt_log_lp_digits:
  xor r9, r9
  xor r10, r10
  .Lrt_log_lp_loop:
  movzx rax, byte ptr [rdi]
  test rax, rax
  jz .Lrt_log_lp_end
  cmp rax, 48
  jl .Lrt_log_lp_warn
  cmp rax, 57
  jg .Lrt_log_lp_warn
  sub rax, 48
  imul r9, 10
  add r9, rax
  add r10, 1
  add rdi, 1
  jmp .Lrt_log_lp_loop
  .Lrt_log_lp_end:
  test r10, r10
  jz .Lrt_log_lp_warn
  mov rax, r9
  test r8, r8
  jz .Lrt_log_lp_ret
  neg rax
  .Lrt_log_lp_ret:
  jmp rt_log_level_parse_end
  .Lrt_log_lp_off:
  mov rax, -1
  jmp rt_log_level_parse_end
  .Lrt_log_lp_zero:
  xor rax, rax
  jmp rt_log_level_parse_end
  .Lrt_log_lp_warn:
  mov rax, 1
  jmp rt_log_level_parse_end
  .Lrt_log_lp_info:
  mov rax, 2
  jmp rt_log_level_parse_end
  .Lrt_log_lp_debug:
  mov rax, 3
  jmp rt_log_level_parse_end
  .Lrt_log_lp_trace:
  mov rax, 4
  rt_log_level_parse_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_log_name_upper
rt_log_name_upper:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  cmp rdi, 0
  jle .Lrt_log_nu_error
  cmp rdi, 1
  je .Lrt_log_nu_warn
  cmp rdi, 2
  je .Lrt_log_nu_info
  cmp rdi, 3
  je .Lrt_log_nu_debug
  lea rax, [rip + rt_data_log_x46_upper_x46_trace]
  jmp rt_log_name_upper_end
  .Lrt_log_nu_error:
  lea rax, [rip + rt_data_log_x46_upper_x46_error]
  jmp rt_log_name_upper_end
  .Lrt_log_nu_warn:
  lea rax, [rip + rt_data_log_x46_upper_x46_warn]
  jmp rt_log_name_upper_end
  .Lrt_log_nu_info:
  lea rax, [rip + rt_data_log_x46_upper_x46_info]
  jmp rt_log_name_upper_end
  .Lrt_log_nu_debug:
  lea rax, [rip + rt_data_log_x46_upper_x46_debug]
  rt_log_name_upper_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_log_name_lower
rt_log_name_lower:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  cmp rdi, 0
  jle .Lrt_log_nl_error
  cmp rdi, 1
  je .Lrt_log_nl_warn
  cmp rdi, 2
  je .Lrt_log_nl_info
  cmp rdi, 3
  je .Lrt_log_nl_debug
  lea rax, [rip + rt_data_log_x46_lower_x46_trace]
  jmp rt_log_name_lower_end
  .Lrt_log_nl_error:
  lea rax, [rip + rt_data_log_x46_lower_x46_error]
  jmp rt_log_name_lower_end
  .Lrt_log_nl_warn:
  lea rax, [rip + rt_data_log_x46_lower_x46_warn]
  jmp rt_log_name_lower_end
  .Lrt_log_nl_info:
  lea rax, [rip + rt_data_log_x46_lower_x46_info]
  jmp rt_log_name_lower_end
  .Lrt_log_nl_debug:
  lea rax, [rip + rt_data_log_x46_lower_x46_debug]
  rt_log_name_lower_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_log_scope_prefix
rt_log_scope_prefix:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  mov r8, [rsi]
  cmp rcx, r8
  ja .Lrt_log_pfx_no
  xor r9, r9
  .Lrt_log_pfx_loop:
  cmp r9, rcx
  jae .Lrt_log_pfx_done
  movzx r10, byte ptr [rdi+r9]
  movzx r11, byte ptr [rsi+r9+8]
  cmp r10, r11
  jne .Lrt_log_pfx_no
  add r9, 1
  jmp .Lrt_log_pfx_loop
  .Lrt_log_pfx_done:
  cmp rdx, 0
  je .Lrt_log_pfx_yes
  cmp rcx, r8
  je .Lrt_log_pfx_yes
  movzx r10, byte ptr [rsi+rcx+8]
  cmp r10, 46
  jne .Lrt_log_pfx_no
  .Lrt_log_pfx_yes:
  mov rax, 1
  jmp rt_log_scope_prefix_end
  .Lrt_log_pfx_no:
  xor rax, rax
  jmp rt_log_scope_prefix_end
  rt_log_scope_prefix_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_log_glob
rt_log_glob:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rax, [rsi]
  mov qword ptr [rbp-16], rax
  xor r8, r8
  xor r9, r9
  xor r10, r10
  xor r11, r11
  .Lrt_log_glob_loop:
  cmp r10, rcx
  jae .Lrt_log_glob_after
  movzx rax, byte ptr [rdi+r10]
  cmp rax, 42
  je .Lrt_log_glob_star
  cmp r11, [rbp-16]
  jae .Lrt_log_glob_back
  movzx rdx, byte ptr [rsi+r11+8]
  cmp rax, 63
  je .Lrt_log_glob_adv
  cmp rax, rdx
  jne .Lrt_log_glob_back
  .Lrt_log_glob_adv:
  add r10, 1
  add r11, 1
  jmp .Lrt_log_glob_loop
  .Lrt_log_glob_star:
  mov r8, r10
  add r8, 1
  mov r9, r11
  add r10, 1
  jmp .Lrt_log_glob_loop
  .Lrt_log_glob_after:
  cmp r11, [rbp-16]
  jne .Lrt_log_glob_back
  mov rax, 1
  jmp rt_log_glob_end
  .Lrt_log_glob_back:
  test r8, r8
  jz .Lrt_log_glob_no
  mov r10, r8
  add r9, 1
  mov r11, r9
  cmp r11, [rbp-16]
  jbe .Lrt_log_glob_loop
  .Lrt_log_glob_no:
  xor rax, rax
  jmp rt_log_glob_end
  rt_log_glob_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_log_scope_match
rt_log_scope_match:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  xor r8, r8
  .Lrt_log_sm_scan:
  cmp r8, rcx
  jae .Lrt_log_sm_dot
  movzx rax, byte ptr [rdi+r8]
  cmp rax, 42
  je .Lrt_log_sm_glob
  cmp rax, 63
  je .Lrt_log_sm_glob
  add r8, 1
  jmp .Lrt_log_sm_scan
  .Lrt_log_sm_dot:
  xor rdx, rdx
  xor r8, r8
  .Lrt_log_sm_dot_loop:
  cmp r8, rcx
  jae .Lrt_log_sm_prefix
  movzx rax, byte ptr [rdi+r8]
  cmp rax, 46
  je .Lrt_log_sm_set_dot
  add r8, 1
  jmp .Lrt_log_sm_dot_loop
  .Lrt_log_sm_set_dot:
  mov rdx, 1
  .Lrt_log_sm_prefix:
  call rt_log_scope_prefix
  jmp rt_log_scope_match_end
  .Lrt_log_sm_glob:
  call rt_log_glob
  rt_log_scope_match_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_log_scope_on
rt_log_scope_on:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  xor rax, rax
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-32], rax
  .Lrt_log_so_outer:
  mov r8, [rbp-16]
  add r8, [rbp-32]
  movzx rax, byte ptr [r8]
  test rax, rax
  jz .Lrt_log_so_done
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rax
  .Lrt_log_so_scan:
  mov r8, [rbp-16]
  add r8, [rbp-48]
  movzx rax, byte ptr [r8]
  test rax, rax
  jz .Lrt_log_so_trim_l
  cmp rax, 44
  je .Lrt_log_so_trim_l
  mov rax, [rbp-48]
  add rax, 1
  mov qword ptr [rbp-48], rax
  jmp .Lrt_log_so_scan
  .Lrt_log_so_trim_l:
  mov rax, [rbp-40]
  cmp rax, [rbp-48]
  jae .Lrt_log_so_trim_r
  mov r8, [rbp-16]
  add r8, rax
  movzx rdi, byte ptr [r8]
  call rt_log_is_ws
  test rax, rax
  jz .Lrt_log_so_trim_r
  mov rax, [rbp-40]
  add rax, 1
  mov qword ptr [rbp-40], rax
  jmp .Lrt_log_so_trim_l
  .Lrt_log_so_trim_r:
  mov rax, [rbp-48]
  cmp rax, [rbp-40]
  jbe .Lrt_log_so_neg
  sub rax, 1
  mov r8, [rbp-16]
  add r8, rax
  movzx rdi, byte ptr [r8]
  call rt_log_is_ws
  test rax, rax
  jz .Lrt_log_so_neg
  mov rax, [rbp-48]
  sub rax, 1
  mov qword ptr [rbp-48], rax
  jmp .Lrt_log_so_trim_r
  .Lrt_log_so_neg:
  xor rax, rax
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  cmp rax, [rbp-48]
  jae .Lrt_log_so_advance
  mov r8, [rbp-16]
  add r8, rax
  movzx r9, byte ptr [r8]
  cmp r9, 33
  jne .Lrt_log_so_pat
  mov rcx, 1
  mov qword ptr [rbp-80], rcx
  add rax, 1
  mov qword ptr [rbp-40], rax
  .Lrt_log_so_pat:
  mov rax, [rbp-40]
  cmp rax, [rbp-48]
  jae .Lrt_log_so_empty_pat
  mov r8, [rbp-16]
  add r8, rax
  mov qword ptr [rbp-88], r8
  mov rcx, [rbp-48]
  sub rcx, rax
  mov qword ptr [rbp-96], rcx
  mov rdi, [rbp-88]
  mov rsi, [rbp-24]
  call rt_log_scope_match
  mov rcx, [rbp-80]
  test rcx, rcx
  jz .Lrt_log_so_positive
  test rax, rax
  jz .Lrt_log_so_advance
  mov rcx, 1
  mov qword ptr [rbp-72], rcx
  jmp .Lrt_log_so_advance
  .Lrt_log_so_positive:
  mov rcx, 1
  mov qword ptr [rbp-56], rcx
  test rax, rax
  jz .Lrt_log_so_advance
  mov qword ptr [rbp-64], rcx
  jmp .Lrt_log_so_advance
  .Lrt_log_so_empty_pat:
  mov rcx, [rbp-80]
  test rcx, rcx
  jz .Lrt_log_so_advance
  mov rcx, 1
  mov qword ptr [rbp-72], rcx
  .Lrt_log_so_advance:
  mov rax, [rbp-48]
  mov qword ptr [rbp-32], rax
  mov r8, [rbp-16]
  add r8, rax
  movzx r9, byte ptr [r8]
  cmp r9, 44
  jne .Lrt_log_so_outer
  add rax, 1
  mov qword ptr [rbp-32], rax
  jmp .Lrt_log_so_outer
  .Lrt_log_so_done:
  mov rax, [rbp-56]
  test rax, rax
  jnz .Lrt_log_so_check_exc
  mov rcx, 1
  mov qword ptr [rbp-64], rcx
  .Lrt_log_so_check_exc:
  mov rax, [rbp-72]
  test rax, rax
  jnz .Lrt_log_so_no
  mov rax, [rbp-64]
  test rax, rax
  jz .Lrt_log_so_no
  mov rax, 1
  jmp rt_log_scope_on_end
  .Lrt_log_so_no:
  xor rax, rax
  rt_log_scope_on_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_log_gate
rt_log_gate:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rax, [rip + rt_log_state_level]
  test rax, rax
  jnz .Lrt_log_gate_ready
  lea rdi, [rip + rt_data_log_x46_env_x46_level]
  call rt_env_lookup
  test rax, rax
  jz .Lrt_log_gate_default
  mov rdi, rax
  call rt_log_level_parse
  jmp .Lrt_log_gate_store
  .Lrt_log_gate_default:
  mov rax, 1
  .Lrt_log_gate_store:
  mov rcx, rax
  add rcx, 1
  mov [rip + rt_log_state_level], rcx
  lea rdi, [rip + rt_data_log_x46_env_x46_format]
  call rt_env_lookup
  mov r8, 1
  test rax, rax
  jz .Lrt_log_gate_fmt
  mov rdi, rax
  lea rsi, [rip + rt_data_log_x46_name_x46_jsonl]
  call rt_log_eq_ci
  test rax, rax
  jz .Lrt_log_gate_fmt
  mov r8, 2
  .Lrt_log_gate_fmt:
  mov [rip + rt_log_state_format], r8
  lea rdi, [rip + rt_data_log_x46_env_x46_scope]
  call rt_env_lookup
  mov rcx, 1
  test rax, rax
  jz .Lrt_log_gate_scope
  mov rcx, rax
  add rcx, 1
  .Lrt_log_gate_scope:
  mov [rip + rt_log_state_scope], rcx
  .Lrt_log_gate_ready:
  mov rax, [rip + rt_log_state_level]
  sub rax, 1
  mov rdi, [rbp-16]
  cmp rdi, rax
  jg .Lrt_log_gate_off
  mov rcx, [rip + rt_log_state_scope]
  sub rcx, 1
  test rcx, rcx
  jz .Lrt_log_gate_on
  mov rdi, rcx
  mov rsi, [rbp-24]
  call rt_log_scope_on
  jmp rt_log_gate_end
  .Lrt_log_gate_on:
  mov rax, 1
  jmp rt_log_gate_end
  .Lrt_log_gate_off:
  xor rax, rax
  rt_log_gate_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_log_sink
rt_log_sink:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_log_state_fd]
  test rax, rax
  jnz .Lrt_log_sink_cached
  lea rdi, [rip + rt_data_log_x46_env_x46_file]
  call rt_env_lookup
  test rax, rax
  jz .Lrt_log_sink_stderr
  mov qword ptr [rbp-16], rax
  mov rdi, rax
  call rt_log_cstr_len
  cmp rax, 4096
  jae .Lrt_log_sink_stderr
  mov rdi, [rbp-16]
  lea rsi, [rip + rt_log_state_path]
  mov rdx, 4096
  call rt_c_strcpy
  mov rdi, -100
  lea rsi, [rip + rt_log_state_path]
  mov rdx, 524865
  mov r10, 438
  mov rax, 257
  syscall
  cmp rax, 0
  jl .Lrt_log_sink_stderr
  cmp rax, 3
  jge .Lrt_log_sink_store
  mov rax, 1
  jmp .Lrt_log_sink_stderr_store
  .Lrt_log_sink_store:
  mov [rip + rt_log_state_fd], rax
  jmp rt_log_sink_end
  .Lrt_log_sink_stderr:
  mov rax, 1
  .Lrt_log_sink_stderr_store:
  mov [rip + rt_log_state_fd], rax
  mov rax, 2
  jmp rt_log_sink_end
  .Lrt_log_sink_cached:
  mov rax, [rip + rt_log_state_fd]
  cmp rax, 1
  jne .Lrt_log_sink_ret
  mov rax, 2
  .Lrt_log_sink_ret:
  jmp rt_log_sink_end
  rt_log_sink_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_log_on
rt_log_on:
  push rbp
  mov rbp, rsp
  sub rsp, 8
  mov qword ptr [rbp-8], 0
  call rt_log_gate
  jmp rt_log_on_end
  rt_log_on_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_log_emit
rt_log_emit:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call rt_log_gate
  test rax, rax
  jz .Lrt_log_emit_zero
  call rt_log_sink
  mov qword ptr [rbp-48], rax
  mov rax, [rip + rt_log_state_pid]
  test rax, rax
  jnz .Lrt_log_emit_pid
  mov rax, 39
  syscall
  mov [rip + rt_log_state_pid], rax
  .Lrt_log_emit_pid:
  call rt_now_us
  mov qword ptr [rbp-80], rax
  lea rsi, [rip + rt_log_state_line]
  mov qword ptr [rbp-40], rsi
  lea rax, [rip + rt_log_state_line]
  add rax, 65536
  mov qword ptr [rbp-56], rax
  mov rax, [rip + rt_log_state_format]
  cmp rax, 2
  je .Lrt_log_emit_json
  mov rdi, [rbp-80]
  mov rsi, [rbp-40]
  call rt_u64_to_dec
  mov qword ptr [rbp-40], rax
  lea rdi, [rip + rt_data_log_x46_frag_x46_space]
  mov rsi, [rbp-40]
  mov rdx, [rbp-56]
  call rt_log_put_cstr
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call rt_log_name_upper
  mov rdi, rax
  mov rsi, [rbp-40]
  mov rdx, [rbp-56]
  call rt_log_put_cstr
  mov qword ptr [rbp-40], rax
  lea rdi, [rip + rt_data_log_x46_frag_x46_space]
  mov rsi, [rbp-40]
  mov rdx, [rbp-56]
  call rt_log_put_cstr
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-40]
  mov rdx, [rbp-56]
  call rt_log_put_raw
  mov qword ptr [rbp-40], rax
  lea rdi, [rip + rt_data_log_x46_frag_x46_space]
  mov rsi, [rbp-40]
  mov rdx, [rbp-56]
  call rt_log_put_cstr
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-56]
  call rt_log_put_raw
  mov qword ptr [rbp-40], rax
  lea rdi, [rip + rt_data_log_x46_frag_x46_nl]
  mov rsi, [rbp-40]
  mov rdx, [rbp-56]
  call rt_log_put_cstr
  mov qword ptr [rbp-40], rax
  jmp .Lrt_log_emit_write
  .Lrt_log_emit_json:
  lea rdi, [rip + rt_data_log_x46_json_x46_ts]
  mov rsi, [rbp-40]
  mov rdx, [rbp-56]
  call rt_log_put_cstr
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-40]
  call rt_u64_to_dec
  mov qword ptr [rbp-40], rax
  lea rdi, [rip + rt_data_log_x46_json_x46_pid]
  mov rsi, [rbp-40]
  mov rdx, [rbp-56]
  call rt_log_put_cstr
  mov qword ptr [rbp-40], rax
  mov rdi, [rip + rt_log_state_pid]
  mov rsi, [rbp-40]
  call rt_u64_to_dec
  mov qword ptr [rbp-40], rax
  lea rdi, [rip + rt_data_log_x46_json_x46_level]
  mov rsi, [rbp-40]
  mov rdx, [rbp-56]
  call rt_log_put_cstr
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call rt_log_name_lower
  mov rdi, rax
  mov rsi, [rbp-40]
  mov rdx, [rbp-56]
  call rt_log_put_cstr
  mov qword ptr [rbp-40], rax
  lea rdi, [rip + rt_data_log_x46_json_x46_scope]
  mov rsi, [rbp-40]
  mov rdx, [rbp-56]
  call rt_log_put_cstr
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rcx, [rdi]
  lea rdi, [rdi+8]
  mov rsi, [rbp-40]
  mov rdx, [rbp-56]
  call rt_log_esc
  mov qword ptr [rbp-40], rax
  lea rdi, [rip + rt_data_log_x46_json_x46_text]
  mov rsi, [rbp-40]
  mov rdx, [rbp-56]
  call rt_log_put_cstr
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rcx, [rdi]
  lea rdi, [rdi+8]
  mov rsi, [rbp-40]
  mov rdx, [rbp-56]
  call rt_log_esc
  mov qword ptr [rbp-40], rax
  lea rdi, [rip + rt_data_log_x46_json_x46_end]
  mov rsi, [rbp-40]
  mov rdx, [rbp-56]
  call rt_log_put_cstr
  mov qword ptr [rbp-40], rax
  .Lrt_log_emit_write:
  call rt_block_begin_if_parallel
  mov rdi, [rbp-48]
  lea rsi, [rip + rt_log_state_line]
  mov rdx, [rbp-40]
  sub rdx, rsi
  mov rax, 1
  syscall
  push rax
  call rt_block_end_if_parallel
  pop rax
  xor rax, rax
  jmp rt_log_emit_end
  .Lrt_log_emit_zero:
  xor rax, rax
  rt_log_emit_end:
  mov rsp, rbp
  pop rbp
  ret
.globl rt_gv_floatFromInt
rt_gv_floatFromInt:
  mov rdi, rsi
  jmp rt_float_from_int
.globl rt_gv_intFromFloat
rt_gv_intFromFloat:
  mov rdi, rsi
  jmp rt_int_from_float
.globl rt_gv_natFromInt
rt_gv_natFromInt:
  mov rdi, rsi
  jmp rt_nat_from_int
.section .note.GNU-stack,"",@progbits
