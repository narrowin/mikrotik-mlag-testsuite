# FAIL — cable-packet-loss

Check failover when every frame leaving host1 on its cable to switch2 is lost. The cable keeps carrier, and frames in the other direction are left unfiltered.

- Not valid: capture at host1:bond0 is complete and dropped no packet (file present: True, kernel drops: 8).
- Not valid: capture at host2:bond0 is complete and dropped no packet (file present: True, kernel drops: 12).
- Step One-way cable loss is error.
- Step Cable loss cleared is error.
- Transport stream host1-host2-udp-via-switch2: forward, One-way cable loss: 171 datagrams lost at one every 50 ms, an outage of 8.5 to 8.6 s, above 4 s; reverse, One-way cable loss: 671 datagrams lost at one every 50 ms, an outage of 30.2 to 30.3 s, above 4 s; reverse, Cable loss cleared: 605 datagrams lost at one every 50 ms, an outage of 30.2 to 30.3 s, above 4 s.
- Transport stream host1-host2-tcp-via-switch2: forward, One-way cable loss: 217 records late, an outage of 52.275 to 52.325 s, above 7.3 s; forward, Cable loss cleared: 217 records late, an outage of 52.275 to 52.325 s, above 7.3 s; reverse, One-way cable loss: 213 records late, an outage of 65.851 to 65.901 s, above 7.3 s; reverse, Cable loss cleared: 213 records late, an outage of 65.851 to 65.901 s, above 7.3 s; reverse, Loss recovery: 213 records late, an outage of 65.851 to 65.901 s, and a 0 s limit allows no lost or late record; reverse, after the steps: 213 records late, an outage of 65.851 to 65.901 s, and a 0 s limit allows no lost or late record.
- Transport stream host1-host3-udp-via-switch2: forward, One-way cable loss: 171 datagrams lost at one every 50 ms, an outage of 8.5 to 8.6 s, above 4 s; reverse, One-way cable loss: 671 datagrams lost at one every 50 ms, an outage of 30.2 to 30.3 s, above 4 s; reverse, Cable loss cleared: 605 datagrams lost at one every 50 ms, an outage of 30.2 to 30.3 s, above 4 s.
- Transport stream host1-host3-tcp-via-switch2: forward, One-way cable loss: 217 records late, an outage of 52.273 to 52.323 s, above 7.3 s; forward, Cable loss cleared: 217 records late, an outage of 52.273 to 52.323 s, above 7.3 s; reverse, One-way cable loss: 213 records late, an outage of 65.849 to 65.899 s, above 7.3 s; reverse, Cable loss cleared: 213 records late, an outage of 65.849 to 65.899 s, above 7.3 s; reverse, Loss recovery: 213 records late, an outage of 65.849 to 65.899 s, and a 0 s limit allows no lost or late record; reverse, after the steps: 213 records late, an outage of 65.849 to 65.899 s, and a 0 s limit allows no lost or late record.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| One-way cable loss | host1:bond0 → host2:bond0 | 4 s | 373 at one ping every 100 ms | 38.6879 to 38.897 s | error |
| One-way cable loss | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| One-way cable loss | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| One-way cable loss | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| One-way cable loss | host1:bond0 → host3:bond0 | 4 s | 373 at one ping every 100 ms | 38.688 to 38.896 s | error |
| One-way cable loss | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loss cleared | host1:bond0 → host2:bond0 | 4 s | 373 at one ping every 100 ms | 38.6879 to 38.897 s | error |
| Cable loss cleared | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loss cleared | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loss cleared | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loss cleared | host1:bond0 → host3:bond0 | 4 s | 373 at one ping every 100 ms | 38.688 to 38.896 s | error |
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

**forward** · 1485 received · 190080 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 500 | 500 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 685 | 685 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1485 received · 190080 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 500 | 500 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 685 | 685 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch1 · TCP · PASS

**forward** · 1485 received · 380160 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 500 | 500 | no record late | pass |
| Cable loss cleared | 0 s | 685 | 685 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1485 received · 380160 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 500 | 500 | no record late | pass |
| Cable loss cleared | 0 s | 685 | 685 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host2-udp-via-switch2 · UDP · FAIL

forward, One-way cable loss: 171 datagrams lost at one every 50 ms, an outage of 8.5 to 8.6 s, above 4 s; reverse, One-way cable loss: 671 datagrams lost at one every 50 ms, an outage of 30.2 to 30.3 s, above 4 s; reverse, Cable loss cleared: 605 datagrams lost at one every 50 ms, an outage of 30.2 to 30.3 s, above 4 s

**forward** · 1314 received · 168192 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 4 s | 500 | 329 | 171 datagrams lost at one every 50 ms, an outage of 8.5 to 8.6 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Cable loss cleared | 4 s | 685 | 685 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 814 received · 104192 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 4 s | 500 | 105 | 671 datagrams lost at one every 50 ms, an outage of 30.2 to 30.3 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Cable loss cleared | 4 s | 685 | 409 | 605 datagrams lost at one every 50 ms, an outage of 30.2 to 30.3 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch2 · TCP · FAIL

forward, One-way cable loss: 217 records late, an outage of 52.275 to 52.325 s, above 7.3 s; forward, Cable loss cleared: 217 records late, an outage of 52.275 to 52.325 s, above 7.3 s; reverse, One-way cable loss: 213 records late, an outage of 65.851 to 65.901 s, above 7.3 s; reverse, Cable loss cleared: 213 records late, an outage of 65.851 to 65.901 s, above 7.3 s; reverse, Loss recovery: 213 records late, an outage of 65.851 to 65.901 s, and a 0 s limit allows no lost or late record; reverse, after the steps: 213 records late, an outage of 65.851 to 65.901 s, and a 0 s limit allows no lost or late record

**forward** · 656 received · 167936 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 7.3 s | 217 | 0 | 217 records late, an outage of 52.275 to 52.325 s, above 7.3 s | fail |
| Cable loss cleared | 7.3 s | 139 | 139 | 217 records late, an outage of 52.275 to 52.325 s, above 7.3 s | fail |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 400 received · 102400 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 7.3 s | 218 | 5 | 213 records late, an outage of 65.851 to 65.901 s, above 7.3 s | fail |
| Cable loss cleared | 7.3 s | 0 | 0 | 213 records late, an outage of 65.851 to 65.901 s, above 7.3 s | fail |
| Loss recovery | 0 s | 0 | 0 | 213 records late, an outage of 65.851 to 65.901 s, and a 0 s limit allows no lost or late record | fail |
| after the steps | 0 s | 0 | 0 | 213 records late, an outage of 65.851 to 65.901 s, and a 0 s limit allows no lost or late record | fail |

### host2-host3-udp-via-switch1 · UDP · PASS

**forward** · 1485 received · 190080 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 500 | 500 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 685 | 685 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1485 received · 190080 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 500 | 500 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 685 | 685 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch1 · TCP · PASS

**forward** · 1485 received · 380160 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 500 | 500 | no record late | pass |
| Cable loss cleared | 0 s | 685 | 685 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1485 received · 380160 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 500 | 500 | no record late | pass |
| Cable loss cleared | 0 s | 685 | 685 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch2 · UDP · PASS

**forward** · 1485 received · 190080 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 500 | 500 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 685 | 685 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1485 received · 190080 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 500 | 500 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 685 | 685 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch2 · TCP · PASS

**forward** · 1485 received · 380160 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 500 | 500 | no record late | pass |
| Cable loss cleared | 0 s | 685 | 685 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1485 received · 380160 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 500 | 500 | no record late | pass |
| Cable loss cleared | 0 s | 685 | 685 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch1 · UDP · PASS

**forward** · 1485 received · 190080 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 500 | 500 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 685 | 685 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1485 received · 190080 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 0 s | 500 | 500 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable loss cleared | 0 s | 685 | 685 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch1 · TCP · PASS

**forward** · 1485 received · 380160 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 500 | 500 | no record late | pass |
| Cable loss cleared | 0 s | 685 | 685 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1485 received · 380160 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 0 s | 500 | 500 | no record late | pass |
| Cable loss cleared | 0 s | 685 | 685 | no record late | pass |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch2 · UDP · FAIL

forward, One-way cable loss: 171 datagrams lost at one every 50 ms, an outage of 8.5 to 8.6 s, above 4 s; reverse, One-way cable loss: 671 datagrams lost at one every 50 ms, an outage of 30.2 to 30.3 s, above 4 s; reverse, Cable loss cleared: 605 datagrams lost at one every 50 ms, an outage of 30.2 to 30.3 s, above 4 s

**forward** · 1314 received · 168192 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 4 s | 500 | 329 | 171 datagrams lost at one every 50 ms, an outage of 8.5 to 8.6 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Cable loss cleared | 4 s | 685 | 685 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 814 received · 104192 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| One-way cable loss | 4 s | 500 | 105 | 671 datagrams lost at one every 50 ms, an outage of 30.2 to 30.3 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Cable loss cleared | 4 s | 685 | 409 | 605 datagrams lost at one every 50 ms, an outage of 30.2 to 30.3 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Loss recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch2 · TCP · FAIL

forward, One-way cable loss: 217 records late, an outage of 52.273 to 52.323 s, above 7.3 s; forward, Cable loss cleared: 217 records late, an outage of 52.273 to 52.323 s, above 7.3 s; reverse, One-way cable loss: 213 records late, an outage of 65.849 to 65.899 s, above 7.3 s; reverse, Cable loss cleared: 213 records late, an outage of 65.849 to 65.899 s, above 7.3 s; reverse, Loss recovery: 213 records late, an outage of 65.849 to 65.899 s, and a 0 s limit allows no lost or late record; reverse, after the steps: 213 records late, an outage of 65.849 to 65.899 s, and a 0 s limit allows no lost or late record

**forward** · 656 received · 167936 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 7.3 s | 217 | 0 | 217 records late, an outage of 52.273 to 52.323 s, above 7.3 s | fail |
| Cable loss cleared | 7.3 s | 139 | 139 | 217 records late, an outage of 52.273 to 52.323 s, above 7.3 s | fail |
| Loss recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 400 received · 102400 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| One-way cable loss | 7.3 s | 218 | 5 | 213 records late, an outage of 65.849 to 65.899 s, above 7.3 s | fail |
| Cable loss cleared | 7.3 s | 0 | 0 | 213 records late, an outage of 65.849 to 65.899 s, above 7.3 s | fail |
| Loss recovery | 0 s | 0 | 0 | 213 records late, an outage of 65.849 to 65.899 s, and a 0 s limit allows no lost or late record | fail |
| after the steps | 0 s | 0 | 0 | 213 records late, an outage of 65.849 to 65.899 s, and a 0 s limit allows no lost or late record | fail |

## Path check · Baseline

**pass**
- host1-to-host2-via-switch2 requests at host1:eth2 · 49 of 49 delivered pings.
- host1-to-host2-via-switch2 requests at host2:eth2 · 49 of 49 delivered pings.
- host1-to-host2-via-switch2 replies at host2:eth2 · 49 of 49 delivered pings.
- host1-to-host2-via-switch2 replies at host1:eth2 · 49 of 49 delivered pings.
- host2-to-host3-via-switch2 requests at host2:eth2 · 49 of 49 delivered pings.
- host2-to-host3-via-switch2 requests at host3:eth2 · 49 of 49 delivered pings.
- host2-to-host3-via-switch2 replies at host3:eth2 · 49 of 49 delivered pings.
- host2-to-host3-via-switch2 replies at host2:eth2 · 49 of 49 delivered pings.
- host1-to-host2-via-switch1 requests at host1:eth1 · 49 of 49 delivered pings.
- host1-to-host2-via-switch1 requests at host2:eth1 · 49 of 49 delivered pings.
- host1-to-host2-via-switch1 replies at host2:eth1 · 49 of 49 delivered pings.
- host1-to-host2-via-switch1 replies at host1:eth1 · 49 of 49 delivered pings.
- host2-to-host3-via-switch1 requests at host2:eth1 · 49 of 49 delivered pings.
- host2-to-host3-via-switch1 requests at host3:eth1 · 49 of 49 delivered pings.
- host2-to-host3-via-switch1 replies at host3:eth1 · 49 of 49 delivered pings.
- host2-to-host3-via-switch1 replies at host2:eth1 · 49 of 49 delivered pings.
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
- switch1:eth1 · 348 frames (174 from 52:54:00:0b:d6:01, 174 from 52:54:00:a4:1c:01), most in 10 s: 50, from 18.1268 s (One-way cable loss), most in 1 s: 10 · pass.
- switch2:eth1 · 348 frames (174 from 52:54:00:0b:d6:01, 174 from 52:54:00:a4:1c:01), most in 10 s: 50, from 18.1268 s (One-way cable loss), most in 1 s: 10 · pass.

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 74 samples, 0 unreachable, longest interval 1.00017 s.
- host2 · 74 samples, 0 unreachable, longest interval 1.00016 s.
- host3 · 74 samples, 0 unreachable, longest interval 1.00028 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.130 | 3.870 | 562 | 408 |
| host1 | eth2 | -0.130 | 3.870 | 400 | 565 |
| host2 | eth1 | -0.130 | 3.870 | 485 | 493 |
| host2 | eth2 | -0.130 | 3.870 | 566 | 408 |
| host3 | eth1 | -0.130 | 3.871 | 403 | 558 |
| host3 | eth2 | -0.130 | 3.871 | 475 | 479 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.870 | 8.871 | 699 | 501 |
| host1 | eth2 | 3.870 | 8.871 | 500 | 701 |
| host2 | eth1 | 3.870 | 8.871 | 600 | 601 |
| host2 | eth2 | 3.870 | 8.871 | 700 | 501 |
| host3 | eth1 | 3.871 | 8.871 | 500 | 703 |
| host3 | eth2 | 3.871 | 8.871 | 600 | 602 |

**One-way cable loss**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 8.871 | 33.873 | 4484 | 2511 |
| host1 | eth2 | 8.871 | 33.873 | 6 | 1233 |
| host2 | eth1 | 8.871 | 33.873 | 3003 | 3493 |
| host2 | eth2 | 8.871 | 33.873 | 2439 | 1267 |
| host3 | eth1 | 8.871 | 33.873 | 2513 | 4001 |
| host3 | eth2 | 8.871 | 33.873 | 1946 | 1774 |

**Cable loss cleared**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 33.873 | 67.876 | 5592 | 3418 |
| host1 | eth2 | 33.873 | 67.876 | 1561 | 2386 |
| host2 | eth1 | 33.873 | 67.876 | 4086 | 4504 |
| host2 | eth2 | 33.873 | 67.876 | 3580 | 2493 |
| host3 | eth1 | 33.873 | 67.876 | 3412 | 5181 |
| host3 | eth2 | 33.873 | 67.876 | 2895 | 3171 |

**Loss recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 67.876 | 72.876 | 694 | 501 |
| host1 | eth2 | 67.876 | 72.876 | 499 | 499 |
| host2 | eth1 | 67.876 | 72.877 | 605 | 604 |
| host2 | eth2 | 67.876 | 72.877 | 604 | 504 |
| host3 | eth1 | 67.876 | 72.877 | 503 | 699 |
| host3 | eth2 | 67.876 | 72.877 | 501 | 601 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.852 | test | cable-packet-loss started in lab small-l34 |
| -2.311 | state | lab state before the test, try 1: pass |
| -2.282 | switch1 log | script,info networka cable-packet-loss start |
| -2.247 | switch2 log | script,info networka cable-packet-loss start |
| -2.245 | switch log | marker 'networka cable-packet-loss start' written on switch1, switch2 |
| -1.956 | state | check before the steps: pass |
| -1.956 | state | Both switches run the RouterOS version under test. pass |
| -1.956 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -1.956 | state | Both switches run with spanning tree off. pass |
| -1.956 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| -1.956 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| -1.956 | state | Both cables of every host are eligible in its LACP bond. pass |
| -1.956 | state | Both cables of every host collect and distribute. pass |
| -0.131 | state | watching host bonds on host1, host2, host3 |
| -0.130 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:1c:02 |
| -0.130 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:1c:02 |
| -0.130 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:1c:03 |
| -0.130 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:1c:03 |
| -0.130 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:1c:04 |
| -0.130 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:1c:04 |
| -0.115 | capture | started at host1:bond0 |
| -0.115 | capture | started at host1:eth1 |
| -0.115 | capture | started at host1:eth2 |
| -0.065 | capture | started at host2:bond0 |
| -0.065 | capture | started at host2:eth1 |
| -0.065 | capture | started at host2:eth2 |
| -0.065 | capture | started at host3:bond0 |
| -0.065 | capture | started at host3:eth1 |
| -0.065 | capture | started at host3:eth2 |
| -0.065 | capture | started at switch1:eth1 |
| -0.065 | capture | started at switch2:eth1 |
| -0.012 | host1-to-host2-via-switch2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.010 | host2-to-host3-via-switch2 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.008 | host1-to-host2-via-switch1 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.005 | host2-to-host3-via-switch1 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.003 | host1-to-host3-via-switch2 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host1-to-host3-via-switch1 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.943 | quiet window | clean |
| 3.943 | step | Baseline |
| 8.943 | step | One-way cable loss |
| 8.952 | fault | applying the rule for host1:eth2 on host1:eth2 |
| 8.959 | fault | read back the rule for host1:eth2 |
| 9.040 | host1-to-host2-via-switch2 | 373 pings lost at one ping every 100 ms, traffic stopped for 38.688 to 38.897 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 291 of 373, host1:eth2 0 of 373, host2:eth1 291 of 373, host2:eth2 0 of 373, host3:eth1 0 of 373, host3:eth2 0 of 373; lost replies seen at host1:eth1 0 of 373, host1:eth2 291 of 373, host2:eth1 0 of 373, host2:eth2 291 of 373, host3:eth1 0 of 373, host3:eth2 0 of 373 |
| 9.048 | host1-to-host3-via-switch2 | 373 pings lost at one ping every 100 ms, traffic stopped for 38.688 to 38.896 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 291 of 373, host1:eth2 0 of 373, host2:eth1 0 of 373, host2:eth2 0 of 373, host3:eth1 291 of 373, host3:eth2 0 of 373; lost replies seen at host1:eth1 0 of 373, host1:eth2 291 of 373, host2:eth1 0 of 373, host2:eth2 0 of 373, host3:eth1 0 of 373, host3:eth2 291 of 373 |
| 11.871 | host1 eth2 | eligible yes → no; between 10.870 and 11.920 s |
| 20.872 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:a4:1c:02 → 00:00:00:00:00:00; between 19.871 and 20.916 s |
| 33.959 | step | Cable loss cleared |
| 33.966 | fault | removed the rule for host1:eth2, 556 packets dropped |
| 47.874 | host1 eth2 | aggregator 2 → 1, eligible no → yes, partner system 00:00:00:00:00:00 → 52:54:00:a4:1c:02; between 46.873 and 47.945 s |
| 48.192 | recovery | full lab state after clearing the rule is pass |
| 68.192 | step | Loss recovery |
| 73.193 | state | host-bond sampling stopped |
| 73.193 | steps | last step ended |
| 74.084 | state | check after the steps: pass |
| 74.084 | state | Both switches run the RouterOS version under test. pass |
| 74.084 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 74.084 | state | Both switches run with spanning tree off. pass |
| 74.084 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| 74.084 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| 74.084 | state | Both cables of every host are eligible in its LACP bond. pass |
| 74.084 | state | Both cables of every host collect and distribute. pass |
| 74.085 | streams | measurement ended; captures wait for final replies |
| 76.412 | stopped | captures and streams stopped |
| 76.434 | switch1 log | script,info networka cable-packet-loss end |
| 76.455 | switch2 log | script,info networka cable-packet-loss end |
| 76.458 | switch log | marker 'networka cable-packet-loss end' written on switch1, switch2 |
