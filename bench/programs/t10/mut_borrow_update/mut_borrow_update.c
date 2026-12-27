/* mut_borrow_update 的 C 对照：与 mut_borrow_update.vuna 同算法——栈上 Point 原地
 * x += 1、y += 2 N 轮，最后把两个字段组合成一个输出值。N 从 argv 读；asm 屏障
 * 阻止 GCC 把循环折成闭式。 */
#include <inttypes.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

typedef struct {
  int64_t x;
  int64_t y;
} Point;

int main(int argc, char **argv) {
  int64_t n = argc > 1 ? strtoll(argv[1], NULL, 10) : 0;
  Point p = {0, 0};
  for (int64_t i = 0; i < n; i += 1) {
    p.x = p.x + 1;
    p.y = p.y + 2;
    __asm__ volatile("" : "+r"(p.x), "+r"(p.y));
  }
  printf("%" PRId64, p.x * 1000000 + p.y);
  return 0;
}
