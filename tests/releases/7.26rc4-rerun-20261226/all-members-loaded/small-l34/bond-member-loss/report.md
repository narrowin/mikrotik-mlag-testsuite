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
| Cable host1 to switch1 down | host1:bond0 → host2:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.207986 s | pass |
| Cable host1 to switch1 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host1:bond0 → host3:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.20789 s | pass |
| Cable host1 to switch1 is down | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is down | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host2:bond0 | 4 s | 26 at one ping every 100 ms | 2.601 to 2.80802 s | pass |
| Cable host1 to switch1 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host3:bond0 | 4 s | 26 at one ping every 100 ms | 2.6 to 2.80812 s | pass |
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
| Cable host1 to switch2 down | host1:bond0 → host3:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.208174 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 is down | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 is down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 is down | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 is down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 is down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 is down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host2:bond0 | 4 s | 26 at one ping every 100 ms | 2.60012 to 2.8089 s | pass |
| Cable host1 to switch2 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host3:bond0 | 4 s | 26 at one ping every 100 ms | 2.60094 to 2.80701 s | pass |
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

**forward** · 1127 received · 144256 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 down | 1 s | 101 | 101 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 back | 4 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1072 received · 137216 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 down | 1 s | 101 | 99 | 2 datagrams lost at one every 50 ms, an outage of 0.05 to 0.15 s, within 1 s · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 back | 4 s | 163 | 110 | 53 datagrams lost at one every 50 ms, an outage of 2.6 to 2.7 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch1 · TCP · PASS

**forward** · 1127 received · 288512 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 down | 1.9 s | 101 | 101 | no record late | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 back | 7.3 s | 163 | 116 | 47 records late, an outage of 2.84 to 2.89 s, within 7.3 s | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no record late | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1127 received · 288512 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 down | 1.9 s | 101 | 101 | no record late | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 back | 7.3 s | 163 | 108 | 55 records late, an outage of 3.201 to 3.251 s, within 7.3 s | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no record late | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host2-udp-via-switch2 · UDP · PASS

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
| Cable host1 to switch2 back | 4 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1073 received · 137344 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 down | 0 s | 101 | 101 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 back | 0 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 down | 1 s | 100 | 99 | 1 datagram lost at one every 50 ms, an outage of 0 to 0.1 s, within 1 s · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 back | 4 s | 163 | 110 | 53 datagrams lost at one every 50 ms, an outage of 2.6 to 2.7 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch2 · TCP · PASS

**forward** · 1127 received · 288512 payload bytes · original socket retained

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
| Cable host1 to switch2 back | 7.3 s | 163 | 116 | 47 records late, an outage of 2.847 to 2.897 s, within 7.3 s | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1127 received · 288512 payload bytes · original socket retained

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
| Cable host1 to switch2 back | 7.3 s | 163 | 111 | 52 records late, an outage of 3.096 to 3.146 s, within 7.3 s | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch1 · UDP · PASS

**forward** · 1127 received · 144256 payload bytes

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

**reverse** · 1127 received · 144256 payload bytes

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

**forward** · 1127 received · 288512 payload bytes · original socket retained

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

**reverse** · 1127 received · 288512 payload bytes · original socket retained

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
| Cable host1 to switch2 back | 0 s | 162 | 162 | no record late | pass |
| Cable host1 to switch2 is back | 0 s | 101 | 101 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch2 · UDP · PASS

**forward** · 1127 received · 144256 payload bytes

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

**reverse** · 1127 received · 144256 payload bytes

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

**forward** · 1127 received · 288512 payload bytes · original socket retained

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

**reverse** · 1127 received · 288512 payload bytes · original socket retained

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

**forward** · 1127 received · 144256 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 down | 1 s | 101 | 101 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 back | 4 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 back | 0 s | 162 | 162 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 101 | 101 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1072 received · 137216 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 down | 1 s | 101 | 99 | 2 datagrams lost at one every 50 ms, an outage of 0.05 to 0.15 s, within 1 s · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 back | 4 s | 163 | 110 | 53 datagrams lost at one every 50 ms, an outage of 2.6 to 2.7 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch1 · TCP · PASS

**forward** · 1127 received · 288512 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 down | 1.9 s | 101 | 101 | no record late | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 back | 7.3 s | 163 | 116 | 47 records late, an outage of 2.849 to 2.899 s, within 7.3 s | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no record late | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1127 received · 288512 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 down | 1.9 s | 101 | 101 | no record late | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 back | 7.3 s | 163 | 111 | 52 records late, an outage of 3.098 to 3.148 s, within 7.3 s | pass |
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
| Cable host1 to switch2 back | 4 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1073 received · 137344 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 down | 0 s | 101 | 101 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 back | 0 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 down | 1 s | 100 | 99 | 1 datagram lost at one every 50 ms, an outage of 0 to 0.1 s, within 1 s · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 back | 4 s | 163 | 110 | 53 datagrams lost at one every 50 ms, an outage of 2.6 to 2.7 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch2 · TCP · PASS

**forward** · 1127 received · 288512 payload bytes · original socket retained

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
| Cable host1 to switch2 back | 7.3 s | 163 | 116 | 47 records late, an outage of 2.845 to 2.895 s, within 7.3 s | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1127 received · 288512 payload bytes · original socket retained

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
| Cable host1 to switch2 back | 7.3 s | 163 | 108 | 55 records late, an outage of 3.203 to 3.253 s, within 7.3 s | pass |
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
- switch1:eth1 · 268 frames (134 from 52:54:00:0b:d6:01, 134 from 52:54:00:a4:1c:01), most in 10 s: 56, from 31.8579 s (Cable host1 to switch1 is back), most in 1 s: 16 · pass.
- switch2:eth1 · 268 frames (134 from 52:54:00:0b:d6:01, 134 from 52:54:00:a4:1c:01), most in 10 s: 56, from 31.8579 s (Cable host1 to switch1 is back), most in 1 s: 16 · pass.

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 56 samples, 0 unreachable, longest interval 1.00012 s.
- host2 · 56 samples, 0 unreachable, longest interval 1.0002 s.
- host3 · 56 samples, 0 unreachable, longest interval 1.0002 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.136 | 3.864 | 481 | 480 |
| host1 | eth2 | -0.136 | 3.864 | 480 | 483 |
| host2 | eth1 | -0.136 | 3.865 | 560 | 398 |
| host2 | eth2 | -0.136 | 3.865 | 403 | 558 |
| host3 | eth1 | -0.135 | 3.865 | 400 | 559 |
| host3 | eth2 | -0.135 | 3.865 | 560 | 400 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.864 | 8.865 | 603 | 603 |
| host1 | eth2 | 3.864 | 8.865 | 600 | 601 |
| host2 | eth1 | 3.865 | 8.865 | 703 | 504 |
| host2 | eth2 | 3.865 | 8.865 | 501 | 706 |
| host3 | eth1 | 3.865 | 8.865 | 505 | 704 |
| host3 | eth2 | 3.865 | 8.865 | 704 | 502 |

**Cable host1 to switch1 down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 8.865 | 13.865 | 9 | 11 |
| host1 | eth2 | 8.865 | 13.865 | 1188 | 1186 |
| host2 | eth1 | 8.865 | 13.866 | 707 | 263 |
| host2 | eth2 | 8.865 | 13.866 | 506 | 958 |
| host3 | eth1 | 8.865 | 13.866 | 509 | 363 |
| host3 | eth2 | 8.865 | 13.866 | 701 | 849 |

**Cable host1 to switch1 is down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 13.865 | 18.866 | 0 | 0 |
| host1 | eth2 | 13.865 | 18.866 | 1209 | 1216 |
| host2 | eth1 | 13.866 | 18.866 | 695 | 252 |
| host2 | eth2 | 13.866 | 18.866 | 499 | 938 |
| host3 | eth1 | 13.866 | 18.866 | 506 | 352 |
| host3 | eth2 | 13.866 | 18.866 | 698 | 847 |

**Cable host1 to switch1 back**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 18.866 | 26.866 | 638 | 804 |
| host1 | eth2 | 18.866 | 26.866 | 1152 | 975 |
| host2 | eth1 | 18.866 | 26.867 | 1043 | 678 |
| host2 | eth2 | 18.866 | 26.867 | 808 | 1227 |
| host3 | eth1 | 18.866 | 26.867 | 770 | 920 |
| host3 | eth2 | 18.866 | 26.867 | 1122 | 903 |

**Cable host1 to switch1 is back**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 26.866 | 31.867 | 604 | 614 |
| host1 | eth2 | 26.866 | 31.867 | 604 | 605 |
| host2 | eth1 | 26.867 | 31.867 | 703 | 503 |
| host2 | eth2 | 26.867 | 31.867 | 501 | 701 |
| host3 | eth1 | 26.867 | 31.867 | 510 | 701 |
| host3 | eth2 | 26.867 | 31.867 | 702 | 502 |

**Cable host1 to switch2 down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 31.867 | 36.867 | 1171 | 1165 |
| host1 | eth2 | 31.867 | 36.867 | 25 | 24 |
| host2 | eth1 | 31.867 | 36.868 | 699 | 834 |
| host2 | eth2 | 31.867 | 36.868 | 501 | 365 |
| host3 | eth1 | 31.867 | 36.868 | 506 | 946 |
| host3 | eth2 | 31.867 | 36.868 | 708 | 268 |

**Cable host1 to switch2 is down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 36.867 | 41.868 | 1196 | 1202 |
| host1 | eth2 | 36.867 | 41.868 | 0 | 0 |
| host2 | eth1 | 36.868 | 41.868 | 696 | 848 |
| host2 | eth2 | 36.868 | 41.868 | 498 | 358 |
| host3 | eth1 | 36.868 | 41.868 | 500 | 949 |
| host3 | eth2 | 36.868 | 41.868 | 696 | 255 |

**Cable host1 to switch2 back**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 41.868 | 49.868 | 1171 | 998 |
| host1 | eth2 | 41.868 | 49.868 | 627 | 785 |
| host2 | eth1 | 41.868 | 49.869 | 1123 | 911 |
| host2 | eth2 | 41.868 | 49.869 | 769 | 913 |
| host3 | eth1 | 41.868 | 49.869 | 801 | 1220 |
| host3 | eth2 | 41.868 | 49.869 | 1036 | 669 |

**Cable host1 to switch2 is back**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 49.868 | 54.869 | 602 | 603 |
| host1 | eth2 | 49.868 | 54.869 | 601 | 601 |
| host2 | eth1 | 49.869 | 54.869 | 700 | 499 |
| host2 | eth2 | 49.869 | 54.869 | 501 | 700 |
| host3 | eth1 | 49.869 | 54.870 | 506 | 705 |
| host3 | eth2 | 49.869 | 54.870 | 703 | 502 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -2.30913 to 58.5575 s, switch2 -2.26641 to 58.5923 s | must\_not heartbeat timeout | pass | not logged |
| Cable host1 to switch1 down | switch1 8.96161 to 13.9843 s | must ether3 link down | pass | 2026-12-26T12:48:57.330337+00:00 switch1 interface,info ether3 link down |
| Cable host1 to switch1 back | switch1 18.9845 to 27.1273 s | must ether3 link up | pass | 2026-12-26T12:49:07.334910+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Cable host1 to switch2 down | switch2 32.1274 to 37.1411 s | must ether3 link down | pass | 2026-12-26T12:49:21.366645+00:00 switch2 interface,info ether3 link down |
| Cable host1 to switch2 back | switch2 42.1413 to 50.2745 s | must ether3 link up | pass | 2026-12-26T12:49:31.373130+00:00 switch2 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.895 | test | bond-member-loss started in lab small-l34 |
| -2.337 | state | lab state before the test, try 1: pass |
| -2.309 | switch1 log | script,info networka bond-member-loss start |
| -2.266 | switch2 log | script,info networka bond-member-loss start |
| -2.261 | switch log | marker 'networka bond-member-loss start' written on switch1, switch2 |
| -1.952 | state | check before the steps: pass |
| -1.952 | state | Both switches run the RouterOS version under test. pass |
| -1.952 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -1.952 | state | Both switches run with spanning tree off. pass |
| -1.952 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| -1.952 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| -1.952 | state | Both cables of every host are eligible in its LACP bond. pass |
| -1.952 | state | Both cables of every host collect and distribute. pass |
| -0.136 | state | watching host bonds on host1, host2, host3 |
| -0.136 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:1c:02 |
| -0.136 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:1c:02 |
| -0.136 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:1c:03 |
| -0.136 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:1c:03 |
| -0.135 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:1c:04 |
| -0.135 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:1c:04 |
| -0.115 | capture | started at host1:bond0 |
| -0.115 | capture | started at host1:eth1 |
| -0.115 | capture | started at host1:eth2 |
| -0.115 | capture | started at host2:bond0 |
| -0.115 | capture | started at host3:eth1 |
| -0.065 | capture | started at host2:eth1 |
| -0.065 | capture | started at host2:eth2 |
| -0.065 | capture | started at host3:bond0 |
| -0.065 | capture | started at host3:eth2 |
| -0.065 | capture | started at switch1:eth1 |
| -0.065 | capture | started at switch1:eth2 |
| -0.065 | capture | started at switch2:eth1 |
| -0.065 | capture | started at switch2:eth2 |
| -0.012 | host1-to-host2-via-switch2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.010 | host2-to-host3-via-switch2 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.008 | host1-to-host2-via-switch1 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.005 | host2-to-host3-via-switch1 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.003 | host1-to-host3-via-switch2 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host1-to-host3-via-switch1 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.961 | quiet window | clean |
| 3.961 | step | Baseline |
| 8.962 | step | Cable host1 to switch1 down |
| 8.982 | cable | host1:eth1 set down |
| 8.984 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 9.044 | host1-to-host2-via-switch1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 0 of 1, host1:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1, host3:eth1 0 of 1, host3:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1; lost replies seen at host1:eth1 0 of 1, host1:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, host3:eth1 0 of 1, host3:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 9.052 | host1-to-host3-via-switch1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 0 of 1, host1:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, host3:eth1 0 of 1, host3:eth2 1 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1; lost replies seen at host1:eth1 0 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, host3:eth1 1 of 1, host3:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 9.078 | switch1 log | interface,info host1 link down |
| 9.080 | switch1 log | interface,info ether3 link down |
| 9.865 | host1 eth1 | carrier yes → no, eligible yes → no; between 8.864 and 9.919 s |
| 13.984 | step | Cable host1 to switch1 is down |
| 18.984 | step | Cable host1 to switch1 back |
| 18.995 | cable | host1:eth1 set up |
| 18.997 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 19.085 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 19.088 | switch1 log | interface,info host1 link up |
| 19.132 | host1-to-host2-via-switch1 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.601 to 2.808 s, reply absent at source; lost requests seen at host1:eth1 0 of 26, host1:eth2 26 of 26, host2:eth1 0 of 26, host2:eth2 26 of 26, host3:eth1 0 of 26, host3:eth2 0 of 26, switch1:eth1 0 of 26, switch2:eth1 0 of 26; lost replies seen at host1:eth1 24 of 26, host1:eth2 0 of 26, host2:eth1 26 of 26, host2:eth2 0 of 26, host3:eth1 0 of 26, host3:eth2 0 of 26, switch1:eth1 0 of 26, switch2:eth1 0 of 26 |
| 19.140 | host1-to-host3-via-switch1 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.808 s, reply absent at source; lost requests seen at host1:eth1 0 of 26, host1:eth2 26 of 26, host2:eth1 0 of 26, host2:eth2 0 of 26, host3:eth1 0 of 26, host3:eth2 26 of 26, switch1:eth1 0 of 26, switch2:eth1 0 of 26; lost replies seen at host1:eth1 24 of 26, host1:eth2 0 of 26, host2:eth1 0 of 26, host2:eth2 0 of 26, host3:eth1 26 of 26, host3:eth2 0 of 26, switch1:eth1 0 of 26, switch2:eth1 0 of 26 |
| 19.866 | host1 eth1 | carrier no → yes; between 18.865 and 19.930 s |
| 21.866 | host1 eth1 | eligible no → yes; between 20.865 and 21.912 s |
| 27.127 | state | Cable host1 to switch1 back pass |
| 27.127 | step | Cable host1 to switch1 is back |
| 32.127 | step | Cable host1 to switch2 down |
| 32.139 | cable | host1:eth2 set down |
| 32.140 | host1-to-host3-via-switch2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, host3:eth1 1 of 1, host3:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1; lost replies seen at host1:eth1 0 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, host3:eth1 0 of 1, host3:eth2 1 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 32.141 | cable | host1:eth2 down at both ends, seen at host1:eth2 after 2 ms |
| 32.180 | switch2 log | interface,info host1 link down |
| 32.867 | host1 eth2 | carrier yes → no, eligible yes → no; between 31.866 and 32.921 s |
| 33.117 | switch2 log | interface,info ether3 link down |
| 37.141 | step | Cable host1 to switch2 is down |
| 42.141 | step | Cable host1 to switch2 back |
| 42.153 | cable | host1:eth2 set up |
| 42.154 | cable | host1:eth2 up at both ends, seen at host1:eth2 after 2 ms |
| 42.191 | switch2 log | interface,info host1 link up |
| 42.212 | host1-to-host2-via-switch2 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.809 s, reply absent at source; lost requests seen at host1:eth1 26 of 26, host1:eth2 0 of 26, host2:eth1 26 of 26, host2:eth2 0 of 26, host3:eth1 0 of 26, host3:eth2 0 of 26, switch1:eth1 0 of 26, switch2:eth1 0 of 26; lost replies seen at host1:eth1 0 of 26, host1:eth2 23 of 26, host2:eth1 0 of 26, host2:eth2 26 of 26, host3:eth1 0 of 26, host3:eth2 0 of 26, switch1:eth1 0 of 26, switch2:eth1 0 of 26 |
| 42.228 | host1-to-host3-via-switch2 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.601 to 2.807 s, reply absent at source; lost requests seen at host1:eth1 26 of 26, host1:eth2 0 of 26, host2:eth1 0 of 26, host2:eth2 0 of 26, host3:eth1 26 of 26, host3:eth2 0 of 26, switch1:eth1 0 of 26, switch2:eth1 0 of 26; lost replies seen at host1:eth1 0 of 26, host1:eth2 22 of 26, host2:eth1 0 of 26, host2:eth2 0 of 26, host3:eth1 0 of 26, host3:eth2 26 of 26, switch1:eth1 0 of 26, switch2:eth1 0 of 26 |
| 42.868 | host1 eth2 | carrier no → yes; between 41.867 and 42.923 s |
| 43.123 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 44.868 | host1 eth2 | eligible no → yes; between 43.867 and 44.933 s |
| 50.274 | state | Cable host1 to switch2 back pass |
| 50.274 | step | Cable host1 to switch2 is back |
| 55.275 | state | host-bond sampling stopped |
| 55.275 | steps | last step ended |
| 56.191 | state | check after the steps: pass |
| 56.191 | state | Both switches run the RouterOS version under test. pass |
| 56.191 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 56.191 | state | Both switches run with spanning tree off. pass |
| 56.191 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| 56.191 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| 56.191 | state | Both cables of every host are eligible in its LACP bond. pass |
| 56.191 | state | Both cables of every host collect and distribute. pass |
| 56.191 | streams | measurement ended; captures wait for final replies |
| 58.536 | stopped | captures and streams stopped |
| 58.558 | switch1 log | script,info networka bond-member-loss end |
| 58.592 | switch2 log | script,info networka bond-member-loss end |
| 58.601 | switch log | marker 'networka bond-member-loss end' written on switch1, switch2 |
