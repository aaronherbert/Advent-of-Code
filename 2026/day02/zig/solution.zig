const std = @import("std");

fn idx(ch: u8) ?usize {
    return switch (ch) {
        'r' => 0,
        'o' => 1,
        'y' => 2,
        'g' => 3,
        'b' => 4,
        'v' => 5,
        else => null,
    };
}

pub fn main() !void {
    const alloc = std.heap.page_allocator;
    const data = try std.io.getStdIn().readToEndAlloc(alloc, 1 << 30);
    var cnt = [_]u64{0} ** 6;
    var pos: usize = 0;
    var total1: u64 = 0;
    for (data) |ch| {
        if (idx(ch)) |c| {
            cnt[c] += 1;
            var d = (c + 6 - pos) % 6;
            if (d == 0) d = 6;
            total1 += d;
            pos = c;
        }
    }
    var n: u64 = 0;
    for (cnt) |c| n += c;
    var total2: u64 = 0;
    var p: usize = 0;
    var i: u64 = 0;
    while (i < n) : (i += 1) {
        var d: usize = 6;
        while (d >= 1) : (d -= 1) {
            const c = (p + d) % 6;
            if (cnt[c] > 0) {
                cnt[c] -= 1;
                total2 += d;
                p = c;
                break;
            }
        }
    }
    const out = std.io.getStdOut().writer();
    try out.print("{d}\n{d}\n", .{ total1, total2 });
}
