/* arena_chain 的 C 对照：与 arena_chain.vuna 同算法——按稳定下标建 N 个节点
 * （realloc 按倍数扩容），再按 NodeId（下标）遍历求和。N 从 argv 读。 */
#include <inttypes.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

int main(int argc, char **argv) {
  int64_t n = argc > 1 ? strtoll(argv[1], NULL, 10) : 0;
  if (n < 0) return 1;
  int64_t cap = 0;
  int64_t len = 0;
  int64_t *nodes = NULL;
  for (int64_t i = 0; i < n; i += 1) {
    if (len == cap) {
      cap = cap == 0 ? 8 : cap * 2;
      int64_t *grown = realloc(nodes, (size_t)cap * sizeof *nodes);
      if (!grown) {
        free(nodes);
        return 1;
      }
      nodes = grown;
    }
    nodes[len] = i;
    len += 1;
  }
  int64_t total = 0;
  for (int64_t i = 0; i < n; i += 1) total += nodes[i];
  printf("%" PRId64, total);
  free(nodes);
  return 0;
}
