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
| switch1 power restored | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.207028 s | pass |
| switch1 power restored | host2:bond0 → host3:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power restored | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power restored | host1:bond0 → host3:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208003 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch1** · pass

- Data cables lost carrier and the guest was paused for 20.038 s.
- The new boot was detected at +38.611 s, with all lab checks passing at +39.849 s after power-on dispatch, against a 180 s recovery deadline.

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

**forward** · 1826 received · 233728 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 5 s | 409 | 409 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 5 s | 1118 | 1118 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 17 | 17 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1824 received · 233472 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 5 s | 409 | 409 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 5 s | 1117 | 1115 | 2 datagrams lost at one every 50 ms, an outage of 0.05 to 0.15 s, within 5 s · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch1 · TCP · PASS

**forward** · 1826 received · 467456 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 7.3 s | 409 | 409 | no record late | pass |
| switch1 power restored | 7.3 s | 1118 | 1118 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 17 | 17 | no record late | pass |

**reverse** · 1826 received · 467456 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 7.3 s | 409 | 409 | no record late | pass |
| switch1 power restored | 7.3 s | 1118 | 1118 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 17 | 17 | no record late | pass |

### host1-host2-udp-via-switch2 · UDP · PASS

**forward** · 1826 received · 233728 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 0 s | 409 | 409 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 0 s | 1118 | 1118 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 17 | 17 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1826 received · 233728 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 0 s | 409 | 409 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 0 s | 1117 | 1117 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch2 · TCP · PASS

**forward** · 1826 received · 467456 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 0 s | 409 | 409 | no record late | pass |
| switch1 power restored | 0 s | 1117 | 1117 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1826 received · 467456 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 0 s | 409 | 409 | no record late | pass |
| switch1 power restored | 0 s | 1117 | 1117 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch1 · UDP · PASS

**forward** · 1826 received · 233728 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 5 s | 409 | 409 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 5 s | 1117 | 1117 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 101 | 101 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 17 | 17 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1826 received · 233728 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 5 s | 409 | 409 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 5 s | 1118 | 1118 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 17 | 17 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch1 · TCP · PASS

**forward** · 1826 received · 467456 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 7.3 s | 409 | 409 | no record late | pass |
| switch1 power restored | 7.3 s | 1118 | 1118 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 17 | 17 | no record late | pass |

**reverse** · 1826 received · 467456 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 7.3 s | 409 | 409 | no record late | pass |
| switch1 power restored | 7.3 s | 1118 | 1118 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 17 | 17 | no record late | pass |

### host2-host3-udp-via-switch2 · UDP · PASS

**forward** · 1826 received · 233728 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 0 s | 409 | 409 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 0 s | 1117 | 1117 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1826 received · 233728 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 0 s | 409 | 409 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 0 s | 1118 | 1118 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 17 | 17 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch2 · TCP · PASS

**forward** · 1826 received · 467456 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 0 s | 409 | 409 | no record late | pass |
| switch1 power restored | 0 s | 1118 | 1118 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 17 | 17 | no record late | pass |

**reverse** · 1826 received · 467456 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 0 s | 409 | 409 | no record late | pass |
| switch1 power restored | 0 s | 1118 | 1118 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 17 | 17 | no record late | pass |

### host1-host3-udp-via-switch1 · UDP · PASS

**forward** · 1826 received · 233728 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 5 s | 409 | 409 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 5 s | 1117 | 1117 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1823 received · 233344 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 5 s | 409 | 408 | 1 datagram lost at one every 50 ms, an outage of 0 to 0.1 s, within 5 s · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 5 s | 1118 | 1116 | 2 datagrams lost at one every 50 ms, an outage of 0.05 to 0.15 s, within 5 s · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 17 | 17 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch1 · TCP · PASS

**forward** · 1826 received · 467456 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 7.3 s | 409 | 409 | no record late | pass |
| switch1 power restored | 7.3 s | 1118 | 1118 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 17 | 17 | no record late | pass |

**reverse** · 1826 received · 467456 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 7.3 s | 409 | 409 | no record late | pass |
| switch1 power restored | 7.3 s | 1118 | 1118 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 17 | 17 | no record late | pass |

### host1-host3-udp-via-switch2 · UDP · PASS

**forward** · 1826 received · 233728 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 0 s | 409 | 409 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 0 s | 1118 | 1118 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 17 | 17 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1826 received · 233728 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 0 s | 409 | 409 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 0 s | 1118 | 1118 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 17 | 17 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch2 · TCP · PASS

**forward** · 1826 received · 467456 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 0 s | 409 | 409 | no record late | pass |
| switch1 power restored | 0 s | 1117 | 1117 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1826 received · 467456 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 0 s | 409 | 409 | no record late | pass |
| switch1 power restored | 0 s | 1117 | 1117 | no record late | pass |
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
- host1-to-host2-via-switch1 requests at host1:eth1 · 49 of 49 delivered pings.
- host1-to-host2-via-switch1 requests at host2:eth1 · 49 of 49 delivered pings.
- host1-to-host2-via-switch1 replies at host2:eth1 · 49 of 49 delivered pings.
- host1-to-host2-via-switch1 replies at host1:eth1 · 49 of 49 delivered pings.
- host2-to-host3-via-switch1 requests at host2:eth1 · 49 of 49 delivered pings.
- host2-to-host3-via-switch1 requests at host3:eth1 · 49 of 49 delivered pings.
- host2-to-host3-via-switch1 replies at host3:eth1 · 49 of 49 delivered pings.
- host2-to-host3-via-switch1 replies at host2:eth1 · 49 of 49 delivered pings.
- host1-to-host3-via-switch2 requests at host1:eth2 · 49 of 49 delivered pings.
- host1-to-host3-via-switch2 requests at host3:eth2 · 49 of 49 delivered pings.
- host1-to-host3-via-switch2 replies at host3:eth2 · 49 of 49 delivered pings.
- host1-to-host3-via-switch2 replies at host1:eth2 · 49 of 49 delivered pings.
- host1-to-host3-via-switch1 requests at host1:eth1 · 49 of 49 delivered pings.
- host1-to-host3-via-switch1 requests at host3:eth1 · 49 of 49 delivered pings.
- host1-to-host3-via-switch1 replies at host3:eth1 · 49 of 49 delivered pings.
- host1-to-host3-via-switch1 replies at host1:eth1 · 49 of 49 delivered pings.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · the test stops its switch, so it is not captured.
- switch2:eth1 · 326 frames (167 from 52:54:00:0b:d6:01, 159 from 52:54:00:a4:1c:01), most in 10 s: 67, from 39.1393 s (switch1 power restored), most in 1 s: 30 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 39 samples, 1 unreachable, longest interval 52.8557 s.
- switch2 · 59 samples, 0 unreachable, longest interval 33.031 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **switch1 power lost**: first state other than connected: switch2 connecting at 10.867 s; first unreachable sample: switch1 at 9.866 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: no (switch1 unreachable, switch2 peer port not running).
- **switch1 power restored**: first state other than connected: none; first unreachable sample: none; traffic back: host1-to-host2-via-switch2 no outage, host2-to-host3-via-switch2 no outage, host1-to-host2-via-switch1 at 40.869 s, host2-to-host3-via-switch1 no outage, host1-to-host3-via-switch2 no outage, host1-to-host3-via-switch1 at 40.869 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch2 connected, switch1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.135 | 3.865 | 188 | 132 |
| switch1 | ether2 | -0.135 | 3.865 | 21 | 21 |
| switch1 | ether3 | -0.135 | 3.865 | 409 | 572 |
| switch1 | ether4 | -0.135 | 3.865 | 573 | 411 |
| switch1 | ether5 | -0.135 | 3.865 | 492 | 491 |
| switch1 | host1 | -0.135 | 3.865 | 409 | 572 |
| switch1 | host2 | -0.135 | 3.865 | 573 | 411 |
| switch1 | host3 | -0.135 | 3.865 | 492 | 491 |
| switch1 | mgmt | -0.135 | 3.865 | 187 | 131 |
| switch2 | ether1 | -0.135 | 3.866 | 38 | 28 |
| switch2 | ether2 | -0.135 | 3.866 | 12 | 12 |
| switch2 | ether3 | -0.135 | 3.866 | 485 | 489 |
| switch2 | ether4 | -0.135 | 3.866 | 489 | 486 |
| switch2 | ether5 | -0.135 | 3.866 | 488 | 487 |
| switch2 | host1 | -0.135 | 3.866 | 485 | 489 |
| switch2 | host2 | -0.135 | 3.866 | 489 | 486 |
| switch2 | host3 | -0.135 | 3.866 | 488 | 487 |
| switch2 | mgmt | -0.135 | 3.866 | 38 | 28 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.865 | 8.866 | 40 | 27 |
| switch1 | ether2 | 3.865 | 8.866 | 13 | 13 |
| switch1 | ether3 | 3.865 | 8.866 | 405 | 561 |
| switch1 | ether4 | 3.865 | 8.866 | 565 | 401 |
| switch1 | ether5 | 3.865 | 8.866 | 484 | 480 |
| switch1 | bridge | 3.865 | 8.866 | 0 | 3 |
| switch1 | host1 | 3.865 | 8.866 | 506 | 702 |
| switch1 | host2 | 3.865 | 8.866 | 706 | 502 |
| switch1 | host3 | 3.865 | 8.866 | 605 | 601 |
| switch1 | lo | 3.865 | 8.866 | 1 | 1 |
| switch1 | mgmt | 3.865 | 8.866 | 52 | 36 |
| switch2 | ether1 | 3.866 | 8.867 | 41 | 27 |
| switch2 | ether2 | 3.866 | 8.867 | 13 | 13 |
| switch2 | ether3 | 3.866 | 8.867 | 484 | 480 |
| switch2 | ether4 | 3.866 | 8.867 | 484 | 482 |
| switch2 | ether5 | 3.866 | 8.867 | 486 | 480 |
| switch2 | bridge | 3.866 | 8.867 | 0 | 3 |
| switch2 | host1 | 3.866 | 8.867 | 605 | 601 |
| switch2 | host2 | 3.866 | 8.867 | 605 | 603 |
| switch2 | host3 | 3.866 | 8.867 | 607 | 601 |
| switch2 | lo | 3.866 | 8.867 | 1 | 1 |
| switch2 | mgmt | 3.866 | 8.867 | 52 | 35 |

**switch1 power lost**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | no sample in this window | — | — | — | — |
| switch2 | ether1 | 8.867 | 28.869 | 203 | 153 |
| switch2 | ether2 | 8.867 | 28.869 | 2 | 2 |
| switch2 | ether3 | 8.867 | 28.869 | 4479 | 5271 |
| switch2 | ether4 | 8.867 | 28.869 | 5271 | 4479 |
| switch2 | ether5 | 8.867 | 28.869 | 4875 | 4874 |
| switch2 | bridge | 8.867 | 28.869 | 2 | 0 |
| switch2 | host1 | 8.867 | 28.869 | 4358 | 5150 |
| switch2 | host2 | 8.867 | 28.869 | 5150 | 4358 |
| switch2 | host3 | 8.867 | 28.869 | 4754 | 4753 |
| switch2 | mgmt | 8.867 | 28.869 | 194 | 147 |

**switch1 power restored**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 8.866 | 84.724 | 406 | 315 |
| switch1 | ether2 | 8.866 | 84.724 | 134 | 127 |
| switch1 | ether3 | 8.866 | 84.724 | 4339 | 6033 |
| switch1 | ether4 | 8.866 | 84.724 | 6049 | 4332 |
| switch1 | ether5 | 8.866 | 84.724 | 5189 | 5190 |
| switch1 | bridge | 8.866 | 84.724 | 0 | 8 |
| switch1 | host1 | 8.866 | 84.724 | 4339 | 6033 |
| switch1 | host2 | 8.866 | 84.724 | 6049 | 4332 |
| switch1 | host3 | 8.866 | 84.724 | 5189 | 5190 |
| switch1 | lo | 8.866 | 84.724 | 2 | 2 |
| switch1 | mgmt | 8.866 | 84.724 | 343 | 245 |
| switch2 | ether1 | 28.869 | 84.902 | 324 | 235 |
| switch2 | ether2 | 28.869 | 84.902 | 142 | 138 |
| switch2 | ether3 | 28.869 | 84.902 | 7931 | 8413 |
| switch2 | ether4 | 28.869 | 84.902 | 8411 | 7923 |
| switch2 | ether5 | 28.869 | 84.902 | 8175 | 8155 |
| switch2 | bridge | 28.869 | 84.902 | 4 | 16 |
| switch2 | host1 | 28.869 | 84.902 | 7931 | 8413 |
| switch2 | host2 | 28.869 | 84.902 | 8411 | 7923 |
| switch2 | host3 | 28.869 | 84.902 | 8175 | 8155 |
| switch2 | lo | 28.869 | 84.902 | 2 | 2 |
| switch2 | mgmt | 28.869 | 84.902 | 327 | 233 |

**Power recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 84.724 | 89.724 | 48 | 32 |
| switch1 | ether2 | 84.724 | 89.724 | 12 | 12 |
| switch1 | ether3 | 84.724 | 89.724 | 502 | 703 |
| switch1 | ether4 | 84.724 | 89.724 | 702 | 503 |
| switch1 | ether5 | 84.724 | 89.724 | 602 | 603 |
| switch1 | host1 | 84.724 | 89.724 | 502 | 703 |
| switch1 | host2 | 84.724 | 89.724 | 702 | 503 |
| switch1 | host3 | 84.724 | 89.724 | 602 | 603 |
| switch1 | mgmt | 84.724 | 89.724 | 48 | 32 |
| switch2 | ether1 | 84.902 | 89.902 | 46 | 33 |
| switch2 | ether2 | 84.902 | 89.902 | 12 | 12 |
| switch2 | ether3 | 84.902 | 89.902 | 601 | 601 |
| switch2 | ether4 | 84.902 | 89.902 | 600 | 601 |
| switch2 | ether5 | 84.902 | 89.902 | 600 | 601 |
| switch2 | host1 | 84.902 | 89.902 | 601 | 601 |
| switch2 | host2 | 84.902 | 89.902 | 600 | 601 |
| switch2 | host3 | 84.902 | 89.902 | 600 | 601 |
| switch2 | mgmt | 84.902 | 89.902 | 46 | 33 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 59 samples, 0 unreachable, longest interval 33.1302 s.
- host2 · 59 samples, 0 unreachable, longest interval 33.1189 s.
- host3 · 59 samples, 0 unreachable, longest interval 33.1217 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.134 | 3.867 | 565 | 403 |
| host1 | eth2 | -0.134 | 3.867 | 483 | 481 |
| host2 | eth1 | -0.133 | 3.867 | 403 | 566 |
| host2 | eth2 | -0.133 | 3.867 | 483 | 485 |
| host3 | eth1 | -0.133 | 3.868 | 476 | 478 |
| host3 | eth2 | -0.133 | 3.868 | 476 | 478 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.867 | 8.867 | 696 | 502 |
| host1 | eth2 | 3.867 | 8.867 | 599 | 604 |
| host2 | eth1 | 3.867 | 8.868 | 502 | 705 |
| host2 | eth2 | 3.867 | 8.868 | 604 | 606 |
| host3 | eth1 | 3.868 | 8.868 | 601 | 605 |
| host3 | eth2 | 3.868 | 8.868 | 601 | 607 |

**switch1 power lost**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 8.867 | 28.869 | 36 | 26 |
| host1 | eth2 | 8.867 | 28.869 | 5155 | 4364 |
| host2 | eth1 | 8.868 | 28.870 | 24 | 34 |
| host2 | eth2 | 8.868 | 28.870 | 4363 | 5158 |
| host3 | eth1 | 8.868 | 28.870 | 36 | 33 |
| host3 | eth2 | 8.868 | 28.870 | 4758 | 4760 |

**switch1 power restored**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 28.869 | 85.001 | 6196 | 4454 |
| host1 | eth2 | 28.869 | 85.001 | 8422 | 7938 |
| host2 | eth1 | 28.870 | 84.991 | 4452 | 6206 |
| host2 | eth2 | 28.870 | 84.991 | 7927 | 8413 |
| host3 | eth1 | 28.870 | 84.994 | 5331 | 5326 |
| host3 | eth2 | 28.870 | 84.994 | 8165 | 8183 |

**Power recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 85.001 | 90.001 | 701 | 500 |
| host1 | eth2 | 85.001 | 90.001 | 601 | 601 |
| host2 | eth1 | 84.991 | 89.991 | 501 | 701 |
| host2 | eth2 | 84.991 | 89.991 | 601 | 600 |
| host3 | eth1 | 84.994 | 89.994 | 601 | 601 |
| host3 | eth2 | 84.994 | 89.994 | 601 | 600 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -2.24232 to 93.4836 s, switch2 -2.21571 to 93.5184 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.822 | test | primary-power-loss started in lab small-l34 |
| -2.274 | state | lab state before the test, try 1: pass |
| -2.242 | switch1 log | script,info networka primary-power-loss start |
| -2.216 | switch2 log | script,info networka primary-power-loss start |
| -2.214 | switch log | marker 'networka primary-power-loss start' written on switch1, switch2 |
| -1.927 | state | check before the steps: pass |
| -1.927 | state | Both switches run the RouterOS version under test. pass |
| -1.927 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -1.927 | state | Both switches run with spanning tree off. pass |
| -1.927 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| -1.927 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| -1.927 | state | Both cables of every host are eligible in its LACP bond. pass |
| -1.927 | state | Both cables of every host collect and distribute. pass |
| -0.135 | state | watching MLAG state on switch1, switch2 |
| -0.135 | state | watching host bonds on host1, host2, host3 |
| -0.135 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.135 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.134 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:1c:02 |
| -0.134 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:1c:02 |
| -0.133 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:1c:03 |
| -0.133 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:1c:03 |
| -0.133 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:1c:04 |
| -0.133 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:1c:04 |
| -0.116 | capture | started at host1:bond0 |
| -0.065 | capture | started at host1:eth1 |
| -0.065 | capture | started at host1:eth2 |
| -0.065 | capture | started at host2:bond0 |
| -0.065 | capture | started at host2:eth1 |
| -0.065 | capture | started at host2:eth2 |
| -0.065 | capture | started at host3:bond0 |
| -0.065 | capture | started at host3:eth1 |
| -0.065 | capture | started at host3:eth2 |
| -0.065 | capture | started at switch2:eth1 |
| -0.012 | host1-to-host2-via-switch2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.010 | host2-to-host3-via-switch2 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.008 | host1-to-host2-via-switch1 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.005 | host2-to-host3-via-switch1 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.003 | host1-to-host3-via-switch2 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host1-to-host3-via-switch1 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.954 | quiet window | clean |
| 3.954 | step | Baseline |
| 8.955 | step | switch1 power lost |
| 9.105 | power | cutting power to switch1 |
| 9.385 | power | switch1 off and all data cables down |
| 9.866 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 9.867 | host1 eth1 | carrier yes → no, eligible yes → no; between 8.867 and 9.922 s |
| 9.868 | host2 eth1 | carrier yes → no, eligible yes → no; between 8.867 and 9.922 s |
| 9.868 | host3 eth1 | carrier yes → no, eligible yes → no; between 8.868 and 9.915 s |
| 9.901 | switch2 log | interface,info ether2 link down |
| 9.903 | switch2 log | bridge,warning "bridge" peer link down |
| 10.867 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 10.867 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:a4:1c:02 → 52:54:00:0b:d6:02; between 9.867 and 10.932 s |
| 10.868 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:a4:1c:03 → 52:54:00:0b:d6:03; between 9.868 and 10.922 s |
| 10.869 | host3 eth2 | aggregator 1 → 2, partner system 52:54:00:a4:1c:04 → 52:54:00:0b:d6:04; between 9.868 and 10.933 s |
| 11.867 | switch2 MLAG | mlag-state peer port not running, mlag-active-role — |
| 29.385 | step | switch1 power restored |
| 29.422 | power | restoring power to switch1 |
| 29.869 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 29.869 | host1 eth1 | carrier no → yes, eligible no → yes; between 28.868 and 63.000 s |
| 29.869 | host1 eth2 | aggregator 2 → 1, partner system 52:54:00:0b:d6:02 → 52:54:00:a4:1c:02; between 28.868 and 63.000 s |
| 29.870 | host2 eth1 | carrier no → yes, eligible no → yes; between 28.869 and 62.989 s |
| 29.870 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:0b:d6:03 → 52:54:00:a4:1c:03; between 28.869 and 62.989 s |
| 29.870 | host3 eth1 | carrier no → yes, eligible no → yes; between 28.870 and 62.992 s |
| 29.870 | host3 eth2 | aggregator 2 → 1, partner system 52:54:00:0b:d6:04 → 52:54:00:a4:1c:04; between 28.870 and 62.992 s |
| 29.912 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 34.920 | switch2 log | bridge,warning "bridge" peer link down |
| 40.869 | host1-to-host2-via-switch1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 0 of 1, host1:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1, host3:eth1 0 of 1, host3:eth2 0 of 1, switch2:eth1 0 of 1; lost replies seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, host3:eth1 0 of 1, host3:eth2 0 of 1, switch2:eth1 0 of 1 |
| 40.869 | host1-to-host3-via-switch1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 0 of 1, host1:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, host3:eth1 0 of 1, host3:eth2 1 of 1, switch2:eth1 0 of 1; lost replies seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, host3:eth1 1 of 1, host3:eth2 0 of 1, switch2:eth1 0 of 1 |
| 62.722 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 62.989 | power | switch1 running and all data cables up |
| 69.271 | recovery | full lab state after the power loss of switch1: pass |
| 85.271 | step | Power recovery |
| 90.272 | state | MLAG-state sampling stopped |
| 90.272 | state | host-bond sampling stopped |
| 90.272 | steps | last step ended |
| 91.154 | state | check after the steps: pass |
| 91.154 | state | Both switches run the RouterOS version under test. pass |
| 91.154 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 91.154 | state | Both switches run with spanning tree off. pass |
| 91.154 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| 91.154 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| 91.154 | state | Both cables of every host are eligible in its LACP bond. pass |
| 91.154 | state | Both cables of every host collect and distribute. pass |
| 91.154 | streams | measurement ended; captures wait for final replies |
| 93.460 | stopped | captures and streams stopped |
| 93.484 | switch1 log | script,info networka primary-power-loss end |
| 93.518 | switch2 log | script,info networka primary-power-loss end |
| 93.528 | switch log | marker 'networka primary-power-loss end' written on switch1, switch2 |
