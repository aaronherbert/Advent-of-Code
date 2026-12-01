const std = @import("std");

const Item = struct { id: u64, c: u32 };

fn lessAsc(_: void, a: Item, b: Item) bool {
    if (a.c != b.c) return a.c < b.c;
    return a.id < b.id;
}

pub fn main() !void {
    const alloc = std.heap.page_allocator;
    const data = try std.io.getStdIn().readToEndAlloc(alloc, 1 << 30);
    var map = std.AutoHashMap(u64, u32).init(alloc);
    var it = std.mem.tokenizeAny(u8, data, " \r\n\t,");
    while (it.next()) |tok| {
        const v = std.fmt.parseInt(u64, tok, 10) catch continue;
        const e = try map.getOrPut(v);
        if (!e.found_existing) e.value_ptr.* = 0;
        e.value_ptr.* += 1;
    }
    var items = std.ArrayList(Item).init(alloc);
    var mi = map.iterator();
    while (mi.next()) |e| try items.append(.{ .id = e.key_ptr.*, .c = e.value_ptr.* });
    std.mem.sort(Item, items.items, {}, lessAsc);
    const n = items.items.len;
    var p1: u64 = 1;
    var p2: u64 = 1;
    var i: usize = 0;
    while (i < 3 and i < n) : (i += 1) {
        p1 *= items.items[n - 1 - i].id;
        p2 *= items.items[i].id;
    }
    const out = std.io.getStdOut().writer();
    try out.print("{d}\n{d}\n", .{ p1, p2 });
}
