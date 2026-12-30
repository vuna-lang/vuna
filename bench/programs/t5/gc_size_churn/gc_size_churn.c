/* 手写 C 对照：与 gc_size_churn.vuna 同算法——先反复分配/释放 32 KiB 数组，
 * 再分配/释放 100 单元 List；只输出固定工作量校验和。 */
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

typedef struct Cell {
  int64_t head;
  struct Cell *tail;
} Cell;

static void *xmalloc(size_t bytes) {
  void *p = malloc(bytes);
  if (!p) {
    fputs("out of memory\n", stderr);
    abort();
  }
  return p;
}

int main(void) {
  int64_t acc = 0;
  for (int64_t i = 4000; i > 0; i -= 1) {
    int64_t *a = xmalloc(4096 * sizeof *a);
    for (int64_t j = 0; j < 4096; j += 1) a[j] = i;
    acc += a[2048] + 4096;
    free(a);
  }
  for (int64_t i = 40000; i > 0; i -= 1) {
    Cell *xs = NULL;
    for (int64_t j = 0; j < 100; j += 1) {
      Cell *c = xmalloc(sizeof *c);
      c->head = j;
      c->tail = xs;
      xs = c;
    }
    int64_t n = 0;
    for (Cell *p = xs; p; p = p->tail) n += 1;
    acc += n;
    while (xs) {
      Cell *next = xs->tail;
      free(xs);
      xs = next;
    }
  }
  printf("%lld\n", (long long)acc);
  return 0;
}
