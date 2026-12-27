/* mut_array_update 的 C 对照：与 mut_array_update.vuna 同算法——256 槽定长数组，
 * 逐次 get + 1 / set，最后汇总。N 从 argv 读。 */
#include <inttypes.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

int main(int argc, char **argv) {
  int64_t n = argc > 1 ? strtoll(argv[1], NULL, 10) : 0;
  int64_t slots[256];
  for (int i = 0; i < 256; i += 1) slots[i] = 0;
  for (int64_t i = 0; i < n; i += 1) {
    int64_t pos = i & 255;
    int64_t v = slots[pos];
    slots[pos] = v + 1;
  }
  int64_t total = 0;
  for (int i = 0; i < 256; i += 1) total += slots[i];
  printf("%" PRId64, total);
  return 0;
}
