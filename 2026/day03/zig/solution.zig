const std = @import("std");

pub fn main() !void {
    const alloc = std.heap.page_allocator;
    const data = try std.io.getStdIn().readToEndAlloc(alloc, 1 << 30);
    var rows = std.ArrayList([]const u8).init(alloc);
    var it = std.mem.splitScalar(u8, data, '\n');
    var w: usize = 0;
    while (it.next()) |l| {
        const t = std.mem.trim(u8, l, "\r \t");
        if (t.len == 0) continue;
        try rows.append(t);
        if (t.len > w) w = t.len;
    }
    const h = rows.items.len;
    const g = try alloc.alloc(bool, w * h);
    @memset(g, false);
    for (rows.items, 0..) |r, y| {
        for (r, 0..) |c, x| g[y * w + x] = (c == '#');
    }
    const W: i32 = @intCast(w);
    const H: i32 = @intCast(h);
    var p1: u64 = 0;
    var p2: u64 = 0;
    var y: i32 = 0;
    while (y < H) : (y += 1) {
        var x: i32 = 0;
        while (x < W) : (x += 1) {
            if (!g[@intCast(y * W + x)]) continue;
            var b: i32 = 0;
            while (b <= x and y + b < H) : (b += 1) {
                var a: i32 = 1;
                while (x + a < W and y + b + a < H) : (a += 1) {
                    if (!g[@intCast((y + b) * W + x + a)]) continue;
                    if (!g[@intCast((y + a) * W + x - b)]) continue;
                    if (!g[@intCast((y + b + a) * W + x + a - b)]) continue;
                    p2 += 1;
                    if (b == 0) p1 += 1;
                }
            }
        }
    }
    const out = std.io.getStdOut().writer();
    try out.print("{d}\n{d}\n", .{ p1, p2 });
}
