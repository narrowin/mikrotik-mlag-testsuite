# FAIL — primary-reboot

Reboot the MLAG primary switch1 with ping, UDP and TCP on both cables of every host. Prove the stream paths first, verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

- Step Reboot switch1 is fail.
- Transport stream host1-host2-udp-via-switch1: forward, Reboot switch1: 159 datagrams lost at one every 50 ms, an outage of 5.05 to 5.15 s, above 4 s; reverse, Reboot switch1: 159 datagrams lost at one every 50 ms, an outage of 5.05 to 5.15 s, above 4 s.
- Transport stream host2-host3-udp-via-switch1: forward, Reboot switch1: 158 datagrams lost at one every 50 ms, an outage of 5.05 to 5.15 s, above 4 s; reverse, Reboot switch1: 161 datagrams lost at one every 50 ms, an outage of 5.1 to 5.2 s, above 4 s.
- Transport stream host2-host3-tcp-via-switch1: forward, Reboot switch1: 209 records late, an outage of 7.541 to 7.591 s, above 7.3 s.
- Transport stream host1-host3-udp-via-switch1: forward, Reboot switch1: 159 datagrams lost at one every 50 ms, an outage of 5.05 to 5.15 s, above 4 s; reverse, Reboot switch1: 161 datagrams lost at one every 50 ms, an outage of 5.1 to 5.2 s, above 4 s.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:bond0 → host2:bond0 | 4 s | 76 at one ping every 100 ms | 4.992 to 5.20001 s | fail |
| Reboot switch1 | host2:bond0 → host3:bond0 | 4 s | 77 at one ping every 100 ms | 4.99101 to 5.199 s | fail |
| Reboot switch1 | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:bond0 → host3:bond0 | 4 s | 77 at one ping every 100 ms | 4.992 to 5.19901 s | fail |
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

- Uptime before dispatch was 59 s. The switch reported 6 s at +9.17719 s.
- Full lab state was pass at +16.8487 s, against a 120 s limit.

## Transport streams

### host1-host2-udp-via-switch1 · UDP · FAIL

forward, Reboot switch1: 159 datagrams lost at one every 50 ms, an outage of 5.05 to 5.15 s, above 4 s; reverse, Reboot switch1: 159 datagrams lost at one every 50 ms, an outage of 5.05 to 5.15 s, above 4 s

**forward** · 724 received · 92672 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 4 s | 579 | 420 | 159 datagrams lost at one every 50 ms, an outage of 5.05 to 5.15 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 724 received · 92672 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 4 s | 579 | 420 | 159 datagrams lost at one every 50 ms, an outage of 5.05 to 5.15 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch1 · TCP · PASS

**forward** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 7.3 s | 579 | 402 | 177 records late, an outage of 6.655 to 6.705 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 7.3 s | 579 | 408 | 171 records late, an outage of 6.39 to 6.44 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host2-udp-via-switch2 · UDP · PASS

**forward** · 883 received · 113024 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 0 s | 579 | 579 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 883 received · 113024 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 0 s | 579 | 579 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch2 · TCP · PASS

**forward** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 0 s | 579 | 579 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 0 s | 579 | 579 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch1 · UDP · FAIL

forward, Reboot switch1: 158 datagrams lost at one every 50 ms, an outage of 5.05 to 5.15 s, above 4 s; reverse, Reboot switch1: 161 datagrams lost at one every 50 ms, an outage of 5.1 to 5.2 s, above 4 s

**forward** · 725 received · 92800 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 4 s | 579 | 421 | 158 datagrams lost at one every 50 ms, an outage of 5.05 to 5.15 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 722 received · 92416 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 4 s | 579 | 418 | 161 datagrams lost at one every 50 ms, an outage of 5.1 to 5.2 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch1 · TCP · FAIL

forward, Reboot switch1: 209 records late, an outage of 7.541 to 7.591 s, above 7.3 s

**forward** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 7.3 s | 579 | 370 | 209 records late, an outage of 7.541 to 7.591 s, above 7.3 s | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 7.3 s | 579 | 395 | 184 records late, an outage of 6.883 to 6.933 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch2 · UDP · PASS

**forward** · 883 received · 113024 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 0 s | 579 | 579 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 883 received · 113024 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 0 s | 579 | 579 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch2 · TCP · PASS

**forward** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 0 s | 579 | 579 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 0 s | 579 | 579 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch1 · UDP · FAIL

forward, Reboot switch1: 159 datagrams lost at one every 50 ms, an outage of 5.05 to 5.15 s, above 4 s; reverse, Reboot switch1: 161 datagrams lost at one every 50 ms, an outage of 5.1 to 5.2 s, above 4 s

**forward** · 724 received · 92672 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 4 s | 579 | 420 | 159 datagrams lost at one every 50 ms, an outage of 5.05 to 5.15 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 722 received · 92416 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 4 s | 579 | 418 | 161 datagrams lost at one every 50 ms, an outage of 5.1 to 5.2 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch1 · TCP · PASS

**forward** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 7.3 s | 579 | 408 | 171 records late, an outage of 6.392 to 6.442 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 7.3 s | 579 | 408 | 171 records late, an outage of 6.377 to 6.427 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch2 · UDP · PASS

**forward** · 883 received · 113024 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 0 s | 579 | 579 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 883 received · 113024 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 0 s | 579 | 579 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch2 · TCP · PASS

**forward** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 0 s | 579 | 579 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 0 s | 579 | 579 | no record late | pass |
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
- switch1:eth1 · 191 frames (93 from 52:54:00:25:fc:01, 98 from 52:54:00:62:5f:01), most in 10 s: 67, from 23.2899 s (Reboot switch1), most in 1 s: 31 · pass.
- switch2:eth1 · 191 frames (93 from 52:54:00:25:fc:01, 98 from 52:54:00:62:5f:01), most in 10 s: 67, from 23.2899 s (Reboot switch1), most in 1 s: 31 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 38 samples, 2 unreachable, longest interval 5.99999 s.
- switch2 · 44 samples, 0 unreachable, longest interval 1.00019 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: switch2 connecting at 9.845 s; first unreachable sample: switch1 at 9.845 s; traffic back: host1-to-host2-via-switch2 no outage, host2-to-host3-via-switch2 no outage, host1-to-host2-via-switch1 at 24.209 s, host2-to-host3-via-switch1 at 24.217 s, host1-to-host3-via-switch2 no outage, host1-to-host3-via-switch1 at 24.225 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.156 | 3.845 | 194 | 137 |
| switch1 | ether2 | -0.156 | 3.845 | 26 | 26 |
| switch1 | ether3 | -0.156 | 3.845 | 418 | 575 |
| switch1 | ether4 | -0.156 | 3.845 | 497 | 414 |
| switch1 | ether5 | -0.156 | 3.845 | 498 | 412 |
| switch1 | bridge | -0.156 | 3.845 | 0 | 3 |
| switch1 | host1 | -0.156 | 3.845 | 418 | 575 |
| switch1 | host2 | -0.156 | 3.845 | 497 | 414 |
| switch1 | host3 | -0.156 | 3.845 | 498 | 412 |
| switch1 | lo | -0.156 | 3.845 | 1 | 1 |
| switch1 | mgmt | -0.156 | 3.845 | 196 | 135 |
| switch2 | ether1 | -0.155 | 3.845 | 198 | 144 |
| switch2 | ether2 | -0.155 | 3.845 | 26 | 26 |
| switch2 | ether3 | -0.155 | 3.845 | 419 | 572 |
| switch2 | ether4 | -0.155 | 3.845 | 498 | 494 |
| switch2 | ether5 | -0.155 | 3.845 | 578 | 411 |
| switch2 | bridge | -0.155 | 3.845 | 0 | 3 |
| switch2 | host1 | -0.155 | 3.845 | 419 | 572 |
| switch2 | host2 | -0.155 | 3.845 | 498 | 494 |
| switch2 | host3 | -0.155 | 3.845 | 578 | 411 |
| switch2 | lo | -0.155 | 3.845 | 1 | 1 |
| switch2 | mgmt | -0.155 | 3.845 | 200 | 143 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.845 | 8.845 | 48 | 31 |
| switch1 | ether2 | 3.845 | 8.845 | 13 | 14 |
| switch1 | ether3 | 3.845 | 8.845 | 499 | 699 |
| switch1 | ether4 | 3.845 | 8.845 | 601 | 499 |
| switch1 | ether5 | 3.845 | 8.845 | 601 | 500 |
| switch1 | host1 | 3.845 | 8.845 | 499 | 699 |
| switch1 | host2 | 3.845 | 8.845 | 601 | 499 |
| switch1 | host3 | 3.845 | 8.845 | 601 | 500 |
| switch1 | mgmt | 3.845 | 8.845 | 48 | 31 |
| switch2 | ether1 | 3.845 | 8.845 | 49 | 36 |
| switch2 | ether2 | 3.845 | 8.845 | 14 | 13 |
| switch2 | ether3 | 3.845 | 8.845 | 502 | 700 |
| switch2 | ether4 | 3.845 | 8.845 | 601 | 602 |
| switch2 | ether5 | 3.845 | 8.845 | 702 | 501 |
| switch2 | host1 | 3.845 | 8.845 | 502 | 700 |
| switch2 | host2 | 3.845 | 8.845 | 601 | 602 |
| switch2 | host3 | 3.845 | 8.845 | 702 | 501 |
| switch2 | mgmt | 3.845 | 8.845 | 49 | 36 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 8.845 | 37.845 | 361 | 259 |
| switch1 | ether2 | 8.845 | 37.845 | 62 | 52 |
| switch1 | ether3 | 8.845 | 37.845 | 1352 | 2150 |
| switch1 | ether4 | 8.845 | 37.845 | 1572 | 1651 |
| switch1 | ether5 | 8.845 | 37.845 | 1578 | 1572 |
| switch1 | bridge | 8.845 | 37.845 | 10 | 5 |
| switch1 | host1 | 8.845 | 37.845 | 1352 | 2150 |
| switch1 | host2 | 8.845 | 37.845 | 1572 | 1651 |
| switch1 | host3 | 8.845 | 37.845 | 1578 | 1572 |
| switch1 | lo | 8.845 | 37.845 | 1 | 1 |
| switch1 | mgmt | 8.845 | 37.845 | 332 | 236 |
| switch2 | ether1 | 8.845 | 37.845 | 334 | 254 |
| switch2 | ether2 | 8.845 | 37.845 | 61 | 74 |
| switch2 | ether3 | 8.845 | 37.845 | 3634 | 5052 |
| switch2 | ether4 | 8.845 | 37.845 | 4349 | 4229 |
| switch2 | ether5 | 8.845 | 37.845 | 4914 | 3633 |
| switch2 | bridge | 8.845 | 37.845 | 4 | 12 |
| switch2 | host1 | 8.845 | 37.845 | 3634 | 5052 |
| switch2 | host2 | 8.845 | 37.845 | 4349 | 4229 |
| switch2 | host3 | 8.845 | 37.845 | 4914 | 3633 |
| switch2 | lo | 8.845 | 37.845 | 1 | 1 |
| switch2 | mgmt | 8.845 | 37.845 | 336 | 253 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 37.845 | 42.845 | 46 | 32 |
| switch1 | ether2 | 37.845 | 42.845 | 12 | 12 |
| switch1 | ether3 | 37.845 | 42.845 | 516 | 701 |
| switch1 | ether4 | 37.845 | 42.845 | 601 | 516 |
| switch1 | ether5 | 37.845 | 42.845 | 601 | 501 |
| switch1 | host1 | 37.845 | 42.845 | 516 | 701 |
| switch1 | host2 | 37.845 | 42.845 | 601 | 516 |
| switch1 | host3 | 37.845 | 42.845 | 601 | 501 |
| switch1 | mgmt | 37.845 | 42.845 | 46 | 32 |
| switch2 | ether1 | 37.845 | 42.845 | 48 | 33 |
| switch2 | ether2 | 37.845 | 42.845 | 12 | 12 |
| switch2 | ether3 | 37.845 | 42.845 | 506 | 702 |
| switch2 | ether4 | 37.845 | 42.845 | 601 | 604 |
| switch2 | ether5 | 37.845 | 42.845 | 701 | 502 |
| switch2 | host1 | 37.845 | 42.845 | 506 | 702 |
| switch2 | host2 | 37.845 | 42.845 | 601 | 604 |
| switch2 | host3 | 37.845 | 42.845 | 701 | 502 |
| switch2 | mgmt | 37.845 | 42.845 | 48 | 33 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 44 samples, 0 unreachable, longest interval 1.00041 s.
- host2 · 44 samples, 0 unreachable, longest interval 1.00103 s.
- host3 · 44 samples, 0 unreachable, longest interval 1.00068 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.154 | 3.847 | 566 | 407 |
| host1 | eth2 | -0.154 | 3.847 | 566 | 402 |
| host2 | eth1 | -0.150 | 3.851 | 403 | 479 |
| host2 | eth2 | -0.150 | 3.851 | 479 | 479 |
| host3 | eth1 | -0.147 | 3.854 | 397 | 477 |
| host3 | eth2 | -0.147 | 3.854 | 398 | 557 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.847 | 8.847 | 695 | 497 |
| host1 | eth2 | 3.847 | 8.847 | 694 | 500 |
| host2 | eth1 | 3.851 | 8.852 | 501 | 602 |
| host2 | eth2 | 3.851 | 8.852 | 601 | 601 |
| host3 | eth1 | 3.854 | 8.855 | 503 | 606 |
| host3 | eth2 | 3.854 | 8.855 | 505 | 705 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 8.847 | 37.851 | 2469 | 1473 |
| host1 | eth2 | 8.847 | 37.851 | 5059 | 3651 |
| host2 | eth1 | 8.852 | 37.855 | 1913 | 1710 |
| host2 | eth2 | 8.852 | 37.855 | 4234 | 4364 |
| host3 | eth1 | 8.855 | 37.857 | 1801 | 1703 |
| host3 | eth2 | 8.855 | 37.857 | 3632 | 4923 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 37.851 | 42.852 | 701 | 515 |
| host1 | eth2 | 37.851 | 42.852 | 701 | 506 |
| host2 | eth1 | 37.855 | 42.856 | 514 | 600 |
| host2 | eth2 | 37.855 | 42.856 | 604 | 600 |
| host3 | eth1 | 37.857 | 42.857 | 501 | 600 |
| host3 | eth2 | 37.857 | 42.857 | 501 | 701 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -3.06156 to 46.4098 s, switch2 -3.0244 to 46.4329 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.831 | test | primary-reboot started in lab small-l34 |
| -3.087 | state | lab state before the test, try 1: pass |
| -3.062 | switch1 log | script,info networka primary-reboot start |
| -3.024 | switch2 log | script,info networka primary-reboot start |
| -3.016 | switch log | marker 'networka primary-reboot start' written on switch1, switch2 |
| -2.723 | state | check before the steps: pass |
| -2.723 | state | Both switches run the RouterOS version under test. pass |
| -2.723 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -2.723 | state | Both switches run with spanning tree off. pass |
| -2.723 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| -2.723 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| -2.723 | state | Both cables of every host are eligible in its LACP bond. pass |
| -2.723 | state | Both cables of every host collect and distribute. pass |
| -0.157 | state | watching MLAG state on switch1, switch2 |
| -0.156 | state | watching host bonds on host1, host2, host3 |
| -0.156 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.155 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.154 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:62:5f:02 |
| -0.154 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:62:5f:02 |
| -0.150 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:62:5f:03 |
| -0.150 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:62:5f:03 |
| -0.147 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:62:5f:04 |
| -0.147 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:62:5f:04 |
| -0.080 | capture | started at host1:bond0 |
| -0.080 | capture | started at host1:eth1 |
| -0.079 | capture | started at host1:eth2 |
| -0.079 | capture | started at host2:bond0 |
| -0.079 | capture | started at host2:eth1 |
| -0.079 | capture | started at host2:eth2 |
| -0.079 | capture | started at host3:bond0 |
| -0.079 | capture | started at host3:eth1 |
| -0.079 | capture | started at host3:eth2 |
| -0.079 | capture | started at switch1:eth1 |
| -0.079 | capture | started at switch2:eth1 |
| -0.024 | host1-to-host2-via-switch2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.020 | host2-to-host3-via-switch2 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.016 | host1-to-host2-via-switch1 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.013 | host2-to-host3-via-switch1 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.009 | host1-to-host3-via-switch2 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.003 | host1-to-host3-via-switch1 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.114 | quiet window | clean |
| 4.114 | step | Baseline |
| 9.114 | step | Reboot switch1 |
| 9.220 | reboot | dispatching the reboot to switch1 |
| 9.253 | reboot | switch1 command returned: accepted |
| 9.254 | switch2 log | bridge,warning "bridge" peer rebooted |
| 9.254 | switch2 log | bridge,warning "bridge" peer link down |
| 9.255 | switch1 log | bridge,warning "bridge" peer disconnected |
| 9.255 | switch1 log | bridge,warning "bridge" peer link down |
| 9.441 | host1-to-host2-via-switch1 | 27 pings lost at one ping every 100 ms, traffic stopped for 2.704 to 2.913 s, request absent at destination; lost requests seen at host1:eth1 27 of 27, host1:eth2 0 of 27, host2:eth1 0 of 27, host2:eth2 0 of 27, host3:eth1 0 of 27, host3:eth2 0 of 27, switch2:eth1 0 of 27 |
| 9.449 | host2-to-host3-via-switch1 | 28 pings lost at one ping every 100 ms, traffic stopped for 2.808 to 3.016 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 0 of 28, host1:eth2 0 of 28, host2:eth1 27 of 28, host2:eth2 1 of 28, host3:eth1 0 of 28, host3:eth2 1 of 28, switch2:eth1 0 of 28; lost replies seen at host1:eth1 0 of 28, host1:eth2 0 of 28, host2:eth1 0 of 28, host2:eth2 0 of 28, host3:eth1 1 of 28, host3:eth2 0 of 28, switch2:eth1 0 of 28 |
| 9.458 | host1-to-host3-via-switch1 | 28 pings lost at one ping every 100 ms, traffic stopped for 2.807 to 3.016 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 27 of 28, host1:eth2 1 of 28, host2:eth1 0 of 28, host2:eth2 0 of 28, host3:eth1 0 of 28, host3:eth2 1 of 28, switch2:eth1 0 of 28; lost replies seen at host1:eth1 0 of 28, host1:eth2 0 of 28, host2:eth1 0 of 28, host2:eth2 0 of 28, host3:eth1 1 of 28, host3:eth2 0 of 28, switch2:eth1 0 of 28 |
| 9.845 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 9.845 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 12.847 | host1 eth1 | eligible yes → no; between 11.847 and 12.912 s |
| 12.852 | host2 eth1 | eligible yes → no; between 11.851 and 12.899 s |
| 12.855 | host3 eth1 | eligible yes → no; between 11.854 and 12.903 s |
| 15.848 | host1 eth1 | aggregator 1 → 2, partner system 52:54:00:62:5f:02 → 00:00:00:00:00:00; between 14.847 and 15.898 s |
| 15.852 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:62:5f:03 → 00:00:00:00:00:00; between 14.852 and 15.901 s |
| 15.855 | host3 eth1 | aggregator 1 → 2, partner system 52:54:00:62:5f:04 → 00:00:00:00:00:00; between 14.855 and 15.901 s |
| 16.845 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 16.848 | host1 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:62:5f:02; between 15.847 and 16.904 s |
| 16.852 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:62:5f:03; between 15.852 and 16.917 s |
| 16.855 | host3 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:62:5f:04; between 15.855 and 16.920 s |
| 17.575 | switch1 log | interface,info lo link up |
| 17.575 | switch1 log | interface,info mgmt link up |
| 17.575 | switch1 log | interface,info host1 link up |
| 17.575 | switch1 log | interface,info host2 link up |
| 17.575 | switch1 log | interface,info host3 link up |
| 19.217 | host1-to-host2-via-switch1 | 49 pings lost at one ping every 100 ms, traffic stopped for 4.992 to 5.2 s, request absent at destination; lost requests seen at host1:eth1 49 of 49, host1:eth2 0 of 49, host2:eth1 0 of 49, host2:eth2 0 of 49, host3:eth1 0 of 49, host3:eth2 0 of 49, switch2:eth1 0 of 49 |
| 19.226 | host2-to-host3-via-switch1 | 49 pings lost at one ping every 100 ms, traffic stopped for 4.991 to 5.199 s, request absent at destination; lost requests seen at host1:eth1 0 of 49, host1:eth2 0 of 49, host2:eth1 49 of 49, host2:eth2 0 of 49, host3:eth1 0 of 49, host3:eth2 0 of 49, switch2:eth1 0 of 49 |
| 19.233 | host1-to-host3-via-switch1 | 49 pings lost at one ping every 100 ms, traffic stopped for 4.992 to 5.199 s, request absent at destination; lost requests seen at host1:eth1 49 of 49, host1:eth2 0 of 49, host2:eth1 0 of 49, host2:eth2 0 of 49, host3:eth1 0 of 49, host3:eth2 0 of 49, switch2:eth1 0 of 49 |
| 19.703 | recovery | full lab state after reboot of switch1: fail |
| 22.291 | switch1 log | bridge,warning "bridge" peer link down |
| 24.256 | switch1 log | interface,info host1 link down |
| 24.256 | switch1 log | interface,info host1 link up |
| 24.262 | switch1 log | interface,info host2 link down |
| 24.262 | switch1 log | interface,info host2 link up |
| 24.266 | switch1 log | interface,info host3 link down |
| 24.269 | switch1 log | interface,info host3 link up |
| 24.845 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.845 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.849 | host1 eth1 | eligible no → yes; between 23.848 and 24.905 s |
| 24.854 | host2 eth1 | eligible no → yes; between 23.853 and 24.909 s |
| 24.856 | host3 eth1 | eligible no → yes; between 23.855 and 24.918 s |
| 26.069 | recovery | full lab state after reboot of switch1: pass |
| 38.069 | step | Reboot recovery |
| 43.070 | state | MLAG-state sampling stopped |
| 43.070 | state | host-bond sampling stopped |
| 43.071 | steps | last step ended |
| 43.979 | state | check after the steps: pass |
| 43.979 | state | Both switches run the RouterOS version under test. pass |
| 43.979 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 43.979 | state | Both switches run with spanning tree off. pass |
| 43.979 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| 43.979 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| 43.979 | state | Both cables of every host are eligible in its LACP bond. pass |
| 43.979 | state | Both cables of every host collect and distribute. pass |
| 43.979 | streams | measurement ended; captures wait for final replies |
| 46.379 | stopped | captures and streams stopped |
| 46.410 | switch1 log | script,info networka primary-reboot end |
| 46.433 | switch2 log | script,info networka primary-reboot end |
| 46.434 | switch log | marker 'networka primary-reboot end' written on switch1, switch2 |
