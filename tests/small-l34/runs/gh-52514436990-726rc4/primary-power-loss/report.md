# PASS — primary-power-loss

Cut and restore the power of the MLAG primary switch1 with ping, UDP and TCP on both cables of every host.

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
| switch1 power restored | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power restored | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power restored | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.207998 s | pass |
| switch1 power restored | host2:bond0 → host3:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208995 s | pass |
| switch1 power restored | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power restored | host1:bond0 → host3:bond0 | 5 s | 2 at one ping every 100 ms | 0.104997 to 0.312009 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch1** · pass

- Data cables lost carrier and the guest was paused for 20.066 s.
- The new boot was detected at +37.899 s, with all lab checks passing at +39.244 s after power-on dispatch, against a 180 s recovery deadline.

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

**forward** · 1821 received · 233088 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 5 s | 412 | 412 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 5 s | 1107 | 1105 | 2 datagrams lost at one every 50 ms, an outage of 0.05 to 0.15 s, within 5 s · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1823 received · 233344 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 5 s | 412 | 412 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 5 s | 1107 | 1107 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch1 · TCP · PASS

**forward** · 1823 received · 466688 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 7.3 s | 412 | 412 | no record late | pass |
| switch1 power restored | 7.3 s | 1107 | 1107 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1823 received · 466688 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 7.3 s | 412 | 412 | no record late | pass |
| switch1 power restored | 7.3 s | 1107 | 1107 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host2-udp-via-switch2 · UDP · PASS

**forward** · 1823 received · 233344 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 0 s | 412 | 412 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 0 s | 1107 | 1107 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1823 received · 233344 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 0 s | 413 | 413 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 0 s | 1106 | 1106 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch2 · TCP · PASS

**forward** · 1823 received · 466688 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 0 s | 413 | 413 | no record late | pass |
| switch1 power restored | 0 s | 1106 | 1106 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1823 received · 466688 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 0 s | 413 | 413 | no record late | pass |
| switch1 power restored | 0 s | 1106 | 1106 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch1 · UDP · PASS

**forward** · 1821 received · 233088 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 5 s | 412 | 412 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 5 s | 1107 | 1105 | 2 datagrams lost at one every 50 ms, an outage of 0.05 to 0.15 s, within 5 s · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1823 received · 233344 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 5 s | 412 | 412 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 5 s | 1107 | 1107 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch1 · TCP · PASS

**forward** · 1823 received · 466688 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 7.3 s | 412 | 412 | no record late | pass |
| switch1 power restored | 7.3 s | 1107 | 1107 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1823 received · 466688 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 7.3 s | 412 | 412 | no record late | pass |
| switch1 power restored | 7.3 s | 1107 | 1107 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch2 · UDP · PASS

**forward** · 1823 received · 233344 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 0 s | 412 | 412 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 0 s | 1107 | 1107 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1823 received · 233344 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 0 s | 412 | 412 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 0 s | 1107 | 1107 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch2 · TCP · PASS

**forward** · 1823 received · 466688 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 0 s | 413 | 413 | no record late | pass |
| switch1 power restored | 0 s | 1106 | 1106 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1823 received · 466688 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 0 s | 413 | 413 | no record late | pass |
| switch1 power restored | 0 s | 1106 | 1106 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch1 · UDP · PASS

**forward** · 1819 received · 232832 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 5 s | 412 | 412 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 5 s | 1107 | 1103 | 4 datagrams lost at one every 50 ms, an outage of 0.15 to 0.25 s, within 5 s · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1823 received · 233344 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 5 s | 412 | 412 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 5 s | 1107 | 1107 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch1 · TCP · PASS

**forward** · 1823 received · 466688 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 7.3 s | 412 | 412 | no record late | pass |
| switch1 power restored | 7.3 s | 1107 | 1107 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1823 received · 466688 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 7.3 s | 412 | 412 | no record late | pass |
| switch1 power restored | 7.3 s | 1107 | 1107 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch2 · UDP · PASS

**forward** · 1823 received · 233344 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 0 s | 412 | 412 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 0 s | 1107 | 1107 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1823 received · 233344 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 0 s | 412 | 412 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 0 s | 1107 | 1107 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch2 · TCP · PASS

**forward** · 1823 received · 466688 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 0 s | 413 | 413 | no record late | pass |
| switch1 power restored | 0 s | 1106 | 1106 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1823 received · 466688 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 0 s | 412 | 412 | no record late | pass |
| switch1 power restored | 0 s | 1107 | 1107 | no record late | pass |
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
- switch1:eth1 · the test stops its switch, so it is not captured.
- switch2:eth1 · 339 frames (166 from 52:54:00:7c:a1:01, 173 from 52:54:00:cb:63:01), most in 10 s: 72, from 38.1475 s (switch1 power restored), most in 1 s: 36 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 39 samples, 1 unreachable, longest interval 53 s.
- switch2 · 60 samples, 0 unreachable, longest interval 32.0001 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **switch1 power lost**: first state other than connected: switch2 connecting at 10.814 s; first unreachable sample: switch1 at 9.814 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: no (switch1 unreachable, switch2 peer port not running).
- **switch1 power restored**: first state other than connected: switch2 peer port not running at 29.814 s; first unreachable sample: none; traffic back: host1-to-host2-via-switch2 no outage, host2-to-host3-via-switch2 no outage, host1-to-host2-via-switch1 at 40.241 s, host2-to-host3-via-switch1 at 40.345 s, host1-to-host3-via-switch2 no outage, host1-to-host3-via-switch1 at 40.354 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch2 connected, switch1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.186 | 3.814 | 189 | 135 |
| switch1 | ether2 | -0.186 | 3.814 | 25 | 25 |
| switch1 | ether3 | -0.186 | 3.814 | 372 | 372 |
| switch1 | ether4 | -0.186 | 3.814 | 316 | 428 |
| switch1 | ether5 | -0.186 | 3.814 | 436 | 309 |
| switch1 | bridge | -0.186 | 3.814 | 0 | 3 |
| switch1 | host1 | -0.186 | 3.814 | 493 | 491 |
| switch1 | host2 | -0.186 | 3.814 | 415 | 567 |
| switch1 | host3 | -0.186 | 3.814 | 575 | 410 |
| switch1 | lo | -0.186 | 3.814 | 1 | 1 |
| switch1 | mgmt | -0.186 | 3.814 | 198 | 140 |
| switch2 | ether1 | -0.186 | 3.814 | 193 | 139 |
| switch2 | ether2 | -0.186 | 3.814 | 27 | 27 |
| switch2 | ether3 | -0.186 | 3.814 | 499 | 572 |
| switch2 | ether4 | -0.186 | 3.814 | 497 | 575 |
| switch2 | ether5 | -0.186 | 3.814 | 579 | 413 |
| switch2 | bridge | -0.186 | 3.814 | 0 | 3 |
| switch2 | host1 | -0.186 | 3.814 | 499 | 572 |
| switch2 | host2 | -0.186 | 3.814 | 497 | 575 |
| switch2 | host3 | -0.186 | 3.814 | 579 | 413 |
| switch2 | lo | -0.186 | 3.814 | 1 | 1 |
| switch2 | mgmt | -0.186 | 3.814 | 195 | 138 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.814 | 8.814 | 53 | 40 |
| switch1 | ether2 | 3.814 | 8.814 | 15 | 16 |
| switch1 | ether3 | 3.814 | 8.814 | 724 | 721 |
| switch1 | ether4 | 3.814 | 8.814 | 601 | 840 |
| switch1 | ether5 | 3.814 | 8.814 | 841 | 604 |
| switch1 | host1 | 3.814 | 8.814 | 603 | 602 |
| switch1 | host2 | 3.814 | 8.814 | 502 | 701 |
| switch1 | host3 | 3.814 | 8.814 | 702 | 503 |
| switch1 | mgmt | 3.814 | 8.814 | 46 | 33 |
| switch2 | ether1 | 3.814 | 8.814 | 48 | 34 |
| switch2 | ether2 | 3.814 | 8.814 | 14 | 13 |
| switch2 | ether3 | 3.814 | 8.814 | 603 | 700 |
| switch2 | ether4 | 3.814 | 8.814 | 604 | 702 |
| switch2 | ether5 | 3.814 | 8.814 | 700 | 504 |
| switch2 | host1 | 3.814 | 8.814 | 603 | 700 |
| switch2 | host2 | 3.814 | 8.814 | 604 | 702 |
| switch2 | host3 | 3.814 | 8.814 | 700 | 504 |
| switch2 | mgmt | 3.814 | 8.814 | 48 | 34 |

**switch1 power lost**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | no sample in this window | — | — | — | — |
| switch2 | ether1 | 8.814 | 28.814 | 195 | 143 |
| switch2 | ether2 | 8.814 | 28.814 | 4 | 4 |
| switch2 | ether3 | 8.814 | 28.814 | 4723 | 5119 |
| switch2 | ether4 | 8.814 | 28.814 | 4344 | 5507 |
| switch2 | ether5 | 8.814 | 28.814 | 5512 | 3937 |
| switch2 | bridge | 8.814 | 28.814 | 2 | 0 |
| switch2 | host1 | 8.814 | 28.814 | 4723 | 5119 |
| switch2 | host2 | 8.814 | 28.814 | 4344 | 5507 |
| switch2 | host3 | 8.814 | 28.814 | 5512 | 3937 |
| switch2 | lo | 8.814 | 28.814 | 1 | 1 |
| switch2 | mgmt | 8.814 | 28.814 | 197 | 144 |

**switch1 power restored**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 8.814 | 84.814 | 400 | 309 |
| switch1 | ether2 | 8.814 | 84.814 | 142 | 136 |
| switch1 | ether3 | 8.814 | 84.814 | 4135 | 4175 |
| switch1 | ether4 | 8.814 | 84.814 | 3449 | 4858 |
| switch1 | ether5 | 8.814 | 84.814 | 4844 | 3454 |
| switch1 | bridge | 8.814 | 84.814 | 8 | 8 |
| switch1 | host1 | 8.814 | 84.814 | 4151 | 4175 |
| switch1 | host2 | 8.814 | 84.814 | 3465 | 4858 |
| switch1 | host3 | 8.814 | 84.814 | 4860 | 3454 |
| switch1 | lo | 8.814 | 84.814 | 2 | 2 |
| switch1 | mgmt | 8.814 | 84.814 | 337 | 236 |
| switch2 | ether1 | 28.814 | 84.814 | 348 | 243 |
| switch2 | ether2 | 28.814 | 84.814 | 148 | 144 |
| switch2 | ether3 | 28.814 | 84.814 | 8077 | 9171 |
| switch2 | ether4 | 28.814 | 84.814 | 7852 | 9408 |
| switch2 | ether5 | 28.814 | 84.814 | 9410 | 6749 |
| switch2 | bridge | 28.814 | 84.814 | 4 | 14 |
| switch2 | host1 | 28.814 | 84.814 | 8077 | 9171 |
| switch2 | host2 | 28.814 | 84.814 | 7852 | 9408 |
| switch2 | host3 | 28.814 | 84.814 | 9410 | 6749 |
| switch2 | lo | 28.814 | 84.814 | 1 | 1 |
| switch2 | mgmt | 28.814 | 84.814 | 349 | 239 |

**Power recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 84.814 | 89.814 | 47 | 30 |
| switch1 | ether2 | 84.814 | 89.814 | 12 | 17 |
| switch1 | ether3 | 84.814 | 89.814 | 601 | 601 |
| switch1 | ether4 | 84.814 | 89.814 | 501 | 701 |
| switch1 | ether5 | 84.814 | 89.814 | 701 | 500 |
| switch1 | bridge | 84.814 | 89.814 | 0 | 4 |
| switch1 | host1 | 84.814 | 89.814 | 601 | 601 |
| switch1 | host2 | 84.814 | 89.814 | 501 | 701 |
| switch1 | host3 | 84.814 | 89.814 | 701 | 500 |
| switch1 | mgmt | 84.814 | 89.814 | 47 | 30 |
| switch2 | ether1 | 84.814 | 89.814 | 47 | 33 |
| switch2 | ether2 | 84.814 | 89.814 | 17 | 12 |
| switch2 | ether3 | 84.814 | 89.814 | 604 | 701 |
| switch2 | ether4 | 84.814 | 89.814 | 605 | 700 |
| switch2 | ether5 | 84.814 | 89.814 | 705 | 501 |
| switch2 | host1 | 84.814 | 89.814 | 604 | 701 |
| switch2 | host2 | 84.814 | 89.814 | 605 | 700 |
| switch2 | host3 | 84.814 | 89.814 | 705 | 501 |
| switch2 | lo | 84.814 | 89.814 | 1 | 1 |
| switch2 | mgmt | 84.814 | 89.814 | 49 | 35 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 60 samples, 0 unreachable, longest interval 31.8181 s.
- host2 · 60 samples, 0 unreachable, longest interval 31.8312 s.
- host3 · 60 samples, 0 unreachable, longest interval 31.8168 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.183 | 3.817 | 484 | 486 |
| host1 | eth2 | -0.183 | 3.817 | 566 | 485 |
| host2 | eth1 | -0.185 | 3.816 | 566 | 403 |
| host2 | eth2 | -0.185 | 3.816 | 566 | 487 |
| host3 | eth1 | -0.185 | 3.815 | 403 | 558 |
| host3 | eth2 | -0.185 | 3.815 | 402 | 560 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.817 | 8.818 | 603 | 603 |
| host1 | eth2 | 3.817 | 8.818 | 701 | 603 |
| host2 | eth1 | 3.816 | 8.816 | 698 | 499 |
| host2 | eth2 | 3.816 | 8.816 | 702 | 604 |
| host3 | eth1 | 3.815 | 8.816 | 500 | 699 |
| host3 | eth2 | 3.815 | 8.816 | 499 | 696 |

**switch1 power lost**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 8.818 | 28.820 | 60 | 60 |
| host1 | eth2 | 8.818 | 28.820 | 5123 | 4729 |
| host2 | eth1 | 8.816 | 28.818 | 74 | 53 |
| host2 | eth2 | 8.816 | 28.818 | 5506 | 4340 |
| host3 | eth1 | 8.816 | 28.818 | 55 | 76 |
| host3 | eth2 | 8.816 | 28.818 | 3949 | 5529 |

**switch1 power restored**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 28.820 | 84.640 | 5365 | 5347 |
| host1 | eth2 | 28.820 | 84.640 | 9177 | 8081 |
| host2 | eth1 | 28.818 | 84.652 | 6237 | 4468 |
| host2 | eth2 | 28.818 | 84.652 | 9421 | 7863 |
| host3 | eth1 | 28.818 | 84.637 | 4451 | 6250 |
| host3 | eth2 | 28.818 | 84.637 | 6748 | 9409 |

**Power recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 84.640 | 89.640 | 601 | 601 |
| host1 | eth2 | 84.640 | 89.640 | 701 | 604 |
| host2 | eth1 | 84.652 | 89.652 | 701 | 501 |
| host2 | eth2 | 84.652 | 89.652 | 702 | 607 |
| host3 | eth1 | 84.637 | 89.637 | 501 | 701 |
| host3 | eth2 | 84.637 | 89.637 | 501 | 705 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -3.03698 to 93.3572 s, switch2 -2.99815 to 93.3905 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.797 | test | primary-power-loss started in lab small-l34 |
| -3.069 | state | lab state before the test, try 1: pass |
| -3.037 | switch1 log | script,info networka primary-power-loss start |
| -2.998 | switch2 log | script,info networka primary-power-loss start |
| -2.993 | switch log | marker 'networka primary-power-loss start' written on switch1, switch2 |
| -2.679 | state | check before the steps: pass |
| -2.679 | state | Both switches run the RouterOS version under test. pass |
| -2.679 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -2.679 | state | Both switches run with spanning tree off. pass |
| -2.679 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| -2.679 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| -2.679 | state | Both cables of every host are eligible in its LACP bond. pass |
| -2.679 | state | Both cables of every host collect and distribute. pass |
| -0.188 | state | watching MLAG state on switch1, switch2 |
| -0.188 | state | watching host bonds on host1, host2, host3 |
| -0.186 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.186 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.185 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:7c:a1:03 |
| -0.185 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:7c:a1:03 |
| -0.185 | host3 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:7c:a1:04 |
| -0.185 | host3 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:7c:a1:04 |
| -0.183 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:7c:a1:02 |
| -0.183 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:7c:a1:02 |
| -0.070 | capture | started at host1:bond0 |
| -0.070 | capture | started at host1:eth1 |
| -0.070 | capture | started at host1:eth2 |
| -0.070 | capture | started at host2:bond0 |
| -0.070 | capture | started at host2:eth1 |
| -0.070 | capture | started at host2:eth2 |
| -0.069 | capture | started at host3:bond0 |
| -0.069 | capture | started at host3:eth1 |
| -0.069 | capture | started at host3:eth2 |
| -0.069 | capture | started at switch2:eth1 |
| -0.016 | host1-to-host2-via-switch2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.013 | host2-to-host3-via-switch2 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.010 | host1-to-host2-via-switch1 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.007 | host2-to-host3-via-switch1 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.004 | host1-to-host3-via-switch2 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host1-to-host3-via-switch1 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.084 | quiet window | clean |
| 4.084 | step | Baseline |
| 9.085 | step | switch1 power lost |
| 9.311 | power | cutting power to switch1 |
| 9.716 | power | switch1 off and all data cables down |
| 9.814 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 9.816 | host3 eth1 | carrier yes → no, eligible yes → no; between 8.815 and 9.881 s |
| 9.817 | host2 eth1 | carrier yes → no, eligible yes → no; between 8.816 and 9.871 s |
| 9.818 | host1 eth1 | carrier yes → no, eligible yes → no; between 8.818 and 9.873 s |
| 10.130 | switch2 log | interface,info ether2 link down |
| 10.133 | switch2 log | bridge,warning "bridge" peer link down |
| 10.814 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 11.814 | switch2 MLAG | mlag-state peer port not running, mlag-active-role — |
| 29.716 | step | switch1 power restored |
| 29.782 | power | restoring power to switch1 |
| 30.136 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 30.814 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 30.818 | host3 eth1 | carrier no → yes, eligible no → yes; between 29.818 and 62.635 s |
| 30.819 | host2 eth1 | carrier no → yes, eligible no → yes; between 29.818 and 62.650 s |
| 30.820 | host1 eth1 | carrier no → yes, eligible no → yes; between 29.819 and 62.638 s |
| 35.143 | switch2 log | bridge,warning "bridge" peer link down |
| 40.241 | host1-to-host2-via-switch1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, host3:eth1 0 of 1, host3:eth2 0 of 1, switch2:eth1 0 of 1 |
| 40.249 | host1-to-host3-via-switch1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.312 s, request absent at destination; lost requests seen at host1:eth1 2 of 2, host1:eth2 0 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, host3:eth1 2 of 2, host3:eth2 0 of 2, switch2:eth1 0 of 2 |
| 40.345 | host2-to-host3-via-switch1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination; lost requests seen at host1:eth1 0 of 1, host1:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, host3:eth1 1 of 1, host3:eth2 0 of 1, switch2:eth1 0 of 1 |
| 62.647 | power | switch1 running and all data cables up |
| 62.814 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 69.026 | recovery | full lab state after the power loss of switch1: pass |
| 85.027 | step | Power recovery |
| 90.027 | state | MLAG-state sampling stopped |
| 90.027 | state | host-bond sampling stopped |
| 90.028 | steps | last step ended |
| 90.925 | state | check after the steps: pass |
| 90.925 | state | Both switches run the RouterOS version under test. pass |
| 90.925 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 90.925 | state | Both switches run with spanning tree off. pass |
| 90.925 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| 90.925 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| 90.925 | state | Both cables of every host are eligible in its LACP bond. pass |
| 90.925 | state | Both cables of every host collect and distribute. pass |
| 90.926 | streams | measurement ended; captures wait for final replies |
| 93.335 | stopped | captures and streams stopped |
| 93.357 | switch1 log | script,info networka primary-power-loss end |
| 93.390 | switch2 log | script,info networka primary-power-loss end |
| 93.391 | switch log | marker 'networka primary-power-loss end' written on switch1, switch2 |
