# FAIL — cable-packet-loss

Check failover when every frame leaving host1 on its cable to switch2 is lost. The cable keeps carrier, and frames in the other direction are left unfiltered.

- Step One-way cable loss is fail.
- Step Cable loss cleared is fail.
- Transport stream host1-host2-udp-via-switch2: forward, One-way cable loss: 156 datagrams lost at one every 50 ms, an outage of 7.75 to 7.85 s, above 4 s; reverse, One-way cable loss: 692 datagrams lost at one every 50 ms, an outage of 31.25 to 31.35 s, above 4 s; reverse, Cable loss cleared: 626 datagrams lost at one every 50 ms, an outage of 31.25 to 31.35 s, above 4 s.
- Transport stream host1-host2-tcp-via-switch2: forward, One-way cable loss: 217 records late, an outage of 52.964 to 53.014 s, above 7.3 s; forward, Cable loss cleared: 217 records late, an outage of 52.964 to 53.014 s, above 7.3 s; reverse, One-way cable loss: 213 records late, an outage of at least 67.182 s, above 7.3 s; reverse, Cable loss cleared: 213 records late, an outage of at least 67.182 s, above 7.3 s; reverse, Loss recovery: 213 records late, an outage of at least 67.182 s, and a 0 s limit allows no lost or late record; reverse, after the steps: 213 records late, an outage of at least 67.182 s, and a 0 s limit allows no lost or late record.
- Transport stream host1-host3-udp-via-switch2: forward, One-way cable loss: 156 datagrams lost at one every 50 ms, an outage of 7.75 to 7.85 s, above 4 s; reverse, One-way cable loss: 692 datagrams lost at one every 50 ms, an outage of 31.25 to 31.35 s, above 4 s; reverse, Cable loss cleared: 626 datagrams lost at one every 50 ms, an outage of 31.25 to 31.35 s, above 4 s.
- Transport stream host1-host3-tcp-via-switch2: forward, One-way cable loss: 217 records late, an outage of 52.459 to 52.509 s, above 7.3 s; forward, Cable loss cleared: 217 records late, an outage of 52.459 to 52.509 s, above 7.3 s; reverse, One-way cable loss: 213 records late, an outage of at least 67.195 s, above 7.3 s; reverse, Cable loss cleared: 213 records late, an outage of at least 67.195 s, above 7.3 s; reverse, Loss recovery: 213 records late, an outage of at least 67.195 s, and a 0 s limit allows no lost or late record; reverse, after the steps: 213 records late, an outage of at least 67.195 s, and a 0 s limit allows no lost or late record.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| One-way cable loss | host1:bond0 → host2:bond0 | 4 s | 376 at one ping every 100 ms | 39 to 39.208 s | fail |
| One-way cable loss | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| One-way cable loss | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| One-way cable loss | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| One-way cable loss | host1:bond0 → host3:bond0 | 4 s | 376 at one ping every 100 ms | 39 to 39.207 s | fail |
| One-way cable loss | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loss cleared | host1:bond0 → host2:bond0 | 4 s | 376 at one ping every 100 ms | 39 to 39.208 s | fail |
| Cable loss cleared | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loss cleared | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loss cleared | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loss cleared | host1:bond0 → host3:bond0 | 4 s | 376 at one ping every 100 ms | 39 to 39.207 s | fail |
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

**forward** · 1496 received · 191488 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 501 | 501 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 690 | 690 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 19 | 19 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1496 received · 191488 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 501 | 501 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 691 | 691 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch1 · TCP · PASS

**forward** · 1495 received · 382720 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 501 | 501 | no record late | pass |
| Cable loss cleared | 0 s | 690 | 690 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1496 received · 382976 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 501 | 501 | no record late | pass |
| Cable loss cleared | 0 s | 690 | 690 | no record late | pass |
| Loss recovery | 0 s | 101 | 101 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host2-udp-via-switch2 · UDP · FAIL

forward, One-way cable loss: 156 datagrams lost at one every 50 ms, an outage of 7.75 to 7.85 s, above 4 s; reverse, One-way cable loss: 692 datagrams lost at one every 50 ms, an outage of 31.25 to 31.35 s, above 4 s; reverse, Cable loss cleared: 626 datagrams lost at one every 50 ms, an outage of 31.25 to 31.35 s, above 4 s

**forward** · 1340 received · 171520 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 4 s | 501 | 345 | 156 datagrams lost at one every 50 ms, an outage of 7.75 to 7.85 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Cable loss cleared | 4 s | 690 | 690 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 19 | 19 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 804 received · 102912 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 4 s | 501 | 91 | 692 datagrams lost at one every 50 ms, an outage of 31.25 to 31.35 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Cable loss cleared | 4 s | 690 | 408 | 626 datagrams lost at one every 50 ms, an outage of 31.25 to 31.35 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 19 | 19 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch2 · TCP · FAIL

forward, One-way cable loss: 217 records late, an outage of 52.964 to 53.014 s, above 7.3 s; forward, Cable loss cleared: 217 records late, an outage of 52.964 to 53.014 s, above 7.3 s; reverse, One-way cable loss: 213 records late, an outage of at least 67.182 s, above 7.3 s; reverse, Cable loss cleared: 213 records late, an outage of at least 67.182 s, above 7.3 s; reverse, Loss recovery: 213 records late, an outage of at least 67.182 s, and a 0 s limit allows no lost or late record; reverse, after the steps: 213 records late, an outage of at least 67.182 s, and a 0 s limit allows no lost or late record

**forward** · 653 received · 167168 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 7.3 s | 218 | 1 | 217 records late, an outage of 52.964 to 53.014 s, above 7.3 s | fail |
| Cable loss cleared | 7.3 s | 130 | 130 | 217 records late, an outage of 52.964 to 53.014 s, above 7.3 s | fail |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 19 | 19 | no record late | pass |

**reverse** · 192 received · 49152 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 7.3 s | 219 | 6 | 213 records late, an outage of at least 67.182 s, above 7.3 s | fail |
| Cable loss cleared | 7.3 s | 0 | 0 | 213 records late, an outage of at least 67.182 s, above 7.3 s | fail |
| Loss recovery | 0 s | 0 | 0 | 213 records late, an outage of at least 67.182 s, and a 0 s limit allows no lost or late record | fail |
| after the steps | 0 s | 0 | 0 | 213 records late, an outage of at least 67.182 s, and a 0 s limit allows no lost or late record | fail |

### host2-host3-udp-via-switch1 · UDP · PASS

**forward** · 1496 received · 191488 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 501 | 501 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 690 | 690 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 19 | 19 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1496 received · 191488 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 501 | 501 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 690 | 690 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch1 · TCP · PASS

**forward** · 1496 received · 382976 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 501 | 501 | no record late | pass |
| Cable loss cleared | 0 s | 690 | 690 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 19 | 19 | no record late | pass |

**reverse** · 1496 received · 382976 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 501 | 501 | no record late | pass |
| Cable loss cleared | 0 s | 690 | 690 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 19 | 19 | no record late | pass |

### host2-host3-udp-via-switch2 · UDP · PASS

**forward** · 1495 received · 191360 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 501 | 501 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 690 | 690 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1496 received · 191488 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 501 | 501 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 690 | 690 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch2 · TCP · PASS

**forward** · 1496 received · 382976 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 501 | 501 | no record late | pass |
| Cable loss cleared | 0 s | 690 | 690 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 19 | 19 | no record late | pass |

**reverse** · 1495 received · 382720 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 501 | 501 | no record late | pass |
| Cable loss cleared | 0 s | 690 | 690 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch1 · UDP · PASS

**forward** · 1496 received · 191488 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 501 | 501 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 690 | 690 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 19 | 19 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1496 received · 191488 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 501 | 501 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 691 | 691 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch1 · TCP · PASS

**forward** · 1496 received · 382976 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 501 | 501 | no record late | pass |
| Cable loss cleared | 0 s | 690 | 690 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 19 | 19 | no record late | pass |

**reverse** · 1496 received · 382976 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 501 | 501 | no record late | pass |
| Cable loss cleared | 0 s | 690 | 690 | no record late | pass |
| Loss recovery | 0 s | 101 | 101 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch2 · UDP · FAIL

forward, One-way cable loss: 156 datagrams lost at one every 50 ms, an outage of 7.75 to 7.85 s, above 4 s; reverse, One-way cable loss: 692 datagrams lost at one every 50 ms, an outage of 31.25 to 31.35 s, above 4 s; reverse, Cable loss cleared: 626 datagrams lost at one every 50 ms, an outage of 31.25 to 31.35 s, above 4 s

**forward** · 1340 received · 171520 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 4 s | 501 | 345 | 156 datagrams lost at one every 50 ms, an outage of 7.75 to 7.85 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Cable loss cleared | 4 s | 690 | 690 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 19 | 19 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 804 received · 102912 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 4 s | 501 | 91 | 692 datagrams lost at one every 50 ms, an outage of 31.25 to 31.35 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Cable loss cleared | 4 s | 690 | 408 | 626 datagrams lost at one every 50 ms, an outage of 31.25 to 31.35 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 19 | 19 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch2 · TCP · FAIL

forward, One-way cable loss: 217 records late, an outage of 52.459 to 52.509 s, above 7.3 s; forward, Cable loss cleared: 217 records late, an outage of 52.459 to 52.509 s, above 7.3 s; reverse, One-way cable loss: 213 records late, an outage of at least 67.195 s, above 7.3 s; reverse, Cable loss cleared: 213 records late, an outage of at least 67.195 s, above 7.3 s; reverse, Loss recovery: 213 records late, an outage of at least 67.195 s, and a 0 s limit allows no lost or late record; reverse, after the steps: 213 records late, an outage of at least 67.195 s, and a 0 s limit allows no lost or late record

**forward** · 663 received · 169728 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 7.3 s | 218 | 1 | 217 records late, an outage of 52.459 to 52.509 s, above 7.3 s | fail |
| Cable loss cleared | 7.3 s | 141 | 141 | 217 records late, an outage of 52.459 to 52.509 s, above 7.3 s | fail |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 192 received · 49152 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 7.3 s | 219 | 6 | 213 records late, an outage of at least 67.195 s, above 7.3 s | fail |
| Cable loss cleared | 7.3 s | 0 | 0 | 213 records late, an outage of at least 67.195 s, above 7.3 s | fail |
| Loss recovery | 0 s | 0 | 0 | 213 records late, an outage of at least 67.195 s, and a 0 s limit allows no lost or late record | fail |
| after the steps | 0 s | 0 | 0 | 213 records late, an outage of at least 67.195 s, and a 0 s limit allows no lost or late record | fail |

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
- switch1:eth1 · 352 frames (176 from 52:54:00:3b:4c:01, 176 from 52:54:00:3c:1b:01), most in 10 s: 52, from 47.4338 s (Cable loss cleared), most in 1 s: 10 · pass.
- switch2:eth1 · 352 frames (176 from 52:54:00:3b:4c:01, 176 from 52:54:00:3c:1b:01), most in 10 s: 52, from 47.4338 s (Cable loss cleared), most in 1 s: 10 · pass.

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 74 samples, 0 unreachable, longest interval 1.00105 s.
- host2 · 74 samples, 0 unreachable, longest interval 1.00064 s.
- host3 · 74 samples, 0 unreachable, longest interval 1.0004 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.165 | 3.835 | 406 | 563 |
| host1 | eth2 | -0.165 | 3.835 | 562 | 401 |
| host2 | eth1 | -0.165 | 3.836 | 561 | 399 |
| host2 | eth2 | -0.165 | 3.836 | 480 | 479 |
| host3 | eth1 | -0.164 | 3.836 | 483 | 486 |
| host3 | eth2 | -0.164 | 3.836 | 402 | 563 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.835 | 8.836 | 498 | 699 |
| host1 | eth2 | 3.835 | 8.836 | 701 | 501 |
| host2 | eth1 | 3.836 | 8.836 | 700 | 501 |
| host2 | eth2 | 3.836 | 8.836 | 600 | 601 |
| host3 | eth1 | 3.836 | 8.836 | 597 | 598 |
| host3 | eth2 | 3.836 | 8.836 | 499 | 697 |

**One-way cable loss**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 8.836 | 33.838 | 3508 | 3506 |
| host1 | eth2 | 8.836 | 33.838 | 40 | 1252 |
| host2 | eth1 | 8.836 | 33.838 | 3511 | 3018 |
| host2 | eth2 | 8.836 | 33.838 | 2457 | 1293 |
| host3 | eth1 | 8.836 | 33.839 | 3008 | 3515 |
| host3 | eth2 | 8.836 | 33.839 | 1953 | 1791 |

**Cable loss cleared**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 33.838 | 67.843 | 4266 | 4775 |
| host1 | eth2 | 33.838 | 67.843 | 1499 | 2360 |
| host2 | eth1 | 33.838 | 67.842 | 4767 | 3836 |
| host2 | eth2 | 33.838 | 67.842 | 3564 | 2459 |
| host3 | eth1 | 33.839 | 67.842 | 4084 | 4515 |
| host3 | eth2 | 33.839 | 67.842 | 2892 | 3146 |

**Loss recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 67.843 | 72.843 | 503 | 702 |
| host1 | eth2 | 67.843 | 72.843 | 501 | 501 |
| host2 | eth1 | 67.842 | 72.843 | 701 | 500 |
| host2 | eth2 | 67.842 | 72.843 | 601 | 500 |
| host3 | eth1 | 67.842 | 72.842 | 607 | 607 |
| host3 | eth2 | 67.842 | 72.842 | 506 | 605 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.589 | test | cable-packet-loss started in lab small-l34 |
| -2.998 | state | lab state before the test, try 1: pass |
| -2.965 | switch1 log | script,info networka cable-packet-loss start |
| -2.932 | switch2 log | script,info networka cable-packet-loss start |
| -2.922 | switch log | marker 'networka cable-packet-loss start' written on switch1, switch2 |
| -2.635 | state | check before the steps: pass |
| -2.635 | state | Both switches run the RouterOS version under test. pass |
| -2.635 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -2.635 | state | Both switches run with spanning tree off. pass |
| -2.635 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| -2.635 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| -2.635 | state | Both cables of every host are eligible in its LACP bond. pass |
| -2.635 | state | Both cables of every host collect and distribute. pass |
| -0.167 | state | watching host bonds on host1, host2, host3 |
| -0.165 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:1b:02 |
| -0.165 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:1b:02 |
| -0.165 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:1b:03 |
| -0.165 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:1b:03 |
| -0.164 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:1b:04 |
| -0.164 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:1b:04 |
| -0.126 | capture | started at host1:bond0 |
| -0.126 | capture | started at host1:eth1 |
| -0.126 | capture | started at host2:bond0 |
| -0.126 | capture | started at host2:eth1 |
| -0.075 | capture | started at host1:eth2 |
| -0.075 | capture | started at host2:eth2 |
| -0.075 | capture | started at host3:bond0 |
| -0.075 | capture | started at host3:eth1 |
| -0.075 | capture | started at host3:eth2 |
| -0.075 | capture | started at switch1:eth1 |
| -0.075 | capture | started at switch2:eth1 |
| -0.021 | host1-to-host2-via-switch2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.017 | host2-to-host3-via-switch2 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.014 | host1-to-host2-via-switch1 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.010 | host2-to-host3-via-switch1 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.006 | host1-to-host3-via-switch2 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host1-to-host3-via-switch1 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.120 | quiet window | clean |
| 4.120 | step | Baseline |
| 9.120 | step | One-way cable loss |
| 9.158 | fault | applying the rule for host1:eth2 on host1:eth2 |
| 9.167 | fault | read back the rule for host1:eth2 |
| 9.234 | host1-to-host2-via-switch2 | 376 pings lost at one ping every 100 ms, traffic stopped for 39 to 39.208 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 301 of 376, host1:eth2 0 of 376, host2:eth1 301 of 376, host2:eth2 0 of 376, host3:eth1 0 of 376, host3:eth2 0 of 376; lost replies seen at host1:eth1 0 of 376, host1:eth2 301 of 376, host2:eth1 0 of 376, host2:eth2 301 of 376, host3:eth1 0 of 376, host3:eth2 0 of 376 |
| 9.250 | host1-to-host3-via-switch2 | 376 pings lost at one ping every 100 ms, traffic stopped for 39 to 39.207 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 301 of 376, host1:eth2 0 of 376, host2:eth1 0 of 376, host2:eth2 0 of 376, host3:eth1 301 of 376, host3:eth2 0 of 376; lost replies seen at host1:eth1 0 of 376, host1:eth2 301 of 376, host2:eth1 0 of 376, host2:eth2 0 of 376, host3:eth1 0 of 376, host3:eth2 301 of 376 |
| 11.836 | host1 eth2 | eligible yes → no; between 10.836 and 11.901 s |
| 20.837 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:3c:1b:02 → 00:00:00:00:00:00; between 19.836 and 20.902 s |
| 34.168 | step | Cable loss cleared |
| 34.179 | fault | removed the rule for host1:eth2, 520 packets dropped |
| 47.840 | host1 eth2 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:3c:1b:02; between 46.840 and 47.953 s |
| 48.690 | recovery | full lab state after clearing the rule is pass |
| 48.841 | host1 eth2 | eligible no → yes; between 47.840 and 48.905 s |
| 68.690 | step | Loss recovery |
| 73.690 | state | host-bond sampling stopped |
| 73.691 | steps | last step ended |
| 74.596 | state | check after the steps: pass |
| 74.596 | state | Both switches run the RouterOS version under test. pass |
| 74.596 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 74.596 | state | Both switches run with spanning tree off. pass |
| 74.596 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| 74.596 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| 74.596 | state | Both cables of every host are eligible in its LACP bond. pass |
| 74.596 | state | Both cables of every host collect and distribute. pass |
| 74.597 | streams | measurement ended; captures wait for final replies |
| 77.107 | stopped | captures and streams stopped |
| 77.140 | switch1 log | script,info networka cable-packet-loss end |
| 77.163 | switch2 log | script,info networka cable-packet-loss end |
| 77.163 | switch log | marker 'networka cable-packet-loss end' written on switch1, switch2 |
