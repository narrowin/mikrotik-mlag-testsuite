# FAIL — cable-packet-loss

Check failover when every frame leaving host1 on its cable to switch2 is lost. The cable keeps carrier, and frames in the other direction are left unfiltered.

- Step One-way cable loss is fail.
- Step Cable loss cleared is fail.
- Transport stream host1-host2-udp-via-switch2: forward, One-way cable loss: 112 datagrams lost at one every 50 ms, an outage of 5.55 to 5.65 s, above 4 s; reverse, One-way cable loss: 734 datagrams lost at one every 50 ms, an outage of 33.35 to 33.45 s, above 4 s; reverse, Cable loss cleared: 668 datagrams lost at one every 50 ms, an outage of 33.35 to 33.45 s, above 4 s.
- Transport stream host1-host2-tcp-via-switch2: forward, One-way cable loss: 217 records late, an outage of 47.17 to 47.22 s, above 7.3 s; forward, Cable loss cleared: 217 records late, an outage of 47.17 to 47.22 s, above 7.3 s; reverse, One-way cable loss: 209 records late, an outage of 46.917 to 46.967 s, above 7.3 s; reverse, Cable loss cleared: 209 records late, an outage of 46.917 to 46.967 s, above 7.3 s.
- Transport stream host1-host3-udp-via-switch2: forward, One-way cable loss: 112 datagrams lost at one every 50 ms, an outage of 5.55 to 5.65 s, above 4 s; reverse, One-way cable loss: 733 datagrams lost at one every 50 ms, an outage of 33.3 to 33.4 s, above 4 s; reverse, Cable loss cleared: 667 datagrams lost at one every 50 ms, an outage of 33.3 to 33.4 s, above 4 s.
- Transport stream host1-host3-tcp-via-switch2: forward, One-way cable loss: 217 records late, an outage of 47.172 to 47.222 s, above 7.3 s; forward, Cable loss cleared: 217 records late, an outage of 47.172 to 47.222 s, above 7.3 s; reverse, One-way cable loss: 209 records late, an outage of 46.921 to 46.971 s, above 7.3 s; reverse, Cable loss cleared: 209 records late, an outage of 46.921 to 46.971 s, above 7.3 s.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| One-way cable loss | host1:bond0 → host2:bond0 | 4 s | 375 at one ping every 100 ms | 38.8959 to 39.104 s | fail |
| One-way cable loss | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| One-way cable loss | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| One-way cable loss | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| One-way cable loss | host1:bond0 → host3:bond0 | 4 s | 375 at one ping every 100 ms | 38.896 to 39.103 s | fail |
| One-way cable loss | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loss cleared | host1:bond0 → host2:bond0 | 4 s | 375 at one ping every 100 ms | 38.8959 to 39.104 s | fail |
| Cable loss cleared | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loss cleared | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loss cleared | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loss cleared | host1:bond0 → host3:bond0 | 4 s | 375 at one ping every 100 ms | 38.896 to 39.103 s | fail |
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

**forward** · 1491 received · 190848 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 501 | 501 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 687 | 687 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1491 received · 190848 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 501 | 501 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 687 | 687 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch1 · TCP · PASS

**forward** · 1491 received · 381696 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 501 | 501 | no record late | pass |
| Cable loss cleared | 0 s | 687 | 687 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1491 received · 381696 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 501 | 501 | no record late | pass |
| Cable loss cleared | 0 s | 687 | 687 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host2-udp-via-switch2 · UDP · FAIL

forward, One-way cable loss: 112 datagrams lost at one every 50 ms, an outage of 5.55 to 5.65 s, above 4 s; reverse, One-way cable loss: 734 datagrams lost at one every 50 ms, an outage of 33.35 to 33.45 s, above 4 s; reverse, Cable loss cleared: 668 datagrams lost at one every 50 ms, an outage of 33.35 to 33.45 s, above 4 s

**forward** · 1379 received · 176512 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 4 s | 501 | 389 | 112 datagrams lost at one every 50 ms, an outage of 5.55 to 5.65 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Cable loss cleared | 4 s | 687 | 687 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 757 received · 96896 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 4 s | 501 | 47 | 734 datagrams lost at one every 50 ms, an outage of 33.35 to 33.45 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Cable loss cleared | 4 s | 687 | 407 | 668 datagrams lost at one every 50 ms, an outage of 33.35 to 33.45 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch2 · TCP · FAIL

forward, One-way cable loss: 217 records late, an outage of 47.17 to 47.22 s, above 7.3 s; forward, Cable loss cleared: 217 records late, an outage of 47.17 to 47.22 s, above 7.3 s; reverse, One-way cable loss: 209 records late, an outage of 46.917 to 46.967 s, above 7.3 s; reverse, Cable loss cleared: 209 records late, an outage of 46.917 to 46.967 s, above 7.3 s

**forward** · 764 received · 195584 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 7.3 s | 218 | 1 | 217 records late, an outage of 47.17 to 47.22 s, above 7.3 s | fail |
| Cable loss cleared | 7.3 s | 243 | 243 | 217 records late, an outage of 47.17 to 47.22 s, above 7.3 s | fail |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 761 received · 194816 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 7.3 s | 215 | 6 | 209 records late, an outage of 46.917 to 46.967 s, above 7.3 s | fail |
| Cable loss cleared | 7.3 s | 243 | 243 | 209 records late, an outage of 46.917 to 46.967 s, above 7.3 s | fail |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch1 · UDP · PASS

**forward** · 1491 received · 190848 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 501 | 501 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 687 | 687 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1491 received · 190848 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 501 | 501 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 687 | 687 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch1 · TCP · PASS

**forward** · 1491 received · 381696 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 501 | 501 | no record late | pass |
| Cable loss cleared | 0 s | 687 | 687 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1491 received · 381696 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 501 | 501 | no record late | pass |
| Cable loss cleared | 0 s | 687 | 687 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch2 · UDP · PASS

**forward** · 1491 received · 190848 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 501 | 501 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 687 | 687 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1491 received · 190848 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 501 | 501 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 687 | 687 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch2 · TCP · PASS

**forward** · 1491 received · 381696 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 501 | 501 | no record late | pass |
| Cable loss cleared | 0 s | 687 | 687 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1491 received · 381696 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 501 | 501 | no record late | pass |
| Cable loss cleared | 0 s | 687 | 687 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch1 · UDP · PASS

**forward** · 1491 received · 190848 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 501 | 501 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 687 | 687 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1491 received · 190848 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 501 | 501 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 687 | 687 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch1 · TCP · PASS

**forward** · 1491 received · 381696 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 501 | 501 | no record late | pass |
| Cable loss cleared | 0 s | 687 | 687 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1491 received · 381696 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 501 | 501 | no record late | pass |
| Cable loss cleared | 0 s | 687 | 687 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch2 · UDP · FAIL

forward, One-way cable loss: 112 datagrams lost at one every 50 ms, an outage of 5.55 to 5.65 s, above 4 s; reverse, One-way cable loss: 733 datagrams lost at one every 50 ms, an outage of 33.3 to 33.4 s, above 4 s; reverse, Cable loss cleared: 667 datagrams lost at one every 50 ms, an outage of 33.3 to 33.4 s, above 4 s

**forward** · 1379 received · 176512 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 4 s | 501 | 389 | 112 datagrams lost at one every 50 ms, an outage of 5.55 to 5.65 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Cable loss cleared | 4 s | 687 | 687 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 758 received · 97024 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 4 s | 501 | 47 | 733 datagrams lost at one every 50 ms, an outage of 33.3 to 33.4 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Cable loss cleared | 4 s | 687 | 408 | 667 datagrams lost at one every 50 ms, an outage of 33.3 to 33.4 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch2 · TCP · FAIL

forward, One-way cable loss: 217 records late, an outage of 47.172 to 47.222 s, above 7.3 s; forward, Cable loss cleared: 217 records late, an outage of 47.172 to 47.222 s, above 7.3 s; reverse, One-way cable loss: 209 records late, an outage of 46.921 to 46.971 s, above 7.3 s; reverse, Cable loss cleared: 209 records late, an outage of 46.921 to 46.971 s, above 7.3 s

**forward** · 764 received · 195584 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 7.3 s | 218 | 1 | 217 records late, an outage of 47.172 to 47.222 s, above 7.3 s | fail |
| Cable loss cleared | 7.3 s | 243 | 243 | 217 records late, an outage of 47.172 to 47.222 s, above 7.3 s | fail |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 761 received · 194816 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 7.3 s | 215 | 6 | 209 records late, an outage of 46.921 to 46.971 s, above 7.3 s | fail |
| Cable loss cleared | 7.3 s | 243 | 243 | 209 records late, an outage of 46.921 to 46.971 s, above 7.3 s | fail |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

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

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 346 frames (173 from 52:54:00:15:9c:01, 173 from 52:54:00:44:66:01), most in 10 s: 56, from 45.4521 s (Cable loss cleared), most in 1 s: 8 · pass.
- switch2:eth1 · 346 frames (173 from 52:54:00:15:9c:01, 173 from 52:54:00:44:66:01), most in 10 s: 56, from 45.4521 s (Cable loss cleared), most in 1 s: 8 · pass.

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 74 samples, 0 unreachable, longest interval 1.00039 s.
- host2 · 74 samples, 0 unreachable, longest interval 1.00089 s.
- host3 · 74 samples, 0 unreachable, longest interval 1.00027 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.139 | 3.861 | 480 | 547 |
| host1 | eth2 | -0.139 | 3.861 | 559 | 400 |
| host2 | eth1 | -0.141 | 3.860 | 560 | 399 |
| host2 | eth2 | -0.141 | 3.860 | 480 | 480 |
| host3 | eth1 | -0.140 | 3.860 | 467 | 559 |
| host3 | eth2 | -0.140 | 3.860 | 400 | 560 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.861 | 8.862 | 605 | 697 |
| host1 | eth2 | 3.861 | 8.862 | 706 | 503 |
| host2 | eth1 | 3.860 | 8.860 | 701 | 502 |
| host2 | eth2 | 3.860 | 8.860 | 601 | 600 |
| host3 | eth1 | 3.860 | 8.861 | 595 | 702 |
| host3 | eth2 | 3.860 | 8.861 | 502 | 702 |

**One-way cable loss**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 8.862 | 33.864 | 4143 | 3381 |
| host1 | eth2 | 8.862 | 33.864 | 29 | 1291 |
| host2 | eth1 | 8.860 | 33.863 | 3510 | 3081 |
| host2 | eth2 | 8.860 | 33.863 | 2478 | 1287 |
| host3 | eth1 | 8.861 | 33.863 | 2885 | 4082 |
| host3 | eth2 | 8.861 | 33.863 | 1976 | 1784 |

**Cable loss cleared**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 33.864 | 67.867 | 4933 | 4678 |
| host1 | eth2 | 33.864 | 67.867 | 2218 | 2610 |
| host2 | eth1 | 33.863 | 67.868 | 4769 | 3830 |
| host2 | eth2 | 33.863 | 67.868 | 3693 | 2819 |
| host3 | eth1 | 33.863 | 67.867 | 3993 | 5191 |
| host3 | eth2 | 33.863 | 67.867 | 3013 | 3502 |

**Loss recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 67.867 | 72.868 | 599 | 678 |
| host1 | eth2 | 67.867 | 72.868 | 700 | 499 |
| host2 | eth1 | 67.868 | 72.868 | 701 | 500 |
| host2 | eth2 | 67.868 | 72.868 | 601 | 600 |
| host3 | eth1 | 67.867 | 72.867 | 579 | 696 |
| host3 | eth2 | 67.867 | 72.867 | 499 | 697 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.517 | test | cable-packet-loss started in lab small-l34 |
| -2.949 | state | lab state before the test, try 1: pass |
| -2.925 | switch1 log | script,info networka cable-packet-loss start |
| -2.893 | switch2 log | script,info networka cable-packet-loss start |
| -2.889 | switch log | marker 'networka cable-packet-loss start' written on switch1, switch2 |
| -2.572 | state | check before the steps: pass |
| -2.572 | state | Both switches run the RouterOS version under test. pass |
| -2.572 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -2.572 | state | Both switches run with spanning tree off. pass |
| -2.572 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| -2.572 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| -2.572 | state | Both cables of every host are eligible in its LACP bond. pass |
| -2.572 | state | Both cables of every host collect and distribute. pass |
| -0.142 | state | watching host bonds on host1, host2, host3 |
| -0.141 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:9c:03 |
| -0.141 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:9c:03 |
| -0.140 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:9c:04 |
| -0.140 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:9c:04 |
| -0.139 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:9c:02 |
| -0.139 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:9c:02 |
| -0.120 | capture | started at host1:bond0 |
| -0.120 | capture | started at host1:eth1 |
| -0.120 | capture | started at host1:eth2 |
| -0.069 | capture | started at host2:bond0 |
| -0.069 | capture | started at host2:eth1 |
| -0.069 | capture | started at host2:eth2 |
| -0.069 | capture | started at host3:bond0 |
| -0.069 | capture | started at host3:eth1 |
| -0.069 | capture | started at host3:eth2 |
| -0.069 | capture | started at switch1:eth1 |
| -0.069 | capture | started at switch2:eth1 |
| -0.015 | host1-to-host2-via-switch2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.012 | host2-to-host3-via-switch2 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.010 | host1-to-host2-via-switch1 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.007 | host2-to-host3-via-switch1 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.004 | host1-to-host3-via-switch2 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host1-to-host3-via-switch1 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.068 | quiet window | clean |
| 4.068 | step | Baseline |
| 9.069 | step | One-way cable loss |
| 9.125 | fault | applying the rule for host1:eth2 on host1:eth2 |
| 9.134 | fault | read back the rule for host1:eth2 |
| 9.141 | host1-to-host2-via-switch2 | 375 pings lost at one ping every 100 ms, traffic stopped for 38.896 to 39.104 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 321 of 375, host1:eth2 0 of 375, host2:eth1 321 of 375, host2:eth2 0 of 375, host3:eth1 0 of 375, host3:eth2 0 of 375; lost replies seen at host1:eth1 0 of 375, host1:eth2 321 of 375, host2:eth1 0 of 375, host2:eth2 321 of 375, host3:eth1 0 of 375, host3:eth2 0 of 375 |
| 9.148 | host1-to-host3-via-switch2 | 375 pings lost at one ping every 100 ms, traffic stopped for 38.896 to 39.103 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 321 of 375, host1:eth2 0 of 375, host2:eth1 0 of 375, host2:eth2 0 of 375, host3:eth1 321 of 375, host3:eth2 0 of 375; lost replies seen at host1:eth1 0 of 375, host1:eth2 321 of 375, host2:eth1 0 of 375, host2:eth2 0 of 375, host3:eth1 0 of 375, host3:eth2 321 of 375 |
| 11.862 | host1 eth2 | eligible yes → no; between 10.861 and 11.907 s |
| 20.863 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:15:9c:02 → 00:00:00:00:00:00; between 19.862 and 20.932 s |
| 34.134 | step | Cable loss cleared |
| 34.143 | fault | removed the rule for host1:eth2, 386 packets dropped |
| 47.865 | host1 eth2 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:15:9c:02; between 46.865 and 47.947 s |
| 48.483 | recovery | full lab state after clearing the rule is pass |
| 48.865 | host1 eth2 | eligible no → yes; between 47.865 and 48.930 s |
| 68.483 | step | Loss recovery |
| 73.484 | state | host-bond sampling stopped |
| 73.484 | steps | last step ended |
| 74.393 | state | check after the steps: pass |
| 74.393 | state | Both switches run the RouterOS version under test. pass |
| 74.393 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 74.393 | state | Both switches run with spanning tree off. pass |
| 74.393 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| 74.393 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| 74.393 | state | Both cables of every host are eligible in its LACP bond. pass |
| 74.393 | state | Both cables of every host collect and distribute. pass |
| 74.393 | streams | measurement ended; captures wait for final replies |
| 76.767 | stopped | captures and streams stopped |
| 76.790 | switch1 log | script,info networka cable-packet-loss end |
| 76.826 | switch2 log | script,info networka cable-packet-loss end |
| 76.828 | switch log | marker 'networka cable-packet-loss end' written on switch1, switch2 |
