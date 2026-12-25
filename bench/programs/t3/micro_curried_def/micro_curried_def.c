/* micro_curried_def 的 C 对照：与 micro_curried_def.vuna 同算法（每轮一次
 * 「返回闭包再饱和调用」的展开结果；尾递归写成 while）。
 * C 侧用函数指针 + 环境指针保留一次间接调用，避免 -O2 把求和折成闭式；
 * N 从 argv 读，避免常量循环被折叠。 */
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

typedef int64_t (*Fn)(void *env, int64_t x);

static int64_t add_impl(void *env, int64_t x) {
  return x + *(const int64_t *)env;
}

static int64_t loop(int64_t n, int64_t acc) {
  Fn volatile fn = add_impl;
  while (n > 0) {
    int64_t k = n - (n / 1000) * 1000;
    acc += fn(&k, 1);
    n--;
  }
  return acc;
}

int main(int argc, char **argv) {
  int64_t n = argc > 1 ? strtoll(argv[1], NULL, 10) : 0;
  printf("%ld\n", (long)loop(n, 0));
  return 0;
}
