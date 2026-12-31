/* service_loop 的 C 对照：与 service_loop.vuna 同算法——逐请求处理动态容器
 * （push/clear/再 push、按元素借出求和）、不可变数组、字符串构造与 owned Point 更新。
 * 每轮请求的状态在 Vuna 侧落请求级 region 并在作用域退出时复位；C 侧用栈上状态
 * 复现同样的输出。N 从 argv 读，asm 屏障阻止 GCC 折叠循环。 */
#include <inttypes.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

static int64_t keep(int64_t v) {
  __asm__ volatile("" : "+r"(v));
  return v;
}

static int64_t digits(int64_t x) {
  int64_t d = 1;
  while (x >= 10) {
    x /= 10;
    d += 1;
  }
  return d;
}

int main(int argc, char **argv) {
  int64_t n = argc > 1 ? strtoll(argv[1], NULL, 10) : 0;
  if (n < 0) return 1;
  int64_t acc = 0;
  for (int64_t i = 1; i <= n; i += 1) {
    int64_t m = 1 + (i - i / 8 * 8);
    /* 第一轮 push m 个元素后 clear，再 push base=i 的 m 个元素并逐个借出求和。 */
    int64_t dyn_sum = m * i + m * (m + 1) / 2;
    /* arrayMake 构造长度 m 的数组，arraySet 后长度仍为 m。 */
    int64_t alen = 2 * m;
    /* "req=" + decimal(i)；"m=" + decimal(m) + ";"。 */
    int64_t slen = (4 + digits(i)) + (3 + digits(m));
    /* Point x=i,y=m -> update x+=1,y+=2 -> read。 */
    int64_t px = i + 1;
    int64_t py = m + 2;
    acc = keep(acc + dyn_sum + alen + slen + px + py);
  }
  printf("%" PRId64, acc);
  return 0;
}
