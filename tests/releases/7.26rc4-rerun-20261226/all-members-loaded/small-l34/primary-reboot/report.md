# FAIL — primary-reboot

Reboot the MLAG primary switch1 with ping, UDP and TCP on both cables of every host. Prove the stream paths first, verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

- Not valid: capture at host1:bond0 is complete and dropped no packet (file present: True, kernel drops: 6).
- Not valid: capture at host2:bond0 is complete and dropped no packet (file present: True, kernel drops: 10).
- Step Reboot switch1 is error.
- Transport stream host1-host2-udp-via-switch1: forward, Reboot switch1: 124 datagrams lost at one every 50 ms, an outage of 6.05 to 6.15 s, above 4 s; reverse, Reboot switch1: 124 datagrams lost at one every 50 ms, an outage of 6 to 6.1 s, above 4 s.
- Transport stream host1-host2-tcp-via-switch1: forward, Reboot switch1: 171 records late, an outage of 9.004 to 9.054 s, above 7.3 s.
- Transport stream host1-host2-udp-via-switch2: forward, Reboot switch1: 121 datagrams lost at one every 50 ms, an outage of 6 to 6.1 s, and a 0 s limit allows no lost or late datagram; reverse, Reboot switch1: 120 datagrams lost at one every 50 ms, an outage of 5.95 to 6.05 s, and a 0 s limit allows no lost or late datagram.
- Transport stream host1-host2-tcp-via-switch2: forward, Reboot switch1: 171 records late, an outage of 9.006 to 9.056 s, and a 0 s limit allows no lost or late record; reverse, Reboot switch1: 111 records late, an outage of 6.003 to 6.053 s, and a 0 s limit allows no lost or late record.
- Transport stream host2-host3-udp-via-switch1: forward, Reboot switch1: 123 datagrams lost at one every 50 ms, an outage of 6.05 to 6.15 s, above 4 s; reverse, Reboot switch1: 122 datagrams lost at one every 50 ms, an outage of 6 to 6.1 s, above 4 s.
- Transport stream host2-host3-udp-via-switch2: forward, Reboot switch1: 120 datagrams lost at one every 50 ms, an outage of 5.95 to 6.05 s, and a 0 s limit allows no lost or late datagram; reverse, Reboot switch1: 121 datagrams lost at one every 50 ms, an outage of 6 to 6.1 s, and a 0 s limit allows no lost or late datagram.
- Transport stream host2-host3-tcp-via-switch2: forward, Reboot switch1: 111 records late, an outage of 6.003 to 6.053 s, and a 0 s limit allows no lost or late record; reverse, Reboot switch1: 111 records late, an outage of 6.001 to 6.051 s, and a 0 s limit allows no lost or late record.
- Transport stream host1-host3-udp-via-switch1: forward, Reboot switch1: 124 datagrams lost at one every 50 ms, an outage of 6.05 to 6.15 s, above 4 s; reverse, Reboot switch1: 124 datagrams lost at one every 50 ms, an outage of 6.05 to 6.15 s, above 4 s.
- Transport stream host1-host3-tcp-via-switch1: forward, Reboot switch1: 168 records late, an outage of 8.895 to 8.945 s, above 7.3 s.
- Transport stream host1-host3-udp-via-switch2: forward, Reboot switch1: 120 datagrams lost at one every 50 ms, an outage of 5.95 to 6.05 s, and a 0 s limit allows no lost or late datagram; reverse, Reboot switch1: 121 datagrams lost at one every 50 ms, an outage of 6 to 6.1 s, and a 0 s limit allows no lost or late datagram.
- Transport stream host1-host3-tcp-via-switch2: forward, Reboot switch1: 171 records late, an outage of 9.006 to 9.056 s, and a 0 s limit allows no lost or late record; reverse, Reboot switch1: 113 records late, an outage of 6.126 to 6.176 s, and a 0 s limit allows no lost or late record.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:bond0 → host2:bond0 | 0 s | 60 at one ping every 100 ms | 6.01504 to 6.2239 s | error |
| Reboot switch1 | host2:bond0 → host3:bond0 | 0 s | 60 at one ping every 100 ms | 6.01659 to 6.22391 s | error |
| Reboot switch1 | host1:bond0 → host2:bond0 | 4 s | 61 at one ping every 100 ms | 6.00903 to 6.21687 s | error |
| Reboot switch1 | host2:bond0 → host3:bond0 | 4 s | 61 at one ping every 100 ms | 6.01729 to 6.22401 s | error |
| Reboot switch1 | host1:bond0 → host3:bond0 | 0 s | 60 at one ping every 100 ms | 6.009 to 6.21588 s | error |
| Reboot switch1 | host1:bond0 → host3:bond0 | 4 s | 62 at one ping every 100 ms | 6.008 to 6.21593 s | error |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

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

## Reboot of switch1

Reboot switch1 · pass

- Uptime before dispatch was 57 s. The switch reported 6 s at +9.37177 s.
- Full lab state was pass at +17.0054 s, against a 120 s limit.

## Transport streams

### host1-host2-udp-via-switch1 · UDP · FAIL

forward, Reboot switch1: 124 datagrams lost at one every 50 ms, an outage of 6.05 to 6.15 s, above 4 s; reverse, Reboot switch1: 124 datagrams lost at one every 50 ms, an outage of 6 to 6.1 s, above 4 s

**forward** · 758 received · 97024 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 4 s | 582 | 458 | 124 datagrams lost at one every 50 ms, an outage of 6.05 to 6.15 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 758 received · 97024 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 4 s | 582 | 458 | 124 datagrams lost at one every 50 ms, an outage of 6 to 6.1 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch1 · TCP · FAIL

forward, Reboot switch1: 171 records late, an outage of 9.004 to 9.054 s, above 7.3 s

**forward** · 882 received · 225792 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 7.3 s | 582 | 411 | 171 records late, an outage of 9.004 to 9.054 s, above 7.3 s | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 882 received · 225792 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 7.3 s | 582 | 470 | 112 records late, an outage of 6.052 to 6.102 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host2-udp-via-switch2 · UDP · FAIL

forward, Reboot switch1: 121 datagrams lost at one every 50 ms, an outage of 6 to 6.1 s, and a 0 s limit allows no lost or late datagram; reverse, Reboot switch1: 120 datagrams lost at one every 50 ms, an outage of 5.95 to 6.05 s, and a 0 s limit allows no lost or late datagram

**forward** · 761 received · 97408 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 0 s | 582 | 461 | 121 datagrams lost at one every 50 ms, an outage of 6 to 6.1 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 762 received · 97536 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 0 s | 582 | 462 | 120 datagrams lost at one every 50 ms, an outage of 5.95 to 6.05 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch2 · TCP · FAIL

forward, Reboot switch1: 171 records late, an outage of 9.006 to 9.056 s, and a 0 s limit allows no lost or late record; reverse, Reboot switch1: 111 records late, an outage of 6.003 to 6.053 s, and a 0 s limit allows no lost or late record

**forward** · 882 received · 225792 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 0 s | 582 | 411 | 171 records late, an outage of 9.006 to 9.056 s, and a 0 s limit allows no lost or late record | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 882 received · 225792 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 0 s | 582 | 471 | 111 records late, an outage of 6.003 to 6.053 s, and a 0 s limit allows no lost or late record | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch1 · UDP · FAIL

forward, Reboot switch1: 123 datagrams lost at one every 50 ms, an outage of 6.05 to 6.15 s, above 4 s; reverse, Reboot switch1: 122 datagrams lost at one every 50 ms, an outage of 6 to 6.1 s, above 4 s

**forward** · 759 received · 97152 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 4 s | 582 | 459 | 123 datagrams lost at one every 50 ms, an outage of 6.05 to 6.15 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 760 received · 97280 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 4 s | 582 | 460 | 122 datagrams lost at one every 50 ms, an outage of 6 to 6.1 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch1 · TCP · PASS

**forward** · 882 received · 225792 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 7.3 s | 582 | 469 | 113 records late, an outage of 6.116 to 6.166 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 882 received · 225792 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 7.3 s | 582 | 469 | 113 records late, an outage of 6.116 to 6.166 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch2 · UDP · FAIL

forward, Reboot switch1: 120 datagrams lost at one every 50 ms, an outage of 5.95 to 6.05 s, and a 0 s limit allows no lost or late datagram; reverse, Reboot switch1: 121 datagrams lost at one every 50 ms, an outage of 6 to 6.1 s, and a 0 s limit allows no lost or late datagram

**forward** · 762 received · 97536 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 0 s | 582 | 462 | 120 datagrams lost at one every 50 ms, an outage of 5.95 to 6.05 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 761 received · 97408 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 0 s | 582 | 461 | 121 datagrams lost at one every 50 ms, an outage of 6 to 6.1 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch2 · TCP · FAIL

forward, Reboot switch1: 111 records late, an outage of 6.003 to 6.053 s, and a 0 s limit allows no lost or late record; reverse, Reboot switch1: 111 records late, an outage of 6.001 to 6.051 s, and a 0 s limit allows no lost or late record

**forward** · 882 received · 225792 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 0 s | 582 | 471 | 111 records late, an outage of 6.003 to 6.053 s, and a 0 s limit allows no lost or late record | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 882 received · 225792 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 0 s | 582 | 471 | 111 records late, an outage of 6.001 to 6.051 s, and a 0 s limit allows no lost or late record | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch1 · UDP · FAIL

forward, Reboot switch1: 124 datagrams lost at one every 50 ms, an outage of 6.05 to 6.15 s, above 4 s; reverse, Reboot switch1: 124 datagrams lost at one every 50 ms, an outage of 6.05 to 6.15 s, above 4 s

**forward** · 758 received · 97024 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 4 s | 582 | 458 | 124 datagrams lost at one every 50 ms, an outage of 6.05 to 6.15 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 758 received · 97024 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 4 s | 582 | 458 | 124 datagrams lost at one every 50 ms, an outage of 6.05 to 6.15 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch1 · TCP · FAIL

forward, Reboot switch1: 168 records late, an outage of 8.895 to 8.945 s, above 7.3 s

**forward** · 882 received · 225792 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 7.3 s | 582 | 414 | 168 records late, an outage of 8.895 to 8.945 s, above 7.3 s | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 882 received · 225792 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 7.3 s | 582 | 469 | 113 records late, an outage of 6.101 to 6.151 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch2 · UDP · FAIL

forward, Reboot switch1: 120 datagrams lost at one every 50 ms, an outage of 5.95 to 6.05 s, and a 0 s limit allows no lost or late datagram; reverse, Reboot switch1: 121 datagrams lost at one every 50 ms, an outage of 6 to 6.1 s, and a 0 s limit allows no lost or late datagram

**forward** · 762 received · 97536 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 0 s | 582 | 462 | 120 datagrams lost at one every 50 ms, an outage of 5.95 to 6.05 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 761 received · 97408 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 0 s | 582 | 461 | 121 datagrams lost at one every 50 ms, an outage of 6 to 6.1 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch2 · TCP · FAIL

forward, Reboot switch1: 171 records late, an outage of 9.006 to 9.056 s, and a 0 s limit allows no lost or late record; reverse, Reboot switch1: 113 records late, an outage of 6.126 to 6.176 s, and a 0 s limit allows no lost or late record

**forward** · 882 received · 225792 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 0 s | 582 | 411 | 171 records late, an outage of 9.006 to 9.056 s, and a 0 s limit allows no lost or late record | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 882 received · 225792 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 0 s | 582 | 469 | 113 records late, an outage of 6.126 to 6.176 s, and a 0 s limit allows no lost or late record | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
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

## Path check · Reboot recovery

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
- switch1:eth1 · 185 frames (90 from 52:54:00:0b:d6:01, 95 from 52:54:00:a4:1c:01), most in 10 s: 70, from 23.9537 s (Reboot switch1), most in 1 s: 34 · pass.
- switch2:eth1 · 185 frames (90 from 52:54:00:0b:d6:01, 95 from 52:54:00:a4:1c:01), most in 10 s: 70, from 23.9537 s (Reboot switch1), most in 1 s: 34 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 38 samples, 2 unreachable, longest interval 5.00728 s.
- switch2 · 44 samples, 0 unreachable, longest interval 1.00012 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: switch2 connecting at 9.865 s; first unreachable sample: switch1 at 9.865 s; traffic back: host1-to-host2-via-switch2 at 15.258 s, host2-to-host3-via-switch2 at 15.266 s, host1-to-host2-via-switch1 at 15.259 s, host2-to-host3-via-switch1 at 15.267 s, host1-to-host3-via-switch2 at 15.267 s, host1-to-host3-via-switch1 at 15.266 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch2 connected, switch1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.136 | 3.865 | 123 | 96 |
| switch1 | ether2 | -0.136 | 3.865 | 16 | 16 |
| switch1 | ether3 | -0.136 | 3.865 | 408 | 566 |
| switch1 | ether4 | -0.136 | 3.865 | 565 | 409 |
| switch1 | ether5 | -0.136 | 3.865 | 489 | 487 |
| switch1 | host1 | -0.136 | 3.865 | 408 | 566 |
| switch1 | host2 | -0.136 | 3.865 | 565 | 409 |
| switch1 | host3 | -0.136 | 3.865 | 489 | 487 |
| switch1 | mgmt | -0.136 | 3.865 | 123 | 96 |
| switch2 | ether1 | -0.136 | 3.864 | 125 | 97 |
| switch2 | ether2 | -0.136 | 3.864 | 16 | 16 |
| switch2 | ether3 | -0.136 | 3.864 | 406 | 567 |
| switch2 | ether4 | -0.136 | 3.864 | 485 | 486 |
| switch2 | ether5 | -0.136 | 3.864 | 566 | 406 |
| switch2 | host1 | -0.136 | 3.864 | 406 | 567 |
| switch2 | host2 | -0.136 | 3.864 | 485 | 486 |
| switch2 | host3 | -0.136 | 3.864 | 566 | 406 |
| switch2 | mgmt | -0.136 | 3.864 | 125 | 97 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.865 | 8.865 | 47 | 32 |
| switch1 | ether2 | 3.865 | 8.865 | 12 | 12 |
| switch1 | ether3 | 3.865 | 8.865 | 501 | 701 |
| switch1 | ether4 | 3.865 | 8.865 | 700 | 503 |
| switch1 | ether5 | 3.865 | 8.865 | 603 | 600 |
| switch1 | host1 | 3.865 | 8.865 | 501 | 701 |
| switch1 | host2 | 3.865 | 8.865 | 700 | 503 |
| switch1 | host3 | 3.865 | 8.865 | 603 | 600 |
| switch1 | mgmt | 3.865 | 8.865 | 47 | 32 |
| switch2 | ether1 | 3.864 | 8.865 | 50 | 33 |
| switch2 | ether2 | 3.864 | 8.865 | 12 | 12 |
| switch2 | ether3 | 3.864 | 8.865 | 501 | 701 |
| switch2 | ether4 | 3.864 | 8.865 | 601 | 601 |
| switch2 | ether5 | 3.864 | 8.865 | 701 | 501 |
| switch2 | host1 | 3.864 | 8.865 | 501 | 701 |
| switch2 | host2 | 3.864 | 8.865 | 601 | 601 |
| switch2 | host3 | 3.864 | 8.865 | 701 | 501 |
| switch2 | mgmt | 3.864 | 8.865 | 50 | 33 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 8.865 | 37.969 | 359 | 262 |
| switch1 | ether2 | 8.865 | 37.969 | 59 | 47 |
| switch1 | ether3 | 8.865 | 37.969 | 1274 | 1776 |
| switch1 | ether4 | 8.865 | 37.969 | 1775 | 1280 |
| switch1 | ether5 | 8.865 | 37.969 | 1523 | 1530 |
| switch1 | bridge | 8.865 | 37.969 | 10 | 2 |
| switch1 | host1 | 8.865 | 37.969 | 1274 | 1776 |
| switch1 | host2 | 8.865 | 37.969 | 1775 | 1280 |
| switch1 | host3 | 8.865 | 37.969 | 1523 | 1530 |
| switch1 | lo | 8.865 | 37.969 | 1 | 1 |
| switch1 | mgmt | 8.865 | 37.969 | 330 | 240 |
| switch2 | ether1 | 8.865 | 37.867 | 330 | 252 |
| switch2 | ether2 | 8.865 | 37.867 | 52 | 67 |
| switch2 | ether3 | 8.865 | 37.867 | 3366 | 4579 |
| switch2 | ether4 | 8.865 | 37.867 | 4063 | 3842 |
| switch2 | ether5 | 8.865 | 37.867 | 4341 | 3576 |
| switch2 | bridge | 8.865 | 37.867 | 4 | 13 |
| switch2 | host1 | 8.865 | 37.867 | 3366 | 4579 |
| switch2 | host2 | 8.865 | 37.867 | 4063 | 3842 |
| switch2 | host3 | 8.865 | 37.867 | 4341 | 3576 |
| switch2 | lo | 8.865 | 37.867 | 1 | 1 |
| switch2 | mgmt | 8.865 | 37.867 | 332 | 252 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 37.969 | 42.969 | 47 | 36 |
| switch1 | ether2 | 37.969 | 42.969 | 12 | 12 |
| switch1 | ether3 | 37.969 | 42.969 | 503 | 701 |
| switch1 | ether4 | 37.969 | 42.969 | 701 | 501 |
| switch1 | ether5 | 37.969 | 42.969 | 601 | 603 |
| switch1 | host1 | 37.969 | 42.969 | 503 | 701 |
| switch1 | host2 | 37.969 | 42.969 | 701 | 501 |
| switch1 | host3 | 37.969 | 42.969 | 601 | 603 |
| switch1 | mgmt | 37.969 | 42.969 | 47 | 36 |
| switch2 | ether1 | 37.867 | 42.868 | 44 | 33 |
| switch2 | ether2 | 37.867 | 42.868 | 12 | 12 |
| switch2 | ether3 | 37.867 | 42.868 | 501 | 701 |
| switch2 | ether4 | 37.867 | 42.868 | 601 | 601 |
| switch2 | ether5 | 37.867 | 42.868 | 701 | 501 |
| switch2 | host1 | 37.867 | 42.868 | 501 | 701 |
| switch2 | host2 | 37.867 | 42.868 | 601 | 601 |
| switch2 | host3 | 37.867 | 42.868 | 701 | 501 |
| switch2 | mgmt | 37.867 | 42.868 | 44 | 33 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 44 samples, 0 unreachable, longest interval 1.00066 s.
- host2 · 44 samples, 0 unreachable, longest interval 1.0004 s.
- host3 · 44 samples, 0 unreachable, longest interval 1.00075 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.135 | 3.865 | 565 | 404 |
| host1 | eth2 | -0.135 | 3.865 | 566 | 403 |
| host2 | eth1 | -0.135 | 3.866 | 402 | 559 |
| host2 | eth2 | -0.135 | 3.866 | 480 | 479 |
| host3 | eth1 | -0.134 | 3.866 | 486 | 486 |
| host3 | eth2 | -0.134 | 3.866 | 404 | 565 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.865 | 8.866 | 696 | 498 |
| host1 | eth2 | 3.865 | 8.866 | 695 | 497 |
| host2 | eth1 | 3.866 | 8.866 | 507 | 706 |
| host2 | eth2 | 3.866 | 8.866 | 606 | 606 |
| host3 | eth1 | 3.866 | 8.866 | 599 | 602 |
| host3 | eth2 | 3.866 | 8.866 | 498 | 697 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 8.866 | 37.869 | 2246 | 1386 |
| host1 | eth2 | 8.866 | 37.869 | 4585 | 3409 |
| host2 | eth1 | 8.866 | 37.869 | 1716 | 1926 |
| host2 | eth2 | 8.866 | 37.869 | 3838 | 4113 |
| host3 | eth1 | 8.866 | 37.869 | 1935 | 1656 |
| host3 | eth2 | 8.866 | 37.869 | 3579 | 4399 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 37.869 | 42.869 | 703 | 506 |
| host1 | eth2 | 37.869 | 42.869 | 703 | 504 |
| host2 | eth1 | 37.869 | 42.870 | 499 | 697 |
| host2 | eth2 | 37.869 | 42.870 | 600 | 598 |
| host3 | eth1 | 37.869 | 42.870 | 603 | 601 |
| host3 | eth2 | 37.869 | 42.870 | 501 | 701 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -2.29678 to 46.3021 s, switch2 -2.26532 to 46.323 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.865 | test | primary-reboot started in lab small-l34 |
| -2.332 | state | lab state before the test, try 1: pass |
| -2.297 | switch1 log | script,info networka primary-reboot start |
| -2.265 | switch2 log | script,info networka primary-reboot start |
| -2.264 | switch log | marker 'networka primary-reboot start' written on switch1, switch2 |
| -1.965 | state | check before the steps: pass |
| -1.965 | state | Both switches run the RouterOS version under test. pass |
| -1.965 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -1.965 | state | Both switches run with spanning tree off. pass |
| -1.965 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| -1.965 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| -1.965 | state | Both cables of every host are eligible in its LACP bond. pass |
| -1.965 | state | Both cables of every host collect and distribute. pass |
| -0.137 | state | watching MLAG state on switch1, switch2 |
| -0.137 | state | watching host bonds on host1, host2, host3 |
| -0.136 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.136 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.135 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:1c:02 |
| -0.135 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:1c:02 |
| -0.135 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:1c:03 |
| -0.135 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:1c:03 |
| -0.134 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:1c:04 |
| -0.134 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:1c:04 |
| -0.115 | capture | started at host1:bond0 |
| -0.115 | capture | started at host1:eth1 |
| -0.115 | capture | started at host1:eth2 |
| -0.115 | capture | started at host2:bond0 |
| -0.115 | capture | started at host2:eth1 |
| -0.065 | capture | started at host2:eth2 |
| -0.065 | capture | started at host3:bond0 |
| -0.065 | capture | started at host3:eth1 |
| -0.065 | capture | started at host3:eth2 |
| -0.065 | capture | started at switch1:eth1 |
| -0.065 | capture | started at switch2:eth1 |
| -0.012 | host1-to-host2-via-switch2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.010 | host2-to-host3-via-switch2 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.008 | host1-to-host2-via-switch1 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.006 | host2-to-host3-via-switch1 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.003 | host1-to-host3-via-switch2 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host1-to-host3-via-switch1 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.961 | quiet window | clean |
| 3.961 | step | Baseline |
| 8.962 | step | Reboot switch1 |
| 9.043 | reboot | dispatching the reboot to switch1 |
| 9.077 | reboot | switch1 command returned: accepted |
| 9.077 | switch2 log | bridge,warning "bridge" peer rebooted |
| 9.078 | switch2 log | bridge,warning "bridge" peer link down |
| 9.079 | switch1 log | bridge,warning "bridge" peer disconnected |
| 9.079 | switch1 log | bridge,warning "bridge" peer link down |
| 9.243 | host1-to-host2-via-switch2 | 60 pings lost at one ping every 100 ms, traffic stopped for 6.015 to 6.224 s, request absent at destination; lost requests seen at host1:eth1 23 of 60, host1:eth2 6 of 60, host2:eth1 0 of 60, host2:eth2 0 of 60, host3:eth1 0 of 60, host3:eth2 0 of 60, switch2:eth1 0 of 60 |
| 9.250 | host2-to-host3-via-switch2 | 60 pings lost at one ping every 100 ms, traffic stopped for 6.017 to 6.224 s, request absent at destination; lost requests seen at host1:eth1 0 of 60, host1:eth2 0 of 60, host2:eth1 28 of 60, host2:eth2 1 of 60, host3:eth1 0 of 60, host3:eth2 0 of 60, switch2:eth1 0 of 60 |
| 9.250 | host1-to-host2-via-switch1 | 60 pings lost at one ping every 100 ms, traffic stopped for 6.009 to 6.217 s, request absent at destination; lost requests seen at host1:eth1 22 of 60, host1:eth2 6 of 60, host2:eth1 0 of 60, host2:eth2 0 of 60, host3:eth1 0 of 60, host3:eth2 0 of 60, switch2:eth1 0 of 60 |
| 9.250 | host2-to-host3-via-switch1 | 60 pings lost at one ping every 100 ms, traffic stopped for 6.017 to 6.224 s, request absent at destination; lost requests seen at host1:eth1 0 of 60, host1:eth2 0 of 60, host2:eth1 28 of 60, host2:eth2 1 of 60, host3:eth1 0 of 60, host3:eth2 0 of 60, switch2:eth1 0 of 60 |
| 9.258 | host1-to-host3-via-switch2 | 60 pings lost at one ping every 100 ms, traffic stopped for 6.009 to 6.216 s, request absent at destination; lost requests seen at host1:eth1 22 of 60, host1:eth2 6 of 60, host2:eth1 0 of 60, host2:eth2 0 of 60, host3:eth1 0 of 60, host3:eth2 0 of 60, switch2:eth1 0 of 60 |
| 9.258 | host1-to-host3-via-switch1 | 60 pings lost at one ping every 100 ms, traffic stopped for 6.008 to 6.216 s, request absent at destination; lost requests seen at host1:eth1 22 of 60, host1:eth2 6 of 60, host2:eth1 0 of 60, host2:eth2 0 of 60, host3:eth1 0 of 60, host3:eth2 0 of 60, switch2:eth1 0 of 60 |
| 9.865 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 9.865 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 9.866 | host1 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:a4:1c:02 → 52:54:00:0b:d6:02; between 8.865 and 9.912 s |
| 9.866 | host3 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:a4:1c:04 → 52:54:00:0b:d6:04; between 8.866 and 9.912 s |
| 9.866 | host2 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:a4:1c:03 → 52:54:00:0b:d6:03; between 8.866 and 9.932 s |
| 11.867 | host1 eth1 | eligible yes → no; between 10.866 and 11.921 s |
| 12.867 | host2 eth1 | eligible yes → no; between 11.866 and 12.921 s |
| 12.867 | host3 eth1 | eligible yes → no; between 11.867 and 12.921 s |
| 14.867 | host1 eth1 | partner system 52:54:00:a4:1c:02 → 00:00:00:00:00:00; between 13.866 and 14.916 s |
| 15.867 | host1 eth2 | eligible no → yes; between 14.866 and 15.932 s |
| 15.867 | host2 eth1 | partner system 52:54:00:a4:1c:03 → 00:00:00:00:00:00; between 14.867 and 15.917 s |
| 15.867 | host2 eth2 | eligible no → yes; between 14.867 and 15.917 s |
| 15.868 | host3 eth1 | partner system 52:54:00:a4:1c:04 → 00:00:00:00:00:00; between 14.867 and 15.917 s |
| 15.868 | host3 eth2 | eligible no → yes; between 14.867 and 15.917 s |
| 15.872 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 17.867 | host1 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:a4:1c:02; between 16.867 and 17.914 s |
| 17.868 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:a4:1c:03; between 16.867 and 17.932 s |
| 17.868 | host3 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:a4:1c:04; between 16.867 and 17.933 s |
| 18.194 | switch1 log | interface,info lo link up |
| 18.194 | switch1 log | interface,info mgmt link up |
| 18.194 | switch1 log | interface,info host1 link up |
| 18.194 | switch1 log | interface,info host2 link up |
| 18.194 | switch1 log | interface,info host3 link up |
| 19.692 | recovery | full lab state after reboot of switch1: fail |
| 22.952 | switch1 log | bridge,warning "bridge" peer link down |
| 24.085 | switch1 log | interface,info host1 link down |
| 24.085 | switch1 log | interface,info host1 link up |
| 24.089 | switch1 log | interface,info host2 link down |
| 24.090 | switch1 log | interface,info host2 link up |
| 24.093 | switch1 log | interface,info host3 link down |
| 24.096 | switch1 log | interface,info host3 link up |
| 24.522 | host1-to-host3-via-switch1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 1 of 2, host1:eth2 1 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, host3:eth1 0 of 2, host3:eth2 1 of 2, switch2:eth1 0 of 2; lost replies seen at host1:eth1 0 of 2, host1:eth2 0 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, host3:eth1 1 of 2, host3:eth2 0 of 2, switch2:eth1 0 of 2 |
| 24.522 | host2-to-host3-via-switch1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination; lost requests seen at host1:eth1 0 of 1, host1:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, host3:eth1 0 of 1, host3:eth2 0 of 1, switch2:eth1 0 of 1 |
| 24.619 | host1-to-host2-via-switch1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.21 s, request absent at destination; lost requests seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, host3:eth1 0 of 1, host3:eth2 0 of 1, switch2:eth1 0 of 1 |
| 24.866 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.868 | host1 eth1 | eligible no → yes; between 23.867 and 24.914 s |
| 24.868 | host1 eth2 | aggregator 2 → 1, partner system 52:54:00:0b:d6:02 → 52:54:00:a4:1c:02; between 23.867 and 24.914 s |
| 24.868 | host2 eth1 | eligible no → yes; between 23.868 and 24.933 s |
| 24.868 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:0b:d6:03 → 52:54:00:a4:1c:03; between 23.868 and 24.933 s |
| 24.868 | host3 eth1 | eligible no → yes; between 23.868 and 24.917 s |
| 24.868 | host3 eth2 | aggregator 2 → 1, partner system 52:54:00:0b:d6:04 → 52:54:00:a4:1c:04; between 23.868 and 24.917 s |
| 24.968 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 26.049 | recovery | full lab state after reboot of switch1: pass |
| 38.049 | step | Reboot recovery |
| 43.050 | state | MLAG-state sampling stopped |
| 43.050 | state | host-bond sampling stopped |
| 43.050 | steps | last step ended |
| 43.950 | state | check after the steps: pass |
| 43.950 | state | Both switches run the RouterOS version under test. pass |
| 43.950 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 43.950 | state | Both switches run with spanning tree off. pass |
| 43.950 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| 43.950 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| 43.950 | state | Both cables of every host are eligible in its LACP bond. pass |
| 43.950 | state | Both cables of every host collect and distribute. pass |
| 43.950 | streams | measurement ended; captures wait for final replies |
| 46.280 | stopped | captures and streams stopped |
| 46.302 | switch1 log | script,info networka primary-reboot end |
| 46.323 | switch2 log | script,info networka primary-reboot end |
| 46.325 | switch log | marker 'networka primary-reboot end' written on switch1, switch2 |
