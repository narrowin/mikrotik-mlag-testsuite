# FAIL — cable-packet-loss

Check failover when every frame leaving host1 on its cable to switch2 is lost. The cable keeps carrier, and frames in the other direction are left unfiltered.

- Step One-way cable loss is fail.
- Step Cable loss cleared is fail.
- Transport stream host1-host2-udp-via-switch2: forward, One-way cable loss: 158 datagrams lost at one every 50 ms, an outage of 7.85 to 7.95 s, above 4 s; reverse, One-way cable loss: 692 datagrams lost at one every 50 ms, an outage of 31.25 to 31.35 s, above 4 s; reverse, Cable loss cleared: 626 datagrams lost at one every 50 ms, an outage of 31.25 to 31.35 s, above 4 s.
- Transport stream host1-host2-tcp-via-switch2: forward, One-way cable loss: 217 records late, an outage of 52.27 to 52.32 s, above 7.3 s; forward, Cable loss cleared: 217 records late, an outage of 52.27 to 52.32 s, above 7.3 s; reverse, One-way cable loss: 213 records late, an outage of 65.845 to 65.895 s, above 7.3 s; reverse, Cable loss cleared: 213 records late, an outage of 65.845 to 65.895 s, above 7.3 s; reverse, Loss recovery: 213 records late, an outage of 65.845 to 65.895 s, and a 0 s limit allows no lost or late record; reverse, after the steps: 213 records late, an outage of 65.845 to 65.895 s, and a 0 s limit allows no lost or late record.
- Transport stream host1-host3-udp-via-switch2: forward, One-way cable loss: 158 datagrams lost at one every 50 ms, an outage of 7.85 to 7.95 s, above 4 s; reverse, One-way cable loss: 692 datagrams lost at one every 50 ms, an outage of 31.25 to 31.35 s, above 4 s; reverse, Cable loss cleared: 626 datagrams lost at one every 50 ms, an outage of 31.25 to 31.35 s, above 4 s.
- Transport stream host1-host3-tcp-via-switch2: forward, One-way cable loss: 217 records late, an outage of 52.784 to 52.834 s, above 7.3 s; forward, Cable loss cleared: 217 records late, an outage of 52.784 to 52.834 s, above 7.3 s; reverse, One-way cable loss: 213 records late, an outage of at least 67.269 s, above 7.3 s; reverse, Cable loss cleared: 213 records late, an outage of at least 67.269 s, above 7.3 s; reverse, Loss recovery: 213 records late, an outage of at least 67.269 s, and a 0 s limit allows no lost or late record; reverse, after the steps: 213 records late, an outage of at least 67.269 s, and a 0 s limit allows no lost or late record.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| One-way cable loss | host1:bond0 → host2:bond0 | 4 s | 377 at one ping every 100 ms | 39.104 to 39.312 s | fail |
| One-way cable loss | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| One-way cable loss | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| One-way cable loss | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| One-way cable loss | host1:bond0 → host3:bond0 | 4 s | 377 at one ping every 100 ms | 39.104 to 39.312 s | fail |
| One-way cable loss | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loss cleared | host1:bond0 → host2:bond0 | 4 s | 377 at one ping every 100 ms | 39.104 to 39.312 s | fail |
| Cable loss cleared | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loss cleared | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loss cleared | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loss cleared | host1:bond0 → host3:bond0 | 4 s | 377 at one ping every 100 ms | 39.104 to 39.312 s | fail |
| Cable loss cleared | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Loss recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Loss recovery | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Loss recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Loss recovery | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Loss recovery | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Loss recovery | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Transport streams

### host1-host2-udp-via-switch1 · UDP · PASS

**forward** · 1495 received · 191360 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 501 | 501 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 692 | 692 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1495 received · 191360 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 501 | 501 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 692 | 692 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch1 · TCP · PASS

**forward** · 1495 received · 382720 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 501 | 501 | no record late | pass |
| Cable loss cleared | 0 s | 692 | 692 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1495 received · 382720 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 501 | 501 | no record late | pass |
| Cable loss cleared | 0 s | 692 | 692 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host2-udp-via-switch2 · UDP · FAIL

forward, One-way cable loss: 158 datagrams lost at one every 50 ms, an outage of 7.85 to 7.95 s, above 4 s; reverse, One-way cable loss: 692 datagrams lost at one every 50 ms, an outage of 31.25 to 31.35 s, above 4 s; reverse, Cable loss cleared: 626 datagrams lost at one every 50 ms, an outage of 31.25 to 31.35 s, above 4 s

**forward** · 1337 received · 171136 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 4 s | 501 | 343 | 158 datagrams lost at one every 50 ms, an outage of 7.85 to 7.95 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Cable loss cleared | 4 s | 692 | 692 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 803 received · 102784 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 4 s | 501 | 93 | 692 datagrams lost at one every 50 ms, an outage of 31.25 to 31.35 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Cable loss cleared | 4 s | 692 | 408 | 626 datagrams lost at one every 50 ms, an outage of 31.25 to 31.35 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch2 · TCP · FAIL

forward, One-way cable loss: 217 records late, an outage of 52.27 to 52.32 s, above 7.3 s; forward, Cable loss cleared: 217 records late, an outage of 52.27 to 52.32 s, above 7.3 s; reverse, One-way cable loss: 213 records late, an outage of 65.845 to 65.895 s, above 7.3 s; reverse, Cable loss cleared: 213 records late, an outage of 65.845 to 65.895 s, above 7.3 s; reverse, Loss recovery: 213 records late, an outage of 65.845 to 65.895 s, and a 0 s limit allows no lost or late record; reverse, after the steps: 213 records late, an outage of 65.845 to 65.895 s, and a 0 s limit allows no lost or late record

**forward** · 666 received · 170496 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 7.3 s | 218 | 1 | 217 records late, an outage of 52.27 to 52.32 s, above 7.3 s | fail |
| Cable loss cleared | 7.3 s | 146 | 146 | 217 records late, an outage of 52.27 to 52.32 s, above 7.3 s | fail |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 403 received · 103168 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 7.3 s | 219 | 6 | 213 records late, an outage of 65.845 to 65.895 s, above 7.3 s | fail |
| Cable loss cleared | 7.3 s | 0 | 0 | 213 records late, an outage of 65.845 to 65.895 s, above 7.3 s | fail |
| Loss recovery | 0 s | 0 | 0 | 213 records late, an outage of 65.845 to 65.895 s, and a 0 s limit allows no lost or late record | fail |
| after the steps | 0 s | 0 | 0 | 213 records late, an outage of 65.845 to 65.895 s, and a 0 s limit allows no lost or late record | fail |

### host2-host3-udp-via-switch1 · UDP · PASS

**forward** · 1495 received · 191360 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 501 | 501 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 692 | 692 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1495 received · 191360 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 501 | 501 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 692 | 692 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch1 · TCP · PASS

**forward** · 1495 received · 382720 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 501 | 501 | no record late | pass |
| Cable loss cleared | 0 s | 692 | 692 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1495 received · 382720 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 501 | 501 | no record late | pass |
| Cable loss cleared | 0 s | 692 | 692 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch2 · UDP · PASS

**forward** · 1495 received · 191360 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 501 | 501 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 692 | 692 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1495 received · 191360 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 501 | 501 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 692 | 692 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch2 · TCP · PASS

**forward** · 1495 received · 382720 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 501 | 501 | no record late | pass |
| Cable loss cleared | 0 s | 692 | 692 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1495 received · 382720 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 501 | 501 | no record late | pass |
| Cable loss cleared | 0 s | 692 | 692 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch1 · UDP · PASS

**forward** · 1495 received · 191360 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 501 | 501 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 692 | 692 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1495 received · 191360 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 501 | 501 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 692 | 692 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch1 · TCP · PASS

**forward** · 1495 received · 382720 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 501 | 501 | no record late | pass |
| Cable loss cleared | 0 s | 692 | 692 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1495 received · 382720 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 501 | 501 | no record late | pass |
| Cable loss cleared | 0 s | 692 | 692 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch2 · UDP · FAIL

forward, One-way cable loss: 158 datagrams lost at one every 50 ms, an outage of 7.85 to 7.95 s, above 4 s; reverse, One-way cable loss: 692 datagrams lost at one every 50 ms, an outage of 31.25 to 31.35 s, above 4 s; reverse, Cable loss cleared: 626 datagrams lost at one every 50 ms, an outage of 31.25 to 31.35 s, above 4 s

**forward** · 1337 received · 171136 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 4 s | 501 | 343 | 158 datagrams lost at one every 50 ms, an outage of 7.85 to 7.95 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Cable loss cleared | 4 s | 692 | 692 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 803 received · 102784 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 4 s | 501 | 93 | 692 datagrams lost at one every 50 ms, an outage of 31.25 to 31.35 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Cable loss cleared | 4 s | 692 | 408 | 626 datagrams lost at one every 50 ms, an outage of 31.25 to 31.35 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch2 · TCP · FAIL

forward, One-way cable loss: 217 records late, an outage of 52.784 to 52.834 s, above 7.3 s; forward, Cable loss cleared: 217 records late, an outage of 52.784 to 52.834 s, above 7.3 s; reverse, One-way cable loss: 213 records late, an outage of at least 67.269 s, above 7.3 s; reverse, Cable loss cleared: 213 records late, an outage of at least 67.269 s, above 7.3 s; reverse, Loss recovery: 213 records late, an outage of at least 67.269 s, and a 0 s limit allows no lost or late record; reverse, after the steps: 213 records late, an outage of at least 67.269 s, and a 0 s limit allows no lost or late record

**forward** · 656 received · 167936 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 7.3 s | 218 | 1 | 217 records late, an outage of 52.784 to 52.834 s, above 7.3 s | fail |
| Cable loss cleared | 7.3 s | 136 | 136 | 217 records late, an outage of 52.784 to 52.834 s, above 7.3 s | fail |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 190 received · 48640 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 7.3 s | 219 | 6 | 213 records late, an outage of at least 67.269 s, above 7.3 s | fail |
| Cable loss cleared | 7.3 s | 0 | 0 | 213 records late, an outage of at least 67.269 s, above 7.3 s | fail |
| Loss recovery | 0 s | 0 | 0 | 213 records late, an outage of at least 67.269 s, and a 0 s limit allows no lost or late record | fail |
| after the steps | 0 s | 0 | 0 | 213 records late, an outage of at least 67.269 s, and a 0 s limit allows no lost or late record | fail |

## Path check · Baseline

**pass**
- host1-to-host2-via-switch2 requests at host1:eth2 · 48 of 48 delivered pings.
- host1-to-host2-via-switch2 requests at host2:eth2 · 48 of 48 delivered pings.
- host1-to-host2-via-switch2 replies at host2:eth2 · 48 of 48 delivered pings.
- host1-to-host2-via-switch2 replies at host1:eth2 · 48 of 48 delivered pings.
- host2-to-host3-via-switch2 requests at host2:eth2 · 48 of 48 delivered pings.
- host2-to-host3-via-switch2 requests at host3:eth2 · 48 of 48 delivered pings.
- host2-to-host3-via-switch2 replies at host3:eth2 · 48 of 48 delivered pings.
- host2-to-host3-via-switch2 replies at host2:eth2 · 48 of 48 delivered pings.
- host1-to-host2-via-switch1 requests at host1:eth1 · 48 of 48 delivered pings.
- host1-to-host2-via-switch1 requests at host2:eth1 · 48 of 48 delivered pings.
- host1-to-host2-via-switch1 replies at host2:eth1 · 48 of 48 delivered pings.
- host1-to-host2-via-switch1 replies at host1:eth1 · 48 of 48 delivered pings.
- host2-to-host3-via-switch1 requests at host2:eth1 · 48 of 48 delivered pings.
- host2-to-host3-via-switch1 requests at host3:eth1 · 48 of 48 delivered pings.
- host2-to-host3-via-switch1 replies at host3:eth1 · 48 of 48 delivered pings.
- host2-to-host3-via-switch1 replies at host2:eth1 · 48 of 48 delivered pings.
- host1-to-host3-via-switch2 requests at host1:eth2 · 48 of 48 delivered pings.
- host1-to-host3-via-switch2 requests at host3:eth2 · 48 of 48 delivered pings.
- host1-to-host3-via-switch2 replies at host3:eth2 · 48 of 48 delivered pings.
- host1-to-host3-via-switch2 replies at host1:eth2 · 48 of 48 delivered pings.
- host1-to-host3-via-switch1 requests at host1:eth1 · 48 of 48 delivered pings.
- host1-to-host3-via-switch1 requests at host3:eth1 · 48 of 48 delivered pings.
- host1-to-host3-via-switch1 replies at host3:eth1 · 48 of 48 delivered pings.
- host1-to-host3-via-switch1 replies at host1:eth1 · 48 of 48 delivered pings.

## Path check · Loss recovery

**pass**
- host1-to-host2-via-switch2 requests at host1:eth2 · 48 of 48 delivered pings.
- host1-to-host2-via-switch2 requests at host2:eth2 · 48 of 48 delivered pings.
- host1-to-host2-via-switch2 replies at host2:eth2 · 48 of 48 delivered pings.
- host1-to-host2-via-switch2 replies at host1:eth2 · 48 of 48 delivered pings.
- host2-to-host3-via-switch2 requests at host2:eth2 · 48 of 48 delivered pings.
- host2-to-host3-via-switch2 requests at host3:eth2 · 48 of 48 delivered pings.
- host2-to-host3-via-switch2 replies at host3:eth2 · 48 of 48 delivered pings.
- host2-to-host3-via-switch2 replies at host2:eth2 · 48 of 48 delivered pings.
- host1-to-host2-via-switch1 requests at host1:eth1 · 48 of 48 delivered pings.
- host1-to-host2-via-switch1 requests at host2:eth1 · 48 of 48 delivered pings.
- host1-to-host2-via-switch1 replies at host2:eth1 · 48 of 48 delivered pings.
- host1-to-host2-via-switch1 replies at host1:eth1 · 48 of 48 delivered pings.
- host2-to-host3-via-switch1 requests at host2:eth1 · 48 of 48 delivered pings.
- host2-to-host3-via-switch1 requests at host3:eth1 · 48 of 48 delivered pings.
- host2-to-host3-via-switch1 replies at host3:eth1 · 48 of 48 delivered pings.
- host2-to-host3-via-switch1 replies at host2:eth1 · 48 of 48 delivered pings.
- host1-to-host3-via-switch2 requests at host1:eth2 · 48 of 48 delivered pings.
- host1-to-host3-via-switch2 requests at host3:eth2 · 48 of 48 delivered pings.
- host1-to-host3-via-switch2 replies at host3:eth2 · 48 of 48 delivered pings.
- host1-to-host3-via-switch2 replies at host1:eth2 · 48 of 48 delivered pings.
- host1-to-host3-via-switch1 requests at host1:eth1 · 48 of 48 delivered pings.
- host1-to-host3-via-switch1 requests at host3:eth1 · 48 of 48 delivered pings.
- host1-to-host3-via-switch1 replies at host3:eth1 · 48 of 48 delivered pings.
- host1-to-host3-via-switch1 replies at host1:eth1 · 48 of 48 delivered pings.

## Transport path check · Baseline

**pass**
- host1-host2-udp-via-switch1 forward (10.0.10.1:41004 → 10.0.10.2:42010) at host1:eth1 · 100 of 100 UDP datagrams.
- host1-host2-udp-via-switch1 forward (10.0.10.1:41004 → 10.0.10.2:42010) at host2:eth1 · 100 of 100 UDP datagrams.
- host1-host2-udp-via-switch1 reverse (10.0.10.2:42010 → 10.0.10.1:41004) at host2:eth1 · 100 of 100 UDP datagrams.
- host1-host2-udp-via-switch1 reverse (10.0.10.2:42010 → 10.0.10.1:41004) at host1:eth1 · 100 of 100 UDP datagrams.
- host1-host2-tcp-via-switch1 forward (10.0.10.1:41004 → 10.0.10.2:42010) at host1:eth1 · 25600 of 25600 TCP payload bytes.
- host1-host2-tcp-via-switch1 forward (10.0.10.1:41004 → 10.0.10.2:42010) at host2:eth1 · 25600 of 25600 TCP payload bytes.
- host1-host2-tcp-via-switch1 reverse (10.0.10.2:42010 → 10.0.10.1:41004) at host2:eth1 · 25600 of 25600 TCP payload bytes.
- host1-host2-tcp-via-switch1 reverse (10.0.10.2:42010 → 10.0.10.1:41004) at host1:eth1 · 25600 of 25600 TCP payload bytes.
- host1-host2-udp-via-switch2 forward (10.0.10.1:41005 → 10.0.10.2:42020) at host1:eth2 · 100 of 100 UDP datagrams.
- host1-host2-udp-via-switch2 forward (10.0.10.1:41005 → 10.0.10.2:42020) at host2:eth2 · 100 of 100 UDP datagrams.
- host1-host2-udp-via-switch2 reverse (10.0.10.2:42020 → 10.0.10.1:41005) at host2:eth2 · 100 of 100 UDP datagrams.
- host1-host2-udp-via-switch2 reverse (10.0.10.2:42020 → 10.0.10.1:41005) at host1:eth2 · 100 of 100 UDP datagrams.
- host1-host2-tcp-via-switch2 forward (10.0.10.1:41005 → 10.0.10.2:42020) at host1:eth2 · 25600 of 25600 TCP payload bytes.
- host1-host2-tcp-via-switch2 forward (10.0.10.1:41005 → 10.0.10.2:42020) at host2:eth2 · 25600 of 25600 TCP payload bytes.
- host1-host2-tcp-via-switch2 reverse (10.0.10.2:42020 → 10.0.10.1:41005) at host2:eth2 · 25600 of 25600 TCP payload bytes.
- host1-host2-tcp-via-switch2 reverse (10.0.10.2:42020 → 10.0.10.1:41005) at host1:eth2 · 25600 of 25600 TCP payload bytes.
- host2-host3-udp-via-switch1 forward (10.0.10.2:41006 → 10.0.10.3:42030) at host2:eth1 · 100 of 100 UDP datagrams.
- host2-host3-udp-via-switch1 forward (10.0.10.2:41006 → 10.0.10.3:42030) at host3:eth1 · 100 of 100 UDP datagrams.
- host2-host3-udp-via-switch1 reverse (10.0.10.3:42030 → 10.0.10.2:41006) at host3:eth1 · 100 of 100 UDP datagrams.
- host2-host3-udp-via-switch1 reverse (10.0.10.3:42030 → 10.0.10.2:41006) at host2:eth1 · 100 of 100 UDP datagrams.
- host2-host3-tcp-via-switch1 forward (10.0.10.2:41006 → 10.0.10.3:42030) at host2:eth1 · 25600 of 25600 TCP payload bytes.
- host2-host3-tcp-via-switch1 forward (10.0.10.2:41006 → 10.0.10.3:42030) at host3:eth1 · 25600 of 25600 TCP payload bytes.
- host2-host3-tcp-via-switch1 reverse (10.0.10.3:42030 → 10.0.10.2:41006) at host3:eth1 · 25600 of 25600 TCP payload bytes.
- host2-host3-tcp-via-switch1 reverse (10.0.10.3:42030 → 10.0.10.2:41006) at host2:eth1 · 25600 of 25600 TCP payload bytes.
- host2-host3-udp-via-switch2 forward (10.0.10.2:41007 → 10.0.10.3:42040) at host2:eth2 · 100 of 100 UDP datagrams.
- host2-host3-udp-via-switch2 forward (10.0.10.2:41007 → 10.0.10.3:42040) at host3:eth2 · 100 of 100 UDP datagrams.
- host2-host3-udp-via-switch2 reverse (10.0.10.3:42040 → 10.0.10.2:41007) at host3:eth2 · 100 of 100 UDP datagrams.
- host2-host3-udp-via-switch2 reverse (10.0.10.3:42040 → 10.0.10.2:41007) at host2:eth2 · 100 of 100 UDP datagrams.
- host2-host3-tcp-via-switch2 forward (10.0.10.2:41007 → 10.0.10.3:42040) at host2:eth2 · 25600 of 25600 TCP payload bytes.
- host2-host3-tcp-via-switch2 forward (10.0.10.2:41007 → 10.0.10.3:42040) at host3:eth2 · 25600 of 25600 TCP payload bytes.
- host2-host3-tcp-via-switch2 reverse (10.0.10.3:42040 → 10.0.10.2:41007) at host3:eth2 · 25600 of 25600 TCP payload bytes.
- host2-host3-tcp-via-switch2 reverse (10.0.10.3:42040 → 10.0.10.2:41007) at host2:eth2 · 25600 of 25600 TCP payload bytes.
- host1-host3-udp-via-switch1 forward (10.0.10.1:41008 → 10.0.10.3:42050) at host1:eth1 · 100 of 100 UDP datagrams.
- host1-host3-udp-via-switch1 forward (10.0.10.1:41008 → 10.0.10.3:42050) at host3:eth1 · 100 of 100 UDP datagrams.
- host1-host3-udp-via-switch1 reverse (10.0.10.3:42050 → 10.0.10.1:41008) at host3:eth1 · 100 of 100 UDP datagrams.
- host1-host3-udp-via-switch1 reverse (10.0.10.3:42050 → 10.0.10.1:41008) at host1:eth1 · 100 of 100 UDP datagrams.
- host1-host3-tcp-via-switch1 forward (10.0.10.1:41008 → 10.0.10.3:42050) at host1:eth1 · 25600 of 25600 TCP payload bytes.
- host1-host3-tcp-via-switch1 forward (10.0.10.1:41008 → 10.0.10.3:42050) at host3:eth1 · 25600 of 25600 TCP payload bytes.
- host1-host3-tcp-via-switch1 reverse (10.0.10.3:42050 → 10.0.10.1:41008) at host3:eth1 · 25600 of 25600 TCP payload bytes.
- host1-host3-tcp-via-switch1 reverse (10.0.10.3:42050 → 10.0.10.1:41008) at host1:eth1 · 25600 of 25600 TCP payload bytes.
- host1-host3-udp-via-switch2 forward (10.0.10.1:41009 → 10.0.10.3:42060) at host1:eth2 · 100 of 100 UDP datagrams.
- host1-host3-udp-via-switch2 forward (10.0.10.1:41009 → 10.0.10.3:42060) at host3:eth2 · 100 of 100 UDP datagrams.
- host1-host3-udp-via-switch2 reverse (10.0.10.3:42060 → 10.0.10.1:41009) at host3:eth2 · 100 of 100 UDP datagrams.
- host1-host3-udp-via-switch2 reverse (10.0.10.3:42060 → 10.0.10.1:41009) at host1:eth2 · 100 of 100 UDP datagrams.
- host1-host3-tcp-via-switch2 forward (10.0.10.1:41009 → 10.0.10.3:42060) at host1:eth2 · 25600 of 25600 TCP payload bytes.
- host1-host3-tcp-via-switch2 forward (10.0.10.1:41009 → 10.0.10.3:42060) at host3:eth2 · 25600 of 25600 TCP payload bytes.
- host1-host3-tcp-via-switch2 reverse (10.0.10.3:42060 → 10.0.10.1:41009) at host3:eth2 · 25600 of 25600 TCP payload bytes.
- host1-host3-tcp-via-switch2 reverse (10.0.10.3:42060 → 10.0.10.1:41009) at host1:eth2 · 25600 of 25600 TCP payload bytes.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 356 frames (178 from 52:54:00:3f:25:01, 178 from 52:54:00:d1:16:01), most in 10 s: 52, from 14.4285 s (One-way cable loss), most in 1 s: 10 · pass.
- switch2:eth1 · 356 frames (178 from 52:54:00:3f:25:01, 178 from 52:54:00:d1:16:01), most in 10 s: 52, from 14.4285 s (One-way cable loss), most in 1 s: 10 · pass.

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 74 samples, 0 unreachable, longest interval 1.0002 s.
- host2 · 74 samples, 0 unreachable, longest interval 1.00066 s.
- host3 · 74 samples, 0 unreachable, longest interval 1.00018 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.232 | 3.769 | 558 | 488 |
| host1 | eth2 | -0.232 | 3.769 | 482 | 477 |
| host2 | eth1 | -0.231 | 3.769 | 561 | 482 |
| host2 | eth2 | -0.231 | 3.769 | 560 | 402 |
| host3 | eth1 | -0.231 | 3.769 | 410 | 557 |
| host3 | eth2 | -0.231 | 3.769 | 398 | 557 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.769 | 8.769 | 703 | 613 |
| host1 | eth2 | 3.769 | 8.769 | 601 | 603 |
| host2 | eth1 | 3.769 | 8.770 | 703 | 612 |
| host2 | eth2 | 3.769 | 8.770 | 706 | 505 |
| host3 | eth1 | 3.769 | 8.770 | 526 | 708 |
| host3 | eth2 | 3.769 | 8.770 | 506 | 708 |

**One-way cable loss**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 8.769 | 33.771 | 4514 | 3045 |
| host1 | eth2 | 8.769 | 33.771 | 24 | 1253 |
| host2 | eth1 | 8.770 | 33.772 | 3506 | 3526 |
| host2 | eth2 | 8.770 | 33.772 | 2453 | 1278 |
| host3 | eth1 | 8.770 | 33.771 | 2549 | 4007 |
| host3 | eth2 | 8.770 | 33.771 | 1947 | 1778 |

**Cable loss cleared**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 33.771 | 67.774 | 5623 | 4124 |
| host1 | eth2 | 33.771 | 67.774 | 1512 | 2372 |
| host2 | eth1 | 33.772 | 67.774 | 4767 | 4529 |
| host2 | eth2 | 33.772 | 67.774 | 3577 | 2474 |
| host3 | eth1 | 33.771 | 67.774 | 3455 | 5201 |
| host3 | eth2 | 33.771 | 67.774 | 2890 | 3146 |

**Loss recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 67.774 | 72.774 | 701 | 603 |
| host1 | eth2 | 67.774 | 72.774 | 503 | 504 |
| host2 | eth1 | 67.774 | 72.775 | 696 | 599 |
| host2 | eth2 | 67.774 | 72.775 | 598 | 498 |
| host3 | eth1 | 67.774 | 72.775 | 502 | 698 |
| host3 | eth2 | 67.774 | 72.775 | 500 | 598 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.083 | test | cable-packet-loss started in lab small-l34 |
| -2.412 | state | lab state before the test, try 1: pass |
| -2.374 | switch1 log | script,info networka cable-packet-loss start |
| -2.336 | switch2 log | script,info networka cable-packet-loss start |
| -2.326 | switch log | marker 'networka cable-packet-loss start' written on switch1, switch2 |
| -2.029 | state | check before the steps: pass |
| -2.029 | state | Both switches run the RouterOS version under test. pass |
| -2.029 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -2.029 | state | Both switches run with spanning tree off. pass |
| -2.029 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| -2.029 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| -2.029 | state | Both cables of every host are eligible in its LACP bond. pass |
| -2.029 | state | Both cables of every host collect and distribute. pass |
| -0.232 | state | watching host bonds on host1, host2, host3 |
| -0.232 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:d1:16:02 |
| -0.232 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:d1:16:02 |
| -0.231 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:d1:16:03 |
| -0.231 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:d1:16:03 |
| -0.231 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:d1:16:04 |
| -0.231 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:d1:16:04 |
| -0.070 | capture | started at host1:bond0 |
| -0.069 | capture | started at host1:eth1 |
| -0.069 | capture | started at host1:eth2 |
| -0.069 | capture | started at host2:bond0 |
| -0.069 | capture | started at host2:eth1 |
| -0.069 | capture | started at host2:eth2 |
| -0.069 | capture | started at host3:bond0 |
| -0.069 | capture | started at host3:eth1 |
| -0.069 | capture | started at host3:eth2 |
| -0.069 | capture | started at switch1:eth1 |
| -0.069 | capture | started at switch2:eth1 |
| -0.015 | host1-to-host2-via-switch2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.013 | host2-to-host3-via-switch2 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.010 | host1-to-host2-via-switch1 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.007 | host2-to-host3-via-switch1 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.005 | host1-to-host3-via-switch2 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host1-to-host3-via-switch1 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.954 | quiet window | clean |
| 3.954 | step | Baseline |
| 8.954 | step | One-way cable loss |
| 8.979 | fault | applying the rule for host1:eth2 on host1:eth2 |
| 8.987 | fault | read back the rule for host1:eth2 |
| 9.038 | host1-to-host2-via-switch2 | 377 pings lost at one ping every 100 ms, traffic stopped for 39.104 to 39.312 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 301 of 377, host1:eth2 0 of 377, host2:eth1 301 of 377, host2:eth2 0 of 377, host3:eth1 0 of 377, host3:eth2 0 of 377; lost replies seen at host1:eth1 0 of 377, host1:eth2 301 of 377, host2:eth1 0 of 377, host2:eth2 301 of 377, host3:eth1 0 of 377, host3:eth2 0 of 377 |
| 9.038 | host1-to-host3-via-switch2 | 377 pings lost at one ping every 100 ms, traffic stopped for 39.104 to 39.312 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 301 of 377, host1:eth2 0 of 377, host2:eth1 0 of 377, host2:eth2 0 of 377, host3:eth1 301 of 377, host3:eth2 0 of 377; lost replies seen at host1:eth1 0 of 377, host1:eth2 301 of 377, host2:eth1 0 of 377, host2:eth2 0 of 377, host3:eth1 0 of 377, host3:eth2 301 of 377 |
| 11.769 | host1 eth2 | eligible yes → no; between 10.769 and 11.835 s |
| 20.770 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:d1:16:02 → 00:00:00:00:00:00; between 19.769 and 20.834 s |
| 33.987 | step | Cable loss cleared |
| 33.997 | fault | removed the rule for host1:eth2, 522 packets dropped |
| 48.601 | recovery | full lab state after clearing the rule is pass |
| 48.772 | host1 eth2 | aggregator 2 → 1, eligible no → yes, partner system 00:00:00:00:00:00 → 52:54:00:d1:16:02; between 47.772 and 48.819 s |
| 68.601 | step | Loss recovery |
| 73.602 | state | host-bond sampling stopped |
| 73.602 | steps | last step ended |
| 74.500 | state | check after the steps: pass |
| 74.500 | state | Both switches run the RouterOS version under test. pass |
| 74.500 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 74.500 | state | Both switches run with spanning tree off. pass |
| 74.500 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| 74.500 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| 74.500 | state | Both cables of every host are eligible in its LACP bond. pass |
| 74.500 | state | Both cables of every host collect and distribute. pass |
| 74.501 | streams | measurement ended; captures wait for final replies |
| 76.982 | stopped | captures and streams stopped |
| 77.002 | switch1 log | script,info networka cable-packet-loss end |
| 77.026 | switch2 log | script,info networka cable-packet-loss end |
| 77.027 | switch log | marker 'networka cable-packet-loss end' written on switch1, switch2 |
