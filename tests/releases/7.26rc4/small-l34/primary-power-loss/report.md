# FAIL — primary-power-loss

Cut and restore the power of the MLAG primary switch1 with ping, UDP and TCP on both cables of every host.

- Step switch1 power restored is fail.
- Transport stream host1-host2-udp-via-switch2: forward, switch1 power restored: 6 datagrams lost at one every 50 ms, an outage of 0.25 to 0.35 s, and a 0 s limit allows no lost or late datagram; reverse, switch1 power restored: 6 datagrams lost at one every 50 ms, an outage of 0.25 to 0.35 s, and a 0 s limit allows no lost or late datagram.
- Transport stream host1-host2-tcp-via-switch2: forward, switch1 power restored: 3 records late, an outage of 0.627 to 0.677 s, and a 0 s limit allows no lost or late record; reverse, switch1 power restored: 3 records late, an outage of 0.613 to 0.663 s, and a 0 s limit allows no lost or late record.
- Transport stream host2-host3-udp-via-switch2: forward, switch1 power restored: 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram; reverse, switch1 power restored: 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram.
- Transport stream host2-host3-tcp-via-switch2: forward, switch1 power restored: 3 records late, an outage of 0.623 to 0.673 s, and a 0 s limit allows no lost or late record; reverse, switch1 power restored: 3 records late, an outage of 0.612 to 0.662 s, and a 0 s limit allows no lost or late record.
- Transport stream host1-host3-udp-via-switch2: forward, switch1 power restored: 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram; reverse, switch1 power restored: 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram.
- Transport stream host1-host3-tcp-via-switch2: forward, switch1 power restored: 3 records late, an outage of 0.616 to 0.666 s, and a 0 s limit allows no lost or late record; reverse, switch1 power restored: 3 records late, an outage of 0.615 to 0.665 s, and a 0 s limit allows no lost or late record.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power lost | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power lost | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power lost | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power lost | host2:bond0 → host3:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power lost | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power lost | host1:bond0 → host3:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power restored | host1:bond0 → host2:bond0 | 0 s | 4 at one ping every 100 ms | 0.311998 to 0.5235 s | fail |
| switch1 power restored | host2:bond0 → host3:bond0 | 0 s | 4 at one ping every 100 ms | 0.312017 to 0.520027 s | fail |
| switch1 power restored | host1:bond0 → host2:bond0 | 5 s | 4 at one ping every 100 ms | 0.311007 to 0.523668 s | pass |
| switch1 power restored | host2:bond0 → host3:bond0 | 5 s | 4 at one ping every 100 ms | 0.311361 to 0.515728 s | pass |
| switch1 power restored | host1:bond0 → host3:bond0 | 0 s | 3 at one ping every 100 ms | 0.208 to 0.417014 s | fail |
| switch1 power restored | host1:bond0 → host3:bond0 | 5 s | 3 at one ping every 100 ms | 0.208 to 0.416018 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch1** · pass

- Data cables lost carrier and the guest was paused for 20.058 s.
- The new boot was detected at +38.326 s, with all lab checks passing at +39.674 s after power-on dispatch, against a 180 s recovery deadline.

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

**forward** · 1824 received · 233472 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 5 s | 411 | 411 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 5 s | 1115 | 1109 | 6 datagrams lost at one every 50 ms, an outage of 0.25 to 0.35 s, within 5 s · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1823 received · 233344 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 5 s | 411 | 410 | 1 datagram lost at one every 50 ms, an outage of 0 to 0.1 s, within 5 s · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 5 s | 1115 | 1109 | 6 datagrams lost at one every 50 ms, an outage of 0.25 to 0.35 s, within 5 s · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch1 · TCP · PASS

**forward** · 1830 received · 468480 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 7.3 s | 411 | 411 | no record late | pass |
| switch1 power restored | 7.3 s | 1115 | 1112 | 3 records late, an outage of 0.613 to 0.663 s, within 7.3 s | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1830 received · 468480 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 7.3 s | 411 | 411 | no record late | pass |
| switch1 power restored | 7.3 s | 1115 | 1112 | 3 records late, an outage of 0.613 to 0.663 s, within 7.3 s | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host2-udp-via-switch2 · UDP · FAIL

forward, switch1 power restored: 6 datagrams lost at one every 50 ms, an outage of 0.25 to 0.35 s, and a 0 s limit allows no lost or late datagram; reverse, switch1 power restored: 6 datagrams lost at one every 50 ms, an outage of 0.25 to 0.35 s, and a 0 s limit allows no lost or late datagram

**forward** · 1824 received · 233472 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 0 s | 411 | 411 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 0 s | 1115 | 1109 | 6 datagrams lost at one every 50 ms, an outage of 0.25 to 0.35 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1824 received · 233472 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 0 s | 411 | 411 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 0 s | 1115 | 1109 | 6 datagrams lost at one every 50 ms, an outage of 0.25 to 0.35 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch2 · TCP · FAIL

forward, switch1 power restored: 3 records late, an outage of 0.627 to 0.677 s, and a 0 s limit allows no lost or late record; reverse, switch1 power restored: 3 records late, an outage of 0.613 to 0.663 s, and a 0 s limit allows no lost or late record

**forward** · 1830 received · 468480 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 0 s | 411 | 411 | no record late | pass |
| switch1 power restored | 0 s | 1115 | 1112 | 3 records late, an outage of 0.627 to 0.677 s, and a 0 s limit allows no lost or late record | fail |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1830 received · 468480 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 0 s | 411 | 411 | no record late | pass |
| switch1 power restored | 0 s | 1115 | 1112 | 3 records late, an outage of 0.613 to 0.663 s, and a 0 s limit allows no lost or late record | fail |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch1 · UDP · PASS

**forward** · 1823 received · 233344 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 5 s | 412 | 412 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 5 s | 1114 | 1107 | 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, within 5 s · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1823 received · 233344 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 5 s | 412 | 412 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 5 s | 1114 | 1107 | 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, within 5 s · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch1 · TCP · PASS

**forward** · 1830 received · 468480 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 7.3 s | 411 | 411 | no record late | pass |
| switch1 power restored | 7.3 s | 1115 | 1112 | 3 records late, an outage of 0.623 to 0.673 s, within 7.3 s | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1830 received · 468480 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 7.3 s | 411 | 411 | no record late | pass |
| switch1 power restored | 7.3 s | 1115 | 1112 | 3 records late, an outage of 0.61 to 0.66 s, within 7.3 s | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch2 · UDP · FAIL

forward, switch1 power restored: 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram; reverse, switch1 power restored: 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram

**forward** · 1823 received · 233344 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 0 s | 411 | 411 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 0 s | 1115 | 1108 | 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1823 received · 233344 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 0 s | 411 | 411 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 0 s | 1115 | 1108 | 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch2 · TCP · FAIL

forward, switch1 power restored: 3 records late, an outage of 0.623 to 0.673 s, and a 0 s limit allows no lost or late record; reverse, switch1 power restored: 3 records late, an outage of 0.612 to 0.662 s, and a 0 s limit allows no lost or late record

**forward** · 1830 received · 468480 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 0 s | 411 | 411 | no record late | pass |
| switch1 power restored | 0 s | 1115 | 1112 | 3 records late, an outage of 0.623 to 0.673 s, and a 0 s limit allows no lost or late record | fail |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1830 received · 468480 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 0 s | 411 | 411 | no record late | pass |
| switch1 power restored | 0 s | 1115 | 1112 | 3 records late, an outage of 0.612 to 0.662 s, and a 0 s limit allows no lost or late record | fail |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch1 · UDP · PASS

**forward** · 1823 received · 233344 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 5 s | 411 | 411 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 5 s | 1115 | 1108 | 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, within 5 s · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1822 received · 233216 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 5 s | 412 | 411 | 1 datagram lost at one every 50 ms, an outage of 0 to 0.1 s, within 5 s · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 5 s | 1114 | 1107 | 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, within 5 s · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch1 · TCP · PASS

**forward** · 1830 received · 468480 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 7.3 s | 411 | 411 | no record late | pass |
| switch1 power restored | 7.3 s | 1115 | 1112 | 3 records late, an outage of 0.612 to 0.662 s, within 7.3 s | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1830 received · 468480 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 7.3 s | 411 | 411 | no record late | pass |
| switch1 power restored | 7.3 s | 1115 | 1112 | 3 records late, an outage of 0.613 to 0.663 s, within 7.3 s | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch2 · UDP · FAIL

forward, switch1 power restored: 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram; reverse, switch1 power restored: 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram

**forward** · 1823 received · 233344 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 0 s | 412 | 412 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 0 s | 1114 | 1107 | 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1823 received · 233344 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 0 s | 411 | 411 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 0 s | 1115 | 1108 | 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch2 · TCP · FAIL

forward, switch1 power restored: 3 records late, an outage of 0.616 to 0.666 s, and a 0 s limit allows no lost or late record; reverse, switch1 power restored: 3 records late, an outage of 0.615 to 0.665 s, and a 0 s limit allows no lost or late record

**forward** · 1830 received · 468480 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 0 s | 411 | 411 | no record late | pass |
| switch1 power restored | 0 s | 1115 | 1112 | 3 records late, an outage of 0.616 to 0.666 s, and a 0 s limit allows no lost or late record | fail |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1830 received · 468480 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 0 s | 411 | 411 | no record late | pass |
| switch1 power restored | 0 s | 1115 | 1112 | 3 records late, an outage of 0.615 to 0.665 s, and a 0 s limit allows no lost or late record | fail |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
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

## Path check · Power recovery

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

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 39 samples, 1 unreachable, longest interval 52.8932 s.
- switch2 · 60 samples, 0 unreachable, longest interval 32.1066 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **switch1 power lost**: first state other than connected: switch2 connecting at 10.856 s; first unreachable sample: switch1 at 9.851 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: no (switch1 unreachable, switch2 peer port not running).
- **switch1 power restored**: first state other than connected: switch2 peer port not running at 29.858 s; first unreachable sample: none; traffic back: host1-to-host2-via-switch2 at 39.398 s, host2-to-host3-via-switch2 at 39.406 s, host1-to-host2-via-switch1 at 39.398 s, host2-to-host3-via-switch1 at 39.390 s, host1-to-host3-via-switch2 at 39.310 s, host1-to-host3-via-switch1 at 39.310 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch2 connected, switch1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.150 | 3.850 | 179 | 123 |
| switch1 | ether2 | -0.150 | 3.850 | 16 | 16 |
| switch1 | ether3 | -0.150 | 3.850 | 430 | 317 |
| switch1 | ether4 | -0.150 | 3.850 | 311 | 432 |
| switch1 | ether5 | -0.150 | 3.850 | 376 | 371 |
| switch1 | host1 | -0.150 | 3.850 | 430 | 317 |
| switch1 | host2 | -0.150 | 3.850 | 311 | 432 |
| switch1 | host3 | -0.150 | 3.850 | 376 | 371 |
| switch1 | mgmt | -0.150 | 3.850 | 179 | 123 |
| switch2 | ether1 | -0.145 | 3.855 | 36 | 32 |
| switch2 | ether2 | -0.145 | 3.855 | 11 | 11 |
| switch2 | ether3 | -0.145 | 3.855 | 407 | 570 |
| switch2 | ether4 | -0.145 | 3.855 | 488 | 489 |
| switch2 | ether5 | -0.145 | 3.855 | 570 | 409 |
| switch2 | host1 | -0.145 | 3.855 | 407 | 570 |
| switch2 | host2 | -0.145 | 3.855 | 488 | 489 |
| switch2 | host3 | -0.145 | 3.855 | 570 | 409 |
| switch2 | mgmt | -0.145 | 3.855 | 36 | 32 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.850 | 8.851 | 48 | 34 |
| switch1 | ether2 | 3.850 | 8.851 | 11 | 11 |
| switch1 | ether3 | 3.850 | 8.851 | 701 | 507 |
| switch1 | ether4 | 3.850 | 8.851 | 501 | 701 |
| switch1 | ether5 | 3.850 | 8.851 | 607 | 601 |
| switch1 | host1 | 3.850 | 8.851 | 701 | 507 |
| switch1 | host2 | 3.850 | 8.851 | 501 | 701 |
| switch1 | host3 | 3.850 | 8.851 | 607 | 601 |
| switch1 | mgmt | 3.850 | 8.851 | 48 | 34 |
| switch2 | ether1 | 3.855 | 8.856 | 51 | 35 |
| switch2 | ether2 | 3.855 | 8.856 | 12 | 12 |
| switch2 | ether3 | 3.855 | 8.856 | 501 | 701 |
| switch2 | ether4 | 3.855 | 8.856 | 600 | 600 |
| switch2 | ether5 | 3.855 | 8.856 | 700 | 500 |
| switch2 | host1 | 3.855 | 8.856 | 501 | 701 |
| switch2 | host2 | 3.855 | 8.856 | 600 | 600 |
| switch2 | host3 | 3.855 | 8.856 | 700 | 500 |
| switch2 | mgmt | 3.855 | 8.856 | 51 | 35 |

**switch1 power lost**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | no sample in this window | — | — | — | — |
| switch2 | ether1 | 8.856 | 28.858 | 197 | 155 |
| switch2 | ether3 | 8.856 | 28.858 | 4717 | 4755 |
| switch2 | ether4 | 8.856 | 28.858 | 4344 | 5113 |
| switch2 | ether5 | 8.856 | 28.858 | 5147 | 4325 |
| switch2 | bridge | 8.856 | 28.858 | 2 | 0 |
| switch2 | host1 | 8.856 | 28.858 | 4717 | 4755 |
| switch2 | host2 | 8.856 | 28.858 | 4344 | 5113 |
| switch2 | host3 | 8.856 | 28.858 | 5147 | 4325 |
| switch2 | lo | 8.856 | 28.858 | 1 | 1 |
| switch2 | mgmt | 8.856 | 28.858 | 199 | 156 |

**switch1 power restored**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 8.851 | 84.746 | 367 | 299 |
| switch1 | ether2 | 8.851 | 84.746 | 146 | 143 |
| switch1 | ether3 | 8.851 | 84.746 | 6082 | 4361 |
| switch1 | ether4 | 8.851 | 84.746 | 4354 | 6074 |
| switch1 | ether5 | 8.851 | 84.746 | 5230 | 5208 |
| switch1 | bridge | 8.851 | 84.746 | 0 | 12 |
| switch1 | host1 | 8.851 | 84.746 | 6082 | 4361 |
| switch1 | host2 | 8.851 | 84.746 | 4354 | 6074 |
| switch1 | host3 | 8.851 | 84.746 | 5230 | 5208 |
| switch1 | lo | 8.851 | 84.746 | 2 | 2 |
| switch1 | mgmt | 8.851 | 84.746 | 291 | 223 |
| switch2 | ether1 | 28.858 | 84.967 | 342 | 249 |
| switch2 | ether2 | 28.858 | 84.967 | 155 | 148 |
| switch2 | ether3 | 28.858 | 84.967 | 7170 | 9025 |
| switch2 | ether4 | 28.858 | 84.967 | 7831 | 8335 |
| switch2 | ether5 | 28.858 | 84.967 | 9184 | 6998 |
| switch2 | bridge | 28.858 | 84.967 | 4 | 16 |
| switch2 | host1 | 28.858 | 84.967 | 7170 | 9025 |
| switch2 | host2 | 28.858 | 84.967 | 7831 | 8335 |
| switch2 | host3 | 28.858 | 84.967 | 9184 | 6998 |
| switch2 | lo | 28.858 | 84.967 | 2 | 2 |
| switch2 | mgmt | 28.858 | 84.967 | 345 | 247 |

**Power recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 84.746 | 89.746 | 49 | 35 |
| switch1 | ether2 | 84.746 | 89.746 | 12 | 12 |
| switch1 | ether3 | 84.746 | 89.746 | 701 | 504 |
| switch1 | ether4 | 84.746 | 89.746 | 501 | 701 |
| switch1 | ether5 | 84.746 | 89.746 | 604 | 601 |
| switch1 | host1 | 84.746 | 89.746 | 701 | 504 |
| switch1 | host2 | 84.746 | 89.746 | 501 | 701 |
| switch1 | host3 | 84.746 | 89.746 | 604 | 601 |
| switch1 | mgmt | 84.746 | 89.746 | 49 | 34 |
| switch2 | ether1 | 84.967 | 89.967 | 47 | 33 |
| switch2 | ether2 | 84.967 | 89.967 | 12 | 12 |
| switch2 | ether3 | 84.967 | 89.967 | 502 | 702 |
| switch2 | ether4 | 84.967 | 89.967 | 600 | 600 |
| switch2 | ether5 | 84.967 | 89.967 | 701 | 501 |
| switch2 | host1 | 84.967 | 89.967 | 502 | 702 |
| switch2 | host2 | 84.967 | 89.967 | 600 | 600 |
| switch2 | host3 | 84.967 | 89.967 | 701 | 501 |
| switch2 | mgmt | 84.967 | 89.967 | 47 | 33 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 60 samples, 0 unreachable, longest interval 32.1926 s.
- host2 · 60 samples, 0 unreachable, longest interval 32.1957 s.
- host3 · 60 samples, 0 unreachable, longest interval 32.2074 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.148 | 3.852 | 408 | 565 |
| host1 | eth2 | -0.148 | 3.852 | 566 | 403 |
| host2 | eth1 | -0.146 | 3.855 | 566 | 404 |
| host2 | eth2 | -0.146 | 3.855 | 484 | 484 |
| host3 | eth1 | -0.148 | 3.852 | 485 | 488 |
| host3 | eth2 | -0.148 | 3.852 | 404 | 565 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.852 | 8.852 | 503 | 695 |
| host1 | eth2 | 3.852 | 8.852 | 695 | 497 |
| host2 | eth1 | 3.855 | 8.855 | 701 | 500 |
| host2 | eth2 | 3.855 | 8.855 | 602 | 601 |
| host3 | eth1 | 3.852 | 8.853 | 598 | 602 |
| host3 | eth2 | 3.852 | 8.853 | 497 | 696 |

**switch1 power lost**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 8.852 | 28.854 | 53 | 70 |
| host1 | eth2 | 8.852 | 28.854 | 4765 | 4728 |
| host2 | eth1 | 8.855 | 28.857 | 68 | 48 |
| host2 | eth2 | 8.855 | 28.857 | 5121 | 4351 |
| host3 | eth1 | 8.853 | 28.855 | 63 | 66 |
| host3 | eth2 | 8.853 | 28.855 | 4334 | 5157 |

**switch1 power restored**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 28.854 | 85.049 | 4481 | 6242 |
| host1 | eth2 | 28.854 | 85.049 | 9033 | 7177 |
| host2 | eth1 | 28.857 | 85.055 | 6237 | 4467 |
| host2 | eth2 | 28.857 | 85.055 | 8334 | 7836 |
| host3 | eth1 | 28.855 | 85.064 | 5351 | 5368 |
| host3 | eth2 | 28.855 | 85.064 | 7003 | 9198 |

**Power recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 85.049 | 90.049 | 500 | 697 |
| host1 | eth2 | 85.049 | 90.049 | 699 | 498 |
| host2 | eth1 | 85.055 | 90.055 | 703 | 502 |
| host2 | eth2 | 85.055 | 90.055 | 604 | 602 |
| host3 | eth1 | 85.064 | 90.064 | 601 | 603 |
| host3 | eth2 | 85.064 | 90.064 | 501 | 700 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.606 | test | primary-power-loss started in lab small-l34 |
| -3.012 | state | lab state before the test, try 1: pass |
| -2.981 | switch1 log | script,info networka primary-power-loss start |
| -2.954 | switch2 log | script,info networka primary-power-loss start |
| -2.952 | switch log | marker 'networka primary-power-loss start' written on switch1, switch2 |
| -2.663 | state | check before the steps: pass |
| -2.663 | state | Both switches run the RouterOS version under test. pass |
| -2.663 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -2.663 | state | Both switches run with spanning tree off. pass |
| -2.663 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| -2.663 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| -2.663 | state | Both cables of every host are eligible in its LACP bond. pass |
| -2.663 | state | Both cables of every host collect and distribute. pass |
| -0.151 | state | watching MLAG state on switch1, switch2 |
| -0.151 | state | watching host bonds on host1, host2, host3 |
| -0.150 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.148 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f7:1e:02 |
| -0.148 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f7:1e:02 |
| -0.148 | host3 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:f7:1e:04 |
| -0.148 | host3 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:f7:1e:04 |
| -0.146 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f7:1e:03 |
| -0.146 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f7:1e:03 |
| -0.145 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.124 | capture | started at host1:bond0 |
| -0.123 | capture | started at host1:eth1 |
| -0.073 | capture | started at host1:eth2 |
| -0.073 | capture | started at host2:bond0 |
| -0.073 | capture | started at host2:eth1 |
| -0.073 | capture | started at host2:eth2 |
| -0.073 | capture | started at host3:bond0 |
| -0.073 | capture | started at host3:eth1 |
| -0.073 | capture | started at host3:eth2 |
| -0.073 | capture | started at switch2:eth1 |
| -0.018 | host1-to-host2-via-switch2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.015 | host2-to-host3-via-switch2 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.012 | host1-to-host2-via-switch1 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.008 | host2-to-host3-via-switch1 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.005 | host1-to-host3-via-switch2 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host1-to-host3-via-switch1 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.115 | quiet window | clean |
| 4.115 | step | Baseline |
| 9.116 | step | switch1 power lost |
| 9.324 | power | cutting power to switch1 |
| 9.702 | power | switch1 off and all data cables down |
| 9.851 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 9.852 | host1 eth1 | carrier yes → no, eligible yes → no; between 8.852 and 9.902 s |
| 9.853 | host3 eth1 | carrier yes → no, eligible yes → no; between 8.852 and 9.900 s |
| 9.855 | host2 eth1 | carrier yes → no, eligible yes → no; between 8.855 and 9.910 s |
| 10.302 | switch2 log | interface,info ether2 link down |
| 10.307 | switch2 log | bridge,warning "bridge" peer link down |
| 10.852 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:f7:1e:02 → 52:54:00:dc:43:02; between 9.852 and 10.898 s |
| 10.853 | host3 eth2 | aggregator 2 → 1, partner system 52:54:00:f7:1e:04 → 52:54:00:dc:43:04; between 9.852 and 10.908 s |
| 10.855 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:f7:1e:03 → 52:54:00:dc:43:03; between 9.855 and 10.910 s |
| 10.856 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 11.856 | switch2 MLAG | mlag-state peer port not running, mlag-active-role — |
| 29.702 | step | switch1 power restored |
| 29.759 | power | restoring power to switch1 |
| 30.301 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 30.854 | host1 eth1 | carrier no → yes, eligible no → yes; between 29.854 and 63.047 s |
| 30.854 | host1 eth2 | aggregator 2 → 1, partner system 52:54:00:dc:43:02 → 52:54:00:f7:1e:02; between 29.854 and 63.047 s |
| 30.855 | host3 eth1 | carrier no → yes, eligible no → yes; between 29.854 and 63.063 s |
| 30.855 | host3 eth2 | aggregator 1 → 2, partner system 52:54:00:dc:43:04 → 52:54:00:f7:1e:04; between 29.854 and 63.063 s |
| 30.857 | host2 eth1 | carrier no → yes, eligible no → yes; between 29.856 and 63.053 s |
| 30.857 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:dc:43:03 → 52:54:00:f7:1e:03; between 29.856 and 63.053 s |
| 30.858 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 35.309 | switch2 log | bridge,warning "bridge" peer link down |
| 39.078 | host2-to-host3-via-switch1 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.311 to 0.516 s, request absent at destination; lost requests seen at host1:eth1 0 of 4, host1:eth2 0 of 4, host2:eth1 0 of 4, host2:eth2 4 of 4, host3:eth1 0 of 4, host3:eth2 0 of 4, switch2:eth1 0 of 4 |
| 39.086 | host1-to-host2-via-switch2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.523 s, request absent at destination; lost requests seen at host1:eth1 0 of 4, host1:eth2 4 of 4, host2:eth1 0 of 4, host2:eth2 0 of 4, host3:eth1 0 of 4, host3:eth2 0 of 4, switch2:eth1 0 of 4 |
| 39.087 | host1-to-host2-via-switch1 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.311 to 0.524 s, request absent at destination; lost requests seen at host1:eth1 0 of 4, host1:eth2 4 of 4, host2:eth1 0 of 4, host2:eth2 0 of 4, host3:eth1 0 of 4, host3:eth2 0 of 4, switch2:eth1 0 of 4 |
| 39.093 | host2-to-host3-via-switch2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, request absent at destination; lost requests seen at host1:eth1 0 of 4, host1:eth2 0 of 4, host2:eth1 0 of 4, host2:eth2 4 of 4, host3:eth1 0 of 4, host3:eth2 0 of 4, switch2:eth1 0 of 4 |
| 39.102 | host1-to-host3-via-switch2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.417 s, request absent at destination; lost requests seen at host1:eth1 0 of 3, host1:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, host3:eth1 0 of 3, host3:eth2 0 of 3, switch2:eth1 0 of 3 |
| 39.102 | host1-to-host3-via-switch1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at host1:eth1 0 of 3, host1:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, host3:eth1 0 of 3, host3:eth2 0 of 3, switch2:eth1 0 of 3 |
| 45.233 | switch1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fef7:1e00 via rest-api |
| 62.744 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 63.051 | power | switch1 running and all data cables up |
| 69.434 | recovery | full lab state after the power loss of switch1: pass |
| 85.434 | step | Power recovery |
| 90.435 | state | MLAG-state sampling stopped |
| 90.435 | state | host-bond sampling stopped |
| 90.435 | steps | last step ended |
| 91.344 | state | check after the steps: pass |
| 91.344 | state | Both switches run the RouterOS version under test. pass |
| 91.344 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 91.344 | state | Both switches run with spanning tree off. pass |
| 91.344 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| 91.344 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| 91.344 | state | Both cables of every host are eligible in its LACP bond. pass |
| 91.344 | state | Both cables of every host collect and distribute. pass |
| 91.344 | streams | measurement ended; captures wait for final replies |
| 93.707 | stopped | captures and streams stopped |
| 93.734 | switch1 log | script,info networka primary-power-loss end |
| 93.774 | switch2 log | script,info networka primary-power-loss end |
| 93.783 | switch log | marker 'networka primary-power-loss end' written on switch1, switch2 |
