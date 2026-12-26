# PASS — secondary-reboot

Reboot the MLAG secondary switch2 with ping, UDP and TCP on both cables of every host. Prove the stream paths first, verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:bond0 → host2:bond0 | 4 s | 1 at one ping every 100 ms | 0 to 0.207028 s | pass |
| Reboot switch2 | host2:bond0 → host3:bond0 | 4 s | 2 at one ping every 100 ms | 0.105004 to 0.311999 s | pass |
| Reboot switch2 | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:bond0 → host3:bond0 | 4 s | 2 at one ping every 100 ms | 0.103025 to 0.311977 s | pass |
| Reboot switch2 | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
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

## Reboot of switch2

Reboot switch2 · pass

- Uptime before dispatch was 483 s. The switch reported 6 s at +9.18675 s.
- Full lab state was pass at +16.8312 s, against a 120 s limit.

## Transport streams

### host1-host2-udp-via-switch1 · UDP · PASS

**forward** · 883 received · 113024 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 0 s | 579 | 579 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 883 received · 113024 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 0 s | 579 | 579 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch1 · TCP · PASS

**forward** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 0 s | 579 | 579 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 0 s | 579 | 579 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host2-udp-via-switch2 · UDP · PASS

**forward** · 880 received · 112640 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 4 s | 579 | 576 | 3 datagrams lost at one every 50 ms, an outage of 0.1 to 0.2 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 17 | 17 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 882 received · 112896 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 4 s | 579 | 578 | 1 datagram lost at one every 50 ms, an outage of 0 to 0.1 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch2 · TCP · PASS

**forward** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 7.3 s | 579 | 579 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 7.3 s | 579 | 579 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 17 | 17 | no record late | pass |

### host2-host3-udp-via-switch1 · UDP · PASS

**forward** · 883 received · 113024 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 0 s | 579 | 579 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 883 received · 113024 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 0 s | 579 | 579 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch1 · TCP · PASS

**forward** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 0 s | 579 | 579 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 0 s | 579 | 579 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch2 · UDP · PASS

**forward** · 878 received · 112384 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 4 s | 579 | 575 | 4 datagrams lost at one every 50 ms, an outage of 0.15 to 0.25 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 17 | 17 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 878 received · 112384 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 4 s | 579 | 574 | 5 datagrams lost at one every 50 ms, an outage of 0.15 to 0.25 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch2 · TCP · PASS

**forward** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 7.3 s | 579 | 579 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 882 received · 225792 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 7.3 s | 579 | 579 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 17 | 17 | no record late | pass |

### host1-host3-udp-via-switch1 · UDP · PASS

**forward** · 883 received · 113024 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 0 s | 579 | 579 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 17 | 17 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 883 received · 113024 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 0 s | 579 | 579 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch1 · TCP · PASS

**forward** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 0 s | 579 | 579 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 0 s | 579 | 579 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch2 · UDP · PASS

**forward** · 878 received · 112384 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 4 s | 579 | 574 | 5 datagrams lost at one every 50 ms, an outage of 0.2 to 0.3 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 878 received · 112384 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 4 s | 579 | 574 | 5 datagrams lost at one every 50 ms, an outage of 0.15 to 0.25 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch2 · TCP · PASS

**forward** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 7.3 s | 579 | 576 | 3 records late, an outage of 0.623 to 0.673 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 7.3 s | 579 | 578 | 1 record late, an outage of 0.511 to 0.561 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 17 | 17 | no record late | pass |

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
- host1-to-host3-via-switch1 requests at host1:eth1 · 49 of 49 delivered pings.
- host1-to-host3-via-switch1 requests at host3:eth1 · 49 of 49 delivered pings.
- host1-to-host3-via-switch1 replies at host3:eth1 · 49 of 49 delivered pings.
- host1-to-host3-via-switch1 replies at host1:eth1 · 49 of 49 delivered pings.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 194 frames (100 from 52:54:00:3b:4c:01, 94 from 52:54:00:3c:1b:01), most in 10 s: 79, from 24.2718 s (Reboot switch2), most in 1 s: 36 · pass.
- switch2:eth1 · 194 frames (100 from 52:54:00:3b:4c:01, 94 from 52:54:00:3c:1b:01), most in 10 s: 79, from 24.2718 s (Reboot switch2), most in 1 s: 36 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 44 samples, 0 unreachable, longest interval 1.00027 s.
- switch2 · 38 samples, 2 unreachable, longest interval 5.00709 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch2**: first state other than connected: switch1 connecting at 9.846 s; first unreachable sample: switch2 at 9.848 s; traffic back: host1-to-host2-via-switch2 at 24.419 s, host2-to-host3-via-switch2 at 24.532 s, host1-to-host2-via-switch1 no outage, host2-to-host3-via-switch1 no outage, host1-to-host3-via-switch2 at 24.539 s, host1-to-host3-via-switch1 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.156 | 3.845 | 158 | 120 |
| switch1 | ether2 | -0.156 | 3.845 | 23 | 27 |
| switch1 | ether3 | -0.156 | 3.845 | 321 | 436 |
| switch1 | ether4 | -0.156 | 3.845 | 385 | 382 |
| switch1 | ether5 | -0.156 | 3.845 | 435 | 325 |
| switch1 | bridge | -0.156 | 3.845 | 0 | 3 |
| switch1 | host1 | -0.156 | 3.845 | 321 | 436 |
| switch1 | host2 | -0.156 | 3.845 | 385 | 382 |
| switch1 | host3 | -0.156 | 3.845 | 435 | 325 |
| switch1 | mgmt | -0.156 | 3.845 | 158 | 120 |
| switch2 | ether1 | -0.153 | 3.848 | 161 | 114 |
| switch2 | ether2 | -0.153 | 3.848 | 25 | 21 |
| switch2 | ether3 | -0.153 | 3.848 | 318 | 435 |
| switch2 | ether4 | -0.153 | 3.848 | 379 | 374 |
| switch2 | ether5 | -0.153 | 3.848 | 439 | 313 |
| switch2 | host1 | -0.153 | 3.848 | 318 | 435 |
| switch2 | host2 | -0.153 | 3.848 | 379 | 374 |
| switch2 | host3 | -0.153 | 3.848 | 439 | 313 |
| switch2 | lo | -0.153 | 3.848 | 1 | 1 |
| switch2 | mgmt | -0.153 | 3.848 | 163 | 116 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.845 | 8.845 | 48 | 32 |
| switch1 | ether2 | 3.845 | 8.845 | 12 | 12 |
| switch1 | ether3 | 3.845 | 8.845 | 504 | 700 |
| switch1 | ether4 | 3.845 | 8.845 | 612 | 602 |
| switch1 | ether5 | 3.845 | 8.845 | 701 | 513 |
| switch1 | host1 | 3.845 | 8.845 | 504 | 700 |
| switch1 | host2 | 3.845 | 8.845 | 612 | 602 |
| switch1 | host3 | 3.845 | 8.845 | 701 | 513 |
| switch1 | mgmt | 3.845 | 8.845 | 48 | 32 |
| switch2 | ether1 | 3.848 | 8.848 | 50 | 33 |
| switch2 | ether2 | 3.848 | 8.848 | 12 | 12 |
| switch2 | ether3 | 3.848 | 8.848 | 500 | 701 |
| switch2 | ether4 | 3.848 | 8.848 | 601 | 601 |
| switch2 | ether5 | 3.848 | 8.848 | 701 | 501 |
| switch2 | host1 | 3.848 | 8.848 | 500 | 701 |
| switch2 | host2 | 3.848 | 8.848 | 601 | 601 |
| switch2 | host3 | 3.848 | 8.848 | 701 | 501 |
| switch2 | mgmt | 3.848 | 8.848 | 50 | 33 |

**Reboot switch2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 8.845 | 37.848 | 330 | 262 |
| switch1 | ether2 | 8.845 | 37.848 | 55 | 72 |
| switch1 | ether3 | 8.845 | 37.848 | 4518 | 6150 |
| switch1 | ether4 | 8.845 | 37.848 | 5409 | 5393 |
| switch1 | ether5 | 8.845 | 37.848 | 6161 | 4533 |
| switch1 | bridge | 8.845 | 37.848 | 4 | 14 |
| switch1 | host1 | 8.845 | 37.848 | 4518 | 6150 |
| switch1 | host2 | 8.845 | 37.848 | 5409 | 5393 |
| switch1 | host3 | 8.845 | 37.848 | 6161 | 4533 |
| switch1 | lo | 8.845 | 37.848 | 1 | 1 |
| switch1 | mgmt | 8.845 | 37.848 | 331 | 261 |
| switch2 | ether1 | 8.848 | 37.147 | 363 | 261 |
| switch2 | ether2 | 8.848 | 37.147 | 61 | 46 |
| switch2 | ether3 | 8.848 | 37.147 | 1217 | 1713 |
| switch2 | ether4 | 8.848 | 37.147 | 1465 | 1468 |
| switch2 | ether5 | 8.848 | 37.147 | 1678 | 1225 |
| switch2 | bridge | 8.848 | 37.147 | 10 | 2 |
| switch2 | host1 | 8.848 | 37.147 | 1217 | 1713 |
| switch2 | host2 | 8.848 | 37.147 | 1465 | 1468 |
| switch2 | host3 | 8.848 | 37.147 | 1678 | 1225 |
| switch2 | lo | 8.848 | 37.147 | 1 | 1 |
| switch2 | mgmt | 8.848 | 37.147 | 335 | 239 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 37.848 | 42.849 | 47 | 31 |
| switch1 | ether2 | 37.848 | 42.849 | 12 | 12 |
| switch1 | ether3 | 37.848 | 42.849 | 503 | 701 |
| switch1 | ether4 | 37.848 | 42.849 | 624 | 603 |
| switch1 | ether5 | 37.848 | 42.849 | 701 | 524 |
| switch1 | host1 | 37.848 | 42.849 | 503 | 701 |
| switch1 | host2 | 37.848 | 42.849 | 624 | 603 |
| switch1 | host3 | 37.848 | 42.849 | 701 | 524 |
| switch1 | mgmt | 37.848 | 42.849 | 47 | 31 |
| switch2 | ether1 | 37.147 | 42.148 | 47 | 34 |
| switch2 | ether2 | 37.147 | 42.148 | 12 | 12 |
| switch2 | ether3 | 37.147 | 42.148 | 500 | 701 |
| switch2 | ether4 | 37.147 | 42.148 | 602 | 602 |
| switch2 | ether5 | 37.147 | 42.148 | 702 | 502 |
| switch2 | host1 | 37.147 | 42.148 | 500 | 701 |
| switch2 | host2 | 37.147 | 42.148 | 602 | 602 |
| switch2 | host3 | 37.147 | 42.148 | 702 | 502 |
| switch2 | mgmt | 37.147 | 42.148 | 47 | 34 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 44 samples, 0 unreachable, longest interval 1.00047 s.
- host2 · 44 samples, 0 unreachable, longest interval 1.00016 s.
- host3 · 44 samples, 0 unreachable, longest interval 1.00272 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.153 | 3.848 | 566 | 410 |
| host1 | eth2 | -0.153 | 3.848 | 566 | 404 |
| host2 | eth1 | -0.153 | 3.847 | 492 | 497 |
| host2 | eth2 | -0.153 | 3.847 | 485 | 485 |
| host3 | eth1 | -0.152 | 3.848 | 416 | 562 |
| host3 | eth2 | -0.152 | 3.848 | 402 | 560 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.848 | 8.848 | 699 | 507 |
| host1 | eth2 | 3.848 | 8.848 | 698 | 498 |
| host2 | eth1 | 3.847 | 8.847 | 604 | 612 |
| host2 | eth2 | 3.847 | 8.847 | 601 | 601 |
| host3 | eth1 | 3.848 | 8.849 | 511 | 699 |
| host3 | eth2 | 3.848 | 8.849 | 499 | 700 |

**Reboot switch2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 8.848 | 37.851 | 6151 | 4516 |
| host1 | eth2 | 8.848 | 37.851 | 1976 | 1407 |
| host2 | eth1 | 8.847 | 37.850 | 5386 | 5410 |
| host2 | eth2 | 8.847 | 37.850 | 1686 | 1683 |
| host3 | eth1 | 8.849 | 37.857 | 4542 | 6166 |
| host3 | eth2 | 8.849 | 37.857 | 1423 | 1945 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 37.851 | 42.852 | 701 | 509 |
| host1 | eth2 | 37.851 | 42.852 | 701 | 500 |
| host2 | eth1 | 37.850 | 42.850 | 614 | 628 |
| host2 | eth2 | 37.850 | 42.850 | 606 | 605 |
| host3 | eth1 | 37.857 | 42.857 | 523 | 701 |
| host3 | eth2 | 37.857 | 42.857 | 500 | 700 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -3.02017 to 46.3594 s, switch2 -2.97865 to 46.3828 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.644 | test | secondary-reboot started in lab small-l34 |
| -3.044 | state | lab state before the test, try 1: pass |
| -3.020 | switch1 log | script,info networka secondary-reboot start |
| -2.979 | switch2 log | script,info networka secondary-reboot start |
| -2.976 | switch log | marker 'networka secondary-reboot start' written on switch1, switch2 |
| -2.679 | state | check before the steps: pass |
| -2.679 | state | Both switches run the RouterOS version under test. pass |
| -2.679 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -2.679 | state | Both switches run with spanning tree off. pass |
| -2.679 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| -2.679 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| -2.679 | state | Both cables of every host are eligible in its LACP bond. pass |
| -2.679 | state | Both cables of every host collect and distribute. pass |
| -0.157 | state | watching MLAG state on switch1, switch2 |
| -0.157 | state | watching host bonds on host1, host2, host3 |
| -0.156 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.153 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:1b:03 |
| -0.153 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:1b:03 |
| -0.153 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.153 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:1b:02 |
| -0.153 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:1b:02 |
| -0.152 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:1b:04 |
| -0.152 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:1b:04 |
| -0.127 | capture | started at host1:bond0 |
| -0.127 | capture | started at host1:eth1 |
| -0.126 | capture | started at host1:eth2 |
| -0.126 | capture | started at host2:bond0 |
| -0.126 | capture | started at host2:eth1 |
| -0.126 | capture | started at host2:eth2 |
| -0.075 | capture | started at host3:bond0 |
| -0.075 | capture | started at host3:eth1 |
| -0.075 | capture | started at host3:eth2 |
| -0.075 | capture | started at switch1:eth1 |
| -0.075 | capture | started at switch2:eth1 |
| -0.021 | host1-to-host2-via-switch2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.017 | host2-to-host3-via-switch2 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.014 | host1-to-host2-via-switch1 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.010 | host2-to-host3-via-switch1 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.007 | host1-to-host3-via-switch2 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host1-to-host3-via-switch1 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.138 | quiet window | clean |
| 4.138 | step | Baseline |
| 9.138 | step | Reboot switch2 |
| 9.234 | reboot | dispatching the reboot to switch2 |
| 9.267 | switch1 log | bridge,warning "bridge" peer rebooted |
| 9.268 | reboot | switch2 command returned: accepted |
| 9.268 | switch1 log | bridge,warning "bridge" peer link down |
| 9.269 | switch2 log | bridge,warning "bridge" peer disconnected |
| 9.271 | switch2 log | bridge,warning "bridge" peer link down |
| 9.846 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 9.847 | host2 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:3c:1b:03 → 52:54:00:3b:4c:03; between 8.847 and 9.903 s |
| 9.848 | switch2 MLAG | unreachable: Device did not acknowledge the command |
| 9.849 | host1 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:3c:1b:02 → 52:54:00:3b:4c:02; between 8.848 and 9.904 s |
| 9.849 | host3 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:3c:1b:04 → 52:54:00:3b:4c:04; between 8.848 and 9.915 s |
| 15.848 | host2 eth2 | partner system 52:54:00:3b:4c:03 → 00:00:00:00:00:00; between 14.847 and 15.913 s |
| 15.849 | host1 eth2 | partner system 52:54:00:3b:4c:02 → 00:00:00:00:00:00; between 14.849 and 15.897 s |
| 15.852 | host3 eth2 | partner system 52:54:00:3b:4c:04 → 00:00:00:00:00:00; between 14.851 and 15.906 s |
| 15.855 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.848 | host2 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:3b:4c:03; between 15.848 and 16.914 s |
| 16.849 | host1 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:3b:4c:02; between 15.849 and 16.897 s |
| 16.852 | host3 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:3b:4c:04; between 15.851 and 16.917 s |
| 17.608 | switch2 log | interface,info lo link up |
| 17.608 | switch2 log | interface,info mgmt link up |
| 17.608 | switch2 log | interface,info host1 link up |
| 17.608 | switch2 log | interface,info host2 link up |
| 17.608 | switch2 log | interface,info host3 link up |
| 19.698 | recovery | full lab state after reboot of switch2: fail |
| 22.221 | switch2 log | bridge,warning "bridge" peer link down |
| 24.278 | switch2 log | interface,info host1 link down |
| 24.278 | switch2 log | interface,info host1 link up |
| 24.284 | switch2 log | interface,info host2 link down |
| 24.285 | switch2 log | interface,info host2 link up |
| 24.290 | switch2 log | interface,info host3 link down |
| 24.294 | switch2 log | interface,info host3 link up |
| 24.419 | host1-to-host2-via-switch2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination; lost requests seen at host1:eth1 0 of 1, host1:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, host3:eth1 0 of 1, host3:eth2 0 of 1, switch1:eth1 0 of 1 |
| 24.427 | host2-to-host3-via-switch2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.312 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 0 of 2, host1:eth2 0 of 2, host2:eth1 1 of 2, host2:eth2 1 of 2, host3:eth1 1 of 2, host3:eth2 0 of 2, switch1:eth1 0 of 2; lost replies seen at host1:eth1 0 of 2, host1:eth2 0 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, host3:eth1 0 of 2, host3:eth2 1 of 2, switch1:eth1 0 of 2 |
| 24.436 | host1-to-host3-via-switch2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, request absent at destination; lost requests seen at host1:eth1 0 of 2, host1:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, host3:eth1 0 of 2, host3:eth2 0 of 2, switch1:eth1 0 of 2 |
| 24.847 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.849 | host2 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:3b:4c:03 → 52:54:00:3c:1b:03; between 23.848 and 24.898 s |
| 24.850 | host1 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:3b:4c:02 → 52:54:00:3c:1b:02; between 23.850 and 24.915 s |
| 24.853 | host3 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:3b:4c:04 → 52:54:00:3c:1b:04; between 23.852 and 24.899 s |
| 25.146 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 26.065 | recovery | full lab state after reboot of switch2: pass |
| 38.066 | step | Reboot recovery |
| 43.066 | state | MLAG-state sampling stopped |
| 43.066 | state | host-bond sampling stopped |
| 43.067 | steps | last step ended |
| 43.952 | state | check after the steps: pass |
| 43.952 | state | Both switches run the RouterOS version under test. pass |
| 43.952 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 43.952 | state | Both switches run with spanning tree off. pass |
| 43.952 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| 43.952 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| 43.952 | state | Both cables of every host are eligible in its LACP bond. pass |
| 43.952 | state | Both cables of every host collect and distribute. pass |
| 43.952 | streams | measurement ended; captures wait for final replies |
| 46.326 | stopped | captures and streams stopped |
| 46.359 | switch1 log | script,info networka secondary-reboot end |
| 46.383 | switch2 log | script,info networka secondary-reboot end |
| 46.384 | switch log | marker 'networka secondary-reboot end' written on switch1, switch2 |
