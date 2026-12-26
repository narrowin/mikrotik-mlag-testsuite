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
| switch1 power lost | host1:bond0 → host3:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.20728 s | pass |
| switch1 power restored | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power restored | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power restored | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power restored | host2:bond0 → host3:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power restored | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power restored | host1:bond0 → host3:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch1** · pass

- Data cables lost carrier and the guest was paused for 20.054 s.
- The new boot was detected at +38.194 s, with all lab checks passing at +39.527 s after power-on dispatch, against a 180 s recovery deadline.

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

**forward** · 1827 received · 233856 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 5 s | 412 | 412 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 5 s | 1111 | 1111 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 19 | 19 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1827 received · 233856 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 5 s | 412 | 412 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 5 s | 1111 | 1111 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 19 | 19 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch1 · TCP · PASS

**forward** · 1827 received · 467712 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 7.3 s | 412 | 412 | no record late | pass |
| switch1 power restored | 7.3 s | 1111 | 1111 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 19 | 19 | no record late | pass |

**reverse** · 1827 received · 467712 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 7.3 s | 412 | 412 | no record late | pass |
| switch1 power restored | 7.3 s | 1111 | 1111 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host2-udp-via-switch2 · UDP · PASS

**forward** · 1827 received · 233856 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 0 s | 412 | 412 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 0 s | 1111 | 1111 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1827 received · 233856 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 0 s | 412 | 412 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 0 s | 1111 | 1111 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch2 · TCP · PASS

**forward** · 1827 received · 467712 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 0 s | 412 | 412 | no record late | pass |
| switch1 power restored | 0 s | 1111 | 1111 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 19 | 19 | no record late | pass |

**reverse** · 1827 received · 467712 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 0 s | 412 | 412 | no record late | pass |
| switch1 power restored | 0 s | 1111 | 1111 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 19 | 19 | no record late | pass |

### host2-host3-udp-via-switch1 · UDP · PASS

**forward** · 1826 received · 233728 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 5 s | 412 | 412 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 5 s | 1111 | 1111 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1827 received · 233856 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 5 s | 412 | 412 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 5 s | 1111 | 1111 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 19 | 19 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch1 · TCP · PASS

**forward** · 1827 received · 467712 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 7.3 s | 412 | 412 | no record late | pass |
| switch1 power restored | 7.3 s | 1111 | 1111 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 19 | 19 | no record late | pass |

**reverse** · 1827 received · 467712 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 7.3 s | 412 | 412 | no record late | pass |
| switch1 power restored | 7.3 s | 1111 | 1111 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 19 | 19 | no record late | pass |

### host2-host3-udp-via-switch2 · UDP · PASS

**forward** · 1826 received · 233728 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 0 s | 412 | 412 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 0 s | 1111 | 1111 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1827 received · 233856 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 0 s | 412 | 412 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 0 s | 1111 | 1111 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 19 | 19 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch2 · TCP · PASS

**forward** · 1827 received · 467712 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 0 s | 412 | 412 | no record late | pass |
| switch1 power restored | 0 s | 1111 | 1111 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 19 | 19 | no record late | pass |

**reverse** · 1827 received · 467712 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 0 s | 412 | 412 | no record late | pass |
| switch1 power restored | 0 s | 1111 | 1111 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 19 | 19 | no record late | pass |

### host1-host3-udp-via-switch1 · UDP · PASS

**forward** · 1826 received · 233728 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 5 s | 412 | 412 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 5 s | 1111 | 1111 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1827 received · 233856 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 5 s | 412 | 412 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 5 s | 1111 | 1111 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 19 | 19 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch1 · TCP · PASS

**forward** · 1827 received · 467712 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 7.3 s | 412 | 412 | no record late | pass |
| switch1 power restored | 7.3 s | 1111 | 1111 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 19 | 19 | no record late | pass |

**reverse** · 1827 received · 467712 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 7.3 s | 412 | 412 | no record late | pass |
| switch1 power restored | 7.3 s | 1111 | 1111 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 19 | 19 | no record late | pass |

### host1-host3-udp-via-switch2 · UDP · PASS

**forward** · 1826 received · 233728 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 0 s | 412 | 412 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 0 s | 1111 | 1111 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1827 received · 233856 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 0 s | 412 | 412 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 0 s | 1111 | 1111 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 19 | 19 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch2 · TCP · PASS

**forward** · 1826 received · 467456 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 0 s | 412 | 412 | no record late | pass |
| switch1 power restored | 0 s | 1111 | 1111 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1827 received · 467712 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 0 s | 412 | 412 | no record late | pass |
| switch1 power restored | 0 s | 1111 | 1111 | no record late | pass |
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

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · the test stops its switch, so it is not captured.
- switch2:eth1 · 339 frames (166 from 52:54:00:15:9c:01, 173 from 52:54:00:44:66:01), most in 10 s: 77, from 37.9505 s (switch1 power restored), most in 1 s: 34 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 39 samples, 1 unreachable, longest interval 52.7222 s.
- switch2 · 60 samples, 0 unreachable, longest interval 31.9428 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **switch1 power lost**: first state other than connected: switch2 peer port not running at 9.854 s; first unreachable sample: switch1 at 9.857 s; traffic back: host1-to-host2-via-switch2 no outage, host2-to-host3-via-switch2 no outage, host1-to-host2-via-switch1 no outage, host2-to-host3-via-switch1 no outage, host1-to-host3-via-switch2 no outage, host1-to-host3-via-switch1 at 9.358 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: no (switch2 peer port not running, switch1 unreachable).
- **switch1 power restored**: first state other than connected: switch2 peer port not running at 29.856 s; first unreachable sample: none; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: yes (switch2 connected, switch1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.144 | 3.856 | 36 | 26 |
| switch1 | ether2 | -0.144 | 3.856 | 11 | 11 |
| switch1 | ether3 | -0.144 | 3.856 | 468 | 568 |
| switch1 | ether4 | -0.144 | 3.856 | 568 | 433 |
| switch1 | ether5 | -0.144 | 3.856 | 513 | 550 |
| switch1 | host1 | -0.144 | 3.856 | 468 | 568 |
| switch1 | host2 | -0.144 | 3.856 | 568 | 433 |
| switch1 | host3 | -0.144 | 3.856 | 513 | 550 |
| switch1 | mgmt | -0.144 | 3.856 | 36 | 26 |
| switch2 | ether1 | -0.147 | 3.853 | 173 | 124 |
| switch2 | ether2 | -0.147 | 3.853 | 30 | 30 |
| switch2 | ether3 | -0.147 | 3.853 | 497 | 494 |
| switch2 | ether4 | -0.147 | 3.853 | 497 | 496 |
| switch2 | ether5 | -0.147 | 3.853 | 496 | 493 |
| switch2 | bridge | -0.147 | 3.853 | 0 | 2 |
| switch2 | host1 | -0.147 | 3.853 | 497 | 494 |
| switch2 | host2 | -0.147 | 3.853 | 497 | 496 |
| switch2 | host3 | -0.147 | 3.853 | 496 | 493 |
| switch2 | mgmt | -0.147 | 3.853 | 174 | 126 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.856 | 8.857 | 48 | 31 |
| switch1 | ether2 | 3.856 | 8.857 | 12 | 12 |
| switch1 | ether3 | 3.856 | 8.857 | 562 | 701 |
| switch1 | ether4 | 3.856 | 8.857 | 701 | 522 |
| switch1 | ether5 | 3.856 | 8.857 | 622 | 662 |
| switch1 | host1 | 3.856 | 8.857 | 562 | 701 |
| switch1 | host2 | 3.856 | 8.857 | 701 | 522 |
| switch1 | host3 | 3.856 | 8.857 | 622 | 662 |
| switch1 | mgmt | 3.856 | 8.857 | 48 | 31 |
| switch2 | ether1 | 3.853 | 8.854 | 43 | 30 |
| switch2 | ether2 | 3.853 | 8.854 | 10 | 10 |
| switch2 | ether3 | 3.853 | 8.854 | 484 | 483 |
| switch2 | ether4 | 3.853 | 8.854 | 481 | 484 |
| switch2 | ether5 | 3.853 | 8.854 | 483 | 482 |
| switch2 | host1 | 3.853 | 8.854 | 484 | 483 |
| switch2 | host2 | 3.853 | 8.854 | 481 | 484 |
| switch2 | host3 | 3.853 | 8.854 | 483 | 482 |
| switch2 | mgmt | 3.853 | 8.854 | 43 | 30 |

**switch1 power lost**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | no sample in this window | — | — | — | — |
| switch2 | ether1 | 8.854 | 28.856 | 193 | 148 |
| switch2 | ether2 | 8.854 | 28.856 | 2 | 2 |
| switch2 | ether3 | 8.854 | 28.856 | 4486 | 4976 |
| switch2 | ether4 | 8.854 | 28.856 | 4978 | 4286 |
| switch2 | ether5 | 8.854 | 28.856 | 4657 | 4853 |
| switch2 | bridge | 8.854 | 28.856 | 2 | 0 |
| switch2 | host1 | 8.854 | 28.856 | 4714 | 5237 |
| switch2 | host2 | 8.854 | 28.856 | 5239 | 4506 |
| switch2 | host3 | 8.854 | 28.856 | 4899 | 5102 |
| switch2 | mgmt | 8.854 | 28.856 | 203 | 156 |

**switch1 power restored**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 8.857 | 84.581 | 413 | 316 |
| switch1 | ether2 | 8.857 | 84.581 | 139 | 131 |
| switch1 | ether3 | 8.857 | 84.581 | 5167 | 6177 |
| switch1 | ether4 | 8.857 | 84.581 | 6180 | 4780 |
| switch1 | ether5 | 8.857 | 84.581 | 5664 | 6045 |
| switch1 | bridge | 8.857 | 84.581 | 0 | 5 |
| switch1 | host1 | 8.857 | 84.581 | 5167 | 6177 |
| switch1 | host2 | 8.857 | 84.581 | 6180 | 4780 |
| switch1 | host3 | 8.857 | 84.581 | 5664 | 6045 |
| switch1 | mgmt | 8.857 | 84.581 | 332 | 239 |
| switch2 | ether1 | 28.856 | 84.801 | 333 | 249 |
| switch2 | ether2 | 28.856 | 84.801 | 143 | 141 |
| switch2 | ether3 | 28.856 | 84.801 | 8196 | 8502 |
| switch2 | ether4 | 28.856 | 84.801 | 8500 | 8117 |
| switch2 | ether5 | 28.856 | 84.801 | 8338 | 8413 |
| switch2 | bridge | 28.856 | 84.801 | 4 | 13 |
| switch2 | host1 | 28.856 | 84.801 | 7968 | 8241 |
| switch2 | host2 | 28.856 | 84.801 | 8239 | 7897 |
| switch2 | host3 | 28.856 | 84.801 | 8096 | 8164 |
| switch2 | mgmt | 28.856 | 84.801 | 323 | 237 |

**Power recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 84.581 | 89.582 | 49 | 33 |
| switch1 | ether2 | 84.581 | 89.582 | 12 | 15 |
| switch1 | ether3 | 84.581 | 89.582 | 582 | 700 |
| switch1 | ether4 | 84.581 | 89.582 | 700 | 544 |
| switch1 | ether5 | 84.581 | 89.582 | 642 | 683 |
| switch1 | bridge | 84.581 | 89.582 | 0 | 2 |
| switch1 | host1 | 84.581 | 89.582 | 582 | 700 |
| switch1 | host2 | 84.581 | 89.582 | 700 | 544 |
| switch1 | host3 | 84.581 | 89.582 | 642 | 683 |
| switch1 | mgmt | 84.581 | 89.582 | 49 | 33 |
| switch2 | ether1 | 84.801 | 89.802 | 45 | 30 |
| switch2 | ether2 | 84.801 | 89.802 | 15 | 12 |
| switch2 | ether3 | 84.801 | 89.802 | 606 | 601 |
| switch2 | ether4 | 84.801 | 89.802 | 603 | 602 |
| switch2 | ether5 | 84.801 | 89.802 | 603 | 600 |
| switch2 | host1 | 84.801 | 89.802 | 606 | 601 |
| switch2 | host2 | 84.801 | 89.802 | 603 | 602 |
| switch2 | host3 | 84.801 | 89.802 | 603 | 600 |
| switch2 | mgmt | 84.801 | 89.802 | 46 | 32 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 60 samples, 0 unreachable, longest interval 32.0035 s.
- host2 · 60 samples, 0 unreachable, longest interval 32.0205 s.
- host3 · 60 samples, 0 unreachable, longest interval 32.0148 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.143 | 3.857 | 563 | 463 |
| host1 | eth2 | -0.143 | 3.857 | 482 | 484 |
| host2 | eth1 | -0.143 | 3.858 | 427 | 563 |
| host2 | eth2 | -0.143 | 3.858 | 485 | 483 |
| host3 | eth1 | -0.143 | 3.857 | 545 | 507 |
| host3 | eth2 | -0.143 | 3.857 | 483 | 481 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.857 | 8.857 | 697 | 560 |
| host1 | eth2 | 3.857 | 8.857 | 599 | 600 |
| host2 | eth1 | 3.858 | 8.858 | 523 | 701 |
| host2 | eth2 | 3.858 | 8.858 | 603 | 601 |
| host3 | eth1 | 3.857 | 8.858 | 665 | 625 |
| host3 | eth2 | 3.857 | 8.858 | 603 | 604 |

**switch1 power lost**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 8.857 | 28.859 | 68 | 54 |
| host1 | eth2 | 8.857 | 28.859 | 5136 | 4610 |
| host2 | eth1 | 8.858 | 28.860 | 50 | 65 |
| host2 | eth2 | 8.858 | 28.860 | 4395 | 5128 |
| host3 | eth1 | 8.858 | 28.860 | 59 | 55 |
| host3 | eth2 | 8.858 | 28.860 | 4989 | 4785 |

**switch1 power restored**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 28.859 | 84.865 | 6337 | 5299 |
| host1 | eth2 | 28.859 | 84.865 | 8236 | 7967 |
| host2 | eth1 | 28.860 | 84.883 | 4912 | 6338 |
| host2 | eth2 | 28.860 | 84.883 | 7901 | 8242 |
| host3 | eth1 | 28.860 | 84.877 | 6205 | 5812 |
| host3 | eth2 | 28.860 | 84.877 | 8168 | 8101 |

**Power recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 84.865 | 89.865 | 702 | 582 |
| host1 | eth2 | 84.865 | 89.865 | 603 | 607 |
| host2 | eth1 | 84.883 | 89.884 | 537 | 700 |
| host2 | eth2 | 84.883 | 89.884 | 603 | 603 |
| host3 | eth1 | 84.877 | 89.878 | 683 | 636 |
| host3 | eth2 | 84.877 | 89.878 | 601 | 603 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -2.94738 to 93.5377 s, switch2 -2.90412 to 93.5699 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.557 | test | primary-power-loss started in lab small-l34 |
| -2.975 | state | lab state before the test, try 1: pass |
| -2.947 | switch1 log | script,info networka primary-power-loss start |
| -2.904 | switch2 log | script,info networka primary-power-loss start |
| -2.899 | switch log | marker 'networka primary-power-loss start' written on switch1, switch2 |
| -2.606 | state | check before the steps: pass |
| -2.606 | state | Both switches run the RouterOS version under test. pass |
| -2.606 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -2.606 | state | Both switches run with spanning tree off. pass |
| -2.606 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| -2.606 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| -2.606 | state | Both cables of every host are eligible in its LACP bond. pass |
| -2.606 | state | Both cables of every host collect and distribute. pass |
| -0.148 | state | watching MLAG state on switch1, switch2 |
| -0.148 | state | watching host bonds on host1, host2, host3 |
| -0.147 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.144 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.143 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:9c:02 |
| -0.143 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:9c:02 |
| -0.143 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:9c:04 |
| -0.143 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:9c:04 |
| -0.143 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:9c:03 |
| -0.143 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:9c:03 |
| -0.122 | capture | started at host1:bond0 |
| -0.122 | capture | started at host1:eth1 |
| -0.122 | capture | started at host1:eth2 |
| -0.071 | capture | started at host2:bond0 |
| -0.071 | capture | started at host2:eth1 |
| -0.071 | capture | started at host2:eth2 |
| -0.071 | capture | started at host3:bond0 |
| -0.071 | capture | started at host3:eth1 |
| -0.071 | capture | started at host3:eth2 |
| -0.071 | capture | started at switch2:eth1 |
| -0.018 | host1-to-host2-via-switch2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.015 | host2-to-host3-via-switch2 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.012 | host1-to-host2-via-switch1 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.009 | host2-to-host3-via-switch1 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.006 | host1-to-host3-via-switch2 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.003 | host1-to-host3-via-switch1 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.077 | quiet window | clean |
| 4.077 | step | Baseline |
| 9.077 | step | switch1 power lost |
| 9.277 | power | cutting power to switch1 |
| 9.358 | host1-to-host3-via-switch1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 0 of 1, host1:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, host3:eth1 0 of 1, host3:eth2 1 of 1, switch2:eth1 0 of 1; lost replies seen at host1:eth1 0 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, host3:eth1 1 of 1, host3:eth2 0 of 1, switch2:eth1 0 of 1 |
| 9.372 | switch2 log | interface,info ether2 link down |
| 9.375 | switch2 log | bridge,warning "bridge" peer link down |
| 9.670 | power | switch1 off and all data cables down |
| 9.854 | switch2 MLAG | mlag-state peer port not running, mlag-active-role — |
| 9.857 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 9.858 | host1 eth1 | carrier yes → no, eligible yes → no; between 8.857 and 9.922 s |
| 9.858 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:15:9c:02 → 52:54:00:44:66:02; between 8.857 and 9.922 s |
| 9.858 | host3 eth1 | carrier yes → no, eligible yes → no; between 8.858 and 9.923 s |
| 9.858 | host3 eth2 | aggregator 1 → 2, partner system 52:54:00:15:9c:04 → 52:54:00:44:66:04; between 8.858 and 9.923 s |
| 9.858 | host2 eth1 | carrier yes → no, eligible yes → no; between 8.858 and 9.914 s |
| 9.858 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:15:9c:03 → 52:54:00:44:66:03; between 8.858 and 9.914 s |
| 29.670 | step | switch1 power restored |
| 29.723 | power | restoring power to switch1 |
| 29.859 | host1 eth1 | carrier no → yes; between 28.859 and 29.919 s |
| 29.861 | host2 eth1 | carrier no → yes; between 28.860 and 29.918 s |
| 30.420 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 30.856 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 30.859 | host1 eth1 | eligible no → yes; between 29.859 and 62.863 s |
| 30.859 | host1 eth2 | aggregator 2 → 1, partner system 52:54:00:44:66:02 → 52:54:00:15:9c:02; between 29.859 and 62.863 s |
| 30.860 | host3 eth1 | carrier no → yes, eligible no → yes; between 29.860 and 62.876 s |
| 30.860 | host3 eth2 | aggregator 2 → 1, partner system 52:54:00:44:66:04 → 52:54:00:15:9c:04; between 29.860 and 62.876 s |
| 30.861 | host2 eth1 | eligible no → yes; between 29.860 and 62.882 s |
| 30.861 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:44:66:03 → 52:54:00:15:9c:03; between 29.860 and 62.882 s |
| 35.428 | switch2 log | bridge,warning "bridge" peer link down |
| 41.095 | switch1 log | system,error,critical router was rebooted without proper shutdown |
| 41.095 | switch1 log | interface,info lo link up |
| 41.095 | switch1 log | interface,info mgmt link up |
| 41.095 | switch1 log | interface,info host1 link up |
| 41.095 | switch1 log | interface,info host2 link up |
| 41.095 | switch1 log | interface,info host3 link up |
| 41.095 | switch1 log | interface,info host1 link down |
| 41.095 | switch1 log | interface,info host1 link up |
| 41.095 | switch1 log | interface,info host2 link down |
| 41.095 | switch1 log | interface,info host2 link up |
| 41.095 | switch1 log | interface,info host3 link down |
| 41.095 | switch1 log | interface,info host3 link up |
| 41.095 | switch1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe15:9c00 via rest-api |
| 62.579 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 62.889 | power | switch1 running and all data cables up |
| 69.251 | recovery | full lab state after the power loss of switch1: pass |
| 85.251 | step | Power recovery |
| 90.252 | state | MLAG-state sampling stopped |
| 90.252 | state | host-bond sampling stopped |
| 90.252 | steps | last step ended |
| 91.159 | state | check after the steps: pass |
| 91.159 | state | Both switches run the RouterOS version under test. pass |
| 91.159 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 91.159 | state | Both switches run with spanning tree off. pass |
| 91.159 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| 91.159 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| 91.159 | state | Both cables of every host are eligible in its LACP bond. pass |
| 91.159 | state | Both cables of every host collect and distribute. pass |
| 91.160 | streams | measurement ended; captures wait for final replies |
| 93.515 | stopped | captures and streams stopped |
| 93.538 | switch1 log | script,info networka primary-power-loss end |
| 93.570 | switch2 log | script,info networka primary-power-loss end |
| 93.573 | switch log | marker 'networka primary-power-loss end' written on switch1, switch2 |
