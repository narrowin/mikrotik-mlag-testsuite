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
| Cable host1 to switch1 down | host1:bond0 → host2:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.20801 s | pass |
| Cable host1 to switch1 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host1:bond0 → host3:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.209014 s | pass |
| Cable host1 to switch1 is down | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is down | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host2:bond0 | 4 s | 24 at one ping every 100 ms | 2.39201 to 2.59901 s | pass |
| Cable host1 to switch1 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host3:bond0 | 4 s | 24 at one ping every 100 ms | 2.392 to 2.60001 s | pass |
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
| Cable host1 to switch2 back | host1:bond0 → host2:bond0 | 4 s | 26 at one ping every 100 ms | 2.59997 to 2.809 s | pass |
| Cable host1 to switch2 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host3:bond0 | 4 s | 26 at one ping every 100 ms | 2.60001 to 2.80801 s | pass |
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
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 down | 1 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 back | 4 s | 163 | 161 | 2 datagrams lost at one every 50 ms, an outage of 0.05 to 0.15 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1078 received · 137984 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 down | 1 s | 100 | 99 | 1 datagram lost at one every 50 ms, an outage of 0 to 0.1 s, within 1 s · 0 late, 0 duplicated, 0 reordered | pass |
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
| Cable host1 to switch1 back | 7.3 s | 163 | 115 | 48 records late, an outage of 2.872 to 2.922 s, within 7.3 s | pass |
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
| Cable host1 to switch1 back | 7.3 s | 163 | 110 | 53 records late, an outage of 3.122 to 3.172 s, within 7.3 s | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no record late | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host2-udp-via-switch2 · UDP · PASS

**forward** · 1129 received · 144512 payload bytes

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
| Cable host1 to switch2 back | 4 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1075 received · 137600 payload bytes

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
| Cable host1 to switch2 back | 4 s | 163 | 109 | 54 datagrams lost at one every 50 ms, an outage of 2.65 to 2.75 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch2 · TCP · PASS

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
| Cable host1 to switch2 back | 7.3 s | 163 | 116 | 47 records late, an outage of 2.842 to 2.892 s, within 7.3 s | pass |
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
| Cable host1 to switch2 back | 7.3 s | 163 | 111 | 52 records late, an outage of 3.092 to 3.142 s, within 7.3 s | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch1 · UDP · PASS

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
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 down | 0 s | 100 | 100 | no record late | pass |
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
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 down | 0 s | 100 | 100 | no record late | pass |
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

### host2-host3-tcp-via-switch2 · TCP · PASS

**forward** · 1129 received · 289024 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 down | 0 s | 100 | 100 | no record late | pass |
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
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 down | 0 s | 100 | 100 | no record late | pass |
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
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 down | 1 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 back | 4 s | 163 | 161 | 2 datagrams lost at one every 50 ms, an outage of 0.05 to 0.15 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1078 received · 137984 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 down | 1 s | 100 | 99 | 1 datagram lost at one every 50 ms, an outage of 0 to 0.1 s, within 1 s · 0 late, 0 duplicated, 0 reordered | pass |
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
| Cable host1 to switch1 back | 7.3 s | 163 | 115 | 48 records late, an outage of 2.865 to 2.915 s, within 7.3 s | pass |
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
| Cable host1 to switch1 back | 7.3 s | 163 | 110 | 53 records late, an outage of 3.116 to 3.166 s, within 7.3 s | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no record late | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch2 · UDP · PASS

**forward** · 1129 received · 144512 payload bytes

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
| Cable host1 to switch2 back | 4 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1075 received · 137600 payload bytes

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
| Cable host1 to switch2 back | 4 s | 163 | 109 | 54 datagrams lost at one every 50 ms, an outage of 2.65 to 2.75 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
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
| Cable host1 to switch2 back | 7.3 s | 163 | 116 | 47 records late, an outage of 2.839 to 2.889 s, within 7.3 s | pass |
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
| Cable host1 to switch2 back | 7.3 s | 163 | 109 | 54 records late, an outage of 3.194 to 3.245 s, within 7.3 s | pass |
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

## Transport path check · Baseline

**pass**
- host1-host2-udp-via-switch1 forward (10.0.10.1:41004 → 10.0.10.2:42010) at host1:eth1 · 100 of 100 UDP datagrams.
- host1-host2-udp-via-switch1 forward (10.0.10.1:41004 → 10.0.10.2:42010) at host2:eth1 · 100 of 100 UDP datagrams.
- host1-host2-udp-via-switch1 reverse (10.0.10.2:42010 → 10.0.10.1:41004) at host2:eth1 · 100 of 100 UDP datagrams.
- host1-host2-udp-via-switch1 reverse (10.0.10.2:42010 → 10.0.10.1:41004) at host1:eth1 · 100 of 100 UDP datagrams.
- host1-host2-tcp-via-switch1 forward (10.0.10.1:41004 → 10.0.10.2:42010) at host1:eth1 · 25600 of 25600 TCP payload bytes.
- host1-host2-tcp-via-switch1 forward (10.0.10.1:41004 → 10.0.10.2:42010) at host2:eth1 · 25600 of 25600 TCP payload bytes.
- host1-host2-tcp-via-switch1 reverse (10.0.10.2:42010 → 10.0.10.1:41004) at host2:eth1 · 25600 of 25600 TCP payload bytes.
- host1-host2-tcp-via-switch1 reverse (10.0.10.2:42010 → 10.0.10.1:41004) at host1:eth1 · 25600 of 25600 TCP payload bytes.
- host1-host2-udp-via-switch2 forward (10.0.10.1:41005 → 10.0.10.2:42020) at host1:eth2 · 100 of 100 UDP datagrams.
- host1-host2-udp-via-switch2 forward (10.0.10.1:41005 → 10.0.10.2:42020) at host2:eth2 · 100 of 100 UDP datagrams.
- host1-host2-udp-via-switch2 reverse (10.0.10.2:42020 → 10.0.10.1:41005) at host2:eth2 · 100 of 100 UDP datagrams.
- host1-host2-udp-via-switch2 reverse (10.0.10.2:42020 → 10.0.10.1:41005) at host1:eth2 · 100 of 100 UDP datagrams.
- host1-host2-tcp-via-switch2 forward (10.0.10.1:41005 → 10.0.10.2:42020) at host1:eth2 · 25600 of 25600 TCP payload bytes.
- host1-host2-tcp-via-switch2 forward (10.0.10.1:41005 → 10.0.10.2:42020) at host2:eth2 · 25600 of 25600 TCP payload bytes.
- host1-host2-tcp-via-switch2 reverse (10.0.10.2:42020 → 10.0.10.1:41005) at host2:eth2 · 25600 of 25600 TCP payload bytes.
- host1-host2-tcp-via-switch2 reverse (10.0.10.2:42020 → 10.0.10.1:41005) at host1:eth2 · 25600 of 25600 TCP payload bytes.
- host2-host3-udp-via-switch1 forward (10.0.10.2:41006 → 10.0.10.3:42030) at host2:eth1 · 100 of 100 UDP datagrams.
- host2-host3-udp-via-switch1 forward (10.0.10.2:41006 → 10.0.10.3:42030) at host3:eth1 · 100 of 100 UDP datagrams.
- host2-host3-udp-via-switch1 reverse (10.0.10.3:42030 → 10.0.10.2:41006) at host3:eth1 · 100 of 100 UDP datagrams.
- host2-host3-udp-via-switch1 reverse (10.0.10.3:42030 → 10.0.10.2:41006) at host2:eth1 · 100 of 100 UDP datagrams.
- host2-host3-tcp-via-switch1 forward (10.0.10.2:41006 → 10.0.10.3:42030) at host2:eth1 · 25600 of 25600 TCP payload bytes.
- host2-host3-tcp-via-switch1 forward (10.0.10.2:41006 → 10.0.10.3:42030) at host3:eth1 · 25600 of 25600 TCP payload bytes.
- host2-host3-tcp-via-switch1 reverse (10.0.10.3:42030 → 10.0.10.2:41006) at host3:eth1 · 25600 of 25600 TCP payload bytes.
- host2-host3-tcp-via-switch1 reverse (10.0.10.3:42030 → 10.0.10.2:41006) at host2:eth1 · 25600 of 25600 TCP payload bytes.
- host2-host3-udp-via-switch2 forward (10.0.10.2:41007 → 10.0.10.3:42040) at host2:eth2 · 100 of 100 UDP datagrams.
- host2-host3-udp-via-switch2 forward (10.0.10.2:41007 → 10.0.10.3:42040) at host3:eth2 · 100 of 100 UDP datagrams.
- host2-host3-udp-via-switch2 reverse (10.0.10.3:42040 → 10.0.10.2:41007) at host3:eth2 · 100 of 100 UDP datagrams.
- host2-host3-udp-via-switch2 reverse (10.0.10.3:42040 → 10.0.10.2:41007) at host2:eth2 · 100 of 100 UDP datagrams.
- host2-host3-tcp-via-switch2 forward (10.0.10.2:41007 → 10.0.10.3:42040) at host2:eth2 · 25600 of 25600 TCP payload bytes.
- host2-host3-tcp-via-switch2 forward (10.0.10.2:41007 → 10.0.10.3:42040) at host3:eth2 · 25600 of 25600 TCP payload bytes.
- host2-host3-tcp-via-switch2 reverse (10.0.10.3:42040 → 10.0.10.2:41007) at host3:eth2 · 25600 of 25600 TCP payload bytes.
- host2-host3-tcp-via-switch2 reverse (10.0.10.3:42040 → 10.0.10.2:41007) at host2:eth2 · 25600 of 25600 TCP payload bytes.
- host1-host3-udp-via-switch1 forward (10.0.10.1:41008 → 10.0.10.3:42050) at host1:eth1 · 100 of 100 UDP datagrams.
- host1-host3-udp-via-switch1 forward (10.0.10.1:41008 → 10.0.10.3:42050) at host3:eth1 · 100 of 100 UDP datagrams.
- host1-host3-udp-via-switch1 reverse (10.0.10.3:42050 → 10.0.10.1:41008) at host3:eth1 · 100 of 100 UDP datagrams.
- host1-host3-udp-via-switch1 reverse (10.0.10.3:42050 → 10.0.10.1:41008) at host1:eth1 · 100 of 100 UDP datagrams.
- host1-host3-tcp-via-switch1 forward (10.0.10.1:41008 → 10.0.10.3:42050) at host1:eth1 · 25600 of 25600 TCP payload bytes.
- host1-host3-tcp-via-switch1 forward (10.0.10.1:41008 → 10.0.10.3:42050) at host3:eth1 · 25600 of 25600 TCP payload bytes.
- host1-host3-tcp-via-switch1 reverse (10.0.10.3:42050 → 10.0.10.1:41008) at host3:eth1 · 25600 of 25600 TCP payload bytes.
- host1-host3-tcp-via-switch1 reverse (10.0.10.3:42050 → 10.0.10.1:41008) at host1:eth1 · 25600 of 25600 TCP payload bytes.
- host1-host3-udp-via-switch2 forward (10.0.10.1:41009 → 10.0.10.3:42060) at host1:eth2 · 100 of 100 UDP datagrams.
- host1-host3-udp-via-switch2 forward (10.0.10.1:41009 → 10.0.10.3:42060) at host3:eth2 · 100 of 100 UDP datagrams.
- host1-host3-udp-via-switch2 reverse (10.0.10.3:42060 → 10.0.10.1:41009) at host3:eth2 · 100 of 100 UDP datagrams.
- host1-host3-udp-via-switch2 reverse (10.0.10.3:42060 → 10.0.10.1:41009) at host1:eth2 · 100 of 100 UDP datagrams.
- host1-host3-tcp-via-switch2 forward (10.0.10.1:41009 → 10.0.10.3:42060) at host1:eth2 · 25600 of 25600 TCP payload bytes.
- host1-host3-tcp-via-switch2 forward (10.0.10.1:41009 → 10.0.10.3:42060) at host3:eth2 · 25600 of 25600 TCP payload bytes.
- host1-host3-tcp-via-switch2 reverse (10.0.10.3:42060 → 10.0.10.1:41009) at host3:eth2 · 25600 of 25600 TCP payload bytes.
- host1-host3-tcp-via-switch2 reverse (10.0.10.3:42060 → 10.0.10.1:41009) at host1:eth2 · 25600 of 25600 TCP payload bytes.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 280 frames (140 from 52:54:00:4f:e5:01, 140 from 52:54:00:98:89:01), most in 10 s: 56, from 24.4158 s (Cable host1 to switch1 back), most in 1 s: 12 · pass.
- switch2:eth1 · 280 frames (140 from 52:54:00:4f:e5:01, 140 from 52:54:00:98:89:01), most in 10 s: 56, from 24.4158 s (Cable host1 to switch1 back), most in 1 s: 12 · pass.

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 56 samples, 0 unreachable, longest interval 1.00037 s.
- host2 · 56 samples, 0 unreachable, longest interval 1.00033 s.
- host3 · 56 samples, 0 unreachable, longest interval 1.00029 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.143 | 3.858 | 482 | 482 |
| host1 | eth2 | -0.143 | 3.858 | 483 | 508 |
| host2 | eth1 | -0.142 | 3.859 | 481 | 481 |
| host2 | eth2 | -0.142 | 3.859 | 511 | 484 |
| host3 | eth1 | -0.141 | 3.859 | 480 | 480 |
| host3 | eth2 | -0.141 | 3.859 | 480 | 481 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.858 | 8.859 | 600 | 600 |
| host1 | eth2 | 3.858 | 8.859 | 600 | 627 |
| host2 | eth1 | 3.859 | 8.859 | 601 | 600 |
| host2 | eth2 | 3.859 | 8.859 | 623 | 597 |
| host3 | eth1 | 3.859 | 8.860 | 595 | 596 |
| host3 | eth2 | 3.859 | 8.860 | 596 | 597 |

**Cable host1 to switch1 down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 8.859 | 13.859 | 21 | 21 |
| host1 | eth2 | 8.859 | 13.859 | 1183 | 1206 |
| host2 | eth1 | 8.859 | 13.860 | 611 | 273 |
| host2 | eth2 | 8.859 | 13.860 | 640 | 943 |
| host3 | eth1 | 8.860 | 13.860 | 611 | 366 |
| host3 | eth2 | 8.860 | 13.860 | 606 | 858 |

**Cable host1 to switch1 is down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 13.859 | 18.860 | 0 | 0 |
| host1 | eth2 | 13.859 | 18.860 | 1196 | 1233 |
| host2 | eth1 | 13.860 | 18.860 | 603 | 252 |
| host2 | eth2 | 13.860 | 18.860 | 643 | 950 |
| host3 | eth1 | 13.860 | 18.861 | 600 | 351 |
| host3 | eth2 | 13.860 | 18.861 | 602 | 848 |

**Cable host1 to switch1 back**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 18.860 | 26.861 | 629 | 798 |
| host1 | eth2 | 18.860 | 26.861 | 1166 | 1063 |
| host2 | eth1 | 18.860 | 26.861 | 927 | 759 |
| host2 | eth2 | 18.860 | 26.861 | 1019 | 1060 |
| host3 | eth1 | 18.861 | 26.861 | 871 | 828 |
| host3 | eth2 | 18.861 | 26.861 | 962 | 1061 |

**Cable host1 to switch1 is back**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 26.861 | 31.861 | 602 | 607 |
| host1 | eth2 | 26.861 | 31.861 | 604 | 640 |
| host2 | eth1 | 26.861 | 31.862 | 599 | 605 |
| host2 | eth2 | 26.861 | 31.862 | 636 | 607 |
| host3 | eth1 | 26.861 | 31.862 | 598 | 600 |
| host3 | eth2 | 26.861 | 31.862 | 596 | 602 |

**Cable host1 to switch2 down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 31.861 | 36.862 | 1159 | 1174 |
| host1 | eth2 | 31.861 | 36.862 | 37 | 42 |
| host2 | eth1 | 31.862 | 36.862 | 600 | 928 |
| host2 | eth2 | 31.862 | 36.862 | 619 | 274 |
| host3 | eth1 | 31.862 | 36.862 | 600 | 831 |
| host3 | eth2 | 31.862 | 36.862 | 600 | 371 |

**Cable host1 to switch2 is down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 36.862 | 41.862 | 1193 | 1192 |
| host1 | eth2 | 36.862 | 41.862 | 0 | 0 |
| host2 | eth1 | 36.862 | 41.862 | 605 | 952 |
| host2 | eth2 | 36.862 | 41.862 | 602 | 252 |
| host3 | eth1 | 36.862 | 41.863 | 603 | 850 |
| host3 | eth2 | 36.862 | 41.863 | 605 | 354 |

**Cable host1 to switch2 back**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 41.862 | 49.863 | 1199 | 1023 |
| host1 | eth2 | 41.862 | 49.863 | 604 | 799 |
| host2 | eth1 | 41.862 | 49.863 | 962 | 1082 |
| host2 | eth2 | 41.862 | 49.863 | 956 | 740 |
| host3 | eth1 | 41.863 | 49.863 | 966 | 1080 |
| host3 | eth2 | 41.863 | 49.863 | 880 | 824 |

**Cable host1 to switch2 is back**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 49.863 | 54.863 | 598 | 596 |
| host1 | eth2 | 49.863 | 54.863 | 598 | 619 |
| host2 | eth1 | 49.863 | 54.863 | 601 | 601 |
| host2 | eth2 | 49.863 | 54.863 | 619 | 602 |
| host3 | eth1 | 49.863 | 54.864 | 596 | 596 |
| host3 | eth2 | 49.863 | 54.864 | 598 | 596 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -2.54197 to 58.7005 s, switch2 -2.51217 to 58.7231 s | must\_not heartbeat timeout | pass | not logged |
| Cable host1 to switch1 down | switch1 9.06867 to 14.0945 s | must ether3 link down | pass | 2026-12-29T11:55:11.640269+00:00 switch1 interface,info ether3 link down |
| Cable host1 to switch1 back | switch1 19.0947 to 27.2328 s | must ether3 link up | pass | 2026-12-29T11:55:21.638329+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Cable host1 to switch2 down | switch2 32.233 to 37.2507 s | must ether3 link down | pass | 2026-12-29T11:55:34.240008+00:00 switch2 interface,info ether3 link down |
| Cable host1 to switch2 back | switch2 42.251 to 50.3885 s | must ether3 link up | pass | 2026-12-29T11:55:44.244624+00:00 switch2 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.249 | test | bond-member-loss started in lab small-l34 |
| -2.564 | state | lab state before the test, try 1: pass |
| -2.542 | switch1 log | script,info networka bond-member-loss start |
| -2.512 | switch2 log | script,info networka bond-member-loss start |
| -2.507 | switch log | marker 'networka bond-member-loss start' written on switch1, switch2 |
| -2.208 | state | check before the steps: pass |
| -2.208 | state | Both switches run the RouterOS version under test. pass |
| -2.208 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -2.208 | state | Both switches run with spanning tree off. pass |
| -2.208 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| -2.208 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| -2.208 | state | Both cables of every host are eligible in its LACP bond. pass |
| -2.208 | state | Both cables of every host collect and distribute. pass |
| -0.143 | state | watching host bonds on host1, host2, host3 |
| -0.143 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:4f:e5:02 |
| -0.143 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:4f:e5:02 |
| -0.142 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:4f:e5:03 |
| -0.142 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:4f:e5:03 |
| -0.141 | host3 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:4f:e5:04 |
| -0.141 | host3 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:4f:e5:04 |
| -0.120 | capture | started at host1:bond0 |
| -0.120 | capture | started at host1:eth1 |
| -0.120 | capture | started at host1:eth2 |
| -0.120 | capture | started at host2:bond0 |
| -0.120 | capture | started at host2:eth2 |
| -0.070 | capture | started at host2:eth1 |
| -0.070 | capture | started at host3:bond0 |
| -0.070 | capture | started at host3:eth1 |
| -0.070 | capture | started at host3:eth2 |
| -0.069 | capture | started at switch1:eth1 |
| -0.069 | capture | started at switch1:eth2 |
| -0.069 | capture | started at switch2:eth1 |
| -0.069 | capture | started at switch2:eth2 |
| -0.016 | host1-to-host2-via-switch2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.013 | host2-to-host3-via-switch2 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.010 | host1-to-host2-via-switch1 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.007 | host2-to-host3-via-switch1 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.004 | host1-to-host3-via-switch2 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host1-to-host3-via-switch1 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.068 | quiet window | clean |
| 4.068 | step | Baseline |
| 9.069 | step | Cable host1 to switch1 down |
| 9.092 | cable | host1:eth1 set down |
| 9.094 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 9.145 | host1-to-host2-via-switch1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 0 of 1, host1:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1, host3:eth1 0 of 1, host3:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1; lost replies seen at host1:eth1 0 of 1, host1:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, host3:eth1 0 of 1, host3:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 9.153 | host1-to-host3-via-switch1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 0 of 1, host1:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, host3:eth1 0 of 1, host3:eth2 1 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1; lost replies seen at host1:eth1 0 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, host3:eth1 1 of 1, host3:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 9.155 | switch1 log | interface,info host1 link down |
| 9.681 | switch1 log | interface,info ether3 link down |
| 9.859 | host1 eth1 | carrier yes → no, eligible yes → no; between 8.858 and 9.914 s |
| 14.094 | step | Cable host1 to switch1 is down |
| 19.095 | step | Cable host1 to switch1 back |
| 19.110 | cable | host1:eth1 set up |
| 19.113 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 3 ms |
| 19.165 | switch1 log | interface,info host1 link up |
| 19.233 | host1-to-host2-via-switch1 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.599 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 1 of 24, host1:eth2 23 of 24, host2:eth1 0 of 24, host2:eth2 23 of 24, host3:eth1 0 of 24, host3:eth2 0 of 24, switch1:eth1 0 of 24, switch2:eth1 0 of 24; lost replies seen at host1:eth1 22 of 24, host1:eth2 0 of 24, host2:eth1 23 of 24, host2:eth2 0 of 24, host3:eth1 0 of 24, host3:eth2 0 of 24, switch1:eth1 0 of 24, switch2:eth1 0 of 24 |
| 19.241 | host1-to-host3-via-switch1 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 1 of 24, host1:eth2 23 of 24, host2:eth1 0 of 24, host2:eth2 0 of 24, host3:eth1 0 of 24, host3:eth2 23 of 24, switch1:eth1 0 of 24, switch2:eth1 0 of 24; lost replies seen at host1:eth1 22 of 24, host1:eth2 0 of 24, host2:eth1 0 of 24, host2:eth2 0 of 24, host3:eth1 23 of 24, host3:eth2 0 of 24, switch1:eth1 0 of 24, switch2:eth1 0 of 24 |
| 19.679 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 19.860 | host1 eth1 | carrier no → yes; between 18.859 and 19.906 s |
| 21.860 | host1 eth1 | eligible no → yes; between 20.860 and 21.925 s |
| 27.233 | state | Cable host1 to switch1 back pass |
| 27.233 | step | Cable host1 to switch1 is back |
| 32.233 | step | Cable host1 to switch2 down |
| 32.248 | switch2 log | interface,info host1 link down |
| 32.248 | cable | host1:eth2 set down |
| 32.251 | cable | host1:eth2 down at both ends, seen at host1:eth2 after 3 ms |
| 32.281 | switch2 log | interface,info ether3 link down |
| 32.861 | host1 eth2 | carrier yes → no, eligible yes → no; between 31.861 and 32.908 s |
| 37.251 | step | Cable host1 to switch2 is down |
| 42.251 | step | Cable host1 to switch2 back |
| 42.267 | cable | host1:eth2 set up |
| 42.269 | cable | host1:eth2 up at both ends, seen at host1:eth2 after 2 ms |
| 42.285 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 42.368 | switch2 log | interface,info host1 link up |
| 42.417 | host1-to-host2-via-switch2 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.809 s, reply absent at source; lost requests seen at host1:eth1 26 of 26, host1:eth2 0 of 26, host2:eth1 26 of 26, host2:eth2 0 of 26, host3:eth1 0 of 26, host3:eth2 0 of 26, switch1:eth1 0 of 26, switch2:eth1 0 of 26; lost replies seen at host1:eth1 0 of 26, host1:eth2 24 of 26, host2:eth1 0 of 26, host2:eth2 26 of 26, host3:eth1 0 of 26, host3:eth2 0 of 26, switch1:eth1 0 of 26, switch2:eth1 0 of 26 |
| 42.433 | host1-to-host3-via-switch2 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.808 s, reply absent at source; lost requests seen at host1:eth1 26 of 26, host1:eth2 0 of 26, host2:eth1 0 of 26, host2:eth2 0 of 26, host3:eth1 26 of 26, host3:eth2 0 of 26, switch1:eth1 0 of 26, switch2:eth1 0 of 26; lost replies seen at host1:eth1 0 of 26, host1:eth2 24 of 26, host2:eth1 0 of 26, host2:eth2 0 of 26, host3:eth1 0 of 26, host3:eth2 26 of 26, switch1:eth1 0 of 26, switch2:eth1 0 of 26 |
| 42.862 | host1 eth2 | carrier no → yes; between 41.862 and 42.912 s |
| 45.862 | host1 eth2 | eligible no → yes; between 44.862 and 45.912 s |
| 50.388 | state | Cable host1 to switch2 back pass |
| 50.388 | step | Cable host1 to switch2 is back |
| 55.389 | state | host-bond sampling stopped |
| 55.389 | steps | last step ended |
| 56.291 | state | check after the steps: pass |
| 56.291 | state | Both switches run the RouterOS version under test. pass |
| 56.291 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 56.291 | state | Both switches run with spanning tree off. pass |
| 56.291 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| 56.291 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| 56.291 | state | Both cables of every host are eligible in its LACP bond. pass |
| 56.291 | state | Both cables of every host collect and distribute. pass |
| 56.291 | streams | measurement ended; captures wait for final replies |
| 58.680 | stopped | captures and streams stopped |
| 58.701 | switch1 log | script,info networka bond-member-loss end |
| 58.723 | switch2 log | script,info networka bond-member-loss end |
| 58.725 | switch log | marker 'networka bond-member-loss end' written on switch1, switch2 |
