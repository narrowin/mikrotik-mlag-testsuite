# FAIL — primary-reboot

Reboot the MLAG primary switch1 with ping, UDP and TCP on both cables of every host. Prove the stream paths first, verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

- Step Reboot switch1 is fail.
- Transport stream host1-host2-udp-via-switch1: forward, Reboot switch1: 129 datagrams lost at one every 50 ms, an outage of 6.2 to 6.3 s, above 4 s; reverse, Reboot switch1: 130 datagrams lost at one every 50 ms, an outage of 6.15 to 6.25 s, above 4 s.
- Transport stream host1-host2-tcp-via-switch1: forward, Reboot switch1: 178 records late, an outage of 9.355 to 9.405 s, above 7.3 s; reverse, Reboot switch1: 182 records late, an outage of 9.555 to 9.605 s, above 7.3 s.
- Transport stream host1-host2-udp-via-switch2: forward, Reboot switch1: 130 datagrams lost at one every 50 ms, an outage of 6.15 to 6.25 s, and a 0 s limit allows no lost or late datagram; reverse, Reboot switch1: 131 datagrams lost at one every 50 ms, an outage of 6.2 to 6.3 s, and a 0 s limit allows no lost or late datagram.
- Transport stream host1-host2-tcp-via-switch2: forward, Reboot switch1: 182 records late, an outage of 9.429 to 9.479 s, and a 0 s limit allows no lost or late record; reverse, Reboot switch1: 182 records late, an outage of 9.428 to 9.478 s, and a 0 s limit allows no lost or late record.
- Transport stream host2-host3-udp-via-switch1: forward, Reboot switch1: 126 datagrams lost at one every 50 ms, an outage of 6.15 to 6.25 s, above 4 s; reverse, Reboot switch1: 124 datagrams lost at one every 50 ms, an outage of 6.15 to 6.25 s, above 4 s.
- Transport stream host2-host3-tcp-via-switch1: forward, Reboot switch1: 181 records late, an outage of 9.504 to 9.554 s, above 7.3 s; reverse, Reboot switch1: 179 records late, an outage of 9.417 to 9.467 s, above 7.3 s.
- Transport stream host2-host3-udp-via-switch2: forward, Reboot switch1: 124 datagrams lost at one every 50 ms, an outage of 6.15 to 6.25 s, and a 0 s limit allows no lost or late datagram; reverse, Reboot switch1: 124 datagrams lost at one every 50 ms, an outage of 6.15 to 6.25 s, and a 0 s limit allows no lost or late datagram.
- Transport stream host2-host3-tcp-via-switch2: forward, Reboot switch1: 120 records late, an outage of 6.496 to 6.546 s, and a 0 s limit allows no lost or late record; reverse, Reboot switch1: 117 records late, an outage of 6.341 to 6.391 s, and a 0 s limit allows no lost or late record.
- Transport stream host1-host3-udp-via-switch1: forward, Reboot switch1: 129 datagrams lost at one every 50 ms, an outage of 6.2 to 6.3 s, above 4 s; reverse, Reboot switch1: 131 datagrams lost at one every 50 ms, an outage of 6.15 to 6.25 s, above 4 s.
- Transport stream host1-host3-tcp-via-switch1: forward, Reboot switch1: 179 records late, an outage of 9.42 to 9.47 s, above 7.3 s; reverse, Reboot switch1: 179 records late, an outage of 9.421 to 9.471 s, above 7.3 s.
- Transport stream host1-host3-udp-via-switch2: forward, Reboot switch1: 130 datagrams lost at one every 50 ms, an outage of 6.15 to 6.25 s, and a 0 s limit allows no lost or late datagram; reverse, Reboot switch1: 131 datagrams lost at one every 50 ms, an outage of 6.2 to 6.3 s, and a 0 s limit allows no lost or late datagram.
- Transport stream host1-host3-tcp-via-switch2: forward, Reboot switch1: 186 records late, an outage of 9.611 to 9.661 s, and a 0 s limit allows no lost or late record; reverse, Reboot switch1: 182 records late, an outage of 9.426 to 9.476 s, and a 0 s limit allows no lost or late record.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:bond0 → host2:bond0 | 0 s | 65 at one ping every 100 ms | 6.11771 to 6.32802 s | fail |
| Reboot switch1 | host2:bond0 → host3:bond0 | 0 s | 61 at one ping every 100 ms | 6.11832 to 6.32801 s | fail |
| Reboot switch1 | host1:bond0 → host2:bond0 | 4 s | 64 at one ping every 100 ms | 6.11831 to 6.32801 s | fail |
| Reboot switch1 | host2:bond0 → host3:bond0 | 4 s | 61 at one ping every 100 ms | 6.11816 to 6.3281 s | fail |
| Reboot switch1 | host1:bond0 → host3:bond0 | 0 s | 67 at one ping every 100 ms | 6.22223 to 6.43201 s | fail |
| Reboot switch1 | host1:bond0 → host3:bond0 | 4 s | 64 at one ping every 100 ms | 6.11828 to 6.32801 s | fail |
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

- Uptime before dispatch was 60 s. The switch reported 6 s at +9.16266 s.
- Full lab state was pass at +16.8392 s, against a 120 s limit.

## Transport streams

### host1-host2-udp-via-switch1 · UDP · FAIL

forward, Reboot switch1: 129 datagrams lost at one every 50 ms, an outage of 6.2 to 6.3 s, above 4 s; reverse, Reboot switch1: 130 datagrams lost at one every 50 ms, an outage of 6.15 to 6.25 s, above 4 s

**forward** · 754 received · 96512 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 4 s | 579 | 450 | 129 datagrams lost at one every 50 ms, an outage of 6.2 to 6.3 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 753 received · 96384 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 4 s | 579 | 449 | 130 datagrams lost at one every 50 ms, an outage of 6.15 to 6.25 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch1 · TCP · FAIL

forward, Reboot switch1: 178 records late, an outage of 9.355 to 9.405 s, above 7.3 s; reverse, Reboot switch1: 182 records late, an outage of 9.555 to 9.605 s, above 7.3 s

**forward** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 7.3 s | 579 | 401 | 178 records late, an outage of 9.355 to 9.405 s, above 7.3 s | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 7.3 s | 579 | 397 | 182 records late, an outage of 9.555 to 9.605 s, above 7.3 s | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host2-udp-via-switch2 · UDP · FAIL

forward, Reboot switch1: 130 datagrams lost at one every 50 ms, an outage of 6.15 to 6.25 s, and a 0 s limit allows no lost or late datagram; reverse, Reboot switch1: 131 datagrams lost at one every 50 ms, an outage of 6.2 to 6.3 s, and a 0 s limit allows no lost or late datagram

**forward** · 753 received · 96384 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 0 s | 579 | 449 | 130 datagrams lost at one every 50 ms, an outage of 6.15 to 6.25 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 752 received · 96256 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 0 s | 579 | 448 | 131 datagrams lost at one every 50 ms, an outage of 6.2 to 6.3 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch2 · TCP · FAIL

forward, Reboot switch1: 182 records late, an outage of 9.429 to 9.479 s, and a 0 s limit allows no lost or late record; reverse, Reboot switch1: 182 records late, an outage of 9.428 to 9.478 s, and a 0 s limit allows no lost or late record

**forward** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 0 s | 579 | 397 | 182 records late, an outage of 9.429 to 9.479 s, and a 0 s limit allows no lost or late record | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 0 s | 579 | 397 | 182 records late, an outage of 9.428 to 9.478 s, and a 0 s limit allows no lost or late record | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch1 · UDP · FAIL

forward, Reboot switch1: 126 datagrams lost at one every 50 ms, an outage of 6.15 to 6.25 s, above 4 s; reverse, Reboot switch1: 124 datagrams lost at one every 50 ms, an outage of 6.15 to 6.25 s, above 4 s

**forward** · 757 received · 96896 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 4 s | 579 | 453 | 126 datagrams lost at one every 50 ms, an outage of 6.15 to 6.25 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 759 received · 97152 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 4 s | 579 | 455 | 124 datagrams lost at one every 50 ms, an outage of 6.15 to 6.25 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch1 · TCP · FAIL

forward, Reboot switch1: 181 records late, an outage of 9.504 to 9.554 s, above 7.3 s; reverse, Reboot switch1: 179 records late, an outage of 9.417 to 9.467 s, above 7.3 s

**forward** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 7.3 s | 579 | 398 | 181 records late, an outage of 9.504 to 9.554 s, above 7.3 s | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 7.3 s | 579 | 400 | 179 records late, an outage of 9.417 to 9.467 s, above 7.3 s | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch2 · UDP · FAIL

forward, Reboot switch1: 124 datagrams lost at one every 50 ms, an outage of 6.15 to 6.25 s, and a 0 s limit allows no lost or late datagram; reverse, Reboot switch1: 124 datagrams lost at one every 50 ms, an outage of 6.15 to 6.25 s, and a 0 s limit allows no lost or late datagram

**forward** · 759 received · 97152 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 0 s | 579 | 455 | 124 datagrams lost at one every 50 ms, an outage of 6.15 to 6.25 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 759 received · 97152 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 0 s | 579 | 455 | 124 datagrams lost at one every 50 ms, an outage of 6.15 to 6.25 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch2 · TCP · FAIL

forward, Reboot switch1: 120 records late, an outage of 6.496 to 6.546 s, and a 0 s limit allows no lost or late record; reverse, Reboot switch1: 117 records late, an outage of 6.341 to 6.391 s, and a 0 s limit allows no lost or late record

**forward** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 0 s | 579 | 459 | 120 records late, an outage of 6.496 to 6.546 s, and a 0 s limit allows no lost or late record | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 0 s | 579 | 462 | 117 records late, an outage of 6.341 to 6.391 s, and a 0 s limit allows no lost or late record | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch1 · UDP · FAIL

forward, Reboot switch1: 129 datagrams lost at one every 50 ms, an outage of 6.2 to 6.3 s, above 4 s; reverse, Reboot switch1: 131 datagrams lost at one every 50 ms, an outage of 6.15 to 6.25 s, above 4 s

**forward** · 754 received · 96512 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 4 s | 579 | 450 | 129 datagrams lost at one every 50 ms, an outage of 6.2 to 6.3 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 752 received · 96256 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 4 s | 579 | 448 | 131 datagrams lost at one every 50 ms, an outage of 6.15 to 6.25 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch1 · TCP · FAIL

forward, Reboot switch1: 179 records late, an outage of 9.42 to 9.47 s, above 7.3 s; reverse, Reboot switch1: 179 records late, an outage of 9.421 to 9.471 s, above 7.3 s

**forward** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 7.3 s | 579 | 400 | 179 records late, an outage of 9.42 to 9.47 s, above 7.3 s | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 7.3 s | 579 | 400 | 179 records late, an outage of 9.421 to 9.471 s, above 7.3 s | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch2 · UDP · FAIL

forward, Reboot switch1: 130 datagrams lost at one every 50 ms, an outage of 6.15 to 6.25 s, and a 0 s limit allows no lost or late datagram; reverse, Reboot switch1: 131 datagrams lost at one every 50 ms, an outage of 6.2 to 6.3 s, and a 0 s limit allows no lost or late datagram

**forward** · 753 received · 96384 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 0 s | 579 | 449 | 130 datagrams lost at one every 50 ms, an outage of 6.15 to 6.25 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 752 received · 96256 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 0 s | 579 | 448 | 131 datagrams lost at one every 50 ms, an outage of 6.2 to 6.3 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch2 · TCP · FAIL

forward, Reboot switch1: 186 records late, an outage of 9.611 to 9.661 s, and a 0 s limit allows no lost or late record; reverse, Reboot switch1: 182 records late, an outage of 9.426 to 9.476 s, and a 0 s limit allows no lost or late record

**forward** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 0 s | 579 | 393 | 186 records late, an outage of 9.611 to 9.661 s, and a 0 s limit allows no lost or late record | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 0 s | 579 | 397 | 182 records late, an outage of 9.426 to 9.476 s, and a 0 s limit allows no lost or late record | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

## Path check · Baseline

**pass**
- host1-to-host2-via-switch2 requests at host1:eth2 · 49 of 49 delivered pings.
- host1-to-host2-via-switch2 requests at host2:eth2 · 49 of 49 delivered pings.
- host1-to-host2-via-switch2 replies at host2:eth2 · 49 of 49 delivered pings.
- host1-to-host2-via-switch2 replies at host1:eth2 · 49 of 49 delivered pings.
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
- switch1:eth1 · 188 frames (91 from 52:54:00:3b:4c:01, 97 from 52:54:00:3c:1b:01), most in 10 s: 68, from 24.1614 s (Reboot switch1), most in 1 s: 32 · pass.
- switch2:eth1 · 188 frames (91 from 52:54:00:3b:4c:01, 97 from 52:54:00:3c:1b:01), most in 10 s: 68, from 24.1614 s (Reboot switch1), most in 1 s: 32 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 38 samples, 2 unreachable, longest interval 5.00747 s.
- switch2 · 44 samples, 0 unreachable, longest interval 1.00018 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: switch2 connecting at 9.843 s; first unreachable sample: switch1 at 9.844 s; traffic back: host1-to-host2-via-switch2 at 15.559 s, host2-to-host3-via-switch2 at 15.567 s, host1-to-host2-via-switch1 at 15.567 s, host2-to-host3-via-switch1 at 15.574 s, host1-to-host3-via-switch2 at 15.574 s, host1-to-host3-via-switch1 at 15.575 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch2 connected, switch1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.157 | 3.844 | 165 | 122 |
| switch1 | ether2 | -0.157 | 3.844 | 26 | 31 |
| switch1 | ether3 | -0.157 | 3.844 | 571 | 416 |
| switch1 | ether4 | -0.157 | 3.844 | 416 | 574 |
| switch1 | ether5 | -0.157 | 3.844 | 493 | 493 |
| switch1 | bridge | -0.157 | 3.844 | 0 | 4 |
| switch1 | host1 | -0.157 | 3.844 | 571 | 416 |
| switch1 | host2 | -0.157 | 3.844 | 416 | 574 |
| switch1 | host3 | -0.157 | 3.844 | 493 | 493 |
| switch1 | mgmt | -0.157 | 3.844 | 165 | 122 |
| switch2 | ether1 | -0.157 | 3.843 | 174 | 129 |
| switch2 | ether2 | -0.157 | 3.843 | 29 | 24 |
| switch2 | ether3 | -0.157 | 3.843 | 318 | 435 |
| switch2 | ether4 | -0.157 | 3.843 | 388 | 314 |
| switch2 | ether5 | -0.157 | 3.843 | 379 | 322 |
| switch2 | host1 | -0.157 | 3.843 | 318 | 435 |
| switch2 | host2 | -0.157 | 3.843 | 388 | 314 |
| switch2 | host3 | -0.157 | 3.843 | 379 | 322 |
| switch2 | lo | -0.157 | 3.843 | 1 | 1 |
| switch2 | mgmt | -0.157 | 3.843 | 176 | 131 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.844 | 8.844 | 50 | 32 |
| switch1 | ether2 | 3.844 | 8.844 | 12 | 12 |
| switch1 | ether3 | 3.844 | 8.844 | 700 | 503 |
| switch1 | ether4 | 3.844 | 8.844 | 503 | 701 |
| switch1 | ether5 | 3.844 | 8.844 | 600 | 602 |
| switch1 | host1 | 3.844 | 8.844 | 700 | 503 |
| switch1 | host2 | 3.844 | 8.844 | 503 | 701 |
| switch1 | host3 | 3.844 | 8.844 | 600 | 602 |
| switch1 | mgmt | 3.844 | 8.844 | 50 | 32 |
| switch2 | ether1 | 3.843 | 8.843 | 51 | 31 |
| switch2 | ether2 | 3.843 | 8.843 | 12 | 12 |
| switch2 | ether3 | 3.843 | 8.843 | 500 | 701 |
| switch2 | ether4 | 3.843 | 8.843 | 601 | 501 |
| switch2 | ether5 | 3.843 | 8.843 | 601 | 501 |
| switch2 | host1 | 3.843 | 8.843 | 500 | 701 |
| switch2 | host2 | 3.843 | 8.843 | 601 | 501 |
| switch2 | host3 | 3.843 | 8.843 | 601 | 501 |
| switch2 | mgmt | 3.843 | 8.843 | 51 | 31 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 8.844 | 37.119 | 372 | 275 |
| switch1 | ether2 | 8.844 | 37.119 | 59 | 46 |
| switch1 | ether3 | 8.844 | 37.119 | 1616 | 1171 |
| switch1 | ether4 | 8.844 | 37.119 | 1177 | 1621 |
| switch1 | ether5 | 8.844 | 37.119 | 1388 | 1392 |
| switch1 | bridge | 8.844 | 37.119 | 8 | 5 |
| switch1 | host1 | 8.844 | 37.119 | 1616 | 1171 |
| switch1 | host2 | 8.844 | 37.119 | 1177 | 1621 |
| switch1 | host3 | 8.844 | 37.119 | 1388 | 1392 |
| switch1 | lo | 8.844 | 37.119 | 1 | 1 |
| switch1 | mgmt | 8.844 | 37.119 | 342 | 254 |
| switch2 | ether1 | 8.843 | 37.846 | 336 | 255 |
| switch2 | ether2 | 8.843 | 37.846 | 55 | 71 |
| switch2 | ether3 | 8.843 | 37.846 | 3250 | 3916 |
| switch2 | ether4 | 8.843 | 37.846 | 3493 | 3469 |
| switch2 | ether5 | 8.843 | 37.846 | 3636 | 3329 |
| switch2 | bridge | 8.843 | 37.846 | 4 | 13 |
| switch2 | host1 | 8.843 | 37.846 | 3250 | 3916 |
| switch2 | host2 | 8.843 | 37.846 | 3493 | 3469 |
| switch2 | host3 | 8.843 | 37.846 | 3636 | 3329 |
| switch2 | lo | 8.843 | 37.846 | 1 | 1 |
| switch2 | mgmt | 8.843 | 37.846 | 338 | 255 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 37.119 | 42.119 | 47 | 34 |
| switch1 | ether2 | 37.119 | 42.119 | 12 | 12 |
| switch1 | ether3 | 37.119 | 42.119 | 700 | 501 |
| switch1 | ether4 | 37.119 | 42.119 | 500 | 701 |
| switch1 | ether5 | 37.119 | 42.119 | 600 | 601 |
| switch1 | host1 | 37.119 | 42.119 | 700 | 501 |
| switch1 | host2 | 37.119 | 42.119 | 500 | 701 |
| switch1 | host3 | 37.119 | 42.119 | 600 | 601 |
| switch1 | mgmt | 37.119 | 42.119 | 47 | 34 |
| switch2 | ether1 | 37.846 | 42.847 | 45 | 34 |
| switch2 | ether2 | 37.846 | 42.847 | 12 | 12 |
| switch2 | ether3 | 37.846 | 42.847 | 500 | 701 |
| switch2 | ether4 | 37.846 | 42.847 | 601 | 501 |
| switch2 | ether5 | 37.846 | 42.847 | 601 | 501 |
| switch2 | host1 | 37.846 | 42.847 | 500 | 701 |
| switch2 | host2 | 37.846 | 42.847 | 601 | 501 |
| switch2 | host3 | 37.846 | 42.847 | 601 | 501 |
| switch2 | mgmt | 37.846 | 42.847 | 45 | 34 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 44 samples, 0 unreachable, longest interval 1.00052 s.
- host2 · 44 samples, 0 unreachable, longest interval 1.00037 s.
- host3 · 44 samples, 0 unreachable, longest interval 1.00069 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.157 | 3.844 | 403 | 563 |
| host1 | eth2 | -0.157 | 3.844 | 564 | 404 |
| host2 | eth1 | -0.154 | 3.847 | 560 | 402 |
| host2 | eth2 | -0.154 | 3.847 | 400 | 489 |
| host3 | eth1 | -0.155 | 3.845 | 482 | 479 |
| host3 | eth2 | -0.155 | 3.845 | 406 | 477 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.844 | 8.844 | 500 | 697 |
| host1 | eth2 | 3.844 | 8.844 | 697 | 496 |
| host2 | eth1 | 3.847 | 8.847 | 705 | 507 |
| host2 | eth2 | 3.847 | 8.847 | 503 | 605 |
| host3 | eth1 | 3.845 | 8.846 | 604 | 602 |
| host3 | eth2 | 3.845 | 8.846 | 505 | 603 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 8.844 | 37.848 | 1799 | 1940 |
| host1 | eth2 | 8.844 | 37.848 | 3920 | 3317 |
| host2 | eth1 | 8.847 | 37.850 | 2282 | 1410 |
| host2 | eth2 | 8.847 | 37.850 | 3470 | 3559 |
| host3 | eth1 | 8.846 | 37.849 | 1939 | 1663 |
| host3 | eth2 | 8.846 | 37.849 | 3328 | 3693 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 37.848 | 42.848 | 502 | 703 |
| host1 | eth2 | 37.848 | 42.848 | 703 | 500 |
| host2 | eth1 | 37.850 | 42.850 | 701 | 501 |
| host2 | eth2 | 37.850 | 42.850 | 501 | 600 |
| host3 | eth1 | 37.849 | 42.849 | 606 | 605 |
| host3 | eth2 | 37.849 | 42.849 | 502 | 604 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -2.98386 to 46.3893 s, switch2 -2.95463 to 46.431 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.621 | test | primary-reboot started in lab small-l34 |
| -3.016 | state | lab state before the test, try 1: pass |
| -2.984 | switch1 log | script,info networka primary-reboot start |
| -2.955 | switch2 log | script,info networka primary-reboot start |
| -2.950 | switch log | marker 'networka primary-reboot start' written on switch1, switch2 |
| -2.666 | state | check before the steps: pass |
| -2.666 | state | Both switches run the RouterOS version under test. pass |
| -2.666 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -2.666 | state | Both switches run with spanning tree off. pass |
| -2.666 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| -2.666 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| -2.666 | state | Both cables of every host are eligible in its LACP bond. pass |
| -2.666 | state | Both cables of every host collect and distribute. pass |
| -0.159 | state | watching MLAG state on switch1, switch2 |
| -0.159 | state | watching host bonds on host1, host2, host3 |
| -0.157 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.157 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.157 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:1b:02 |
| -0.157 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:1b:02 |
| -0.155 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:1b:04 |
| -0.155 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:1b:04 |
| -0.154 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:1b:03 |
| -0.154 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:1b:03 |
| -0.130 | capture | started at host1:bond0 |
| -0.130 | capture | started at host1:eth1 |
| -0.129 | capture | started at host1:eth2 |
| -0.129 | capture | started at host2:eth1 |
| -0.077 | capture | started at host2:bond0 |
| -0.077 | capture | started at host2:eth2 |
| -0.077 | capture | started at host3:bond0 |
| -0.077 | capture | started at host3:eth1 |
| -0.077 | capture | started at host3:eth2 |
| -0.077 | capture | started at switch1:eth1 |
| -0.077 | capture | started at switch2:eth1 |
| -0.023 | host1-to-host2-via-switch2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.019 | host2-to-host3-via-switch2 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.015 | host1-to-host2-via-switch1 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.011 | host2-to-host3-via-switch1 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.007 | host1-to-host3-via-switch2 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host1-to-host3-via-switch1 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.131 | quiet window | clean |
| 4.131 | step | Baseline |
| 9.132 | step | Reboot switch1 |
| 9.226 | reboot | dispatching the reboot to switch1 |
| 9.263 | switch2 log | bridge,warning "bridge" peer rebooted |
| 9.265 | switch2 log | bridge,warning "bridge" peer link down |
| 9.267 | switch1 log | bridge,warning "bridge" peer disconnected |
| 9.268 | switch1 log | bridge,warning "bridge" peer link down |
| 9.269 | reboot | switch1 command returned: accepted |
| 9.352 | host1-to-host3-via-switch2 | 62 pings lost at one ping every 100 ms, traffic stopped for 6.222 to 6.432 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 29 of 62, host1:eth2 2 of 62, host2:eth1 0 of 62, host2:eth2 0 of 62, host3:eth1 0 of 62, host3:eth2 1 of 62, switch2:eth1 0 of 62; lost replies seen at host1:eth1 0 of 62, host1:eth2 1 of 62, host2:eth1 0 of 62, host2:eth2 0 of 62, host3:eth1 0 of 62, host3:eth2 1 of 62, switch2:eth1 0 of 62 |
| 9.441 | host1-to-host2-via-switch2 | 61 pings lost at one ping every 100 ms, traffic stopped for 6.118 to 6.328 s, request absent at destination; lost requests seen at host1:eth1 29 of 61, host1:eth2 1 of 61, host2:eth1 0 of 61, host2:eth2 0 of 61, host3:eth1 0 of 61, host3:eth2 0 of 61, switch2:eth1 0 of 61 |
| 9.448 | host2-to-host3-via-switch2 | 61 pings lost at one ping every 100 ms, traffic stopped for 6.118 to 6.328 s, request absent at destination; lost requests seen at host1:eth1 0 of 61, host1:eth2 0 of 61, host2:eth1 29 of 61, host2:eth2 1 of 61, host3:eth1 0 of 61, host3:eth2 0 of 61, switch2:eth1 0 of 61 |
| 9.448 | host1-to-host2-via-switch1 | 61 pings lost at one ping every 100 ms, traffic stopped for 6.118 to 6.328 s, request absent at destination; lost requests seen at host1:eth1 29 of 61, host1:eth2 1 of 61, host2:eth1 0 of 61, host2:eth2 0 of 61, host3:eth1 0 of 61, host3:eth2 0 of 61, switch2:eth1 0 of 61 |
| 9.456 | host2-to-host3-via-switch1 | 61 pings lost at one ping every 100 ms, traffic stopped for 6.118 to 6.328 s, request absent at destination; lost requests seen at host1:eth1 0 of 61, host1:eth2 0 of 61, host2:eth1 29 of 61, host2:eth2 1 of 61, host3:eth1 0 of 61, host3:eth2 0 of 61, switch2:eth1 0 of 61 |
| 9.456 | host1-to-host3-via-switch1 | 61 pings lost at one ping every 100 ms, traffic stopped for 6.118 to 6.328 s, request absent at destination; lost requests seen at host1:eth1 29 of 61, host1:eth2 1 of 61, host2:eth1 0 of 61, host2:eth2 0 of 61, host3:eth1 0 of 61, host3:eth2 0 of 61, switch2:eth1 0 of 61 |
| 9.843 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 9.844 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 9.844 | host1 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:3c:1b:02 → 52:54:00:3b:4c:02; between 8.844 and 9.894 s |
| 9.846 | host3 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:3c:1b:04 → 52:54:00:3b:4c:04; between 8.845 and 9.911 s |
| 9.847 | host2 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:3c:1b:03 → 52:54:00:3b:4c:03; between 8.847 and 9.898 s |
| 12.845 | host1 eth1 | eligible yes → no; between 11.844 and 12.909 s |
| 12.847 | host3 eth1 | eligible yes → no; between 11.846 and 12.896 s |
| 12.848 | host2 eth1 | eligible yes → no; between 11.847 and 12.903 s |
| 15.845 | host1 eth1 | partner system 52:54:00:3c:1b:02 → 00:00:00:00:00:00; between 14.845 and 15.910 s |
| 15.845 | host1 eth2 | eligible no → yes; between 14.845 and 15.910 s |
| 15.847 | host3 eth1 | partner system 52:54:00:3c:1b:04 → 00:00:00:00:00:00; between 14.846 and 15.897 s |
| 15.847 | host3 eth2 | eligible no → yes; between 14.846 and 15.897 s |
| 15.848 | host2 eth1 | partner system 52:54:00:3c:1b:03 → 00:00:00:00:00:00; between 14.847 and 15.913 s |
| 15.848 | host2 eth2 | eligible no → yes; between 14.847 and 15.913 s |
| 15.852 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 17.845 | host1 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:3c:1b:02; between 16.845 and 17.910 s |
| 17.847 | host3 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:3c:1b:04; between 16.846 and 17.916 s |
| 17.848 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:3c:1b:03; between 16.848 and 17.913 s |
| 18.896 | host1-to-host2-via-switch1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 0 of 1, host1:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1, host3:eth1 0 of 1, host3:eth2 0 of 1, switch2:eth1 0 of 1; lost replies seen at host1:eth1 0 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1, host3:eth1 0 of 1, host3:eth2 0 of 1, switch2:eth1 0 of 1 |
| 18.904 | host1-to-host3-via-switch2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 0 of 1, host1:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, host3:eth1 0 of 1, host3:eth2 1 of 1, switch2:eth1 0 of 1; lost replies seen at host1:eth1 0 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, host3:eth1 0 of 1, host3:eth2 1 of 1, switch2:eth1 0 of 1 |
| 18.904 | host1-to-host3-via-switch1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 0 of 1, host1:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, host3:eth1 0 of 1, host3:eth2 1 of 1, switch2:eth1 0 of 1; lost replies seen at host1:eth1 0 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, host3:eth1 0 of 1, host3:eth2 1 of 1, switch2:eth1 0 of 1 |
| 19.674 | recovery | full lab state after reboot of switch1: fail |
| 22.162 | switch1 log | bridge,warning "bridge" peer link down |
| 24.277 | switch1 log | interface,info host1 link down |
| 24.277 | switch1 log | interface,info host1 link up |
| 24.282 | switch1 log | interface,info host2 link down |
| 24.283 | switch1 log | interface,info host2 link up |
| 24.288 | switch1 log | interface,info host3 link down |
| 24.291 | switch1 log | interface,info host3 link up |
| 24.504 | host1-to-host2-via-switch2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, request absent at destination; lost requests seen at host1:eth1 0 of 4, host1:eth2 4 of 4, host2:eth1 0 of 4, host2:eth2 0 of 4, host3:eth1 0 of 4, host3:eth2 0 of 4, switch2:eth1 0 of 4 |
| 24.512 | host1-to-host2-via-switch1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination; lost requests seen at host1:eth1 0 of 2, host1:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, host3:eth1 0 of 2, host3:eth2 0 of 2, switch2:eth1 0 of 2 |
| 24.520 | host1-to-host3-via-switch2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.521 s, request absent at destination; lost requests seen at host1:eth1 0 of 4, host1:eth2 4 of 4, host2:eth1 0 of 4, host2:eth2 0 of 4, host3:eth1 0 of 4, host3:eth2 0 of 4, switch2:eth1 0 of 4 |
| 24.520 | host1-to-host3-via-switch1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.312 s, request absent at destination; lost requests seen at host1:eth1 0 of 2, host1:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, host3:eth1 0 of 2, host3:eth2 0 of 2, switch2:eth1 0 of 2 |
| 24.845 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.846 | host1 eth2 | aggregator 2 → 1, partner system 52:54:00:3b:4c:02 → 52:54:00:3c:1b:02; between 23.846 and 24.901 s |
| 24.848 | host3 eth2 | aggregator 2 → 1, partner system 52:54:00:3b:4c:04 → 52:54:00:3c:1b:04; between 23.847 and 24.902 s |
| 24.849 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:3b:4c:03 → 52:54:00:3c:1b:03; between 23.848 and 24.899 s |
| 25.118 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.846 | host1 eth1 | eligible no → yes; between 24.846 and 25.911 s |
| 25.848 | host3 eth1 | eligible no → yes; between 24.847 and 25.943 s |
| 25.849 | host2 eth1 | eligible no → yes; between 24.848 and 25.913 s |
| 26.065 | recovery | full lab state after reboot of switch1: pass |
| 38.065 | step | Reboot recovery |
| 43.066 | state | MLAG-state sampling stopped |
| 43.066 | state | host-bond sampling stopped |
| 43.067 | steps | last step ended |
| 43.971 | state | check after the steps: pass |
| 43.971 | state | Both switches run the RouterOS version under test. pass |
| 43.971 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 43.971 | state | Both switches run with spanning tree off. pass |
| 43.971 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| 43.971 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| 43.971 | state | Both cables of every host are eligible in its LACP bond. pass |
| 43.971 | state | Both cables of every host collect and distribute. pass |
| 43.971 | streams | measurement ended; captures wait for final replies |
| 46.369 | stopped | captures and streams stopped |
| 46.389 | switch1 log | script,info networka primary-reboot end |
| 46.431 | switch2 log | script,info networka primary-reboot end |
| 46.435 | switch log | marker 'networka primary-reboot end' written on switch1, switch2 |
