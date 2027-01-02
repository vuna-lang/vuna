#ifndef VN_RT_H
#define VN_RT_H

#include <stdint.h>
#include <stddef.h>

typedef uintptr_t Val;
typedef Val (*VnFn)(Val *env, Val *args);

/* Reference counting (B5): generated code owns Val expression results and
 * drops them at lexical scope exit; runtime constructors retain stored
 * children.  Inline cleanup helper is used via VN_OWN. */
Val rt_retain(Val v);
void rt_release(Val v);
static inline void rt_cleanup_val(Val *p) { rt_release(*p); }
#define VN_OWN __attribute__((cleanup(rt_cleanup_val)))

/* Core value constructors / accessors */
Val rt_int(int64_t n);
int rt_is_int(Val v);
int64_t rt_as_int(Val v);

Val rt_char_new(int32_t code);
int rt_is_char(Val v);
int64_t rt_char_code(Val v);
Val rt_char_to_int(Val c);
Val rt_int_to_char(Val i);
Val rt_char_to_string(Val c);

Val rt_float_new(double d);
int rt_is_float(Val v);
double rt_float_as_double(Val v);
Val rt_int_to_float(Val i);
Val rt_float_to_int(Val f);
Val rt_str_from_float(Val f);
Val rt_str_to_float(Val s);

Val rt_alloc_adt(uint32_t ctor, uint32_t n, Val *fields);
int rt_is_adt(Val v);
uint32_t rt_adt_tag(Val v);
Val rt_adt_field(Val v, uint32_t i);
int rt_is_ctor(Val v, uint32_t ctor);

Val rt_pair_make(Val a, Val b);
Val rt_tuple_make(uint32_t n, Val *fields);
int rt_is_pair(Val v);
uint32_t rt_pair_count(Val v);
Val rt_pair_field(Val v, uint32_t i);
Val rt_first(Val v);
Val rt_second(Val v);

Val rt_alloc_rec(uint32_t n, const uint32_t *ids, const Val *vals);
int rt_is_rec(Val v);
uint32_t rt_rec_count(Val v);
int rt_rec_has(Val v, uint32_t id);
Val rt_rec_get(Val v, uint32_t id);
Val rt_rec_set(Val v, uint32_t id, Val val);

Val rt_str_new(const char *data, size_t len);
int rt_is_str(Val v);
Val rt_str_concat(Val a, Val b);
Val rt_str_concat_many(uint32_t n, Val *parts);
Val rt_str_concat_arr(Val arr);
int rt_str_eq(Val a, Val b);
int rt_str_eq_cstr(Val a, const char *s, size_t len);
Val rt_str_of_val(Val v);
Val rt_show_val(Val v);
void rt_register_ctor(uint32_t id, const char *name, uint32_t arity);

Val rt_closure(VnFn fn, uint32_t arity, uint32_t nenv, Val *env);
Val rt_apply(Val fn, uint32_t argc, Val *argv);
Val rt_tail_make(VnFn fn, uint32_t argc, Val *args);
Val rt_force(Val v);
Val rt_call_top(VnFn fn, uint32_t argc, Val *args);
Val rt_rec_replace_value(Val rec, Val oldv, Val newv);

/* Operators */
Val rt_add(Val a, Val b);
Val rt_sub(Val a, Val b);
Val rt_mul(Val a, Val b);
Val rt_div(Val a, Val b);
Val rt_mod(Val a, Val b);
Val rt_neg(Val a);
Val rt_bit_and(Val a, Val b);
Val rt_bit_or(Val a, Val b);
Val rt_bit_xor(Val a, Val b);
Val rt_bit_not(Val a);
Val rt_bit_shl(Val a, Val b);
Val rt_bit_shr(Val a, Val b);
int rt_eq(Val a, Val b);
int rt_ne(Val a, Val b);
int rt_lt(Val a, Val b);
int rt_le(Val a, Val b);
int rt_gt(Val a, Val b);
int rt_ge(Val a, Val b);

/* String builtins */
Val rt_str_length(Val s);
Val rt_str_at(Val s, Val i);
Val rt_str_substring(Val start, Val len, Val s);
Val rt_str_from_int(Val i);
Val rt_str_to_int(Val s);
Val rt_str_from_code(Val c);

/* IO / process builtins */
void rt_print(Val s);
void rt_println(Val s);
void rt_eprint(Val s);
void rt_eprintln(Val s);
Val rt_read_file(Val path);
void rt_write_file(Val path, Val content);
int rt_file_exists(Val path);
Val rt_remove_file(Val path);
Val rt_get_env(Val name);
Val rt_now(Val unit);
Val rt_nat_from_int(Val nval, uint32_t zeroId, uint32_t succId);
Val rt_nat_to_int(Val n);
Val rt_nat_add(Val a, Val b);
Val rt_nat_sub(Val a, Val b);
Val rt_nat_mul(Val a, Val b);
Val rt_nat_succ_fn(Val *env, Val *args);
Val rt_sqrt(Val v);
Val rt_abs(Val v);
void rt_print_main_result(Val v);
Val rt_system(Val cmd);
void rt_exit(Val code);
void rt_set_args(int argc, char **argv);
Val rt_arg_count(Val unit);
Val rt_arg_at(Val i);

/* Process / scheduler builtins */
Val rt_spawn_process(Val argv, Val cwd, Val outPath, Val errPath);
Val rt_wait_process_any(Val unit);
Val rt_self_exe(Val unit);
Val rt_cpu_count(Val unit);

/* Bootstrap mutable containers */
Val rt_array_new(Val unit);
void rt_array_push(Val arr, Val x);
Val rt_array_get(Val arr, Val i);
void rt_array_set(Val arr, Val i, Val x);
void rt_array_clear(Val arr);
Val rt_array_length(Val arr);

Val rt_map_new(Val unit);
void rt_map_set(Val m, Val k, Val v);
Val rt_map_get(Val m, Val k, Val def);
int rt_map_has(Val m, Val k);
void rt_map_remove(Val m, Val k);
Val rt_map_keys(Val m);

/* Effect handlers / one-shot continuations (B3) */
Val rt_perform(uint32_t opId, uint32_t argc, Val *argv);
Val rt_handle_run(Val comp, Val ret, uint32_t nops,
                  const uint32_t *opIds, const int *opKinds, Val *clauses);

/* Process init (stack headroom for recursive native code) */
void rt_init(void);

/* Runtime statistics (active when compiled with -DVN_STATS; no-ops otherwise) */
void rt_stats_reset(void);
void rt_stats_dump(void);

/* Errors */
void rt_panic(const char *msg);
void rt_match_fail(void);
Val rt_panic_val(Val msg);
void rt_refl(Val unit);
void rt_eq_trans(Val a, Val b);
Val rt_transport(Val proof, Val value);

#endif
