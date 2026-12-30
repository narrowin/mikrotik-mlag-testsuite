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
| Cable host1 to switch1 down | host1:bond0 → host3:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is down | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is down | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host2:bond0 | 4 s | 25 at one ping every 100 ms | 2.49704 to 2.70501 s | pass |
| Cable host1 to switch1 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host3:bond0 | 4 s | 25 at one ping every 100 ms | 2.49884 to 2.703 s | pass |
| Cable host1 to switch1 is back | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is back | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is back | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 is back | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host2:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.208013 s | pass |
| Cable host1 to switch2 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host3:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.207998 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 is down | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 is down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 is down | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 is down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 is down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 is down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host2:bond0 | 4 s | 25 at one ping every 100 ms | 2.49543 to 2.69989 s | pass |
| Cable host1 to switch2 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host3:bond0 | 4 s | 25 at one ping every 100 ms | 2.49601 to 2.703 s | pass |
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

**forward** · 1133 received · 145024 payload bytes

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
| after the steps | 0 s | 19 | 19 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1080 received · 138240 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 down | 1 s | 101 | 101 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 back | 4 s | 163 | 110 | 53 datagrams lost at one every 50 ms, an outage of 2.6 to 2.7 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 19 | 19 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch1 · TCP · PASS

**forward** · 1133 received · 290048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 down | 1.9 s | 101 | 101 | no record late | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 back | 7.3 s | 163 | 116 | 47 records late, an outage of 2.842 to 2.892 s, within 7.3 s | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no record late | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 19 | 19 | no record late | pass |

**reverse** · 1133 received · 290048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 down | 1.9 s | 101 | 101 | no record late | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 back | 7.3 s | 163 | 111 | 52 records late, an outage of 3.089 to 3.139 s, within 7.3 s | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no record late | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 19 | 19 | no record late | pass |

### host1-host2-udp-via-switch2 · UDP · PASS

**forward** · 1133 received · 145024 payload bytes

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
| after the steps | 0 s | 19 | 19 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1080 received · 138240 payload bytes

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
| Cable host1 to switch2 back | 4 s | 163 | 111 | 52 datagrams lost at one every 50 ms, an outage of 2.55 to 2.65 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 19 | 19 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch2 · TCP · PASS

**forward** · 1133 received · 290048 payload bytes · original socket retained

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
| Cable host1 to switch2 back | 7.3 s | 163 | 115 | 48 records late, an outage of 2.864 to 2.914 s, within 7.3 s | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 19 | 19 | no record late | pass |

**reverse** · 1133 received · 290048 payload bytes · original socket retained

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
| after the steps | 0 s | 19 | 19 | no record late | pass |

### host2-host3-udp-via-switch1 · UDP · PASS

**forward** · 1133 received · 145024 payload bytes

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
| after the steps | 0 s | 19 | 19 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1133 received · 145024 payload bytes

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
| after the steps | 0 s | 19 | 19 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch1 · TCP · PASS

**forward** · 1133 received · 290048 payload bytes · original socket retained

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
| after the steps | 0 s | 19 | 19 | no record late | pass |

**reverse** · 1133 received · 290048 payload bytes · original socket retained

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
| after the steps | 0 s | 19 | 19 | no record late | pass |

### host2-host3-udp-via-switch2 · UDP · PASS

**forward** · 1133 received · 145024 payload bytes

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
| after the steps | 0 s | 19 | 19 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1133 received · 145024 payload bytes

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
| after the steps | 0 s | 19 | 19 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch2 · TCP · PASS

**forward** · 1133 received · 290048 payload bytes · original socket retained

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
| after the steps | 0 s | 19 | 19 | no record late | pass |

**reverse** · 1133 received · 290048 payload bytes · original socket retained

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
| after the steps | 0 s | 19 | 19 | no record late | pass |

### host1-host3-udp-via-switch1 · UDP · PASS

**forward** · 1133 received · 145024 payload bytes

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
| after the steps | 0 s | 19 | 19 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1080 received · 138240 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 down | 1 s | 101 | 101 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 back | 4 s | 163 | 110 | 53 datagrams lost at one every 50 ms, an outage of 2.6 to 2.7 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 19 | 19 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch1 · TCP · PASS

**forward** · 1133 received · 290048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 down | 1.9 s | 101 | 101 | no record late | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 back | 7.3 s | 163 | 115 | 48 records late, an outage of 2.861 to 2.911 s, within 7.3 s | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no record late | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 19 | 19 | no record late | pass |

**reverse** · 1133 received · 290048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 down | 1.9 s | 101 | 101 | no record late | pass |
| Cable host1 to switch1 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch1 back | 7.3 s | 163 | 110 | 53 records late, an outage of 3.109 to 3.159 s, within 7.3 s | pass |
| Cable host1 to switch1 is back | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 is down | 0 s | 100 | 100 | no record late | pass |
| Cable host1 to switch2 back | 0 s | 163 | 163 | no record late | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 19 | 19 | no record late | pass |

### host1-host3-udp-via-switch2 · UDP · PASS

**forward** · 1133 received · 145024 payload bytes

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
| after the steps | 0 s | 19 | 19 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1080 received · 138240 payload bytes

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
| Cable host1 to switch2 back | 4 s | 163 | 111 | 52 datagrams lost at one every 50 ms, an outage of 2.55 to 2.65 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 19 | 19 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch2 · TCP · PASS

**forward** · 1133 received · 290048 payload bytes · original socket retained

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
| Cable host1 to switch2 back | 7.3 s | 163 | 115 | 48 records late, an outage of 2.861 to 2.911 s, within 7.3 s | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 19 | 19 | no record late | pass |

**reverse** · 1133 received · 290048 payload bytes · original socket retained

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
| Cable host1 to switch2 back | 7.3 s | 163 | 110 | 53 records late, an outage of 3.114 to 3.164 s, within 7.3 s | pass |
| Cable host1 to switch2 is back | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 19 | 19 | no record late | pass |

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
- host1-to-host2-via-switch1 requests at host1:eth2 · 49 of 49 delivered pings.
- host1-to-host2-via-switch1 requests at host2:eth2 · 49 of 49 delivered pings.
- host1-to-host2-via-switch1 replies at host2:eth1 · 49 of 49 delivered pings.
- host1-to-host2-via-switch1 replies at switch1:eth1 · 49 of 49 delivered pings.
- host1-to-host2-via-switch1 replies at host1:eth2 · 49 of 49 delivered pings.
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
- host1-to-host3-via-switch1 requests at host1:eth1 · 49 of 49 delivered pings.
- host1-to-host3-via-switch1 requests at host3:eth1 · 49 of 49 delivered pings.
- host1-to-host3-via-switch1 replies at host3:eth1 · 49 of 49 delivered pings.
- host1-to-host3-via-switch1 replies at host1:eth1 · 49 of 49 delivered pings.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 280 frames (140 from 52:54:00:86:0f:01, 140 from 52:54:00:e4:04:01), most in 10 s: 56, from 28.5057 s (Cable host1 to switch1 is back), most in 1 s: 12 · pass.
- switch2:eth1 · 280 frames (140 from 52:54:00:86:0f:01, 140 from 52:54:00:e4:04:01), most in 10 s: 56, from 28.5057 s (Cable host1 to switch1 is back), most in 1 s: 12 · pass.

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 56 samples, 0 unreachable, longest interval 1.00026 s.
- host2 · 56 samples, 0 unreachable, longest interval 1.00022 s.
- host3 · 56 samples, 0 unreachable, longest interval 1.00051 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.155 | 3.845 | 566 | 404 |
| host1 | eth2 | -0.155 | 3.845 | 485 | 487 |
| host2 | eth1 | -0.154 | 3.846 | 482 | 485 |
| host2 | eth2 | -0.154 | 3.846 | 403 | 562 |
| host3 | eth1 | -0.154 | 3.847 | 404 | 566 |
| host3 | eth2 | -0.154 | 3.847 | 565 | 403 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.845 | 8.846 | 699 | 498 |
| host1 | eth2 | 3.845 | 8.846 | 599 | 600 |
| host2 | eth1 | 3.846 | 8.847 | 598 | 599 |
| host2 | eth2 | 3.846 | 8.847 | 501 | 700 |
| host3 | eth1 | 3.847 | 8.847 | 500 | 701 |
| host3 | eth2 | 3.847 | 8.847 | 701 | 501 |

**Cable host1 to switch1 down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 8.846 | 13.846 | 45 | 32 |
| host1 | eth2 | 8.846 | 13.846 | 1253 | 1068 |
| host2 | eth1 | 8.847 | 13.847 | 599 | 274 |
| host2 | eth2 | 8.847 | 13.847 | 502 | 1021 |
| host3 | eth1 | 8.847 | 13.848 | 497 | 371 |
| host3 | eth2 | 8.847 | 13.848 | 696 | 822 |

**Cable host1 to switch1 is down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 13.846 | 18.847 | 0 | 0 |
| host1 | eth2 | 13.846 | 18.847 | 1292 | 1092 |
| host2 | eth1 | 13.847 | 18.848 | 601 | 252 |
| host2 | eth2 | 13.847 | 18.848 | 501 | 1048 |
| host3 | eth1 | 13.848 | 18.848 | 503 | 354 |
| host3 | eth2 | 13.848 | 18.848 | 703 | 852 |

**Cable host1 to switch1 back**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 18.847 | 26.848 | 687 | 687 |
| host1 | eth2 | 18.847 | 26.848 | 1203 | 1018 |
| host2 | eth1 | 18.848 | 26.848 | 930 | 744 |
| host2 | eth2 | 18.848 | 26.848 | 809 | 1246 |
| host3 | eth1 | 18.848 | 26.849 | 768 | 903 |
| host3 | eth2 | 18.848 | 26.849 | 1124 | 921 |

**Cable host1 to switch1 is back**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 26.848 | 31.848 | 702 | 507 |
| host1 | eth2 | 26.848 | 31.848 | 601 | 607 |
| host2 | eth1 | 26.848 | 31.849 | 604 | 610 |
| host2 | eth2 | 26.848 | 31.849 | 502 | 707 |
| host3 | eth1 | 26.849 | 31.849 | 498 | 702 |
| host3 | eth2 | 26.849 | 31.849 | 699 | 505 |

**Cable host1 to switch2 down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 31.848 | 36.849 | 1247 | 1040 |
| host1 | eth2 | 31.848 | 36.849 | 56 | 55 |
| host2 | eth1 | 31.849 | 36.849 | 601 | 918 |
| host2 | eth2 | 31.849 | 36.849 | 504 | 386 |
| host3 | eth1 | 31.849 | 36.850 | 501 | 924 |
| host3 | eth2 | 31.849 | 36.850 | 700 | 277 |

**Cable host1 to switch2 is down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 36.849 | 41.849 | 1289 | 1090 |
| host1 | eth2 | 36.849 | 41.849 | 0 | 0 |
| host2 | eth1 | 36.849 | 41.850 | 601 | 949 |
| host2 | eth2 | 36.849 | 41.850 | 500 | 351 |
| host3 | eth1 | 36.850 | 41.850 | 501 | 949 |
| host3 | eth2 | 36.850 | 41.850 | 702 | 252 |

**Cable host1 to switch2 back**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 41.849 | 49.850 | 1367 | 873 |
| host1 | eth2 | 41.849 | 49.850 | 590 | 774 |
| host2 | eth1 | 41.850 | 49.851 | 959 | 1081 |
| host2 | eth2 | 41.850 | 49.851 | 771 | 896 |
| host3 | eth1 | 41.850 | 49.851 | 806 | 1242 |
| host3 | eth2 | 41.850 | 49.851 | 1036 | 652 |

**Cable host1 to switch2 is back**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 49.850 | 54.850 | 695 | 497 |
| host1 | eth2 | 49.850 | 54.850 | 595 | 596 |
| host2 | eth1 | 49.851 | 54.851 | 603 | 602 |
| host2 | eth2 | 49.851 | 54.851 | 503 | 703 |
| host3 | eth1 | 49.851 | 54.852 | 499 | 700 |
| host3 | eth2 | 49.851 | 54.852 | 697 | 498 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -3.06613 to 58.9165 s, switch2 -3.02666 to 58.9443 s | must\_not heartbeat timeout | pass | not logged |
| Cable host1 to switch1 down | switch1 9.18806 to 14.223 s | must ether3 link down | pass | 2026-12-29T11:18:43.072228+00:00 switch1 interface,info ether3 link down |
| Cable host1 to switch1 back | switch1 19.2232 to 27.3611 s | must ether3 link up | pass | 2026-12-29T11:18:53.072104+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Cable host1 to switch2 down | switch2 32.3613 to 37.3852 s | must ether3 link down | pass | 2026-12-29T11:19:06.531320+00:00 switch2 interface,info ether3 link down |
| Cable host1 to switch2 back | switch2 42.3855 to 50.5398 s | must ether3 link up | pass | 2026-12-29T11:19:16.530141+00:00 switch2 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.819 | test | bond-member-loss started in lab small-l34 |
| -3.099 | state | lab state before the test, try 1: pass |
| -3.066 | switch1 log | script,info networka bond-member-loss start |
| -3.027 | switch2 log | script,info networka bond-member-loss start |
| -3.022 | switch log | marker 'networka bond-member-loss start' written on switch1, switch2 |
| -2.725 | state | check before the steps: pass |
| -2.725 | state | Both switches run the RouterOS version under test. pass |
| -2.725 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -2.725 | state | Both switches run with spanning tree off. pass |
| -2.725 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| -2.725 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| -2.725 | state | Both cables of every host are eligible in its LACP bond. pass |
| -2.725 | state | Both cables of every host collect and distribute. pass |
| -0.156 | state | watching host bonds on host1, host2, host3 |
| -0.155 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:86:0f:02 |
| -0.155 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:86:0f:02 |
| -0.154 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:86:0f:03 |
| -0.154 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:86:0f:03 |
| -0.154 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:86:0f:04 |
| -0.154 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:86:0f:04 |
| -0.127 | capture | started at host1:bond0 |
| -0.127 | capture | started at host1:eth1 |
| -0.127 | capture | started at host1:eth2 |
| -0.127 | capture | started at host2:bond0 |
| -0.126 | capture | started at host2:eth1 |
| -0.126 | capture | started at host3:bond0 |
| -0.076 | capture | started at host2:eth2 |
| -0.076 | capture | started at host3:eth1 |
| -0.075 | capture | started at host3:eth2 |
| -0.075 | capture | started at switch1:eth1 |
| -0.075 | capture | started at switch1:eth2 |
| -0.075 | capture | started at switch2:eth1 |
| -0.075 | capture | started at switch2:eth2 |
| -0.021 | host1-to-host2-via-switch2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.018 | host2-to-host3-via-switch2 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.014 | host1-to-host2-via-switch1 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.011 | host2-to-host3-via-switch1 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.007 | host1-to-host3-via-switch2 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.003 | host1-to-host3-via-switch1 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.188 | quiet window | clean |
| 4.188 | step | Baseline |
| 9.188 | step | Cable host1 to switch1 down |
| 9.219 | cable | host1:eth1 set down |
| 9.223 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 3 ms |
| 9.224 | switch1 log | interface,info host1 link down |
| 9.630 | switch1 log | interface,info ether3 link down |
| 9.846 | host1 eth1 | carrier yes → no, eligible yes → no; between 8.845 and 9.901 s |
| 14.223 | step | Cable host1 to switch1 is down |
| 19.223 | step | Cable host1 to switch1 back |
| 19.242 | cable | host1:eth1 set up |
| 19.245 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 3 ms |
| 19.344 | switch1 log | interface,info host1 link up |
| 19.415 | host1-to-host2-via-switch1 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.497 to 2.705 s, reply absent at source; lost requests seen at host1:eth1 0 of 25, host1:eth2 25 of 25, host2:eth1 0 of 25, host2:eth2 25 of 25, host3:eth1 0 of 25, host3:eth2 0 of 25, switch1:eth1 0 of 25, switch2:eth1 0 of 25; lost replies seen at host1:eth1 24 of 25, host1:eth2 0 of 25, host2:eth1 25 of 25, host2:eth2 0 of 25, host3:eth1 0 of 25, host3:eth2 0 of 25, switch1:eth1 0 of 25, switch2:eth1 0 of 25 |
| 19.445 | host1-to-host3-via-switch1 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.499 to 2.703 s, reply absent at source; lost requests seen at host1:eth1 0 of 25, host1:eth2 25 of 25, host2:eth1 0 of 25, host2:eth2 0 of 25, host3:eth1 0 of 25, host3:eth2 25 of 25, switch1:eth1 0 of 25, switch2:eth1 0 of 25; lost replies seen at host1:eth1 24 of 25, host1:eth2 0 of 25, host2:eth1 0 of 25, host2:eth2 0 of 25, host3:eth1 25 of 25, host3:eth2 0 of 25, switch1:eth1 0 of 25, switch2:eth1 0 of 25 |
| 19.630 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 19.847 | host1 eth1 | carrier no → yes; between 18.846 and 19.897 s |
| 22.847 | host1 eth1 | eligible no → yes; between 21.846 and 22.903 s |
| 27.361 | state | Cable host1 to switch1 back pass |
| 27.361 | step | Cable host1 to switch1 is back |
| 32.361 | step | Cable host1 to switch2 down |
| 32.382 | cable | host1:eth2 set down |
| 32.385 | cable | host1:eth2 down at both ends, seen at host1:eth2 after 3 ms |
| 32.431 | host1-to-host2-via-switch2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, host3:eth1 0 of 1, host3:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1; lost replies seen at host1:eth1 0 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1, host3:eth1 0 of 1, host3:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 32.431 | host1-to-host3-via-switch2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, host3:eth1 1 of 1, host3:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1; lost replies seen at host1:eth1 0 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, host3:eth1 0 of 1, host3:eth2 1 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 32.442 | switch2 log | interface,info host1 link down |
| 32.848 | host1 eth2 | carrier yes → no, eligible yes → no; between 31.848 and 32.903 s |
| 33.089 | switch2 log | interface,info ether3 link down |
| 37.385 | step | Cable host1 to switch2 is down |
| 42.385 | step | Cable host1 to switch2 back |
| 42.406 | cable | host1:eth2 set up |
| 42.409 | cable | host1:eth2 up at both ends, seen at host1:eth2 after 3 ms |
| 42.452 | switch2 log | interface,info host1 link up |
| 42.496 | host1-to-host2-via-switch2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.495 to 2.7 s, reply absent at source; lost requests seen at host1:eth1 25 of 25, host1:eth2 0 of 25, host2:eth1 25 of 25, host2:eth2 0 of 25, host3:eth1 0 of 25, host3:eth2 0 of 25, switch1:eth1 0 of 25, switch2:eth1 0 of 25; lost replies seen at host1:eth1 0 of 25, host1:eth2 24 of 25, host2:eth1 0 of 25, host2:eth2 25 of 25, host3:eth1 0 of 25, host3:eth2 0 of 25, switch1:eth1 0 of 25, switch2:eth1 0 of 25 |
| 42.511 | host1-to-host3-via-switch2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.703 s, reply absent at source; lost requests seen at host1:eth1 25 of 25, host1:eth2 0 of 25, host2:eth1 0 of 25, host2:eth2 0 of 25, host3:eth1 25 of 25, host3:eth2 0 of 25, switch1:eth1 0 of 25, switch2:eth1 0 of 25; lost replies seen at host1:eth1 0 of 25, host1:eth2 24 of 25, host2:eth1 0 of 25, host2:eth2 0 of 25, host3:eth1 0 of 25, host3:eth2 25 of 25, switch1:eth1 0 of 25, switch2:eth1 0 of 25 |
| 42.849 | host1 eth2 | carrier no → yes; between 41.848 and 42.914 s |
| 43.088 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 45.849 | host1 eth2 | eligible no → yes; between 44.849 and 45.915 s |
| 50.540 | state | Cable host1 to switch2 back pass |
| 50.540 | step | Cable host1 to switch2 is back |
| 55.540 | state | host-bond sampling stopped |
| 55.541 | steps | last step ended |
| 56.457 | state | check after the steps: pass |
| 56.457 | state | Both switches run the RouterOS version under test. pass |
| 56.457 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 56.457 | state | Both switches run with spanning tree off. pass |
| 56.457 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| 56.457 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| 56.457 | state | Both cables of every host are eligible in its LACP bond. pass |
| 56.457 | state | Both cables of every host collect and distribute. pass |
| 56.457 | streams | measurement ended; captures wait for final replies |
| 58.895 | stopped | captures and streams stopped |
| 58.917 | switch1 log | script,info networka bond-member-loss end |
| 58.944 | switch2 log | script,info networka bond-member-loss end |
| 58.946 | switch log | marker 'networka bond-member-loss end' written on switch1, switch2 |
