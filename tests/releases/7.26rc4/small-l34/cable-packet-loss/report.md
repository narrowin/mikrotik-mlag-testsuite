# FAIL — cable-packet-loss

Check failover when every frame leaving host1 on its cable to switch2 is lost. The cable keeps carrier, and frames in the other direction are left unfiltered.

- Step One-way cable loss is fail.
- Step Cable loss cleared is fail.
- Transport stream host1-host2-udp-via-switch2: forward, One-way cable loss: 170 datagrams lost at one every 50 ms, an outage of 8.45 to 8.55 s, above 4 s; reverse, One-way cable loss: 686 datagrams lost at one every 50 ms, an outage of 30.95 to 31.05 s, above 4 s; reverse, Cable loss cleared: 620 datagrams lost at one every 50 ms, an outage of 30.95 to 31.05 s, above 4 s.
- Transport stream host1-host2-tcp-via-switch2: forward, One-way cable loss: 217 records late, an outage of 52.552 to 52.602 s, above 7.3 s; forward, Cable loss cleared: 217 records late, an outage of 52.552 to 52.602 s, above 7.3 s; reverse, One-way cable loss: 213 records late, an outage of at least 67.527 s, above 7.3 s; reverse, Cable loss cleared: 213 records late, an outage of at least 67.527 s, above 7.3 s; reverse, Loss recovery: 213 records late, an outage of at least 67.527 s, and a 0 s limit allows no lost or late record; reverse, after the steps: 213 records late, an outage of at least 67.527 s, and a 0 s limit allows no lost or late record.
- Transport stream host1-host3-udp-via-switch2: forward, One-way cable loss: 171 datagrams lost at one every 50 ms, an outage of 8.5 to 8.6 s, above 4 s; reverse, One-way cable loss: 686 datagrams lost at one every 50 ms, an outage of 30.95 to 31.05 s, above 4 s; reverse, Cable loss cleared: 620 datagrams lost at one every 50 ms, an outage of 30.95 to 31.05 s, above 4 s.
- Transport stream host1-host3-tcp-via-switch2: forward, One-way cable loss: 217 records late, an outage of 52.551 to 52.601 s, above 7.3 s; forward, Cable loss cleared: 217 records late, an outage of 52.551 to 52.601 s, above 7.3 s; reverse, One-way cable loss: 213 records late, an outage of at least 67.58 s, above 7.3 s; reverse, Cable loss cleared: 213 records late, an outage of at least 67.58 s, above 7.3 s; reverse, Loss recovery: 213 records late, an outage of at least 67.58 s, and a 0 s limit allows no lost or late record; reverse, after the steps: 213 records late, an outage of at least 67.58 s, and a 0 s limit allows no lost or late record.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| One-way cable loss | host1:bond0 → host2:bond0 | 4 s | 380 at one ping every 100 ms | 39.416 to 39.624 s | fail |
| One-way cable loss | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| One-way cable loss | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| One-way cable loss | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| One-way cable loss | host1:bond0 → host3:bond0 | 4 s | 380 at one ping every 100 ms | 39.417 to 39.624 s | fail |
| One-way cable loss | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loss cleared | host1:bond0 → host2:bond0 | 4 s | 380 at one ping every 100 ms | 39.416 to 39.624 s | fail |
| Cable loss cleared | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loss cleared | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loss cleared | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loss cleared | host1:bond0 → host3:bond0 | 4 s | 380 at one ping every 100 ms | 39.417 to 39.624 s | fail |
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

**forward** · 1503 received · 192384 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 501 | 501 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 697 | 697 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1503 received · 192384 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 501 | 501 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 697 | 697 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 19 | 19 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch1 · TCP · PASS

**forward** · 1503 received · 384768 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 502 | 502 | no record late | pass |
| Cable loss cleared | 0 s | 697 | 697 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1503 received · 384768 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 502 | 502 | no record late | pass |
| Cable loss cleared | 0 s | 697 | 697 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host2-udp-via-switch2 · UDP · FAIL

forward, One-way cable loss: 170 datagrams lost at one every 50 ms, an outage of 8.45 to 8.55 s, above 4 s; reverse, One-way cable loss: 686 datagrams lost at one every 50 ms, an outage of 30.95 to 31.05 s, above 4 s; reverse, Cable loss cleared: 620 datagrams lost at one every 50 ms, an outage of 30.95 to 31.05 s, above 4 s

**forward** · 1333 received · 170624 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 4 s | 501 | 331 | 170 datagrams lost at one every 50 ms, an outage of 8.45 to 8.55 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Cable loss cleared | 4 s | 697 | 697 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 19 | 19 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 817 received · 104576 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 4 s | 501 | 105 | 686 datagrams lost at one every 50 ms, an outage of 30.95 to 31.05 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Cable loss cleared | 4 s | 697 | 407 | 620 datagrams lost at one every 50 ms, an outage of 30.95 to 31.05 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 19 | 19 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch2 · TCP · FAIL

forward, One-way cable loss: 217 records late, an outage of 52.552 to 52.602 s, above 7.3 s; forward, Cable loss cleared: 217 records late, an outage of 52.552 to 52.602 s, above 7.3 s; reverse, One-way cable loss: 213 records late, an outage of at least 67.527 s, above 7.3 s; reverse, Cable loss cleared: 213 records late, an outage of at least 67.527 s, above 7.3 s; reverse, Loss recovery: 213 records late, an outage of at least 67.527 s, and a 0 s limit allows no lost or late record; reverse, after the steps: 213 records late, an outage of at least 67.527 s, and a 0 s limit allows no lost or late record

**forward** · 669 received · 171264 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 7.3 s | 218 | 1 | 217 records late, an outage of 52.552 to 52.602 s, above 7.3 s | fail |
| Cable loss cleared | 7.3 s | 146 | 146 | 217 records late, an outage of 52.552 to 52.602 s, above 7.3 s | fail |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 19 | 19 | no record late | pass |

**reverse** · 192 received · 49152 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 7.3 s | 219 | 6 | 213 records late, an outage of at least 67.527 s, above 7.3 s | fail |
| Cable loss cleared | 7.3 s | 0 | 0 | 213 records late, an outage of at least 67.527 s, above 7.3 s | fail |
| Loss recovery | 0 s | 0 | 0 | 213 records late, an outage of at least 67.527 s, and a 0 s limit allows no lost or late record | fail |
| after the steps | 0 s | 0 | 0 | 213 records late, an outage of at least 67.527 s, and a 0 s limit allows no lost or late record | fail |

### host2-host3-udp-via-switch1 · UDP · PASS

**forward** · 1503 received · 192384 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 502 | 502 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 697 | 697 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1502 received · 192256 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 502 | 502 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 697 | 697 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch1 · TCP · PASS

**forward** · 1503 received · 384768 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 501 | 501 | no record late | pass |
| Cable loss cleared | 0 s | 697 | 697 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 19 | 19 | no record late | pass |

**reverse** · 1503 received · 384768 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 501 | 501 | no record late | pass |
| Cable loss cleared | 0 s | 697 | 697 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch2 · UDP · PASS

**forward** · 1502 received · 192256 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 502 | 502 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 697 | 697 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1502 received · 192256 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 502 | 502 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 697 | 697 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch2 · TCP · PASS

**forward** · 1503 received · 384768 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 502 | 502 | no record late | pass |
| Cable loss cleared | 0 s | 697 | 697 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1502 received · 384512 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 502 | 502 | no record late | pass |
| Cable loss cleared | 0 s | 697 | 697 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch1 · UDP · PASS

**forward** · 1502 received · 192256 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 502 | 502 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 697 | 697 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1502 received · 192256 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 502 | 502 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 697 | 697 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch1 · TCP · PASS

**forward** · 1502 received · 384512 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 502 | 502 | no record late | pass |
| Cable loss cleared | 0 s | 697 | 697 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1503 received · 384768 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 501 | 501 | no record late | pass |
| Cable loss cleared | 0 s | 697 | 697 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 19 | 19 | no record late | pass |

### host1-host3-udp-via-switch2 · UDP · FAIL

forward, One-way cable loss: 171 datagrams lost at one every 50 ms, an outage of 8.5 to 8.6 s, above 4 s; reverse, One-way cable loss: 686 datagrams lost at one every 50 ms, an outage of 30.95 to 31.05 s, above 4 s; reverse, Cable loss cleared: 620 datagrams lost at one every 50 ms, an outage of 30.95 to 31.05 s, above 4 s

**forward** · 1332 received · 170496 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 4 s | 502 | 331 | 171 datagrams lost at one every 50 ms, an outage of 8.5 to 8.6 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Cable loss cleared | 4 s | 697 | 697 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 816 received · 104448 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 4 s | 502 | 106 | 686 datagrams lost at one every 50 ms, an outage of 30.95 to 31.05 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Cable loss cleared | 4 s | 697 | 407 | 620 datagrams lost at one every 50 ms, an outage of 30.95 to 31.05 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch2 · TCP · FAIL

forward, One-way cable loss: 217 records late, an outage of 52.551 to 52.601 s, above 7.3 s; forward, Cable loss cleared: 217 records late, an outage of 52.551 to 52.601 s, above 7.3 s; reverse, One-way cable loss: 213 records late, an outage of at least 67.58 s, above 7.3 s; reverse, Cable loss cleared: 213 records late, an outage of at least 67.58 s, above 7.3 s; reverse, Loss recovery: 213 records late, an outage of at least 67.58 s, and a 0 s limit allows no lost or late record; reverse, after the steps: 213 records late, an outage of at least 67.58 s, and a 0 s limit allows no lost or late record

**forward** · 669 received · 171264 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 7.3 s | 218 | 1 | 217 records late, an outage of 52.551 to 52.601 s, above 7.3 s | fail |
| Cable loss cleared | 7.3 s | 146 | 146 | 217 records late, an outage of 52.551 to 52.601 s, above 7.3 s | fail |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 19 | 19 | no record late | pass |

**reverse** · 191 received · 48896 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 7.3 s | 219 | 6 | 213 records late, an outage of at least 67.58 s, above 7.3 s | fail |
| Cable loss cleared | 7.3 s | 0 | 0 | 213 records late, an outage of at least 67.58 s, above 7.3 s | fail |
| Loss recovery | 0 s | 0 | 0 | 213 records late, an outage of at least 67.58 s, and a 0 s limit allows no lost or late record | fail |
| after the steps | 0 s | 0 | 0 | 213 records late, an outage of at least 67.58 s, and a 0 s limit allows no lost or late record | fail |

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
- host2-to-host3-via-switch1 requests at host2:eth1 · 49 of 49 delivered pings.
- host2-to-host3-via-switch1 requests at host3:eth1 · 49 of 49 delivered pings.
- host2-to-host3-via-switch1 replies at host3:eth1 · 49 of 49 delivered pings.
- host2-to-host3-via-switch1 replies at host2:eth1 · 49 of 49 delivered pings.
- host1-to-host3-via-switch2 requests at host1:eth2 · 49 of 49 delivered pings.
- host1-to-host3-via-switch2 requests at host3:eth2 · 49 of 49 delivered pings.
- host1-to-host3-via-switch2 replies at host3:eth2 · 49 of 49 delivered pings.
- host1-to-host3-via-switch2 replies at host1:eth2 · 49 of 49 delivered pings.
- host1-to-host3-via-switch1 requests at host1:eth1 · 48 of 48 delivered pings.
- host1-to-host3-via-switch1 requests at host3:eth1 · 48 of 48 delivered pings.
- host1-to-host3-via-switch1 replies at host3:eth1 · 48 of 48 delivered pings.
- host1-to-host3-via-switch1 replies at host1:eth1 · 48 of 48 delivered pings.

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 75 samples, 0 unreachable, longest interval 1.00066 s.
- host2 · 75 samples, 0 unreachable, longest interval 1.00063 s.
- host3 · 75 samples, 0 unreachable, longest interval 1.00029 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.140 | 3.861 | 400 | 490 |
| host1 | eth2 | -0.140 | 3.861 | 480 | 480 |
| host2 | eth1 | -0.140 | 3.860 | 566 | 404 |
| host2 | eth2 | -0.140 | 3.860 | 566 | 404 |
| host3 | eth1 | -0.140 | 3.861 | 410 | 480 |
| host3 | eth2 | -0.140 | 3.861 | 400 | 560 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.861 | 8.861 | 501 | 600 |
| host1 | eth2 | 3.861 | 8.861 | 601 | 600 |
| host2 | eth1 | 3.860 | 8.860 | 694 | 496 |
| host2 | eth2 | 3.860 | 8.860 | 694 | 496 |
| host3 | eth1 | 3.861 | 8.861 | 504 | 603 |
| host3 | eth2 | 3.861 | 8.861 | 503 | 704 |

**One-way cable loss**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 8.861 | 33.863 | 3473 | 3012 |
| host1 | eth2 | 8.861 | 33.863 | 34 | 1246 |
| host2 | eth1 | 8.860 | 33.863 | 3506 | 2994 |
| host2 | eth2 | 8.860 | 33.863 | 2453 | 1285 |
| host3 | eth1 | 8.861 | 33.863 | 2506 | 3495 |
| host3 | eth2 | 8.861 | 33.863 | 1946 | 1788 |

**Cable loss cleared**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 33.863 | 68.867 | 4389 | 4212 |
| host1 | eth2 | 33.863 | 68.867 | 1583 | 2466 |
| host2 | eth1 | 33.863 | 68.866 | 4912 | 3955 |
| host2 | eth2 | 33.863 | 68.866 | 3692 | 2554 |
| host3 | eth1 | 33.863 | 68.867 | 3506 | 4645 |
| host3 | eth2 | 33.863 | 68.867 | 2989 | 3254 |

**Loss recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 68.867 | 73.868 | 505 | 600 |
| host1 | eth2 | 68.867 | 73.868 | 501 | 501 |
| host2 | eth1 | 68.866 | 73.867 | 701 | 505 |
| host2 | eth2 | 68.866 | 73.867 | 603 | 502 |
| host3 | eth1 | 68.867 | 73.868 | 501 | 602 |
| host3 | eth2 | 68.867 | 73.868 | 502 | 600 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.609 | test | cable-packet-loss started in lab small-l34 |
| -2.993 | state | lab state before the test, try 1: pass |
| -2.967 | switch1 log | script,info networka cable-packet-loss start |
| -2.939 | switch2 log | script,info networka cable-packet-loss start |
| -2.937 | switch log | marker 'networka cable-packet-loss start' written on switch1, switch2 |
| -2.644 | state | check before the steps: pass |
| -2.644 | state | Both switches run the RouterOS version under test. pass |
| -2.644 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -2.644 | state | Both switches run with spanning tree off. pass |
| -2.644 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| -2.644 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| -2.644 | state | Both cables of every host are eligible in its LACP bond. pass |
| -2.644 | state | Both cables of every host collect and distribute. pass |
| -0.142 | state | watching host bonds on host1, host2, host3 |
| -0.140 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f7:1e:03 |
| -0.140 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f7:1e:03 |
| -0.140 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f7:1e:02 |
| -0.140 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f7:1e:02 |
| -0.140 | host3 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:f7:1e:04 |
| -0.140 | host3 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:f7:1e:04 |
| -0.073 | capture | started at host1:bond0 |
| -0.073 | capture | started at host1:eth1 |
| -0.073 | capture | started at host1:eth2 |
| -0.073 | capture | started at host2:bond0 |
| -0.073 | capture | started at host2:eth1 |
| -0.073 | capture | started at host2:eth2 |
| -0.072 | capture | started at host3:bond0 |
| -0.072 | capture | started at host3:eth1 |
| -0.072 | capture | started at host3:eth2 |
| -0.018 | host1-to-host2-via-switch2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.015 | host2-to-host3-via-switch2 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.012 | host1-to-host2-via-switch1 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.008 | host2-to-host3-via-switch1 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.005 | host1-to-host3-via-switch2 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host1-to-host3-via-switch1 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.114 | quiet window | clean |
| 4.114 | step | Baseline |
| 9.114 | step | One-way cable loss |
| 9.157 | fault | applying the rule for host1:eth2 on host1:eth2 |
| 9.170 | fault | read back the rule for host1:eth2 |
| 9.236 | host1-to-host2-via-switch2 | 380 pings lost at one ping every 100 ms, traffic stopped for 39.416 to 39.624 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 298 of 380, host1:eth2 0 of 380, host2:eth1 298 of 380, host2:eth2 0 of 380, host3:eth1 0 of 380, host3:eth2 0 of 380; lost replies seen at host1:eth1 0 of 380, host1:eth2 298 of 380, host2:eth1 0 of 380, host2:eth2 298 of 380, host3:eth1 0 of 380, host3:eth2 0 of 380 |
| 9.252 | host1-to-host3-via-switch2 | 380 pings lost at one ping every 100 ms, traffic stopped for 39.417 to 39.624 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 298 of 380, host1:eth2 0 of 380, host2:eth1 0 of 380, host2:eth2 0 of 380, host3:eth1 298 of 380, host3:eth2 0 of 380; lost replies seen at host1:eth1 0 of 380, host1:eth2 298 of 380, host2:eth1 0 of 380, host2:eth2 0 of 380, host3:eth1 0 of 380, host3:eth2 298 of 380 |
| 12.861 | host1 eth2 | eligible yes → no; between 11.861 and 12.917 s |
| 20.862 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:f7:1e:02 → 00:00:00:00:00:00; between 19.861 and 20.917 s |
| 34.170 | step | Cable loss cleared |
| 34.181 | fault | removed the rule for host1:eth2, 558 packets dropped |
| 48.865 | host1 eth2 | aggregator 2 → 1, eligible no → yes, partner system 00:00:00:00:00:00 → 52:54:00:f7:1e:02; between 47.864 and 48.971 s |
| 49.045 | recovery | full lab state after clearing the rule is pass |
| 69.045 | step | Loss recovery |
| 74.046 | state | host-bond sampling stopped |
| 74.046 | steps | last step ended |
| 74.964 | state | check after the steps: pass |
| 74.964 | state | Both switches run the RouterOS version under test. pass |
| 74.964 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 74.964 | state | Both switches run with spanning tree off. pass |
| 74.964 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| 74.964 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| 74.964 | state | Both cables of every host are eligible in its LACP bond. pass |
| 74.964 | state | Both cables of every host collect and distribute. pass |
| 74.964 | streams | measurement ended; captures wait for final replies |
| 77.465 | stopped | captures and streams stopped |
| 77.497 | switch1 log | script,info networka cable-packet-loss end |
| 77.520 | switch2 log | script,info networka cable-packet-loss end |
| 77.521 | switch log | marker 'networka cable-packet-loss end' written on switch1, switch2 |
