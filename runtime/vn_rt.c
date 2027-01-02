#include "vn_rt.h"

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <errno.h>
#include <fcntl.h>
#include <sys/stat.h>
#include <sys/wait.h>
#include <sys/resource.h>
#include <ucontext.h>
#include <time.h>
#include <math.h>
#include <unistd.h>

/* ------------------------------------------------------------------ */
/* Basic helpers                                                      */
/* ------------------------------------------------------------------ */

enum {
    K_ADT = 1,
    K_PAIR = 2,
    K_REC = 3,
    K_STR = 4,
    K_CLOSURE = 5,
    K_ARR = 6,
    K_MAP = 7,
    K_CONT = 8,
    K_CHAR = 9,
    K_FLOAT = 10,
    K_INT = 11,
    K_TAIL = 12,
    K_COUNT = 13,
};

void rt_panic(const char *msg) {
    fflush(stdout);
    fprintf(stderr, "vuna runtime error: %s\n", msg);
    exit(1);
}

void rt_match_fail(void) {
    rt_panic("non-exhaustive pattern match");
}

#ifdef VN_STATS
/* Allocation header used only in instrumentation builds. */
typedef union {
    size_t size;
    max_align_t align;
} VnAllocHdr;

typedef struct {
    uint64_t malloc_calls;
    uint64_t free_calls;
    uint64_t realloc_calls;
    uint64_t alloc_bytes;
    uint64_t free_bytes;
    uint64_t live_bytes;
    uint64_t peak_live_bytes;
    uint64_t retains;
    uint64_t releases;
    uint64_t obj_allocs[K_COUNT];
    uint64_t obj_frees[K_COUNT];
    uint64_t handles_started;
    uint64_t handles_finished;
    uint64_t handler_stacks_live;
    uint64_t handler_stacks_peak;
    uint64_t handler_stack_bytes_live;
    uint64_t conts_created;
    uint64_t conts_live;
} VnStats;

static VnStats g_stats;
static int g_stats_atexit_registered = 0;

static void stats_add_alloc(size_t n) {
    g_stats.malloc_calls++;
    g_stats.alloc_bytes += (uint64_t)n;
    g_stats.live_bytes += (uint64_t)n;
    if (g_stats.live_bytes > g_stats.peak_live_bytes)
        g_stats.peak_live_bytes = g_stats.live_bytes;
}

static void stats_add_free(size_t n) {
    g_stats.free_calls++;
    g_stats.free_bytes += (uint64_t)n;
    if (g_stats.live_bytes >= (uint64_t)n) g_stats.live_bytes -= (uint64_t)n;
    else g_stats.live_bytes = 0;
}

static void stats_add_realloc(size_t old_n, size_t new_n) {
    g_stats.realloc_calls++;
    g_stats.alloc_bytes += (uint64_t)new_n;
    g_stats.free_bytes += (uint64_t)old_n;
    if (new_n >= old_n) {
        g_stats.live_bytes += (uint64_t)(new_n - old_n);
        if (g_stats.live_bytes > g_stats.peak_live_bytes)
            g_stats.peak_live_bytes = g_stats.live_bytes;
    } else {
        g_stats.live_bytes -= (uint64_t)(old_n - new_n);
    }
}

static const char *stats_kind_name(uint32_t k) {
    switch (k) {
    case K_ADT: return "ADT";
    case K_PAIR: return "PAIR";
    case K_REC: return "REC";
    case K_STR: return "STR";
    case K_CLOSURE: return "CLOSURE";
    case K_ARR: return "ARR";
    case K_MAP: return "MAP";
    case K_CONT: return "CONT";
    case K_CHAR: return "CHAR";
    case K_FLOAT: return "FLOAT";
    case K_INT: return "INT";
    case K_TAIL: return "TAIL";
    default: return "UNKNOWN";
    }
}

void rt_stats_reset(void) {
    memset(&g_stats, 0, sizeof(g_stats));
}

void rt_stats_dump(void) {
    fprintf(stderr,
            "vn_stats malloc_calls=%llu free_calls=%llu realloc_calls=%llu "
            "alloc_bytes=%llu free_bytes=%llu live_bytes=%llu peak_live_bytes=%llu "
            "retains=%llu releases=%llu "
            "handles_started=%llu handles_finished=%llu "
            "handler_stacks_live=%llu handler_stacks_peak=%llu handler_stack_bytes_live=%llu "
            "conts_created=%llu conts_live=%llu\n",
            (unsigned long long)g_stats.malloc_calls,
            (unsigned long long)g_stats.free_calls,
            (unsigned long long)g_stats.realloc_calls,
            (unsigned long long)g_stats.alloc_bytes,
            (unsigned long long)g_stats.free_bytes,
            (unsigned long long)g_stats.live_bytes,
            (unsigned long long)g_stats.peak_live_bytes,
            (unsigned long long)g_stats.retains,
            (unsigned long long)g_stats.releases,
            (unsigned long long)g_stats.handles_started,
            (unsigned long long)g_stats.handles_finished,
            (unsigned long long)g_stats.handler_stacks_live,
            (unsigned long long)g_stats.handler_stacks_peak,
            (unsigned long long)g_stats.handler_stack_bytes_live,
            (unsigned long long)g_stats.conts_created,
            (unsigned long long)g_stats.conts_live);
    for (uint32_t k = 1; k < K_COUNT; k++) {
        fprintf(stderr, "vn_stats_obj kind=%s allocs=%llu frees=%llu\n",
                stats_kind_name(k),
                (unsigned long long)g_stats.obj_allocs[k],
                (unsigned long long)g_stats.obj_frees[k]);
    }
    fflush(stderr);
}

#define stat_obj_alloc(k) do { \
    if ((k) > 0 && (k) < K_COUNT) g_stats.obj_allocs[(k)]++; \
} while (0)
#define stat_obj_free(k) do { \
    if ((k) > 0 && (k) < K_COUNT) g_stats.obj_frees[(k)]++; \
} while (0)
#define stat_retain() (g_stats.retains++)
#define stat_release() (g_stats.releases++)
#define stat_handle_start() (g_stats.handles_started++)
#define stat_handle_finish() (g_stats.handles_finished++)
#define stat_handler_stack_alloc(bytes) do { \
    g_stats.handler_stacks_live++; \
    if (g_stats.handler_stacks_live > g_stats.handler_stacks_peak) \
        g_stats.handler_stacks_peak = g_stats.handler_stacks_live; \
    g_stats.handler_stack_bytes_live += (uint64_t)(bytes); \
} while (0)
#define stat_handler_stack_free(bytes) do { \
    if (g_stats.handler_stacks_live > 0) g_stats.handler_stacks_live--; \
    if (g_stats.handler_stack_bytes_live >= (uint64_t)(bytes)) \
        g_stats.handler_stack_bytes_live -= (uint64_t)(bytes); \
    else g_stats.handler_stack_bytes_live = 0; \
} while (0)
#define stat_cont_create() do { g_stats.conts_created++; g_stats.conts_live++; } while (0)
#define stat_cont_free() do { if (g_stats.conts_live > 0) g_stats.conts_live--; } while (0)
#else
void rt_stats_reset(void) {}
void rt_stats_dump(void) {}
#define stat_obj_alloc(k) ((void)0)
#define stat_obj_free(k) ((void)0)
#define stat_retain() ((void)0)
#define stat_release() ((void)0)
#define stat_handle_start() ((void)0)
#define stat_handle_finish() ((void)0)
#define stat_handler_stack_alloc(bytes) ((void)0)
#define stat_handler_stack_free(bytes) ((void)0)
#define stat_cont_create() ((void)0)
#define stat_cont_free() ((void)0)
#endif

static void *xmalloc(size_t n) {
#ifdef VN_STATS
    if (!n) n = 1;
    VnAllocHdr *h = (VnAllocHdr *)malloc(sizeof(VnAllocHdr) + n);
    if (!h) rt_panic("out of memory");
    h->size = n;
    stats_add_alloc(n);
    return (void *)(h + 1);
#else
    void *p = malloc(n ? n : 1);
    if (!p) rt_panic("out of memory");
    return p;
#endif
}

static void *xcalloc(size_t n, size_t sz) {
#ifdef VN_STATS
    if (!n) n = 1;
    if (!sz) sz = 1;
    size_t total = n * sz;
    VnAllocHdr *h = (VnAllocHdr *)calloc(1, sizeof(VnAllocHdr) + total);
    if (!h) rt_panic("out of memory");
    h->size = total;
    stats_add_alloc(total);
    return (void *)(h + 1);
#else
    void *p = calloc(n ? n : 1, sz ? sz : 1);
    if (!p) rt_panic("out of memory");
    return p;
#endif
}

static void *xrealloc(void *p, size_t n) {
#ifdef VN_STATS
    if (!n) n = 1;
    if (!p) {
        VnAllocHdr *h = (VnAllocHdr *)malloc(sizeof(VnAllocHdr) + n);
        if (!h) rt_panic("out of memory");
        h->size = n;
        stats_add_alloc(n);
        return (void *)(h + 1);
    }
    VnAllocHdr *h = ((VnAllocHdr *)p) - 1;
    size_t old_n = h->size;
    VnAllocHdr *nh = (VnAllocHdr *)realloc(h, sizeof(VnAllocHdr) + n);
    if (!nh) rt_panic("out of memory");
    nh->size = n;
    stats_add_realloc(old_n, n);
    return (void *)(nh + 1);
#else
    void *q = realloc(p, n ? n : 1);
    if (!q) rt_panic("out of memory");
    return q;
#endif
}

static void xfree(void *p) {
    if (!p) return;
#ifdef VN_STATS
    VnAllocHdr *h = ((VnAllocHdr *)p) - 1;
    size_t n = h->size;
    stats_add_free(n);
    free(h);
#else
    free(p);
#endif
}

typedef struct {
    uint32_t kind;
    uint32_t tag;
    uint32_t len;
    uint32_t cap;
    uint32_t rc;
} Obj;

typedef struct ArrObj ArrObj;
static ArrObj *as_arr(Val v);

typedef struct {
    Obj h;
    double val;
} FloatObj;

typedef struct {
    Obj h;
    int64_t val;
} IntObj;

typedef struct {
    Obj h;
    VnFn fn;
    uint32_t argc;
    Val args[];
} TailObj;

static Obj *as_obj(Val v, const char *what) {
    if (v == 0 || (v & 1)) rt_panic(what);
    return (Obj *)v;
}

/* ------------------------------------------------------------------ */
/* Tagged integers                                                    */
/* ------------------------------------------------------------------ */

Val rt_int(int64_t n) {
    if (n >= -(1LL << 62) && n <= (1LL << 62) - 1) {
        return ((Val)(uint64_t)n << 1) | 1;
    }
    IntObj *o = (IntObj *)xcalloc(1, sizeof(IntObj));
    o->h.kind = K_INT;
    o->h.rc = 1;
    o->val = n;
    stat_obj_alloc(K_INT);
    return (Val)o;
}

int rt_is_int(Val v) {
    if (v & 1) return 1;
    if (v == 0 || v < 4096) return 0;
    return ((Obj *)v)->kind == K_INT;
}

int64_t rt_as_int(Val v) {
    if (v & 1) return ((int64_t)v) >> 1;
    if (v == 0 || v < 4096) rt_panic("expected Int");
    Obj *o = (Obj *)v;
    if (o->kind != K_INT) rt_panic("expected Int");
    return ((IntObj *)o)->val;
}

Val rt_char_new(int32_t code) {
    Obj *o = (Obj *)xcalloc(1, sizeof(Obj));
    o->kind = K_CHAR;
    o->tag = 0;
    o->len = (uint32_t)code;
    o->rc = 1;
    stat_obj_alloc(K_CHAR);
    return (Val)o;
}

int rt_is_char(Val v) {
    return v != 0 && !(v & 1) && ((Obj *)v)->kind == K_CHAR;
}

int64_t rt_char_code(Val c) {
    if (!rt_is_char(c)) rt_panic("expected Char");
    return (int64_t)((Obj *)c)->len;
}

Val rt_char_to_int(Val c) {
    return rt_int(rt_char_code(c));
}

Val rt_int_to_char(Val i) {
    int64_t code = rt_as_int(i);
    if (code < 0 || code > 0x10FFFF) rt_panic("intToChar out of range");
    return rt_char_new((int32_t)code);
}

Val rt_char_to_string(Val c) {
    uint32_t code = (uint32_t)rt_char_code(c);
    if (code < 0x80) {
        char b = (char)code;
        return rt_str_new(&b, 1);
    }
    if (code < 0x800) {
        char b[2] = { (char)(0xC0 | (code >> 6)), (char)(0x80 | (code & 0x3F)) };
        return rt_str_new(b, 2);
    }
    if (code < 0x10000) {
        char b[3] = { (char)(0xE0 | (code >> 12)), (char)(0x80 | ((code >> 6) & 0x3F)), (char)(0x80 | (code & 0x3F)) };
        return rt_str_new(b, 3);
    }
    char b[4] = { (char)(0xF0 | (code >> 18)), (char)(0x80 | ((code >> 12) & 0x3F)), (char)(0x80 | ((code >> 6) & 0x3F)), (char)(0x80 | (code & 0x3F)) };
    return rt_str_new(b, 4);
}

Val rt_float_new(double d) {
    FloatObj *o = (FloatObj *)xcalloc(1, sizeof(FloatObj));
    o->h.kind = K_FLOAT;
    o->h.tag = 0;
    o->h.rc = 1;
    o->val = d;
    stat_obj_alloc(K_FLOAT);
    return (Val)o;
}

int rt_is_float(Val v) {
    return v != 0 && !(v & 1) && ((Obj *)v)->kind == K_FLOAT;
}

double rt_float_as_double(Val v) {
    if (!rt_is_float(v)) rt_panic("expected Float");
    return ((FloatObj *)v)->val;
}

Val rt_int_to_float(Val i) {
    return rt_float_new((double)rt_as_int(i));
}

Val rt_float_to_int(Val f) {
    return rt_int((int64_t)rt_float_as_double(f));
}

Val rt_sqrt(Val v) {
    double d = rt_is_float(v) ? rt_float_as_double(v) : (double)rt_as_int(v);
    return rt_float_new(sqrt(d));
}
Val rt_abs(Val v) {
    if (rt_is_float(v)) return rt_float_new(fabs(rt_float_as_double(v)));
    int64_t x = rt_as_int(v);
    return rt_int(x < 0 ? -x : x);
}

Val rt_str_from_float(Val f) {
    char buf[64];
    int n = snprintf(buf, sizeof(buf), "%.15g", rt_float_as_double(f));
    return rt_str_new(buf, (size_t)n);
}

/* ------------------------------------------------------------------ */
/* ADT / pair / records                                               */
/* ------------------------------------------------------------------ */

typedef struct {
    Obj h;
    Val fields[];
} AdtObj;

Val rt_alloc_adt(uint32_t ctor, uint32_t n, Val *fields) {
    AdtObj *o = (AdtObj *)xcalloc(1, sizeof(AdtObj) + (size_t)n * sizeof(Val));
    o->h.kind = K_ADT;
    o->h.tag = ctor;
    o->h.len = n;
    o->h.rc = 1;
    for (uint32_t i = 0; i < n; i++) o->fields[i] = rt_retain(fields[i]);
    stat_obj_alloc(K_ADT);
    return (Val)o;
}

int rt_is_adt(Val v) {
    return v != 0 && !(v & 1) && ((Obj *)v)->kind == K_ADT;
}

uint32_t rt_adt_tag(Val v) {
    if (!rt_is_adt(v)) rt_panic("expected data value");
    return ((Obj *)v)->tag;
}

Val rt_adt_field(Val v, uint32_t i) {
    if (!rt_is_adt(v)) rt_panic("expected data value");
    AdtObj *o = (AdtObj *)v;
    if (i >= o->h.len) rt_panic("constructor field out of range");
    return o->fields[i];
}

int rt_is_ctor(Val v, uint32_t ctor) {
    return rt_is_adt(v) && ((Obj *)v)->tag == ctor;
}

/* Pair/tuple object used by tuple syntax. */
Val rt_tuple_make(uint32_t n, Val *fields) {
    AdtObj *o = (AdtObj *)xcalloc(1, sizeof(AdtObj) + (size_t)n * sizeof(Val));
    o->h.kind = K_PAIR;
    o->h.tag = 0;
    o->h.len = n;
    o->h.rc = 1;
    for (uint32_t i = 0; i < n; i++) o->fields[i] = rt_retain(fields[i]);
    stat_obj_alloc(K_PAIR);
    return (Val)o;
}

Val rt_pair_make(Val a, Val b) {
    Val fs[2] = { a, b };
    return rt_tuple_make(2, fs);
}

int rt_is_pair(Val v) {
    return v != 0 && !(v & 1) && ((Obj *)v)->kind == K_PAIR;
}

uint32_t rt_pair_count(Val v) {
    if (!rt_is_pair(v)) rt_panic("expected pair/tuple");
    return ((Obj *)v)->len;
}

Val rt_pair_field(Val v, uint32_t i) {
    if (!rt_is_pair(v)) rt_panic("expected pair/tuple");
    AdtObj *o = (AdtObj *)v;
    if (i >= o->h.len) rt_panic("pair field out of range");
    return o->fields[i];
}

Val rt_first(Val v) { return rt_retain(rt_pair_field(v, 0)); }
Val rt_second(Val v) { return rt_retain(rt_pair_field(v, 1)); }

typedef struct {
    Obj h;
    uint32_t *ids;
    Val *vals;
} RecObj;

Val rt_alloc_rec(uint32_t n, const uint32_t *ids, const Val *vals) {
    RecObj *o = (RecObj *)xcalloc(1, sizeof(RecObj));
    o->h.kind = K_REC;
    o->h.len = n;
    o->h.rc = 1;
    o->ids = (uint32_t *)xcalloc(n ? n : 1, sizeof(uint32_t));
    o->vals = (Val *)xcalloc(n ? n : 1, sizeof(Val));
    for (uint32_t i = 0; i < n; i++) {
        o->ids[i] = ids[i];
        o->vals[i] = rt_retain(vals[i]);
    }
    stat_obj_alloc(K_REC);
    return (Val)o;
}

int rt_is_rec(Val v) {
    return v != 0 && !(v & 1) && ((Obj *)v)->kind == K_REC;
}

uint32_t rt_rec_count(Val v) {
    if (!rt_is_rec(v)) rt_panic("expected record");
    return ((Obj *)v)->len;
}

int rt_rec_has(Val v, uint32_t id) {
    if (!rt_is_rec(v)) return 0;
    RecObj *o = (RecObj *)v;
    for (uint32_t i = 0; i < o->h.len; i++) {
        if (o->ids[i] == id) return 1;
    }
    return 0;
}

Val rt_rec_get(Val v, uint32_t id) {
    if (!rt_is_rec(v)) rt_panic("expected record");
    RecObj *o = (RecObj *)v;
    for (uint32_t i = 0; i < o->h.len; i++) {
        if (o->ids[i] == id) return o->vals[i];
    }
    rt_panic("record field missing");
    return 0;
}

Val rt_rec_set(Val v, uint32_t id, Val val) {
    if (!rt_is_rec(v)) rt_panic("record update needs a record");
    RecObj *o = (RecObj *)v;
    uint32_t found = o->h.len;
    for (uint32_t i = 0; i < o->h.len; i++) {
        if (o->ids[i] == id) { found = i; break; }
    }
    uint32_t n = o->h.len + (found == o->h.len ? 1 : 0);
    uint32_t *ids = (uint32_t *)xcalloc(n ? n : 1, sizeof(uint32_t));
    Val *vals = (Val *)xcalloc(n ? n : 1, sizeof(Val));
    for (uint32_t i = 0; i < o->h.len; i++) {
        ids[i] = o->ids[i];
        if (found == i) vals[i] = rt_retain(val);
        else vals[i] = rt_retain(o->vals[i]);
    }
    if (found == o->h.len) {
        ids[o->h.len] = id;
        vals[o->h.len] = rt_retain(val);
    }
    RecObj *r = (RecObj *)xcalloc(1, sizeof(RecObj));
    r->h.kind = K_REC;
    r->h.len = n;
    r->h.rc = 1;
    r->ids = ids;
    r->vals = vals;
    stat_obj_alloc(K_REC);
    return (Val)r;
}

/* ------------------------------------------------------------------ */
/* Strings                                                            */
/* ------------------------------------------------------------------ */

typedef struct {
    Obj h;
    char data[];
} StrObj;

Val rt_str_new(const char *data, size_t len) {
    StrObj *o = (StrObj *)xmalloc(sizeof(StrObj) + len + 1);
    o->h.kind = K_STR;
    o->h.tag = 0;
    o->h.len = (uint32_t)len;
    o->h.rc = 1;
    if (len) memcpy(o->data, data, len);
    o->data[len] = '\0';
    stat_obj_alloc(K_STR);
    return (Val)o;
}

int rt_is_str(Val v) {
    return v != 0 && !(v & 1) && ((Obj *)v)->kind == K_STR;
}

static StrObj *as_str(Val v) {
    if (!rt_is_str(v)) rt_panic("expected String");
    return (StrObj *)v;
}

Val rt_panic_val(Val msg) {
    StrObj *s = as_str(msg);
    rt_panic(s->data);
    return 0;
}

void rt_refl(Val unit) {
    (void)unit;
}

void rt_eq_trans(Val a, Val b) {
    (void)a;
    (void)b;
}

Val rt_transport(Val proof, Val value) {
    (void)proof;
    return rt_retain(value);
}

Val rt_str_concat(Val a, Val b) {
    StrObj *x = as_str(a);
    StrObj *y = as_str(b);
    size_t n = (size_t)x->h.len + (size_t)y->h.len;
    StrObj *o = (StrObj *)xmalloc(sizeof(StrObj) + n + 1);
    o->h.kind = K_STR;
    o->h.tag = 0;
    o->h.len = (uint32_t)n;
    o->h.rc = 1;
    if (x->h.len) memcpy(o->data, x->data, x->h.len);
    if (y->h.len) memcpy(o->data + x->h.len, y->data, y->h.len);
    o->data[n] = '\0';
    stat_obj_alloc(K_STR);
    return (Val)o;
}

Val rt_str_concat_many(uint32_t n, Val *parts) {
    size_t total = 0;
    for (uint32_t i = 0; i < n; i++) total += as_str(parts[i])->h.len;
    StrObj *o = (StrObj *)xmalloc(sizeof(StrObj) + total + 1);
    o->h.kind = K_STR;
    o->h.tag = 0;
    o->h.len = (uint32_t)total;
    o->h.rc = 1;
    size_t at = 0;
    for (uint32_t i = 0; i < n; i++) {
        StrObj *p = as_str(parts[i]);
        if (p->h.len) memcpy(o->data + at, p->data, p->h.len);
        at += p->h.len;
    }
    o->data[total] = '\0';
    stat_obj_alloc(K_STR);
    return (Val)o;
}

int rt_str_eq(Val a, Val b) {
    StrObj *x = as_str(a);
    StrObj *y = as_str(b);
    if (x->h.len != y->h.len) return 0;
    return memcmp(x->data, y->data, x->h.len) == 0;
}

int rt_str_eq_cstr(Val a, const char *s, size_t len) {
    StrObj *x = as_str(a);
    if (x->h.len != len) return 0;
    return memcmp(x->data, s, len) == 0;
}

/* ------------------------------------------------------------------ */
/* Closures                                                           */
/* ------------------------------------------------------------------ */

typedef struct {
    Obj h;
    VnFn fn;
    uint32_t arity;
    uint32_t nenv;
    uint32_t nbound;
    Val data[];
} ClosureObj;

Val rt_closure(VnFn fn, uint32_t arity, uint32_t nenv, Val *env) {
    ClosureObj *o = (ClosureObj *)xcalloc(1, sizeof(ClosureObj) + (size_t)nenv * sizeof(Val));
    o->h.kind = K_CLOSURE;
    o->h.tag = 0;
    o->h.cap = arity;
    o->h.len = nenv;
    o->h.rc = 1;
    o->fn = fn;
    o->arity = arity;
    o->nenv = nenv;
    o->nbound = 0;
    for (uint32_t i = 0; i < nenv; i++) o->data[i] = rt_retain(env[i]);
    stat_obj_alloc(K_CLOSURE);
    return (Val)o;
}

Val rt_apply(Val fn, uint32_t argc, Val *argv) {
    if (fn == 0 || (fn & 1) || ((Obj *)fn)->kind != K_CLOSURE) {
        rt_panic("attempt to call a non-function value");
    }
    ClosureObj *c = (ClosureObj *)fn;
    uint32_t total = c->nbound + argc;
    if (total < c->arity) {
        ClosureObj *n = (ClosureObj *)xcalloc(
            1, sizeof(ClosureObj) + (size_t)(c->nenv + total) * sizeof(Val));
        n->h.kind = K_CLOSURE;
        n->h.cap = c->arity;
        n->h.len = c->nenv + total;
        n->h.rc = 1;
        n->fn = c->fn;
        n->arity = c->arity;
        n->nenv = c->nenv;
        n->nbound = total;
        for (uint32_t i = 0; i < c->nenv; i++) n->data[i] = rt_retain(c->data[i]);
        for (uint32_t i = 0; i < c->nbound; i++) n->data[c->nenv + i] = rt_retain(c->data[c->nenv + i]);
        for (uint32_t i = 0; i < argc; i++) n->data[c->nenv + c->nbound + i] = rt_retain(argv[i]);
        stat_obj_alloc(K_CLOSURE);
        return (Val)n;
    }
    Val stackbuf[16];
    uint32_t need = c->arity;
    Val *args = need <= 16 ? stackbuf : (Val *)xmalloc((size_t)need * sizeof(Val));
    for (uint32_t i = 0; i < c->nbound && i < need; i++) {
        args[i] = c->data[c->nenv + i];
    }
    uint32_t take = need - c->nbound;
    for (uint32_t i = 0; i < take; i++) args[c->nbound + i] = argv[i];
    Val envp = 0;
    Val *env_ptr = c->nenv ? &c->data[0] : NULL;
    (void)envp;
    Val result = c->fn(env_ptr, need ? args : NULL);
    if (need > 16) xfree(args);
    if (argc > take) {
        Val over = rt_apply(result, argc - take, argv + take);
        rt_release(result);
        return over;
    }
    return result;
}

Val rt_tail_make(VnFn fn, uint32_t argc, Val *args) {
    TailObj *o = (TailObj *)xcalloc(1, sizeof(TailObj) + (size_t)argc * sizeof(Val));
    o->h.kind = K_TAIL;
    o->h.len = argc;
    o->h.rc = 1;
    o->fn = fn;
    o->argc = argc;
    for (uint32_t i = 0; i < argc; i++) o->args[i] = rt_retain(args[i]);
    stat_obj_alloc(K_TAIL);
    return (Val)o;
}

Val rt_force(Val v) {
    while (v != 0 && !(v & 1) && ((Obj *)v)->kind == K_TAIL) {
        TailObj *t = (TailObj *)v;
        Val next = t->fn(NULL, t->argc ? t->args : NULL);
        rt_release(v);
        v = next;
    }
    return v;
}

Val rt_call_top(VnFn fn, uint32_t argc, Val *args) {
    Val r = fn(NULL, argc ? args : NULL);
    return rt_force(r);
}

Val rt_rec_replace_value(Val rec, Val oldv, Val newv) {
    if (!rt_is_rec(rec)) rt_panic("recReplaceValue expects record");
    RecObj *o = (RecObj *)rec;
    for (uint32_t i = 0; i < o->h.len; i++) {
        if (rt_eq(o->vals[i], oldv))
            return rt_rec_set(rec, o->ids[i], newv);
    }
    return rt_retain(rec);
}

/* ------------------------------------------------------------------ */
/* Equality / ordering                                                */
/* ------------------------------------------------------------------ */

int rt_eq(Val a, Val b) {
    if (a == b) return 1;
    if (rt_is_int(a) && rt_is_int(b)) return rt_as_int(a) == rt_as_int(b);
    if (rt_is_int(a) || rt_is_int(b)) return 0;
    if (a == 0 || b == 0) return 0;
    Obj *oa = (Obj *)a;
    Obj *ob = (Obj *)b;
    if (oa->kind != ob->kind) return 0;
    switch (oa->kind) {
    case K_STR: {
        StrObj *x = (StrObj *)a;
        StrObj *y = (StrObj *)b;
        return x->h.len == y->h.len && memcmp(x->data, y->data, x->h.len) == 0;
    }
    case K_ADT: {
        if (oa->tag != ob->tag || oa->len != ob->len) return 0;
        AdtObj *x = (AdtObj *)a;
        AdtObj *y = (AdtObj *)b;
        for (uint32_t i = 0; i < oa->len; i++) {
            if (!rt_eq(x->fields[i], y->fields[i])) return 0;
        }
        return 1;
    }
    case K_PAIR: {
        if (oa->len != ob->len) return 0;
        AdtObj *x = (AdtObj *)a;
        AdtObj *y = (AdtObj *)b;
        for (uint32_t i = 0; i < oa->len; i++) {
            if (!rt_eq(x->fields[i], y->fields[i])) return 0;
        }
        return 1;
    }
    case K_REC: {
        RecObj *x = (RecObj *)a;
        RecObj *y = (RecObj *)b;
        if (x->h.len != y->h.len) return 0;
        for (uint32_t i = 0; i < x->h.len; i++) {
            if (!rt_rec_has(b, x->ids[i])) return 0;
            if (!rt_eq(x->vals[i], rt_rec_get(b, x->ids[i]))) return 0;
        }
        return 1;
    }
    case K_CHAR:
        return oa->len == ob->len;
    case K_FLOAT:
        return ((FloatObj *)a)->val == ((FloatObj *)b)->val;
    default:
        return 0;
    }
}

int rt_ne(Val a, Val b) { return !rt_eq(a, b); }

static int rt_compare(Val a, Val b) {
    if (rt_is_int(a) && rt_is_int(b)) {
        int64_t x = rt_as_int(a), y = rt_as_int(b);
        return x < y ? -1 : (x > y ? 1 : 0);
    }
    if (rt_is_str(a) && rt_is_str(b)) {
        StrObj *x = (StrObj *)a;
        StrObj *y = (StrObj *)b;
        uint32_t n = x->h.len < y->h.len ? x->h.len : y->h.len;
        int c = memcmp(x->data, y->data, n);
        if (c != 0) return c < 0 ? -1 : 1;
        return x->h.len < y->h.len ? -1 : (x->h.len > y->h.len ? 1 : 0);
    }
    if (rt_is_float(a) && rt_is_float(b)) {
        double x = rt_float_as_double(a), y = rt_float_as_double(b);
        return x < y ? -1 : (x > y ? 1 : 0);
    }
    if (rt_is_char(a) && rt_is_char(b)) {
        int64_t x = rt_char_code(a), y = rt_char_code(b);
        return x < y ? -1 : (x > y ? 1 : 0);
    }
    rt_panic("ordering comparison expects matching Int/String/Float/Char values");
    return 0;
}

int rt_lt(Val a, Val b) { return rt_compare(a, b) < 0; }
int rt_le(Val a, Val b) { return rt_compare(a, b) <= 0; }
int rt_gt(Val a, Val b) { return rt_compare(a, b) > 0; }
int rt_ge(Val a, Val b) { return rt_compare(a, b) >= 0; }

/* ------------------------------------------------------------------ */
/* Arithmetic                                                         */
/* ------------------------------------------------------------------ */

static double rt_num_double(Val v) {
    if (rt_is_float(v)) return rt_float_as_double(v);
    if (rt_is_int(v)) return (double)rt_as_int(v);
    rt_panic("expected numeric value");
    return 0.0;
}

Val rt_add(Val a, Val b) {
    if (rt_is_float(a) || rt_is_float(b)) return rt_float_new(rt_num_double(a) + rt_num_double(b));
    uint64_t x = (uint64_t)rt_as_int(a), y = (uint64_t)rt_as_int(b);
    return rt_int((int64_t)(x + y));
}
Val rt_sub(Val a, Val b) {
    if (rt_is_float(a) || rt_is_float(b)) return rt_float_new(rt_num_double(a) - rt_num_double(b));
    uint64_t x = (uint64_t)rt_as_int(a), y = (uint64_t)rt_as_int(b);
    return rt_int((int64_t)(x - y));
}
Val rt_mul(Val a, Val b) {
    if (rt_is_float(a) || rt_is_float(b)) return rt_float_new(rt_num_double(a) * rt_num_double(b));
    uint64_t x = (uint64_t)rt_as_int(a), y = (uint64_t)rt_as_int(b);
    return rt_int((int64_t)(x * y));
}

Val rt_div(Val a, Val b) {
    if (rt_is_float(a) || rt_is_float(b)) return rt_float_new(rt_num_double(a) / rt_num_double(b));
    int64_t x = rt_as_int(a), y = rt_as_int(b);
    if (y == 0) rt_panic("division by zero");
    if (x == INT64_MIN && y == -1) return rt_int(INT64_MIN);
    return rt_int(x / y);
}

Val rt_mod(Val a, Val b) {
    int64_t x = rt_as_int(a), y = rt_as_int(b);
    if (y == 0) rt_panic("division by zero");
    if (x == INT64_MIN && y == -1) return rt_int(0);
    return rt_int(x % y);
}

Val rt_neg(Val a) {
    if (rt_is_float(a)) return rt_float_new(-rt_float_as_double(a));
    return rt_int((int64_t)(0ULL - (uint64_t)rt_as_int(a)));
}

Val rt_bit_and(Val a, Val b) { return rt_int(rt_as_int(a) & rt_as_int(b)); }
Val rt_bit_or(Val a, Val b) { return rt_int(rt_as_int(a) | rt_as_int(b)); }
Val rt_bit_xor(Val a, Val b) { return rt_int(rt_as_int(a) ^ rt_as_int(b)); }
Val rt_bit_not(Val a) { return rt_int(~rt_as_int(a)); }
Val rt_bit_shl(Val a, Val b) {
    int64_t x = rt_as_int(a), n = rt_as_int(b);
    if (n < 0 || n >= 64) return rt_int(0);
    return rt_int((int64_t)((uint64_t)x << n));
}
Val rt_bit_shr(Val a, Val b) {
    int64_t x = rt_as_int(a), n = rt_as_int(b);
    if (n < 0 || n >= 64) return rt_int(0);
    return rt_int((int64_t)((uint64_t)x >> n));
}

/* ------------------------------------------------------------------ */
/* String builtins                                                    */
/* ------------------------------------------------------------------ */

Val rt_str_length(Val s) {
    StrObj *x = as_str(s);
    return rt_int((int64_t)x->h.len);
}

Val rt_str_at(Val s, Val i) {
    StrObj *x = as_str(s);
    int64_t idx = rt_as_int(i);
    if (idx < 0 || (uint64_t)idx >= x->h.len) rt_panic("strAt out of bounds");
    return rt_int((unsigned char)x->data[idx]);
}

Val rt_str_substring(Val start, Val len, Val s) {
    StrObj *x = as_str(s);
    int64_t st = rt_as_int(start);
    int64_t ln = rt_as_int(len);
    int64_t slen = (int64_t)x->h.len;
    if (st < 0) st = 0;
    if (st > slen) st = slen;
    if (ln < 0) ln = 0;
    if (st + ln > slen) ln = slen - st;
    return rt_str_new(x->data + st, (size_t)ln);
}

Val rt_str_from_int(Val i) {
    char buf[32];
    int n = snprintf(buf, sizeof(buf), "%lld", (long long)rt_as_int(i));
    return rt_str_new(buf, (size_t)n);
}

Val rt_str_to_int(Val s) {
    StrObj *x = as_str(s);
    char *end = NULL;
    long long v = strtoll(x->data, &end, 10);
    if (end == x->data || *end != '\0') rt_panic("strToInt: invalid integer");
    return rt_int((int64_t)v);
}

Val rt_str_from_code(Val c) {
    int64_t code = rt_as_int(c);
    if (code < 0 || code > 255) rt_panic("strFromCode out of range");
    char ch = (char)code;
    return rt_str_new(&ch, 1);
}

Val rt_str_to_float(Val s) {
    StrObj *x = as_str(s);
    char *end = NULL;
    double v = strtod(x->data, &end);
    if (end == x->data || *end != '\0') rt_panic("strToFloat: invalid float");
    return rt_float_new(v);
}


Val rt_str_of_val(Val v) {
    if (rt_is_str(v)) return rt_retain(v);
    if (rt_is_int(v)) return rt_str_from_int(v);
    if (rt_is_char(v)) return rt_char_to_string(v);
    if (rt_is_float(v)) return rt_str_from_float(v);
    rt_panic("string interpolation supports only String, Int, Float and Char");
    return 0;
}

/* ------------------------------------------------------------------ */
/* Structural show (used by deriving Show / showValue)                */
/* ------------------------------------------------------------------ */

static const char **g_ctor_names = NULL;
static uint32_t *g_ctor_arities = NULL;
static size_t g_ctor_cap = 0;

void rt_register_ctor(uint32_t id, const char *name, uint32_t arity) {
    if ((size_t)id >= g_ctor_cap) {
        size_t ncap = g_ctor_cap ? g_ctor_cap * 2 : 64;
        while (ncap <= (size_t)id) ncap *= 2;
        g_ctor_names = (const char **)xrealloc(g_ctor_names, ncap * sizeof(const char *));
        g_ctor_arities = (uint32_t *)xrealloc(g_ctor_arities, ncap * sizeof(uint32_t));
        for (size_t i = g_ctor_cap; i < ncap; i++) {
            g_ctor_names[i] = NULL;
            g_ctor_arities[i] = 0;
        }
        g_ctor_cap = ncap;
    }
    g_ctor_names[id] = name;
    g_ctor_arities[id] = arity;
}

typedef struct {
    char *data;
    size_t len;
    size_t cap;
} ShowBuf;

static void sb_need(ShowBuf *b, size_t extra) {
    if (b->len + extra + 1 > b->cap) {
        size_t ncap = b->cap ? b->cap * 2 : 64;
        while (ncap < b->len + extra + 1) ncap *= 2;
        b->data = (char *)xrealloc(b->data, ncap);
        b->cap = ncap;
    }
}

static void sb_putn(ShowBuf *b, const char *s, size_t n) {
    sb_need(b, n);
    memcpy(b->data + b->len, s, n);
    b->len += n;
    b->data[b->len] = '\0';
}

static void sb_puts(ShowBuf *b, const char *s) {
    sb_putn(b, s, strlen(s));
}

static void sb_show_val(ShowBuf *b, Val v, int nested);

static int show_is_atom(Val v) {
    if (rt_is_int(v) || rt_is_str(v) || rt_is_char(v) || rt_is_float(v)) return 1;
    if (rt_is_adt(v)) return ((Obj *)v)->len == 0;
    return 0;
}

static void sb_show_quoted(ShowBuf *b, StrObj *x) {
    sb_putn(b, "\"", 1);
    for (uint32_t i = 0; i < x->h.len; i++) {
        unsigned char c = (unsigned char)x->data[i];
        if (c == '"') sb_puts(b, "\\\"");
        else if (c == '\\') sb_puts(b, "\\\\");
        else if (c == '\n') sb_puts(b, "\\n");
        else if (c == '\t') sb_puts(b, "\\t");
        else if (c == '\r') sb_puts(b, "\\r");
        else {
            char ch = (char)c;
            sb_putn(b, &ch, 1);
        }
    }
    sb_putn(b, "\"", 1);
}

static void sb_show_val(ShowBuf *b, Val v, int nested) {
    if (rt_is_int(v)) {
        char buf[32];
        int n = snprintf(buf, sizeof(buf), "%lld", (long long)rt_as_int(v));
        sb_putn(b, buf, (size_t)n);
        return;
    }
    if (rt_is_str(v)) {
        sb_show_quoted(b, (StrObj *)v);
        return;
    }
    if (rt_is_char(v)) {
        int64_t code = rt_char_code(v);
        if (code == '\n') sb_puts(b, "'\\n'");
        else if (code == '\t') sb_puts(b, "'\\t'");
        else if (code == '\r') sb_puts(b, "'\\r'");
        else if (code == '\\') sb_puts(b, "'\\\\'");
        else if (code == '\'') sb_puts(b, "'\\''");
        else {
            sb_puts(b, "'");
            char c = (char)code;
            sb_putn(b, &c, 1);
            sb_puts(b, "'");
        }
        return;
    }
    if (rt_is_float(v)) {
        char buf[64];
        int n = snprintf(buf, sizeof(buf), "%.15g", rt_float_as_double(v));
        sb_putn(b, buf, (size_t)n);
        return;
    }
    if (v == 0 || (v & 1)) {
        sb_puts(b, "<invalid>");
        return;
    }
    Obj *o = (Obj *)v;
    if (o->kind == K_ADT) {
        AdtObj *a = (AdtObj *)v;
        const char *name = (o->tag < g_ctor_cap && g_ctor_names && g_ctor_names[o->tag])
            ? g_ctor_names[o->tag] : "<ctor>";
        if (nested && o->len > 0) sb_puts(b, "(");
        sb_puts(b, name);
        for (uint32_t i = 0; i < o->len; i++) {
            sb_puts(b, " ");
            int wrap = !show_is_atom(a->fields[i]);
            if (wrap) sb_puts(b, "(");
            sb_show_val(b, a->fields[i], 0);
            if (wrap) sb_puts(b, ")");
        }
        if (nested && o->len > 0) sb_puts(b, ")");
        return;
    }
    if (o->kind == K_PAIR) {
        AdtObj *a = (AdtObj *)v;
        if (o->len == 1) {
            sb_puts(b, "(");
            sb_show_val(b, a->fields[0], 0);
            sb_puts(b, ",)");
            return;
        }
        sb_puts(b, "(");
        for (uint32_t i = 0; i < o->len; i++) {
            if (i) sb_puts(b, ", ");
            sb_show_val(b, a->fields[i], 0);
        }
        sb_puts(b, ")");
        return;
    }
    if (o->kind == K_REC) {
        RecObj *r = (RecObj *)v;
        sb_puts(b, "{ ");
        for (uint32_t i = 0; i < r->h.len; i++) {
            if (i) sb_puts(b, ", ");
            char buf[32];
            int n = snprintf(buf, sizeof(buf), "#%u = ", r->ids[i]);
            sb_putn(b, buf, (size_t)n);
            sb_show_val(b, r->vals[i], 0);
        }
        sb_puts(b, " }");
        return;
    }
    if (o->kind == K_CLOSURE) {
        sb_puts(b, "<function>");
        return;
    }
    if (o->kind == K_ARR) {
        sb_puts(b, "<array>");
        return;
    }
    if (o->kind == K_MAP) {
        sb_puts(b, "<map>");
        return;
    }
    sb_puts(b, "<value>");
}

Val rt_show_val(Val v) {
    ShowBuf b;
    b.data = (char *)xmalloc(64);
    b.data[0] = '\0';
    b.len = 0;
    b.cap = 64;
    sb_show_val(&b, v, 0);
    Val res = rt_str_new(b.data ? b.data : "", b.len);
    xfree(b.data);
    return res;
}

/* ------------------------------------------------------------------ */
/* IO / process builtins                                              */
/* ------------------------------------------------------------------ */

void rt_print(Val s) {
    StrObj *x = as_str(s);
    if (x->h.len) fwrite(x->data, 1, x->h.len, stdout);
}

void rt_println(Val s) {
    rt_print(s);
    fputc('\n', stdout);
}

void rt_eprint(Val s) {
    StrObj *x = as_str(s);
    if (x->h.len) fwrite(x->data, 1, x->h.len, stderr);
}

void rt_eprintln(Val s) {
    rt_eprint(s);
    fputc('\n', stderr);
}

Val rt_read_file(Val path) {
    StrObj *p = as_str(path);
    FILE *f = fopen(p->data, "rb");
    if (!f) rt_panic("readFile: cannot open file");
    if (fseek(f, 0, SEEK_END) != 0) { fclose(f); rt_panic("readFile: seek failed"); }
    long sz = ftell(f);
    if (sz < 0) { fclose(f); rt_panic("readFile: ftell failed"); }
    rewind(f);
    char *buf = (char *)xmalloc((size_t)sz + 1);
    size_t got = fread(buf, 1, (size_t)sz, f);
    fclose(f);
    Val s = rt_str_new(buf, got);
    xfree(buf);
    return s;
}

void rt_write_file(Val path, Val content) {
    StrObj *p = as_str(path);
    StrObj *c = as_str(content);
    FILE *f = fopen(p->data, "wb");
    if (!f) rt_panic("writeFile: cannot open file");
    if (c->h.len) fwrite(c->data, 1, c->h.len, f);
    fclose(f);
}

int rt_file_exists(Val path) {
    StrObj *p = as_str(path);
    struct stat st;
    return stat(p->data, &st) == 0;
}

Val rt_remove_file(Val path) {
    StrObj *p = as_str(path);
    return rt_int(unlink(p->data) == 0 ? 0 : 1);
}

Val rt_get_env(Val name) {
    StrObj *n = as_str(name);
    const char *v = getenv(n->data);
    if (!v) v = "";
    return rt_str_new(v, strlen(v));
}

Val rt_now(Val unit) {
    (void)unit;
    struct timespec ts;
    if (clock_gettime(CLOCK_MONOTONIC, &ts) != 0) return rt_int(0);
    return rt_int((int64_t)ts.tv_sec * 1000000000LL + (int64_t)ts.tv_nsec);
}

Val rt_nat_from_int(Val nval, uint32_t zeroId, uint32_t succId) {
    (void)zeroId; (void)succId;
    int64_t n = rt_as_int(nval);
    if (n < 0) n = 0;
    return rt_int(n);
}

Val rt_nat_to_int(Val n) {
    if (rt_is_int(n)) return n;
    return rt_int(0);
}

Val rt_nat_add(Val a, Val b) {
    return rt_int(rt_as_int(a) + rt_as_int(b));
}

Val rt_nat_sub(Val a, Val b) {
    int64_t x = rt_as_int(a), y = rt_as_int(b);
    if (x <= y) return rt_int(0);
    return rt_int(x - y);
}

Val rt_nat_mul(Val a, Val b) {
    return rt_int(rt_as_int(a) * rt_as_int(b));
}

Val rt_nat_succ_fn(Val *env, Val *args) {
    (void)env;
    return rt_int(rt_as_int(args[0]) + 1);
}

void rt_print_main_result(Val v) {
    if (rt_is_int(v)) printf("%lld", (long long)rt_as_int(v));
    else if (rt_is_float(v)) printf("%.15g", rt_float_as_double(v));
    else if (rt_is_str(v)) { StrObj *s = as_str(v); fwrite(s->data, 1, s->h.len, stdout); }
}

Val rt_system(Val cmd) {
    StrObj *c = as_str(cmd);
    fflush(stdout);
    int status = system(c->data);
    if (status == -1) return rt_int(-1);
    if (WIFEXITED(status)) return rt_int(WEXITSTATUS(status));
    return rt_int(status);
}

void rt_exit(Val code) {
    fflush(stdout);
    exit((int)rt_as_int(code));
}

static int g_argc = 0;
static char **g_argv = NULL;

void rt_set_args(int argc, char **argv) {
    g_argc = argc;
    g_argv = argv;
}

Val rt_arg_count(Val unit) {
    (void)unit;
    int n = g_argc - 1;
    return rt_int(n > 0 ? n : 0);
}

Val rt_arg_at(Val i) {
    int64_t idx = rt_as_int(i);
    int n = g_argc - 1;
    if (idx < 0 || idx >= n) rt_panic("argAt out of bounds");
    const char *s = g_argv[(int)idx + 1];
    return rt_str_new(s, strlen(s));
}

/* ------------------------------------------------------------------ */
/* Mutable arrays                                                     */
/* ------------------------------------------------------------------ */

struct ArrObj {
    Obj h;
    Val *data;
};

Val rt_array_new(Val unit) {
    (void)unit;
    ArrObj *o = (ArrObj *)xcalloc(1, sizeof(ArrObj));
    o->h.kind = K_ARR;
    o->h.len = 0;
    o->h.cap = 8;
    o->h.rc = 1;
    o->data = (Val *)xcalloc(8, sizeof(Val));
    stat_obj_alloc(K_ARR);
    return (Val)o;
}

static ArrObj *as_arr(Val v) {
    if (v == 0 || (v & 1) || ((Obj *)v)->kind != K_ARR) rt_panic("expected Array");
    return (ArrObj *)v;
}

void rt_array_push(Val arr, Val x) {
    ArrObj *a = as_arr(arr);
    if (a->h.len == a->h.cap) {
        a->h.cap = a->h.cap ? a->h.cap * 2 : 8;
        a->data = (Val *)xrealloc(a->data, (size_t)a->h.cap * sizeof(Val));
    }
    a->data[a->h.len++] = rt_retain(x);
}

Val rt_array_get(Val arr, Val i) {
    ArrObj *a = as_arr(arr);
    int64_t idx = rt_as_int(i);
    if (idx < 0 || (uint64_t)idx >= a->h.len) rt_panic("arrayGet out of bounds");
    return rt_retain(a->data[idx]);
}

void rt_array_set(Val arr, Val i, Val x) {
    ArrObj *a = as_arr(arr);
    int64_t idx = rt_as_int(i);
    if (idx < 0 || (uint64_t)idx >= a->h.len) rt_panic("arraySet out of bounds");
    rt_release(a->data[idx]);
    a->data[idx] = rt_retain(x);
}

void rt_array_clear(Val arr) {
    if (arr == 0 || (arr & 1) || ((Obj *)arr)->kind != K_ARR) rt_panic("arrayClear expects Array");
    ArrObj *a = (ArrObj *)arr;
    for (uint32_t i = 0; i < a->h.len; i++) rt_release(a->data[i]);
    a->h.len = 0;
}

Val rt_array_length(Val arr) {
    ArrObj *a = as_arr(arr);
    return rt_int((int64_t)a->h.len);
}

/* ------------------------------------------------------------------ */
/* Process / scheduler builtins                                       */
/* ------------------------------------------------------------------ */

Val rt_spawn_process(Val argv, Val cwd, Val outPath, Val errPath) {
    ArrObj *a = as_arr(argv);
    uint32_t n = a->h.len;
    if (n == 0) rt_panic("spawnProcess: empty argv");
    char **args = (char **)xcalloc((size_t)n + 1, sizeof(char *));
    for (uint32_t i = 0; i < n; i++) {
        StrObj *s = as_str(a->data[i]);
        args[i] = s->data;
    }
    args[n] = NULL;

    StrObj *cw = as_str(cwd);
    StrObj *out = as_str(outPath);
    StrObj *err = as_str(errPath);

    fflush(NULL);
    pid_t pid = fork();
    if (pid < 0) {
        xfree(args);
        return rt_int(-1);
    }
    if (pid == 0) {
        if (cw->h.len > 0 && chdir(cw->data) != 0) {
            dprintf(2, "spawnProcess: chdir %s: %s\n", cw->data, strerror(errno));
            _exit(127);
        }
        int devnull = open("/dev/null", O_RDONLY);
        if (devnull >= 0) {
            dup2(devnull, STDIN_FILENO);
            if (devnull > STDERR_FILENO) close(devnull);
        }
        int outfd = -1;
        if (out->h.len > 0) {
            outfd = open(out->data, O_WRONLY | O_CREAT | O_TRUNC, 0666);
            if (outfd < 0) {
                dprintf(2, "spawnProcess: open %s: %s\n", out->data, strerror(errno));
                _exit(127);
            }
            dup2(outfd, STDOUT_FILENO);
            if (outfd > STDERR_FILENO) close(outfd);
        }
        int errfd = -1;
        if (err->h.len > 0) {
            errfd = open(err->data, O_WRONLY | O_CREAT | O_TRUNC, 0666);
            if (errfd < 0) {
                dprintf(2, "spawnProcess: open %s: %s\n", err->data, strerror(errno));
                _exit(127);
            }
            dup2(errfd, STDERR_FILENO);
            if (errfd > STDERR_FILENO) close(errfd);
        }
        execvp(args[0], args);
        dprintf(2, "spawnProcess: cannot execute %s: %s\n", args[0], strerror(errno));
        _exit(127);
    }
    xfree(args);
    return rt_int((int64_t)pid);
}

Val rt_wait_process_any(Val unit) {
    (void)unit;
    int status = 0;
    pid_t pid;
    do {
        pid = waitpid(-1, &status, 0);
    } while (pid < 0 && errno == EINTR);
    if (pid < 0) {
        return rt_pair_make(rt_int(-1), rt_int(127));
    }
    int code = 1;
    if (WIFEXITED(status)) code = WEXITSTATUS(status);
    else if (WIFSIGNALED(status)) code = 128 + WTERMSIG(status);
    return rt_pair_make(rt_int((int64_t)pid), rt_int(code));
}

Val rt_self_exe(Val unit) {
    (void)unit;
    size_t cap = 1024;
    for (;;) {
        char *buf = (char *)xmalloc(cap);
        ssize_t n = readlink("/proc/self/exe", buf, cap - 1);
        if (n < 0) {
            xfree(buf);
            return rt_str_new("", 0);
        }
        if ((size_t)n < cap - 1) {
            buf[n] = '\0';
            Val res = rt_str_new(buf, (size_t)n);
            xfree(buf);
            return res;
        }
        xfree(buf);
        cap *= 2;
    }
}

Val rt_cpu_count(Val unit) {
    (void)unit;
    long n = sysconf(_SC_NPROCESSORS_ONLN);
    return rt_int(n > 0 ? n : 1);
}

Val rt_str_concat_arr(Val arr) {
    if (arr == 0 || (arr & 1) || ((Obj *)arr)->kind != K_ARR) rt_panic("strConcatArray expects Array");
    ArrObj *a = (ArrObj *)arr;
    size_t total = 0;
    for (uint32_t i = 0; i < a->h.len; i++) total += as_str(a->data[i])->h.len;
    StrObj *o = (StrObj *)xmalloc(sizeof(StrObj) + total + 1);
    o->h.kind = K_STR;
    o->h.tag = 0;
    o->h.len = (uint32_t)total;
    o->h.rc = 1;
    size_t at = 0;
    for (uint32_t i = 0; i < a->h.len; i++) {
        StrObj *p = as_str(a->data[i]);
        if (p->h.len) memcpy(o->data + at, p->data, p->h.len);
        at += p->h.len;
    }
    o->data[total] = '\0';
    stat_obj_alloc(K_STR);
    return (Val)o;
}

/* ------------------------------------------------------------------ */
/* Mutable string-keyed maps                                          */
/* ------------------------------------------------------------------ */

typedef struct {
    Obj h;
    Val *keys;
    Val *vals;
    size_t cap;
    size_t len;
    size_t used;
} MapObj;

#define MAP_EMPTY ((Val)0)
#define MAP_MIN_CAP 16

static uint64_t str_hash(StrObj *s) {
    uint64_t h = 1469598103934665603ULL;
    for (uint32_t i = 0; i < s->h.len; i++) {
        h ^= (unsigned char)s->data[i];
        h *= 1099511628211ULL;
    }
    return h;
}

Val rt_map_new(Val unit) {
    (void)unit;
    MapObj *m = (MapObj *)xcalloc(1, sizeof(MapObj));
    m->h.kind = K_MAP;
    m->h.rc = 1;
    m->cap = MAP_MIN_CAP;
    m->len = 0;
    m->used = 0;
    m->keys = (Val *)xcalloc(m->cap, sizeof(Val));
    m->vals = (Val *)xcalloc(m->cap, sizeof(Val));
    stat_obj_alloc(K_MAP);
    return (Val)m;
}

static MapObj *as_map(Val v) {
    if (v == 0 || (v & 1) || ((Obj *)v)->kind != K_MAP) rt_panic("expected Map");
    return (MapObj *)v;
}

static size_t map_slot(MapObj *m, Val key, int *found) {
    StrObj *ks = as_str(key);
    uint64_t h = str_hash(ks);
    size_t mask = m->cap - 1;
    size_t idx = (size_t)(h & mask);
    for (;;) {
        Val cur = m->keys[idx];
        if (cur == MAP_EMPTY) {
            *found = 0;
            return idx;
        }
        if (rt_str_eq(cur, key)) {
            *found = 1;
            return idx;
        }
        idx = (idx + 1) & mask;
    }
}

/* Backward-shift deletion for linear probing: avoid tombstones altogether,
 * so long-lived maps with insert/remove churn stay at live-sized capacity. */
static void map_delete_slot(MapObj *m, size_t hole) {
    size_t mask = m->cap - 1;
    size_t j = (hole + 1) & mask;
    while (m->keys[j] != MAP_EMPTY) {
        size_t ideal = (size_t)(str_hash(as_str(m->keys[j])) & mask);
        if (((hole - ideal) & mask) < ((j - ideal) & mask)) {
            m->keys[hole] = m->keys[j];
            m->vals[hole] = m->vals[j];
            hole = j;
        }
        j = (j + 1) & mask;
    }
    m->keys[hole] = MAP_EMPTY;
    m->vals[hole] = 0;
}

/* Rebuild the hash table at new_cap (power of two), moving ownership of
 * live keys/values without changing their reference counts.  This is used
 * for growth, tombstone purging, and shrinking. */
static void map_rehash(MapObj *m, size_t new_cap) {
    if (new_cap < MAP_MIN_CAP) new_cap = MAP_MIN_CAP;
    size_t old_cap = m->cap;
    Val *old_keys = m->keys;
    Val *old_vals = m->vals;
    m->cap = new_cap;
    m->keys = (Val *)xcalloc(m->cap, sizeof(Val));
    m->vals = (Val *)xcalloc(m->cap, sizeof(Val));
    m->len = 0;
    m->used = 0;
    for (size_t i = 0; i < old_cap; i++) {
        if (old_keys[i] != MAP_EMPTY) {
            int found = 0;
            size_t slot = map_slot(m, old_keys[i], &found);
            m->keys[slot] = old_keys[i];
            m->vals[slot] = old_vals[i];
            m->len++;
            m->used++;
        }
    }
    m->h.len = (uint32_t)m->len;
    xfree(old_keys);
    xfree(old_vals);
}

void rt_map_set(Val mval, Val k, Val v) {
    MapObj *m = as_map(mval);
    as_str(k);
    if ((m->len + 1) * 10 >= m->cap * 7) {
        map_rehash(m, m->cap * 2);
    }
    int found = 0;
    size_t slot = map_slot(m, k, &found);
    if (found) {
        rt_release(m->vals[slot]);
        m->vals[slot] = rt_retain(v);
        return;
    }
    m->len++;
    m->used = m->len;
    m->h.len = (uint32_t)m->len;
    m->keys[slot] = rt_retain(k);
    m->vals[slot] = rt_retain(v);
}

Val rt_map_get(Val mval, Val k, Val def) {
    MapObj *m = as_map(mval);
    int found = 0;
    size_t slot = map_slot(m, k, &found);
    return rt_retain(found ? m->vals[slot] : def);
}

int rt_map_has(Val mval, Val k) {
    MapObj *m = as_map(mval);
    int found = 0;
    (void)map_slot(m, k, &found);
    return found;
}

void rt_map_remove(Val mval, Val k) {
    MapObj *m = as_map(mval);
    int found = 0;
    size_t slot = map_slot(m, k, &found);
    if (found) {
        rt_release(m->keys[slot]);
        rt_release(m->vals[slot]);
        m->len--;
        map_delete_slot(m, slot);
        m->used = m->len;
        m->h.len = (uint32_t)m->len;
        /* Reclaim excess capacity after heavy deletion without thrashing
         * on small live sets. */
        while (m->cap > MAP_MIN_CAP && m->len * 10 < m->cap * 2) {
            map_rehash(m, m->cap / 2);
        }
    }
}

Val rt_map_keys(Val mval) {
    MapObj *m = as_map(mval);
    Val arr = rt_array_new(rt_int(0));
    for (size_t i = 0; i < m->cap; i++) {
        Val k = m->keys[i];
        if (k != MAP_EMPTY) {
            rt_array_push(arr, k);
        }
    }
    return arr;
}

/* ------------------------------------------------------------------ */
/* Effect handlers and one-shot continuations (B3)                    */
/* ------------------------------------------------------------------ */

typedef struct HandlerFrame HandlerFrame;

typedef struct ContObj {
    Obj h;
    ucontext_t ctx;
    HandlerFrame *hframe;
    HandlerFrame *savedTop;
    Val value;
    int used;
} ContObj;

struct HandlerFrame {
    HandlerFrame *parent;
    Val comp;
    Val ret;
    uint32_t nops;
    uint32_t *opIds;
    int *opKinds;
    Val *clauses;
    ucontext_t compCtx;
    ucontext_t schedCtx;
    char *stack;
    size_t stackSize;
    uint32_t rc;
    int done;
    int dead;
    Val finalVal;
    uint32_t pendingOpId;
    uint32_t pendingArgc;
    Val *pendingArgs;
    ContObj *pendingCont;
};

static HandlerFrame *gActiveTop = NULL;
static HandlerFrame *gNewHandler = NULL;

static void handler_frame_drop_storage(HandlerFrame *h) {
    if (h->stack) {
        stat_handler_stack_free(h->stackSize);
        xfree(h->stack);
        h->stack = NULL;
        h->stackSize = 0;
    }
    if (h->opIds) { xfree(h->opIds); h->opIds = NULL; }
    if (h->opKinds) { xfree(h->opKinds); h->opKinds = NULL; }
    if (h->clauses) { xfree(h->clauses); h->clauses = NULL; }
}

static void handler_frame_retain(HandlerFrame *h) {
    h->rc++;
}

static void handler_frame_release(HandlerFrame *h) {
    if (h == NULL) return;
    if (--h->rc > 0) return;
    handler_frame_drop_storage(h);
    xfree(h);
}

static void handler_frame_finish(HandlerFrame *h) {
    h->dead = 1;
    h->comp = 0;
    h->ret = 0;
    handler_frame_drop_storage(h);
    if (h->pendingArgs) {
        xfree(h->pendingArgs);
        h->pendingArgs = NULL;
    }
    stat_handle_finish();
}

static int handlerHasOp(HandlerFrame *h, uint32_t opId) {
    for (uint32_t i = 0; i < h->nops; i++) {
        if (h->opIds[i] == opId) return 1;
    }
    return 0;
}

static Val rt_cont_resume(ContObj *cont, Val val);
static Val rt_dispatch_op(HandlerFrame *h);

static Val rt_cont_apply_fn(Val *env, Val *args) {
    ContObj *c = (ContObj *)(uintptr_t)env[0];
    Val v = (args != NULL) ? args[0] : 0;
    return rt_cont_resume(c, v);
}

static Val rt_make_cont_closure(ContObj *cont) {
    Val env[1];
    env[0] = (Val)(uintptr_t)cont;
    return rt_closure(rt_cont_apply_fn, 1, 1, env);
}

static void rt_comp_entry(void) {
    HandlerFrame *h = gNewHandler;
    HandlerFrame *prev = h->parent;
    gActiveTop = h;
    Val v = rt_apply(h->comp, 0, NULL);
    h->finalVal = v;
    h->done = 1;
    gActiveTop = prev;
    if (swapcontext(&h->compCtx, &h->schedCtx) != 0) {
        rt_panic("effect continuation switch failed");
    }
    rt_panic("resumed completed effect computation");
}

static Val rt_dispatch_op(HandlerFrame *h) {
    uint32_t opId = h->pendingOpId;
    uint32_t argc = h->pendingArgc;
    Val *argv = h->pendingArgs;
    ContObj *cont = h->pendingCont;
    uint32_t idx = h->nops;
    for (uint32_t i = 0; i < h->nops; i++) {
        if (h->opIds[i] == opId) {
            idx = i;
            break;
        }
    }
    if (idx == h->nops) rt_panic("unhandled effect operation");
    Val clause = h->clauses[idx];
    int kind = h->opKinds[idx];
    h->pendingOpId = 0;
    h->pendingArgc = 0;
    h->pendingArgs = NULL;
    h->pendingCont = NULL;
    gActiveTop = h->parent;
    Val result;
    if (kind == 0) {
        /* fun: run clause body for the operation result, then resume once */
        Val opResult = rt_apply(clause, argc, argv);
        result = rt_cont_resume(cont, opResult);
        rt_release(opResult);
    } else if (kind == 1 || kind == 2) {
        /* ctl / linear ctl: pass continuation as the last argument */
        Val contVal = rt_make_cont_closure(cont);
        Val *cargs = (Val *)xmalloc((size_t)(argc + 1) * sizeof(Val));
        for (uint32_t i = 0; i < argc; i++) cargs[i] = argv[i];
        cargs[argc] = contVal;
        result = rt_apply(clause, argc + 1, cargs);
        xfree(cargs);
        rt_release(contVal);
    } else {
        /* final ctl: no continuation argument (abort) */
        result = rt_apply(clause, argc, argv);
    }
    for (uint32_t i = 0; i < argc; i++) rt_release(argv[i]);
    xfree(argv);
    rt_release((Val)cont);
    return result;
}

static Val rt_cont_resume(ContObj *cont, Val val) {
    if (cont->used) rt_panic("one-shot continuation resumed more than once");
    if (cont->hframe->dead) rt_panic("continuation used after handler returned");
    cont->used = 1;
    cont->value = rt_retain(val);
    HandlerFrame *h = cont->hframe;
    gActiveTop = cont->savedTop;
    if (swapcontext(&h->schedCtx, &cont->ctx) != 0) {
        rt_panic("effect continuation switch failed");
    }
    gActiveTop = h->parent;
    if (h->done) {
        Val args[1];
        args[0] = h->finalVal;
        Val result = rt_apply(h->ret, 1, args);
        rt_release(h->finalVal);
        h->finalVal = 0;
        return result;
    }
    return rt_dispatch_op(h);
}

Val rt_handle_run(Val comp, Val ret, uint32_t nops,
                  const uint32_t *opIds, const int *opKinds, Val *clauses) {
    HandlerFrame *h = (HandlerFrame *)xcalloc(1, sizeof(HandlerFrame));
    h->rc = 1;
    h->parent = gActiveTop;
    h->comp = comp;
    h->ret = ret;
    h->nops = nops;
    if (nops > 0) {
        h->opIds = (uint32_t *)xcalloc(nops, sizeof(uint32_t));
        h->opKinds = (int *)xcalloc(nops, sizeof(int));
        h->clauses = (Val *)xcalloc(nops, sizeof(Val));
        for (uint32_t i = 0; i < nops; i++) {
            h->opIds[i] = opIds[i];
            h->opKinds[i] = opKinds[i];
            h->clauses[i] = clauses[i];
        }
    }
    size_t stackSize = 16 * 1024 * 1024;
    h->stack = (char *)xmalloc(stackSize);
    h->stackSize = stackSize;
    stat_handle_start();
    stat_handler_stack_alloc(stackSize);
    if (getcontext(&h->compCtx) != 0) rt_panic("getcontext failed");
    h->compCtx.uc_stack.ss_sp = h->stack;
    h->compCtx.uc_stack.ss_size = stackSize;
    h->compCtx.uc_link = NULL;
    gNewHandler = h;
    gActiveTop = h;
    makecontext(&h->compCtx, rt_comp_entry, 0);
    if (swapcontext(&h->schedCtx, &h->compCtx) != 0) {
        rt_panic("effect handler switch failed");
    }
    gActiveTop = h->parent;
    Val result;
    if (h->done) {
        Val args[1];
        args[0] = h->finalVal;
        result = rt_apply(h->ret, 1, args);
        rt_release(h->finalVal);
        h->finalVal = 0;
    } else {
        result = rt_dispatch_op(h);
    }
    handler_frame_finish(h);
    handler_frame_release(h);
    return result;
}

Val rt_perform(uint32_t opId, uint32_t argc, Val *argv) {
    HandlerFrame *h = gActiveTop;
    while (h != NULL && !handlerHasOp(h, opId)) h = h->parent;
    if (h == NULL) rt_panic("unhandled effect operation");
    ContObj *cont = (ContObj *)xcalloc(1, sizeof(ContObj));
    cont->h.kind = K_CONT;
    cont->h.rc = 1;
    cont->hframe = h;
    cont->savedTop = gActiveTop;
    cont->used = 0;
    cont->value = 0;
    handler_frame_retain(h);
    stat_obj_alloc(K_CONT);
    stat_cont_create();
    h->pendingOpId = opId;
    h->pendingArgc = argc;
    h->pendingArgs = (Val *)xmalloc((size_t)(argc ? argc : 1) * sizeof(Val));
    for (uint32_t i = 0; i < argc; i++) h->pendingArgs[i] = rt_retain(argv[i]);
    h->pendingCont = cont;
    if (swapcontext(&cont->ctx, &h->schedCtx) != 0) {
        rt_panic("effect operation switch failed");
    }
    return rt_retain(cont->value);
}


/* ------------------------------------------------------------------ */
/* Reference counting (B5)                                            */
/* ------------------------------------------------------------------ */

Val rt_retain(Val v) {
    if (v == 0 || (v & 1)) return v;
    Obj *o = (Obj *)v;
    o->rc++;
    stat_retain();
    return v;
}

#define VN_RELEASE_DEPTH_LIMIT 256
static int g_release_depth = 0;

/* Deep structures fall back to an explicit worklist after bounded recursion. */
static void __attribute__((noinline)) rt_release_iterative(Val v) {
    if (v == 0 || (v & 1)) return;
    Val local[64];
    Val *stack = local;
    size_t slen = 0;
    size_t scap = 64;
    Val cur = v;
#define REL_PUSH(x) do { \
    Val _rv = (x); \
    if (_rv != 0 && !(_rv & 1)) { \
        if (slen == scap) { \
            size_t _ncap = scap * 2; \
            Val *_ns = (Val *)xmalloc(_ncap * sizeof(Val)); \
            memcpy(_ns, stack, slen * sizeof(Val)); \
            if (stack != local) xfree(stack); \
            stack = _ns; \
            scap = _ncap; \
        } \
        stack[slen++] = _rv; \
    } \
} while (0)

    for (;;) {
        if (cur != 0 && !(cur & 1)) {
            Obj *o = (Obj *)cur;
            stat_release();
            if (o->rc > 1) {
                o->rc--;
            } else {
                o->rc = 0;
                uint32_t k = o->kind;
                stat_obj_free(k);
                switch (k) {
                case K_ADT:
                case K_PAIR: {
                    AdtObj *a = (AdtObj *)o;
                    for (uint32_t i = 0; i < o->len; i++) REL_PUSH(a->fields[i]);
                    xfree(o);
                    break;
                }
                case K_REC: {
                    RecObj *r = (RecObj *)o;
                    for (uint32_t i = 0; i < o->len; i++) REL_PUSH(r->vals[i]);
                    xfree(r->ids);
                    xfree(r->vals);
                    xfree(r);
                    break;
                }
                case K_STR:
                case K_CHAR:
                case K_FLOAT:
                case K_INT:
                    xfree(o);
                    break;
                case K_TAIL: {
                    TailObj *t = (TailObj *)o;
                    for (uint32_t i = 0; i < t->argc; i++) REL_PUSH(t->args[i]);
                    xfree(o);
                    break;
                }
                case K_CLOSURE: {
                    ClosureObj *c = (ClosureObj *)o;
                    uint32_t n = c->nenv + c->nbound;
                    for (uint32_t i = 0; i < n; i++) REL_PUSH(c->data[i]);
                    xfree(c);
                    break;
                }
                case K_ARR: {
                    ArrObj *a = (ArrObj *)o;
                    for (uint32_t i = 0; i < a->h.len; i++) REL_PUSH(a->data[i]);
                    xfree(a->data);
                    xfree(a);
                    break;
                }
                case K_MAP: {
                    MapObj *m = (MapObj *)o;
                    for (size_t i = 0; i < m->cap; i++) {
                        Val k = m->keys[i];
                        if (k != MAP_EMPTY) {
                            REL_PUSH(k);
                            REL_PUSH(m->vals[i]);
                        }
                    }
                    xfree(m->keys);
                    xfree(m->vals);
                    xfree(m);
                    break;
                }
                case K_CONT: {
                    ContObj *c = (ContObj *)o;
                    REL_PUSH(c->value);
                    handler_frame_release(c->hframe);
                    stat_cont_free();
                    xfree(c);
                    break;
                }
                default:
                    break;
                }
            }
        }
        if (slen == 0) break;
        cur = stack[--slen];
    }
#undef REL_PUSH
    if (stack != local) xfree(stack);
}

void rt_release(Val v) {
    if (v == 0 || (v & 1)) return;
    Obj *o = (Obj *)v;
    if (o->rc > 1) {
        o->rc--;
        stat_release();
        return;
    }
    if (g_release_depth >= VN_RELEASE_DEPTH_LIMIT) {
        rt_release_iterative(v);
        return;
    }
    g_release_depth++;
    stat_release();
    o->rc = 0;
    uint32_t k = o->kind;
    stat_obj_free(k);
    switch (k) {
    case K_ADT:
    case K_PAIR: {
        AdtObj *a = (AdtObj *)o;
        for (uint32_t i = 0; i < o->len; i++) rt_release(a->fields[i]);
        xfree(o);
        break;
    }
    case K_REC: {
        RecObj *r = (RecObj *)o;
        for (uint32_t i = 0; i < o->len; i++) rt_release(r->vals[i]);
        xfree(r->ids);
        xfree(r->vals);
        xfree(r);
        break;
    }
    case K_STR:
    case K_CHAR:
    case K_FLOAT:
    case K_INT:
        xfree(o);
        break;
    case K_TAIL: {
        TailObj *t = (TailObj *)o;
        for (uint32_t i = 0; i < t->argc; i++) rt_release(t->args[i]);
        xfree(o);
        break;
    }
    case K_CLOSURE: {
        ClosureObj *c = (ClosureObj *)o;
        uint32_t n = c->nenv + c->nbound;
        for (uint32_t i = 0; i < n; i++) rt_release(c->data[i]);
        xfree(c);
        break;
    }
    case K_ARR: {
        ArrObj *a = (ArrObj *)o;
        for (uint32_t i = 0; i < a->h.len; i++) rt_release(a->data[i]);
        xfree(a->data);
        xfree(a);
        break;
    }
    case K_MAP: {
        MapObj *m = (MapObj *)o;
        for (size_t i = 0; i < m->cap; i++) {
            Val k = m->keys[i];
            if (k != MAP_EMPTY) {
                rt_release(k);
                rt_release(m->vals[i]);
            }
        }
        xfree(m->keys);
        xfree(m->vals);
        xfree(m);
        break;
    }
    case K_CONT: {
        ContObj *c = (ContObj *)o;
        rt_release(c->value);
        handler_frame_release(c->hframe);
        stat_cont_free();
        xfree(c);
        break;
    }
    default:
        break;
    }
    g_release_depth--;
}

void rt_init(void) {
#ifdef VN_STATS
    if (!g_stats_atexit_registered) {
        g_stats_atexit_registered = 1;
        atexit(rt_stats_dump);
    }
#endif
    struct rlimit rl;
    if (getrlimit(RLIMIT_STACK, &rl) != 0) return;
    rlim_t want = (rlim_t)256 * 1024 * 1024;
    if (rl.rlim_cur < want) {
        rlim_t next = want;
        if (rl.rlim_max != RLIM_INFINITY && next > rl.rlim_max) next = rl.rlim_max;
        rl.rlim_cur = next;
        (void)setrlimit(RLIMIT_STACK, &rl);
    }
}
