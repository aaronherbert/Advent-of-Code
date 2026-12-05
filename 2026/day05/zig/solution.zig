const std = @import("std");

const Kind = enum { append, mul, div, repl, oct, bksp };
const Btn = struct { kind: Kind, a: u64 = 0, sa: []const u8 = "", sb: []const u8 = "" };

fn parseU(s: []const u8) ?u64 {
    return std.fmt.parseInt(u64, s, 10) catch null;
}

fn apply(b: Btn, v: u64) ?u64 {
    var buf: [256]u8 = undefined;
    var out: [512]u8 = undefined;
    switch (b.kind) {
        .mul => return std.math.mul(u64, v, b.a) catch null,
        .div => return if (b.a == 0) null else v / b.a,
        .bksp => return v / 10,
        .oct => {
            const s = std.fmt.bufPrint(&buf, "{o}", .{v}) catch return null;
            return parseU(s);
        },
        .append => {
            if (v == 0) return parseU(b.sa);
            const s = std.fmt.bufPrint(&buf, "{d}{s}", .{ v, b.sa }) catch return null;
            return parseU(s);
        },
        .repl => {
            const s = std.fmt.bufPrint(&buf, "{d}", .{v}) catch return null;
            if (b.sa.len == 0) return v;
            var n: usize = 0;
            var i: usize = 0;
            while (i < s.len) {
                if (std.mem.startsWith(u8, s[i..], b.sa)) {
                    if (n + b.sb.len > out.len) return null;
                    @memcpy(out[n .. n + b.sb.len], b.sb);
                    n += b.sb.len;
                    i += b.sa.len;
                } else {
                    if (n + 1 > out.len) return null;
                    out[n] = s[i];
                    n += 1;
                    i += 1;
                }
            }
            if (n == 0) return 0;
            return parseU(out[0..n]);
        },
    }
}

pub fn main() !void {
    const alloc = std.heap.page_allocator;
    const data = try std.io.getStdIn().readToEndAlloc(alloc, 1 << 24);
    var btns = std.ArrayList(Btn).init(alloc);
    var i: usize = 0;
    while (i < data.len) : (i += 1) {
        if (data[i] != '[') continue;
        const j = std.mem.indexOfScalarPos(u8, data, i, ']') orelse break;
        const c = data[i + 1 .. j];
        i = j;
        if (std.mem.eql(u8, c, "oct")) {
            try btns.append(.{ .kind = .oct });
        } else if (std.mem.eql(u8, c, "bksp")) {
            try btns.append(.{ .kind = .bksp });
        } else if (c.len > 0 and c[0] == '*') {
            try btns.append(.{ .kind = .mul, .a = parseU(c[1..]) orelse continue });
        } else if (c.len > 0 and c[0] == '/') {
            try btns.append(.{ .kind = .div, .a = parseU(c[1..]) orelse continue });
        } else if (std.mem.indexOf(u8, c, "->")) |p| {
            try btns.append(.{ .kind = .repl, .sa = c[0..p], .sb = c[p + 2 ..] });
        } else {
            try btns.append(.{ .kind = .append, .sa = c });
        }
    }

    // part 1
    var seen = std.AutoHashMap(u64, void).init(alloc);
    try seen.put(0, {});
    var frontier = std.ArrayList(u64).init(alloc);
    try frontier.append(0);
    var d: usize = 0;
    while (d < 3) : (d += 1) {
        var next = std.ArrayList(u64).init(alloc);
        for (frontier.items) |v| {
            for (btns.items) |b| {
                if (apply(b, v)) |r| {
                    const g = try seen.getOrPut(r);
                    if (!g.found_existing) try next.append(r);
                }
            }
        }
        frontier = next;
    }
    var s1: u128 = 0;
    var it = seen.keyIterator();
    while (it.next()) |k| s1 += k.*;

    // part 2
    var vis = [_]bool{false} ** 10000;
    var stack = std.ArrayList(u64).init(alloc);
    vis[0] = true;
    try stack.append(0);
    var s2: u64 = 0;
    while (stack.pop()) |v| {
        s2 += v;
        for (btns.items) |b| {
            if (apply(b, v)) |r| {
                if (r <= 9999 and !vis[r]) {
                    vis[r] = true;
                    try stack.append(r);
                }
            }
        }
    }
    const out = std.io.getStdOut().writer();
    try out.print("{d}\n{d}\n", .{ s1, s2 });
}
