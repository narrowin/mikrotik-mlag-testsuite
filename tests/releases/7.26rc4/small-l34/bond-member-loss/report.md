# PASS — bond-member-loss

Take each of host1's two cables down and back with ping, UDP and TCP on both cables of every host. The streams that do not use the cable must continue throughout.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host1:bond0 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host1:bond0 → host3:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.207995 s | pass |
| Cable host1 to switch1 is down | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is down | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host2:bond0 | 4 s | 25 at one ping every 100 ms | 2.49501 to 2.704 s | pass |
| Cable host1 to switch1 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host3:bond0 | 4 s | 25 at one ping every 100 ms | 2.496 to 2.704 s | pass |
| Cable host1 to switch1 is back | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is back | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is back | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is back | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host2:bond0 | 1 s | 2 at one ping every 100 ms | 0.104036 to 0.312007 s | pass |
| Cable host1 to switch2 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host3:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.208011 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 is down | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 is down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 is down | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 is down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 is down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 is down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host2:bond0 | 4 s | 23 at one ping every 100 ms | 2.28901 to 2.49501 s | pass |
| Cable host1 to switch2 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host3:bond0 | 4 s | 23 at one ping every 100 ms | 2.288 to 2.49601 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 is back | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 is back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 is back | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 is back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 is back | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 is back | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Cable host1 to switch1 back state** · pass
- host1:eth1 is eligible again. · pass

**Cable host1 to switch2 back state** · pass
- host1:eth2 is eligible again. · pass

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

**forward** · 1129 received · 144512 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 down | 1 s | 101 | 101 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 back | 4 s | 163 | 161 | 2 datagrams lost at one every 50 ms, an outage of 0.05 to 0.15 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1080 received · 138240 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 down | 1 s | 101 | 100 | 1 datagram lost at one every 50 ms, an outage of 0 to 0.1 s, within 1 s · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 back | 4 s | 163 | 113 | 50 datagrams lost at one every 50 ms, an outage of 2.45 to 2.55 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch1 · TCP · PASS

**forward** · 1131 received · 289536 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 down | 1.9 s | 101 | 101 | no record late | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 back | 7.3 s | 163 | 115 | 48 records late, an outage of 2.899 to 2.949 s, within 7.3 s | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no record late | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1131 received · 289536 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 down | 1.9 s | 101 | 101 | no record late | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 back | 7.3 s | 162 | 109 | 53 records late, an outage of 3.14 to 3.19 s, within 7.3 s | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 down | 0 s | 101 | 101 | no record late | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no record late | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host2-udp-via-switch2 · UDP · PASS

**forward** · 1130 received · 144640 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 down | 0 s | 101 | 101 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 back | 0 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 down | 1 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 back | 4 s | 163 | 162 | 1 datagram lost at one every 50 ms, an outage of 0 to 0.1 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1080 received · 138240 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 down | 0 s | 101 | 101 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 back | 0 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 down | 1 s | 100 | 98 | 2 datagrams lost at one every 50 ms, an outage of 0.05 to 0.15 s, within 1 s · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 back | 4 s | 163 | 114 | 49 datagrams lost at one every 50 ms, an outage of 2.4 to 2.5 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch2 · TCP · PASS

**forward** · 1131 received · 289536 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 down | 0 s | 101 | 101 | no record late | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 back | 0 s | 163 | 163 | no record late | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 down | 1.9 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 back | 7.3 s | 163 | 115 | 48 records late, an outage of 2.862 to 2.912 s, within 7.3 s | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1131 received · 289536 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 down | 0 s | 101 | 101 | no record late | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 back | 0 s | 163 | 163 | no record late | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 down | 1.9 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 back | 7.3 s | 163 | 110 | 53 records late, an outage of 3.119 to 3.169 s, within 7.3 s | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch1 · UDP · PASS

**forward** · 1131 received · 144768 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 down | 0 s | 101 | 101 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 back | 0 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1131 received · 144768 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 down | 0 s | 101 | 101 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 back | 0 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch1 · TCP · PASS

**forward** · 1131 received · 289536 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 down | 0 s | 101 | 101 | no record late | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 back | 0 s | 163 | 163 | no record late | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no record late | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1131 received · 289536 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 down | 0 s | 101 | 101 | no record late | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 back | 0 s | 162 | 162 | no record late | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 down | 0 s | 101 | 101 | no record late | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no record late | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch2 · UDP · PASS

**forward** · 1131 received · 144768 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 down | 0 s | 101 | 101 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 back | 0 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1131 received · 144768 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 down | 0 s | 101 | 101 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 back | 0 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch2 · TCP · PASS

**forward** · 1131 received · 289536 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 down | 0 s | 101 | 101 | no record late | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 back | 0 s | 163 | 163 | no record late | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no record late | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1131 received · 289536 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 down | 0 s | 101 | 101 | no record late | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 back | 0 s | 162 | 162 | no record late | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 down | 0 s | 101 | 101 | no record late | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no record late | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch1 · UDP · PASS

**forward** · 1129 received · 144512 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 down | 1 s | 101 | 101 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 back | 4 s | 163 | 161 | 2 datagrams lost at one every 50 ms, an outage of 0.05 to 0.15 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1079 received · 138112 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 down | 1 s | 101 | 100 | 1 datagram lost at one every 50 ms, an outage of 0 to 0.1 s, within 1 s · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 back | 4 s | 163 | 112 | 51 datagrams lost at one every 50 ms, an outage of 2.5 to 2.6 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch1 · TCP · PASS

**forward** · 1131 received · 289536 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 down | 1.9 s | 101 | 101 | no record late | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 back | 7.3 s | 163 | 116 | 47 records late, an outage of 2.837 to 2.887 s, within 7.3 s | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no record late | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1131 received · 289536 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 down | 1.9 s | 101 | 101 | no record late | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 back | 7.3 s | 163 | 111 | 52 records late, an outage of 3.087 to 3.137 s, within 7.3 s | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no record late | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch2 · UDP · PASS

**forward** · 1130 received · 144640 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 down | 0 s | 101 | 101 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 back | 0 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 down | 1 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 back | 4 s | 163 | 162 | 1 datagram lost at one every 50 ms, an outage of 0 to 0.1 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1080 received · 138240 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 down | 0 s | 101 | 101 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 back | 0 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 down | 1 s | 100 | 98 | 2 datagrams lost at one every 50 ms, an outage of 0.05 to 0.15 s, within 1 s · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 back | 4 s | 163 | 114 | 49 datagrams lost at one every 50 ms, an outage of 2.4 to 2.5 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch2 · TCP · PASS

**forward** · 1131 received · 289536 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 down | 0 s | 101 | 101 | no record late | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 back | 0 s | 163 | 163 | no record late | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 down | 1.9 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 back | 7.3 s | 163 | 115 | 48 records late, an outage of 2.867 to 2.917 s, within 7.3 s | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1131 received · 289536 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 down | 0 s | 101 | 101 | no record late | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 back | 0 s | 163 | 163 | no record late | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 down | 1.9 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 back | 7.3 s | 163 | 110 | 53 records late, an outage of 3.117 to 3.167 s, within 7.3 s | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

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

## Path check · Cable host1 to switch1 is down

**pass**
- host1-to-host2-via-switch2 requests at host1:eth2 · 48 of 48 delivered pings.
- host1-to-host2-via-switch2 requests at host2:eth2 · 48 of 48 delivered pings.
- host1-to-host2-via-switch2 replies at host2:eth2 · 48 of 48 delivered pings.
- host1-to-host2-via-switch2 replies at host1:eth2 · 48 of 48 delivered pings.
- host2-to-host3-via-switch2 requests at host2:eth2 · 48 of 48 delivered pings.
- host2-to-host3-via-switch2 requests at host3:eth2 · 48 of 48 delivered pings.
- host2-to-host3-via-switch2 replies at host3:eth2 · 48 of 48 delivered pings.
- host2-to-host3-via-switch2 replies at host2:eth2 · 48 of 48 delivered pings.
- host1-to-host2-via-switch1 requests at host1:eth2 · 48 of 48 delivered pings.
- host1-to-host2-via-switch1 requests at host2:eth2 · 48 of 48 delivered pings.
- host1-to-host2-via-switch1 replies at host2:eth1 · 48 of 48 delivered pings.
- host1-to-host2-via-switch1 replies at switch1:eth1 · 48 of 48 delivered pings.
- host1-to-host2-via-switch1 replies at host1:eth2 · 48 of 48 delivered pings.
- host2-to-host3-via-switch1 requests at host2:eth1 · 48 of 48 delivered pings.
- host2-to-host3-via-switch1 requests at host3:eth1 · 48 of 48 delivered pings.
- host2-to-host3-via-switch1 replies at host3:eth1 · 48 of 48 delivered pings.
- host2-to-host3-via-switch1 replies at host2:eth1 · 48 of 48 delivered pings.
- host1-to-host3-via-switch2 requests at host1:eth2 · 48 of 48 delivered pings.
- host1-to-host3-via-switch2 requests at host3:eth2 · 48 of 48 delivered pings.
- host1-to-host3-via-switch2 replies at host3:eth2 · 48 of 48 delivered pings.
- host1-to-host3-via-switch2 replies at host1:eth2 · 48 of 48 delivered pings.
- host1-to-host3-via-switch1 requests at host1:eth2 · 48 of 48 delivered pings.
- host1-to-host3-via-switch1 requests at host3:eth2 · 48 of 48 delivered pings.
- host1-to-host3-via-switch1 replies at host3:eth1 · 48 of 48 delivered pings.
- host1-to-host3-via-switch1 replies at switch1:eth1 · 48 of 48 delivered pings.
- host1-to-host3-via-switch1 replies at host1:eth2 · 48 of 48 delivered pings.

## Path check · Cable host1 to switch1 is back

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

## Path check · Cable host1 to switch2 is down

**pass**
- host1-to-host2-via-switch2 requests at host1:eth1 · 48 of 48 delivered pings.
- host1-to-host2-via-switch2 requests at host2:eth1 · 48 of 48 delivered pings.
- host1-to-host2-via-switch2 replies at host2:eth2 · 48 of 48 delivered pings.
- host1-to-host2-via-switch2 replies at switch2:eth1 · 48 of 48 delivered pings.
- host1-to-host2-via-switch2 replies at host1:eth1 · 48 of 48 delivered pings.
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
- host1-to-host3-via-switch2 requests at host1:eth1 · 49 of 49 delivered pings.
- host1-to-host3-via-switch2 requests at host3:eth1 · 49 of 49 delivered pings.
- host1-to-host3-via-switch2 replies at host3:eth2 · 49 of 49 delivered pings.
- host1-to-host3-via-switch2 replies at switch2:eth1 · 49 of 49 delivered pings.
- host1-to-host3-via-switch2 replies at host1:eth1 · 49 of 49 delivered pings.
- host1-to-host3-via-switch1 requests at host1:eth1 · 48 of 48 delivered pings.
- host1-to-host3-via-switch1 requests at host3:eth1 · 48 of 48 delivered pings.
- host1-to-host3-via-switch1 replies at host3:eth1 · 48 of 48 delivered pings.
- host1-to-host3-via-switch1 replies at host1:eth1 · 48 of 48 delivered pings.

## Path check · Cable host1 to switch2 is back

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

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 56 samples, 0 unreachable, longest interval 1.00013 s.
- host2 · 56 samples, 0 unreachable, longest interval 1.00017 s.
- host3 · 56 samples, 0 unreachable, longest interval 1.00023 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.156 | 3.844 | 432 | 479 |
| host1 | eth2 | -0.156 | 3.844 | 480 | 558 |
| host2 | eth1 | -0.156 | 3.845 | 481 | 414 |
| host2 | eth2 | -0.156 | 3.845 | 561 | 400 |
| host3 | eth1 | -0.155 | 3.845 | 480 | 498 |
| host3 | eth2 | -0.155 | 3.845 | 479 | 559 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.844 | 8.845 | 530 | 610 |
| host1 | eth2 | 3.844 | 8.845 | 604 | 710 |
| host2 | eth1 | 3.845 | 8.845 | 600 | 507 |
| host2 | eth2 | 3.845 | 8.845 | 700 | 505 |
| host3 | eth1 | 3.845 | 8.846 | 603 | 633 |
| host3 | eth2 | 3.845 | 8.846 | 601 | 706 |

**Cable host1 to switch1 down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 8.845 | 13.845 | 32 | 30 |
| host1 | eth2 | 8.845 | 13.845 | 1192 | 1254 |
| host2 | eth1 | 8.845 | 13.846 | 604 | 270 |
| host2 | eth2 | 8.845 | 13.846 | 699 | 768 |
| host3 | eth1 | 8.846 | 13.846 | 603 | 366 |
| host3 | eth2 | 8.846 | 13.846 | 604 | 1032 |

**Cable host1 to switch1 is down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 13.845 | 18.846 | 0 | 0 |
| host1 | eth2 | 13.845 | 18.846 | 1290 | 1307 |
| host2 | eth1 | 13.846 | 18.846 | 601 | 253 |
| host2 | eth2 | 13.846 | 18.846 | 701 | 831 |
| host3 | eth1 | 13.846 | 18.847 | 601 | 353 |
| host3 | eth2 | 13.846 | 18.847 | 601 | 1049 |

**Cable host1 to switch1 back**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 18.846 | 26.846 | 549 | 779 |
| host1 | eth2 | 18.846 | 26.846 | 1162 | 1153 |
| host2 | eth1 | 18.846 | 26.847 | 926 | 659 |
| host2 | eth2 | 18.846 | 26.847 | 1122 | 908 |
| host3 | eth1 | 18.847 | 26.847 | 866 | 841 |
| host3 | eth2 | 18.847 | 26.847 | 958 | 1221 |

**Cable host1 to switch1 is back**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 26.846 | 31.847 | 507 | 603 |
| host1 | eth2 | 26.846 | 31.847 | 607 | 709 |
| host2 | eth1 | 26.847 | 31.847 | 600 | 502 |
| host2 | eth2 | 26.847 | 31.847 | 702 | 501 |
| host3 | eth1 | 26.847 | 31.848 | 604 | 607 |
| host3 | eth2 | 26.847 | 31.848 | 605 | 705 |

**Cable host1 to switch2 down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 31.847 | 36.847 | 1061 | 1230 |
| host1 | eth2 | 31.847 | 36.847 | 48 | 55 |
| host2 | eth1 | 31.847 | 36.848 | 601 | 729 |
| host2 | eth2 | 31.847 | 36.848 | 703 | 274 |
| host3 | eth1 | 31.848 | 36.848 | 599 | 925 |
| host3 | eth2 | 31.848 | 36.848 | 600 | 381 |

**Cable host1 to switch2 is down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 36.847 | 41.848 | 1097 | 1292 |
| host1 | eth2 | 36.847 | 41.848 | 0 | 0 |
| host2 | eth1 | 36.848 | 41.848 | 601 | 755 |
| host2 | eth2 | 36.848 | 41.848 | 703 | 259 |
| host3 | eth1 | 36.848 | 41.849 | 603 | 966 |
| host3 | eth2 | 36.848 | 41.849 | 606 | 359 |

**Cable host1 to switch2 back**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 41.848 | 49.849 | 1185 | 1038 |
| host1 | eth2 | 41.848 | 49.849 | 600 | 861 |
| host2 | eth1 | 41.848 | 49.849 | 964 | 1051 |
| host2 | eth2 | 41.848 | 49.849 | 1036 | 657 |
| host3 | eth1 | 41.849 | 49.850 | 961 | 1090 |
| host3 | eth2 | 41.849 | 49.850 | 868 | 898 |

**Cable host1 to switch2 is back**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 49.849 | 54.849 | 530 | 601 |
| host1 | eth2 | 49.849 | 54.849 | 598 | 701 |
| host2 | eth1 | 49.849 | 54.849 | 598 | 518 |
| host2 | eth2 | 49.849 | 54.849 | 697 | 500 |
| host3 | eth1 | 49.850 | 54.850 | 600 | 611 |
| host3 | eth2 | 49.850 | 54.850 | 596 | 697 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -2.99606 to 58.7904 s, switch2 -2.96031 to 58.8177 s | must\_not heartbeat timeout | pass | not logged |
| Cable host1 to switch1 down | switch1 9.13688 to 14.1699 s | must ether3 link down | pass | 2026-12-25T04:31:23.884820+00:00 switch1 interface,info ether3 link down |
| Cable host1 to switch1 back | switch1 19.1701 to 27.3046 s | must ether3 link up | pass | 2026-12-25T04:31:33.890155+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Cable host1 to switch2 down | switch2 32.3048 to 37.3252 s | must ether3 link down | pass | 2026-12-25T04:31:47.223751+00:00 switch2 interface,info ether3 link down |
| Cable host1 to switch2 back | switch2 42.3254 to 50.4594 s | must ether3 link up | pass | 2026-12-25T04:31:57.227155+00:00 switch2 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.632 | test | bond-member-loss started in lab small-l34 |
| -3.030 | state | lab state before the test, try 1: pass |
| -2.996 | switch1 log | script,info networka bond-member-loss start |
| -2.960 | switch2 log | script,info networka bond-member-loss start |
| -2.954 | switch log | marker 'networka bond-member-loss start' written on switch1, switch2 |
| -2.642 | state | check before the steps: pass |
| -2.642 | state | Both switches run the RouterOS version under test. pass |
| -2.642 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -2.642 | state | Both switches run with spanning tree off. pass |
| -2.642 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| -2.642 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| -2.642 | state | Both cables of every host are eligible in its LACP bond. pass |
| -2.642 | state | Both cables of every host collect and distribute. pass |
| -0.156 | state | watching host bonds on host1, host2, host3 |
| -0.156 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f7:1e:02 |
| -0.156 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f7:1e:02 |
| -0.156 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f7:1e:03 |
| -0.156 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f7:1e:03 |
| -0.155 | host3 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:f7:1e:04 |
| -0.155 | host3 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:f7:1e:04 |
| -0.128 | capture | started at host1:bond0 |
| -0.127 | capture | started at host1:eth1 |
| -0.127 | capture | started at host1:eth2 |
| -0.126 | capture | started at host2:bond0 |
| -0.125 | capture | started at host2:eth1 |
| -0.125 | capture | started at host2:eth2 |
| -0.125 | capture | started at host3:bond0 |
| -0.125 | capture | started at host3:eth2 |
| -0.074 | capture | started at host3:eth1 |
| -0.074 | capture | started at switch1:eth1 |
| -0.074 | capture | started at switch1:eth2 |
| -0.074 | capture | started at switch2:eth1 |
| -0.073 | capture | started at switch2:eth2 |
| -0.020 | host1-to-host2-via-switch2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.016 | host2-to-host3-via-switch2 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.013 | host1-to-host2-via-switch1 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.010 | host2-to-host3-via-switch1 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.006 | host1-to-host3-via-switch2 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host1-to-host3-via-switch1 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.137 | quiet window | clean |
| 4.137 | step | Baseline |
| 9.137 | step | Cable host1 to switch1 down |
| 9.156 | host1-to-host3-via-switch1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, host3:eth1 1 of 1, host3:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1; lost replies seen at host1:eth1 0 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, host3:eth1 1 of 1, host3:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 9.167 | cable | host1:eth1 set down |
| 9.170 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 3 ms |
| 9.211 | switch1 log | interface,info host1 link down |
| 9.618 | switch1 log | interface,info ether3 link down |
| 9.845 | host1 eth1 | carrier yes → no, eligible yes → no; between 8.844 and 9.896 s |
| 14.170 | step | Cable host1 to switch1 is down |
| 19.170 | step | Cable host1 to switch1 back |
| 19.187 | cable | host1:eth1 set up |
| 19.190 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 3 ms |
| 19.221 | switch1 log | interface,info host1 link up |
| 19.227 | host1-to-host2-via-switch1 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.495 to 2.704 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 1 of 25, host1:eth2 24 of 25, host2:eth1 0 of 25, host2:eth2 24 of 25, host3:eth1 0 of 25, host3:eth2 0 of 25, switch1:eth1 0 of 25, switch2:eth1 0 of 25; lost replies seen at host1:eth1 22 of 25, host1:eth2 0 of 25, host2:eth1 24 of 25, host2:eth2 0 of 25, host3:eth1 0 of 25, host3:eth2 0 of 25, switch1:eth1 0 of 25, switch2:eth1 0 of 25 |
| 19.242 | host1-to-host3-via-switch1 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 1 of 25, host1:eth2 24 of 25, host2:eth1 0 of 25, host2:eth2 0 of 25, host3:eth1 0 of 25, host3:eth2 24 of 25, switch1:eth1 0 of 25, switch2:eth1 0 of 25; lost replies seen at host1:eth1 23 of 25, host1:eth2 0 of 25, host2:eth1 0 of 25, host2:eth2 0 of 25, host3:eth1 24 of 25, host3:eth2 0 of 25, switch1:eth1 0 of 25, switch2:eth1 0 of 25 |
| 19.623 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 19.846 | host1 eth1 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:f7:1e:02 → 00:00:00:00:00:00; between 18.845 and 19.891 s |
| 20.846 | host1 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:f7:1e:02; between 19.845 and 20.900 s |
| 22.846 | host1 eth1 | eligible no → yes; between 21.846 and 22.893 s |
| 27.305 | state | Cable host1 to switch1 back pass |
| 27.305 | step | Cable host1 to switch1 is back |
| 32.305 | step | Cable host1 to switch2 down |
| 32.322 | cable | host1:eth2 set down |
| 32.322 | host1-to-host2-via-switch2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, host1:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, host3:eth1 0 of 2, host3:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2; lost replies seen at host1:eth1 0 of 2, host1:eth2 0 of 2, host2:eth1 0 of 2, host2:eth2 2 of 2, host3:eth1 0 of 2, host3:eth2 1 of 2, switch1:eth1 1 of 2, switch2:eth1 1 of 2 |
| 32.325 | cable | host1:eth2 down at both ends, seen at host1:eth2 after 3 ms |
| 32.338 | host1-to-host3-via-switch2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, host3:eth1 1 of 1, host3:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1; lost replies seen at host1:eth1 0 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, host3:eth1 0 of 1, host3:eth2 1 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 32.426 | switch2 log | interface,info host1 link down |
| 32.847 | host1 eth2 | carrier yes → no, eligible yes → no; between 31.846 and 32.902 s |
| 32.957 | switch2 log | interface,info ether3 link down |
| 37.325 | step | Cable host1 to switch2 is down |
| 42.325 | step | Cable host1 to switch2 back |
| 42.342 | cable | host1:eth2 set up |
| 42.345 | cable | host1:eth2 up at both ends, seen at host1:eth2 after 3 ms |
| 42.436 | switch2 log | interface,info host1 link up |
| 42.514 | host1-to-host2-via-switch2 | 23 pings lost at one ping every 100 ms, traffic stopped for 2.289 to 2.495 s, reply absent at source; lost requests seen at host1:eth1 23 of 23, host1:eth2 0 of 23, host2:eth1 23 of 23, host2:eth2 0 of 23, host3:eth1 0 of 23, host3:eth2 0 of 23, switch1:eth1 0 of 23, switch2:eth1 0 of 23; lost replies seen at host1:eth1 0 of 23, host1:eth2 22 of 23, host2:eth1 0 of 23, host2:eth2 23 of 23, host3:eth1 0 of 23, host3:eth2 0 of 23, switch1:eth1 0 of 23, switch2:eth1 0 of 23 |
| 42.530 | host1-to-host3-via-switch2 | 23 pings lost at one ping every 100 ms, traffic stopped for 2.288 to 2.496 s, reply absent at source; lost requests seen at host1:eth1 23 of 23, host1:eth2 0 of 23, host2:eth1 0 of 23, host2:eth2 0 of 23, host3:eth1 23 of 23, host3:eth2 0 of 23, switch1:eth1 0 of 23, switch2:eth1 0 of 23; lost replies seen at host1:eth1 0 of 23, host1:eth2 22 of 23, host2:eth1 0 of 23, host2:eth2 0 of 23, host3:eth1 0 of 23, host3:eth2 23 of 23, switch1:eth1 0 of 23, switch2:eth1 0 of 23 |
| 42.848 | host1 eth2 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:f7:1e:02 → 00:00:00:00:00:00; between 41.847 and 42.903 s |
| 42.960 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 43.848 | host1 eth2 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:f7:1e:02; between 42.847 and 43.903 s |
| 45.848 | host1 eth2 | eligible no → yes; between 44.848 and 45.913 s |
| 50.459 | state | Cable host1 to switch2 back pass |
| 50.459 | step | Cable host1 to switch2 is back |
| 55.460 | state | host-bond sampling stopped |
| 55.460 | steps | last step ended |
| 56.364 | state | check after the steps: pass |
| 56.364 | state | Both switches run the RouterOS version under test. pass |
| 56.364 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 56.364 | state | Both switches run with spanning tree off. pass |
| 56.364 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| 56.364 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| 56.364 | state | Both cables of every host are eligible in its LACP bond. pass |
| 56.364 | state | Both cables of every host collect and distribute. pass |
| 56.364 | streams | measurement ended; captures wait for final replies |
| 58.764 | stopped | captures and streams stopped |
| 58.790 | switch1 log | script,info networka bond-member-loss end |
| 58.818 | switch2 log | script,info networka bond-member-loss end |
| 58.819 | switch log | marker 'networka bond-member-loss end' written on switch1, switch2 |
