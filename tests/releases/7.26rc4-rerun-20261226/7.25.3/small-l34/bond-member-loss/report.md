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
| Cable host1 to switch1 down | host1:bond0 → host2:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.20904 s | pass |
| Cable host1 to switch1 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host1:bond0 → host3:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.209006 s | pass |
| Cable host1 to switch1 is down | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is down | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host2:bond0 | 4 s | 24 at one ping every 100 ms | 2.39201 to 2.60002 s | pass |
| Cable host1 to switch1 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host3:bond0 | 4 s | 24 at one ping every 100 ms | 2.39201 to 2.60004 s | pass |
| Cable host1 to switch1 is back | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is back | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is back | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is back | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host3:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 is down | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 is down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 is down | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 is down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 is down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 is down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host2:bond0 | 4 s | 24 at one ping every 100 ms | 2.39102 to 2.60001 s | pass |
| Cable host1 to switch2 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host3:bond0 | 4 s | 24 at one ping every 100 ms | 2.39206 to 2.6 s | pass |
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

**forward** · 1128 received · 144384 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 down | 1 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 back | 4 s | 163 | 162 | 1 datagram lost at one every 50 ms, an outage of 0 to 0.1 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1077 received · 137856 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 down | 1 s | 100 | 98 | 2 datagrams lost at one every 50 ms, an outage of 0.05 to 0.15 s, within 1 s · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 back | 4 s | 163 | 113 | 50 datagrams lost at one every 50 ms, an outage of 2.45 to 2.55 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch1 · TCP · PASS

**forward** · 1129 received · 289024 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 down | 1.9 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 back | 7.3 s | 163 | 115 | 48 records late, an outage of 2.888 to 2.938 s, within 7.3 s | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no record late | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1129 received · 289024 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 down | 1.9 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 back | 7.3 s | 163 | 110 | 53 records late, an outage of 3.141 to 3.191 s, within 7.3 s | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no record late | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host2-udp-via-switch2 · UDP · PASS

**forward** · 1128 received · 144384 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 back | 0 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 down | 1 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 back | 4 s | 163 | 162 | 1 datagram lost at one every 50 ms, an outage of 0 to 0.1 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1079 received · 138112 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 back | 0 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 down | 1 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 back | 4 s | 163 | 113 | 50 datagrams lost at one every 50 ms, an outage of 2.45 to 2.55 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch2 · TCP · PASS

**forward** · 1129 received · 289024 payload bytes · original socket retained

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
| Cable host1 to switch2 back | 7.3 s | 163 | 115 | 48 records late, an outage of 2.853 to 2.903 s, within 7.3 s | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1129 received · 289024 payload bytes · original socket retained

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
| Cable host1 to switch2 back | 7.3 s | 163 | 110 | 53 records late, an outage of 3.103 to 3.153 s, within 7.3 s | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch1 · UDP · PASS

**forward** · 1129 received · 144512 payload bytes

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

**reverse** · 1129 received · 144512 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 back | 0 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch1 · TCP · PASS

**forward** · 1129 received · 289024 payload bytes · original socket retained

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

**reverse** · 1129 received · 289024 payload bytes · original socket retained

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

### host2-host3-udp-via-switch2 · UDP · PASS

**forward** · 1129 received · 144512 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 back | 0 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1129 received · 144512 payload bytes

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

**forward** · 1129 received · 289024 payload bytes · original socket retained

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

**reverse** · 1129 received · 289024 payload bytes · original socket retained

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

### host1-host3-udp-via-switch1 · UDP · PASS

**forward** · 1128 received · 144384 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 down | 1 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 back | 4 s | 163 | 162 | 1 datagram lost at one every 50 ms, an outage of 0 to 0.1 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1077 received · 137856 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 down | 1 s | 100 | 98 | 2 datagrams lost at one every 50 ms, an outage of 0.05 to 0.15 s, within 1 s · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 back | 4 s | 163 | 113 | 50 datagrams lost at one every 50 ms, an outage of 2.45 to 2.55 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch1 · TCP · PASS

**forward** · 1129 received · 289024 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 down | 1.9 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 back | 7.3 s | 163 | 115 | 48 records late, an outage of 2.886 to 2.936 s, within 7.3 s | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no record late | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1129 received · 289024 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 down | 1.9 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 back | 7.3 s | 163 | 106 | 57 records late, an outage of 3.301 to 3.351 s, within 7.3 s | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no record late | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch2 · UDP · PASS

**forward** · 1127 received · 144256 payload bytes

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
| Cable host1 to switch2 back | 4 s | 163 | 161 | 2 datagrams lost at one every 50 ms, an outage of 0.05 to 0.15 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1079 received · 138112 payload bytes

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
| Cable host1 to switch2 back | 4 s | 163 | 113 | 50 datagrams lost at one every 50 ms, an outage of 2.45 to 2.55 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch2 · TCP · PASS

**forward** · 1129 received · 289024 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 back | 0 s | 163 | 163 | no record late | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 down | 1.9 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 back | 7.3 s | 163 | 115 | 48 records late, an outage of 2.86 to 2.91 s, within 7.3 s | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1129 received · 289024 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 back | 0 s | 163 | 163 | no record late | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 down | 1.9 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 back | 7.3 s | 163 | 110 | 53 records late, an outage of 3.109 to 3.159 s, within 7.3 s | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no record late | pass |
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
- host1-to-host3-via-switch2 requests at host1:eth1 · 48 of 48 delivered pings.
- host1-to-host3-via-switch2 requests at host3:eth1 · 48 of 48 delivered pings.
- host1-to-host3-via-switch2 replies at host3:eth2 · 48 of 48 delivered pings.
- host1-to-host3-via-switch2 replies at switch2:eth1 · 48 of 48 delivered pings.
- host1-to-host3-via-switch2 replies at host1:eth1 · 48 of 48 delivered pings.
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

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 270 frames (135 from 52:54:00:15:9c:01, 135 from 52:54:00:44:66:01), most in 10 s: 52, from 2.12071 s (quiet window), most in 1 s: 12 · pass.
- switch2:eth1 · 270 frames (135 from 52:54:00:15:9c:01, 135 from 52:54:00:44:66:01), most in 10 s: 52, from 2.12072 s (quiet window), most in 1 s: 12 · pass.

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 56 samples, 0 unreachable, longest interval 1.00019 s.
- host2 · 56 samples, 0 unreachable, longest interval 1.0003 s.
- host3 · 56 samples, 0 unreachable, longest interval 1.00021 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.142 | 3.858 | 403 | 565 |
| host1 | eth2 | -0.142 | 3.858 | 562 | 405 |
| host2 | eth1 | -0.142 | 3.859 | 562 | 402 |
| host2 | eth2 | -0.142 | 3.859 | 402 | 561 |
| host3 | eth1 | -0.141 | 3.860 | 479 | 479 |
| host3 | eth2 | -0.141 | 3.860 | 482 | 480 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.858 | 8.859 | 503 | 700 |
| host1 | eth2 | 3.858 | 8.859 | 701 | 504 |
| host2 | eth1 | 3.859 | 8.859 | 701 | 504 |
| host2 | eth2 | 3.859 | 8.859 | 501 | 704 |
| host3 | eth1 | 3.860 | 8.860 | 605 | 610 |
| host3 | eth2 | 3.860 | 8.860 | 602 | 607 |

**Cable host1 to switch1 down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 8.859 | 13.859 | 18 | 26 |
| host1 | eth2 | 8.859 | 13.859 | 1238 | 1166 |
| host2 | eth1 | 8.859 | 13.859 | 704 | 260 |
| host2 | eth2 | 8.859 | 13.859 | 501 | 943 |
| host3 | eth1 | 8.860 | 13.861 | 605 | 363 |
| host3 | eth2 | 8.860 | 13.861 | 605 | 893 |

**Cable host1 to switch1 is down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 13.859 | 18.860 | 0 | 0 |
| host1 | eth2 | 13.859 | 18.860 | 1253 | 1199 |
| host2 | eth1 | 13.859 | 18.860 | 698 | 252 |
| host2 | eth2 | 13.859 | 18.860 | 499 | 946 |
| host3 | eth1 | 13.861 | 18.861 | 596 | 350 |
| host3 | eth2 | 13.861 | 18.861 | 598 | 895 |

**Cable host1 to switch1 back**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 18.860 | 26.860 | 539 | 875 |
| host1 | eth2 | 18.860 | 26.860 | 1305 | 833 |
| host2 | eth1 | 18.860 | 26.861 | 1027 | 666 |
| host2 | eth2 | 18.860 | 26.861 | 802 | 1218 |
| host3 | eth1 | 18.861 | 26.862 | 875 | 831 |
| host3 | eth2 | 18.861 | 26.862 | 964 | 1065 |

**Cable host1 to switch1 is back**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 26.860 | 31.861 | 501 | 701 |
| host1 | eth2 | 26.860 | 31.861 | 701 | 503 |
| host2 | eth1 | 26.861 | 31.861 | 699 | 499 |
| host2 | eth2 | 26.861 | 31.861 | 504 | 700 |
| host3 | eth1 | 26.862 | 31.862 | 602 | 604 |
| host3 | eth2 | 26.862 | 31.862 | 607 | 607 |

**Cable host1 to switch2 down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 31.861 | 36.861 | 1152 | 1160 |
| host1 | eth2 | 31.861 | 36.861 | 51 | 36 |
| host2 | eth1 | 31.861 | 36.862 | 701 | 823 |
| host2 | eth2 | 31.861 | 36.862 | 501 | 377 |
| host3 | eth1 | 31.862 | 36.863 | 596 | 923 |
| host3 | eth2 | 31.862 | 36.863 | 594 | 270 |

**Cable host1 to switch2 is down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 36.861 | 41.862 | 1215 | 1216 |
| host1 | eth2 | 36.861 | 41.862 | 0 | 0 |
| host2 | eth1 | 36.862 | 41.862 | 709 | 862 |
| host2 | eth2 | 36.862 | 41.862 | 508 | 361 |
| host3 | eth1 | 36.863 | 41.863 | 608 | 968 |
| host3 | eth2 | 36.863 | 41.863 | 609 | 260 |

**Cable host1 to switch2 back**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 41.862 | 49.862 | 1025 | 1164 |
| host1 | eth2 | 41.862 | 49.862 | 695 | 681 |
| host2 | eth1 | 41.862 | 49.863 | 1117 | 911 |
| host2 | eth2 | 41.862 | 49.863 | 766 | 900 |
| host3 | eth1 | 41.863 | 49.864 | 958 | 1066 |
| host3 | eth2 | 41.863 | 49.864 | 923 | 743 |

**Cable host1 to switch2 is back**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 49.862 | 54.863 | 496 | 694 |
| host1 | eth2 | 49.862 | 54.863 | 695 | 497 |
| host2 | eth1 | 49.863 | 54.863 | 705 | 504 |
| host2 | eth2 | 49.863 | 54.863 | 502 | 706 |
| host3 | eth1 | 49.864 | 54.864 | 604 | 607 |
| host3 | eth2 | 49.864 | 54.864 | 604 | 603 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -2.95986 to 58.6985 s, switch2 -2.933 to 58.7224 s | must\_not heartbeat timeout | pass | not logged |
| Cable host1 to switch1 down | switch1 9.06335 to 14.0904 s | must ether3 link down | pass | 2026-12-26T12:29:21.644972+00:00 switch1 interface,info ether3 link down |
| Cable host1 to switch1 back | switch1 19.0906 to 27.237 s | must ether3 link up | pass | 2026-12-26T12:29:31.650739+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Cable host1 to switch2 down | switch2 32.2372 to 37.254 s | must ether3 link down | pass | 2026-12-26T12:29:44.570899+00:00 switch2 interface,info ether3 link down |
| Cable host1 to switch2 back | switch2 42.2543 to 50.3853 s | must ether3 link up | pass | 2026-12-26T12:29:54.591979+00:00 switch2 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.556 | test | bond-member-loss started in lab small-l34 |
| -2.983 | state | lab state before the test, try 1: pass |
| -2.960 | switch1 log | script,info networka bond-member-loss start |
| -2.933 | switch2 log | script,info networka bond-member-loss start |
| -2.930 | switch log | marker 'networka bond-member-loss start' written on switch1, switch2 |
| -2.627 | state | check before the steps: pass |
| -2.627 | state | Both switches run the RouterOS version under test. pass |
| -2.627 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -2.627 | state | Both switches run with spanning tree off. pass |
| -2.627 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| -2.627 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| -2.627 | state | Both cables of every host are eligible in its LACP bond. pass |
| -2.627 | state | Both cables of every host collect and distribute. pass |
| -0.143 | state | watching host bonds on host1, host2, host3 |
| -0.142 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:9c:02 |
| -0.142 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:9c:02 |
| -0.142 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:9c:03 |
| -0.142 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:9c:03 |
| -0.141 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:9c:04 |
| -0.141 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:9c:04 |
| -0.120 | capture | started at host1:bond0 |
| -0.120 | capture | started at host1:eth1 |
| -0.120 | capture | started at host1:eth2 |
| -0.120 | capture | started at host2:bond0 |
| -0.119 | capture | started at host2:eth1 |
| -0.119 | capture | started at host2:eth2 |
| -0.119 | capture | started at host3:eth1 |
| -0.069 | capture | started at host3:bond0 |
| -0.069 | capture | started at host3:eth2 |
| -0.069 | capture | started at switch1:eth1 |
| -0.069 | capture | started at switch1:eth2 |
| -0.069 | capture | started at switch2:eth1 |
| -0.069 | capture | started at switch2:eth2 |
| -0.015 | host1-to-host2-via-switch2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.012 | host2-to-host3-via-switch2 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.010 | host1-to-host2-via-switch1 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.007 | host2-to-host3-via-switch1 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.004 | host1-to-host3-via-switch2 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host1-to-host3-via-switch1 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.063 | quiet window | clean |
| 4.063 | step | Baseline |
| 9.063 | step | Cable host1 to switch1 down |
| 9.088 | cable | host1:eth1 set down |
| 9.090 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 9.147 | host1-to-host2-via-switch1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 0 of 1, host1:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1, host3:eth1 0 of 1, host3:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1; lost replies seen at host1:eth1 0 of 1, host1:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, host3:eth1 0 of 1, host3:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 9.155 | host1-to-host3-via-switch1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 0 of 1, host1:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, host3:eth1 0 of 1, host3:eth2 1 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1; lost replies seen at host1:eth1 0 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, host3:eth1 1 of 1, host3:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 9.165 | switch1 log | interface,info host1 link down |
| 9.859 | host1 eth1 | carrier yes → no, eligible yes → no; between 8.858 and 9.924 s |
| 10.052 | switch1 log | interface,info ether3 link down |
| 14.090 | step | Cable host1 to switch1 is down |
| 19.091 | step | Cable host1 to switch1 back |
| 19.104 | cable | host1:eth1 set up |
| 19.106 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 19.174 | switch1 log | interface,info host1 link up |
| 19.235 | host1-to-host2-via-switch1 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 1 of 24, host1:eth2 23 of 24, host2:eth1 0 of 24, host2:eth2 23 of 24, host3:eth1 0 of 24, host3:eth2 0 of 24, switch1:eth1 0 of 24, switch2:eth1 0 of 24; lost replies seen at host1:eth1 22 of 24, host1:eth2 0 of 24, host2:eth1 23 of 24, host2:eth2 0 of 24, host3:eth1 0 of 24, host3:eth2 0 of 24, switch1:eth1 0 of 24, switch2:eth1 0 of 24 |
| 19.243 | host1-to-host3-via-switch1 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 1 of 24, host1:eth2 23 of 24, host2:eth1 0 of 24, host2:eth2 0 of 24, host3:eth1 0 of 24, host3:eth2 23 of 24, switch1:eth1 0 of 24, switch2:eth1 0 of 24; lost replies seen at host1:eth1 22 of 24, host1:eth2 0 of 24, host2:eth1 0 of 24, host2:eth2 0 of 24, host3:eth1 23 of 24, host3:eth2 0 of 24, switch1:eth1 0 of 24, switch2:eth1 0 of 24 |
| 19.860 | host1 eth1 | carrier no → yes; between 18.859 and 19.925 s |
| 20.057 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 22.860 | host1 eth1 | eligible no → yes; between 21.859 and 22.910 s |
| 27.237 | state | Cable host1 to switch1 back pass |
| 27.237 | step | Cable host1 to switch1 is back |
| 32.237 | step | Cable host1 to switch2 down |
| 32.251 | cable | host1:eth2 set down |
| 32.251 | switch2 log | interface,info host1 link down |
| 32.254 | cable | host1:eth2 down at both ends, seen at host1:eth2 after 3 ms |
| 32.861 | host1 eth2 | carrier yes → no, eligible yes → no; between 31.860 and 32.915 s |
| 32.978 | switch2 log | interface,info ether3 link down |
| 37.254 | step | Cable host1 to switch2 is down |
| 42.254 | step | Cable host1 to switch2 back |
| 42.271 | cable | host1:eth2 set up |
| 42.273 | cable | host1:eth2 up at both ends, seen at host1:eth2 after 2 ms |
| 42.371 | switch2 log | interface,info host1 link up |
| 42.419 | host1-to-host3-via-switch2 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 23 of 24, host1:eth2 1 of 24, host2:eth1 0 of 24, host2:eth2 0 of 24, host3:eth1 23 of 24, host3:eth2 0 of 24, switch1:eth1 0 of 24, switch2:eth1 0 of 24; lost replies seen at host1:eth1 0 of 24, host1:eth2 22 of 24, host2:eth1 0 of 24, host2:eth2 0 of 24, host3:eth1 0 of 24, host3:eth2 23 of 24, switch1:eth1 0 of 24, switch2:eth1 0 of 24 |
| 42.420 | host1-to-host2-via-switch2 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.391 to 2.6 s, reply absent at source; lost requests seen at host1:eth1 24 of 24, host1:eth2 0 of 24, host2:eth1 24 of 24, host2:eth2 0 of 24, host3:eth1 0 of 24, host3:eth2 0 of 24, switch1:eth1 0 of 24, switch2:eth1 0 of 24; lost replies seen at host1:eth1 0 of 24, host1:eth2 22 of 24, host2:eth1 0 of 24, host2:eth2 24 of 24, host3:eth1 0 of 24, host3:eth2 0 of 24, switch1:eth1 0 of 24, switch2:eth1 0 of 24 |
| 42.862 | host1 eth2 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:15:9c:02 → 00:00:00:00:00:00; between 41.861 and 42.911 s |
| 42.999 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 43.862 | host1 eth2 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:15:9c:02; between 42.861 and 43.916 s |
| 45.862 | host1 eth2 | eligible no → yes; between 44.861 and 45.912 s |
| 50.385 | state | Cable host1 to switch2 back pass |
| 50.385 | step | Cable host1 to switch2 is back |
| 55.386 | state | host-bond sampling stopped |
| 55.386 | steps | last step ended |
| 56.296 | state | check after the steps: pass |
| 56.296 | state | Both switches run the RouterOS version under test. pass |
| 56.296 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 56.296 | state | Both switches run with spanning tree off. pass |
| 56.296 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| 56.296 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| 56.296 | state | Both cables of every host are eligible in its LACP bond. pass |
| 56.296 | state | Both cables of every host collect and distribute. pass |
| 56.297 | streams | measurement ended; captures wait for final replies |
| 58.669 | stopped | captures and streams stopped |
| 58.698 | switch1 log | script,info networka bond-member-loss end |
| 58.722 | switch2 log | script,info networka bond-member-loss end |
| 58.724 | switch log | marker 'networka bond-member-loss end' written on switch1, switch2 |
