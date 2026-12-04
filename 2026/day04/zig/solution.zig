const std = @import("std");

fn minPeriod(s: []const u8, t: []u8) usize {
    const n = s.len;
    if (n == 0) return 0;
    var p: usize = 1;
    while (p < n) : (p += 1) {
        @memset(t[0..p], 0);
        var ok = true;
        var r: usize = 0;
        for (s) |c| {
            if (c != '?') {
                if (t[r] == 0) {
                    t[r] = c;
                } else if (t[r] != c) {
                    ok = false;
                    break;
                }
            }
            r += 1;
            if (r == p) r = 0;
        }
        if (ok) return p;
    }
    return n;
}

pub fn main() !void {
    const alloc = std.heap.page_allocator;
    const data = try std.io.getStdIn().reader().readAllAlloc(alloc, 1 << 30);
    const t = try alloc.alloc(u8, data.len + 1);
    var all = try alloc.alloc(u8, data.len);
    var m: usize = 0;
    var total: usize = 0;
    var it = std.mem.tokenizeAny(u8, data, "\r\n \t");
    while (it.next()) |line| {
        total += minPeriod(line, t);
        @memcpy(all[m .. m + line.len], line);
        m += line.len;
    }
    const p2 = minPeriod(all[0..m], t);
    const out = std.io.getStdOut().writer();
    try out.print("{d}\n{d}\n", .{ total, p2 });
}
