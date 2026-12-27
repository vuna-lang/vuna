/* ref_read 的 C 对照：与 ref_read.vuna 同算法——同一只读对像上循环读取 x + y N 次。 */
#include <inttypes.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

typedef struct {
  int64_t x;
  int64_t y;
} Pair;

int main(int argc, char **argv) {
  int64_t n = argc > 1 ? strtoll(argv[1], NULL, 10) : 0;
  Pair p = {1, 2};
  int64_t acc = 0;
  for (int64_t i = 0; i < n; i += 1) {
    __asm__ volatile("" : "+r"(p.x), "+r"(p.y));
    acc = acc + p.x + p.y;
  }
  printf("%" PRId64, acc);
  return 0;
}
