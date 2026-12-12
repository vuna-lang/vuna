# gdb 命令：native 运行时的堆 / 段 / trap / fiber 快捷检查。
#
# 用 `gdb -x scripts/gdb/vuna.py --args ...` 加载；需要未 strip 的编译器
# （`nix build .#vunac-native-debug`，或手动 `vunac pack` 的产物）。
# 加载时自动关闭 ASLR 随机化、放行 SIGPROF / SIGALRM、在 `rt_trap_*` 上断点。
import gdb

BLOCK_HEADER = 8
SEG_HEADER = 48
CARD_SHIFT = 9
FLAG_MARK = 1
FLAG_FREE = 2
FLAG_LEAF = 4
FLAG_OLD = 8
FLAG_NAMES = (
    (FLAG_MARK, "mark"),
    (FLAG_FREE, "free"),
    (FLAG_LEAF, "leaf"),
    (FLAG_OLD, "old"),
)
TRAPS = (
    "rt_trap_impossible",
    "rt_trap_impossible_at",
    "rt_trap_case",
    "rt_gc_trap_bad",
    "rt_trap_divzero",
    "rt_trap_array_oob",
    "rt_trap_oom",
    "rt_trap_mem_limit",
    "rt_trap_unhandled",
    "rt_trap_assert",
    "rt_trap_todo",
    "rt_trap_msg",
    "rt_trap_path_long",
    "rt_trap_thread_limit",
    "rt_trap_thread_table",
)


def _u64(addr):
    return int(gdb.parse_and_eval("*(unsigned long*)%d" % int(addr)))


def _sym(name):
    try:
        return int(gdb.parse_and_eval("(unsigned long)&%s" % name))
    except gdb.error:
        return 0


def _need(name):
    addr = _sym(name)
    if not addr:
        raise gdb.GdbError(
            "找不到符号 %s；用未 strip 的编译器（scripts/gdb/vuna.sh）" % name
        )
    return addr


def _addr(text):
    text = text.strip()
    if not text:
        raise gdb.GdbError("需要地址")
    return int(gdb.parse_and_eval(text))


def _flags(value):
    names = [name for bit, name in FLAG_NAMES if value & bit]
    return ",".join(names) if names else "-"


def _segments():
    seg = _u64(_need("rt_segs"))
    while seg:
        yield seg, _u64(seg + 16), _u64(seg + 32)
        seg = _u64(seg)


def _blocks(seg, end):
    blk = seg + SEG_HEADER
    while blk < end:
        header = _u64(blk)
        size = header & ~0xF
        if size < 16 or blk + size > end:
            return
        yield blk, header, size
        blk += size


class TrapBreak(gdb.Breakpoint):
    def __init__(self, name):
        super().__init__(name, internal=True)

    def stop(self):
        print("vuna trap: %s" % self.location)
        # 并发场景下真正的原因常在别的线程上：先给全线程栈，再给 GC 状态。
        gdb.execute("thread apply all bt 16")
        try:
            gdb.execute("vuna-gc")
        except gdb.error:
            pass
        return True


_trap_breaks = []


class Trap(gdb.Command):
    """vuna-trap：在 rt_trap_* 上停住并打印栈（加载时默认开）。"""

    def __init__(self):
        super().__init__("vuna-trap", gdb.COMMAND_USER)

    def invoke(self, arg, from_tty):
        global _trap_breaks
        if _trap_breaks:
            print("vuna-trap: 已设置 %d 个断点" % len(_trap_breaks))
            return
        for name in TRAPS:
            if _sym(name):
                _trap_breaks.append(TrapBreak(name))
        print("vuna-trap: %d 个断点" % len(_trap_breaks))


class Untrap(gdb.Command):
    """vuna-untrap：清除 vuna-trap 设置的断点。"""

    def __init__(self):
        super().__init__("vuna-untrap", gdb.COMMAND_USER)

    def invoke(self, arg, from_tty):
        global _trap_breaks
        for bp in _trap_breaks:
            bp.delete()
        _trap_breaks = []
        print("vuna-untrap: 已清除")


class Segs(gdb.Command):
    """vuna-segs：列出 heap 段（块区起点 / 结束 / 卡表）。"""

    def __init__(self):
        super().__init__("vuna-segs", gdb.COMMAND_USER)

    def invoke(self, arg, from_tty):
        count = 0
        for seg, end, cards in _segments():
            print(
                "seg=%#x blocks=[%#x,%#x) cards=%#x"
                % (seg, seg + SEG_HEADER, end, cards)
            )
            count += 1
        print("segments=%d" % count)


class Header(gdb.Command):
    """vuna-header ADDR：打印 ADDR 所在堆块的头（size / flags）。"""

    def __init__(self):
        super().__init__("vuna-header", gdb.COMMAND_USER)

    def invoke(self, arg, from_tty):
        obj = _addr(arg)
        header = _u64(obj - BLOCK_HEADER)
        print(
            "obj=%#x blk=%#x header=%#x size=%d flags=%s"
            % (obj, obj - BLOCK_HEADER, header, header & ~0xF, _flags(header & 0xF))
        )


class HeapFind(gdb.Command):
    """vuna-heap-find ADDR：在堆里找存有 ADDR 的字，打印所在块 / flags / 卡位。"""

    def __init__(self):
        super().__init__("vuna-heap-find", gdb.COMMAND_USER)

    def invoke(self, arg, from_tty):
        target = _addr(arg)
        hits = 0
        for seg, end, cards in _segments():
            for blk, header, size in _blocks(seg, end):
                payload = blk + BLOCK_HEADER
                for i in range(size // 8 - 1):
                    at = payload + 8 * i
                    if _u64(at) != target:
                        continue
                    cidx = (at - (seg + SEG_HEADER)) >> CARD_SHIFT
                    card = 0
                    if cards:
                        card = int(
                            gdb.parse_and_eval("*(unsigned char*)%d" % (cards + cidx))
                        )
                    print(
                        "ref blk=%#x hdr=%#x flags=%s card=%d at=%#x"
                        % (blk, header, _flags(header & 0xF), card, at)
                    )
                    hits += 1
        print("hits=%d" % hits)


class FreeWatch(gdb.Breakpoint):
    def __init__(self, header):
        super().__init__("*%#x" % header, gdb.BP_WATCHPOINT, internal=True)
        self.header = header

    def stop(self):
        value = _u64(self.header)
        if value & FLAG_FREE:
            print(
                "free: blk=%#x header=%#x flags=%s"
                % (self.header, value, _flags(value & 0xF))
            )
            gdb.execute("bt 20")
            return True
        if value & FLAG_OLD:
            print(
                "promote: blk=%#x header=%#x flags=%s"
                % (self.header, value, _flags(value & 0xF))
            )
            return False
        return False


class WatchFree(gdb.Command):
    """vuna-watch-free ADDR：监视块头，free 时停下并打印栈。"""

    def __init__(self):
        super().__init__("vuna-watch-free", gdb.COMMAND_USER)

    def invoke(self, arg, from_tty):
        header = _addr(arg) - BLOCK_HEADER
        FreeWatch(header)
        print("watch blk=%#x（free / promote 会打印）" % header)


class Fibers(gdb.Command):
    """vuna-fibers：打印 fiber 槽的 sp / hi / state。"""

    def __init__(self):
        super().__init__("vuna-fibers", gdb.COMMAND_USER)

    def invoke(self, arg, from_tty):
        tab = _need("rt_fiber_tab")
        count = _u64(_need("rt_fiber_n"))
        print("fibers=%d" % count)
        for i in range(count):
            slot = tab + 64 * i
            sp = _u64(slot)
            hi = _u64(slot + 16)
            state = _u64(slot + 24)
            print("  #%d state=%d sp=%#x hi=%#x" % (i, state, sp, hi))


class Gc(gdb.Command):
    """vuna-gc：GC 运行状态、worker ack 与最近一次结构性损坏记录。"""

    def __init__(self):
        super().__init__("vuna-gc", gdb.COMMAND_USER)

    def _get(self, name):
        addr = _sym(name)
        return _u64(addr) if addr else 0

    def invoke(self, arg, from_tty):
        workers = self._get("rt_gc_workers")
        print(
            "gc: running=%d phase=%d workers=%d gen=%d count=%d minor=%d "
            "live=%d mapped=%d segs=%d threads=%d parked=%d check=%d"
            % (
                self._get("rt_gc_running"),
                self._get("rt_gc_phase"),
                workers,
                self._get("rt_gc_worker_gen"),
                self._get("rt_gc_count"),
                self._get("rt_gc_minor"),
                self._get("rt_gc_live"),
                self._get("rt_heap_mapped"),
                self._count_segs(),
                self._get("rt_live_threads"),
                self._get("rt_parked"),
                self._get("rt_gc_check"),
            )
        )
        ack = _sym("rt_gc_worker_ack")
        if ack and workers:
            n = min(workers, 64)
            print("acks: " + " ".join(str(_u64(ack + 64 * i)) for i in range(n)))
        bad = _sym("rt_gc_bad_head")
        if bad:
            count = _u64(bad)
            if count:
                print(
                    "bad: count=%d kind=%d wid=%d header=%#x blk=%#x seg=%#x class=%d"
                    % (
                        count,
                        _u64(bad + 8),
                        _u64(bad + 16),
                        _u64(bad + 24),
                        _u64(bad + 32),
                        _u64(bad + 40),
                        _u64(bad + 48),
                    )
                )
            else:
                print("bad: none")

    def _count_segs(self):
        addr = _sym("rt_segs")
        n = 0
        while addr and n < 1048576:
            seg = _u64(addr)
            if not seg:
                break
            addr = seg
            n += 1
        return n


trap = Trap()
Untrap()
Segs()
Header()
HeapFind()
WatchFree()
Fibers()
Gc()

for _cmd in (
    "set pagination off",
    "set confirm off",
    "set disable-randomization on",
    "handle SIGPROF nostop noprint pass",
    "handle SIGALRM nostop noprint pass",
):
    try:
        gdb.execute(_cmd)
    except gdb.error:
        pass

trap.invoke("", False)
print(
    "vuna-gdb: 命令 vuna-trap / vuna-untrap / vuna-segs / vuna-header / "
    "vuna-heap-find / vuna-watch-free / vuna-fibers / vuna-gc"
)
