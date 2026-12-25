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
| Reboot switch2 | host1:bond0 → host2:bond0 | 4 s | 2 at one ping every 100 ms | 0.103995 to 0.312022 s | pass |
| Reboot switch2 | host2:bond0 → host3:bond0 | 4 s | 2 at one ping every 100 ms | 0.104023 to 0.312056 s | pass |
| Reboot switch2 | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:bond0 → host3:bond0 | 4 s | 2 at one ping every 100 ms | 0.104065 to 0.312012 s | pass |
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

- Uptime before dispatch was 477 s. The switch reported 6 s at +9.14417 s.
- Full lab state was pass at +16.8736 s, against a 120 s limit.

## Transport streams

### host1-host2-udp-via-switch1 · UDP · PASS

**forward** · 883 received · 113024 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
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

**forward** · 879 received · 112512 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 4 s | 579 | 575 | 4 datagrams lost at one every 50 ms, an outage of 0.15 to 0.25 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 879 received · 112512 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 4 s | 579 | 575 | 4 datagrams lost at one every 50 ms, an outage of 0.15 to 0.25 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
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
| after the steps | 0 s | 18 | 18 | no record late | pass |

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
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 0 s | 579 | 579 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch1 · TCP · PASS

**forward** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 0 s | 579 | 579 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 0 s | 579 | 579 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch2 · UDP · PASS

**forward** · 879 received · 112512 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 4 s | 579 | 575 | 4 datagrams lost at one every 50 ms, an outage of 0.15 to 0.25 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 879 received · 112512 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 4 s | 579 | 575 | 4 datagrams lost at one every 50 ms, an outage of 0.15 to 0.25 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch2 · TCP · PASS

**forward** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 7.3 s | 579 | 579 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 7.3 s | 579 | 579 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch1 · UDP · PASS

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
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 0 s | 579 | 579 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch1 · TCP · PASS

**forward** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 0 s | 579 | 579 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 883 received · 226048 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 0 s | 579 | 579 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch2 · UDP · PASS

**forward** · 879 received · 112512 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 4 s | 579 | 575 | 4 datagrams lost at one every 50 ms, an outage of 0.15 to 0.25 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 879 received · 112512 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 4 s | 579 | 575 | 4 datagrams lost at one every 50 ms, an outage of 0.15 to 0.25 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch2 · TCP · PASS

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

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 44 samples, 0 unreachable, longest interval 1.00017 s.
- switch2 · 38 samples, 2 unreachable, longest interval 5.00742 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch2**: first state other than connected: switch1 connecting at 9.854 s; first unreachable sample: switch2 at 9.857 s; traffic back: host1-to-host2-via-switch2 at 24.419 s, host2-to-host3-via-switch2 at 24.427 s, host1-to-host2-via-switch1 no outage, host2-to-host3-via-switch1 no outage, host1-to-host3-via-switch2 at 24.435 s, host1-to-host3-via-switch1 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.147 | 3.854 | 172 | 125 |
| switch1 | ether2 | -0.147 | 3.854 | 22 | 26 |
| switch1 | ether3 | -0.147 | 3.854 | 570 | 494 |
| switch1 | ether4 | -0.147 | 3.854 | 570 | 493 |
| switch1 | ether5 | -0.147 | 3.854 | 412 | 568 |
| switch1 | bridge | -0.147 | 3.854 | 0 | 3 |
| switch1 | host1 | -0.147 | 3.854 | 570 | 494 |
| switch1 | host2 | -0.147 | 3.854 | 570 | 493 |
| switch1 | host3 | -0.147 | 3.854 | 412 | 568 |
| switch1 | mgmt | -0.147 | 3.854 | 172 | 125 |
| switch2 | ether1 | -0.144 | 3.856 | 186 | 133 |
| switch2 | ether2 | -0.144 | 3.856 | 24 | 20 |
| switch2 | ether3 | -0.144 | 3.856 | 421 | 573 |
| switch2 | ether4 | -0.144 | 3.856 | 495 | 496 |
| switch2 | ether5 | -0.144 | 3.856 | 576 | 411 |
| switch2 | host1 | -0.144 | 3.856 | 421 | 573 |
| switch2 | host2 | -0.144 | 3.856 | 495 | 496 |
| switch2 | host3 | -0.144 | 3.856 | 576 | 411 |
| switch2 | lo | -0.144 | 3.856 | 1 | 1 |
| switch2 | mgmt | -0.144 | 3.856 | 188 | 134 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.854 | 8.854 | 49 | 32 |
| switch1 | ether2 | 3.854 | 8.854 | 12 | 12 |
| switch1 | ether3 | 3.854 | 8.854 | 698 | 601 |
| switch1 | ether4 | 3.854 | 8.854 | 701 | 597 |
| switch1 | ether5 | 3.854 | 8.854 | 501 | 700 |
| switch1 | host1 | 3.854 | 8.854 | 698 | 601 |
| switch1 | host2 | 3.854 | 8.854 | 701 | 597 |
| switch1 | host3 | 3.854 | 8.854 | 501 | 700 |
| switch1 | mgmt | 3.854 | 8.854 | 49 | 32 |
| switch2 | ether1 | 3.856 | 8.857 | 49 | 31 |
| switch2 | ether2 | 3.856 | 8.857 | 12 | 12 |
| switch2 | ether3 | 3.856 | 8.857 | 506 | 701 |
| switch2 | ether4 | 3.856 | 8.857 | 600 | 601 |
| switch2 | ether5 | 3.856 | 8.857 | 700 | 506 |
| switch2 | host1 | 3.856 | 8.857 | 506 | 701 |
| switch2 | host2 | 3.856 | 8.857 | 600 | 601 |
| switch2 | host3 | 3.856 | 8.857 | 700 | 506 |
| switch2 | mgmt | 3.856 | 8.857 | 49 | 31 |

**Reboot switch2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 8.854 | 37.857 | 341 | 266 |
| switch1 | ether2 | 8.854 | 37.857 | 51 | 65 |
| switch1 | ether3 | 8.854 | 37.857 | 5571 | 5572 |
| switch1 | ether4 | 8.854 | 37.857 | 5859 | 5276 |
| switch1 | ether5 | 8.854 | 37.857 | 4999 | 5565 |
| switch1 | bridge | 8.854 | 37.857 | 4 | 12 |
| switch1 | host1 | 8.854 | 37.857 | 5571 | 5572 |
| switch1 | host2 | 8.854 | 37.857 | 5859 | 5276 |
| switch1 | host3 | 8.854 | 37.857 | 4999 | 5565 |
| switch1 | lo | 8.854 | 37.857 | 1 | 1 |
| switch1 | mgmt | 8.854 | 37.857 | 342 | 264 |
| switch2 | ether1 | 8.857 | 37.142 | 336 | 254 |
| switch2 | ether2 | 8.857 | 37.142 | 56 | 44 |
| switch2 | ether3 | 8.857 | 37.142 | 1235 | 1724 |
| switch2 | ether4 | 8.857 | 37.142 | 1466 | 1488 |
| switch2 | ether5 | 8.857 | 37.142 | 1707 | 1241 |
| switch2 | bridge | 8.857 | 37.142 | 10 | 2 |
| switch2 | host1 | 8.857 | 37.142 | 1235 | 1724 |
| switch2 | host2 | 8.857 | 37.142 | 1466 | 1488 |
| switch2 | host3 | 8.857 | 37.142 | 1707 | 1241 |
| switch2 | lo | 8.857 | 37.142 | 1 | 1 |
| switch2 | mgmt | 8.857 | 37.142 | 308 | 233 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 37.857 | 42.857 | 49 | 33 |
| switch1 | ether2 | 37.857 | 42.857 | 12 | 12 |
| switch1 | ether3 | 37.857 | 42.857 | 702 | 602 |
| switch1 | ether4 | 37.857 | 42.857 | 701 | 601 |
| switch1 | ether5 | 37.857 | 42.857 | 502 | 702 |
| switch1 | host1 | 37.857 | 42.857 | 702 | 602 |
| switch1 | host2 | 37.857 | 42.857 | 701 | 601 |
| switch1 | host3 | 37.857 | 42.857 | 502 | 702 |
| switch1 | mgmt | 37.857 | 42.857 | 49 | 33 |
| switch2 | ether1 | 37.142 | 42.142 | 47 | 34 |
| switch2 | ether2 | 37.142 | 42.142 | 12 | 12 |
| switch2 | ether3 | 37.142 | 42.142 | 500 | 701 |
| switch2 | ether4 | 37.142 | 42.142 | 600 | 601 |
| switch2 | ether5 | 37.142 | 42.142 | 700 | 501 |
| switch2 | host1 | 37.142 | 42.142 | 500 | 701 |
| switch2 | host2 | 37.142 | 42.142 | 600 | 601 |
| switch2 | host3 | 37.142 | 42.142 | 700 | 501 |
| switch2 | mgmt | 37.142 | 42.142 | 47 | 34 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 44 samples, 0 unreachable, longest interval 1.00033 s.
- host2 · 44 samples, 0 unreachable, longest interval 1.00132 s.
- host3 · 44 samples, 0 unreachable, longest interval 1.00069 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.144 | 3.857 | 483 | 564 |
| host1 | eth2 | -0.144 | 3.857 | 565 | 414 |
| host2 | eth1 | -0.144 | 3.858 | 483 | 561 |
| host2 | eth2 | -0.144 | 3.858 | 487 | 487 |
| host3 | eth1 | -0.142 | 3.858 | 560 | 400 |
| host3 | eth2 | -0.142 | 3.858 | 403 | 568 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.857 | 8.857 | 598 | 693 |
| host1 | eth2 | 3.857 | 8.857 | 696 | 503 |
| host2 | eth1 | 3.858 | 8.858 | 599 | 702 |
| host2 | eth2 | 3.858 | 8.858 | 603 | 600 |
| host3 | eth1 | 3.858 | 8.859 | 701 | 501 |
| host3 | eth2 | 3.858 | 8.859 | 504 | 698 |

**Reboot switch2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 8.857 | 37.860 | 5577 | 5577 |
| host1 | eth2 | 8.857 | 37.860 | 1982 | 1424 |
| host2 | eth1 | 8.858 | 37.862 | 5275 | 5862 |
| host2 | eth2 | 8.858 | 37.862 | 1711 | 1687 |
| host3 | eth1 | 8.859 | 37.863 | 5571 | 5002 |
| host3 | eth2 | 8.859 | 37.863 | 1431 | 1964 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 37.860 | 42.861 | 600 | 699 |
| host1 | eth2 | 37.860 | 42.861 | 701 | 500 |
| host2 | eth1 | 37.862 | 42.863 | 601 | 701 |
| host2 | eth2 | 37.862 | 42.863 | 601 | 600 |
| host3 | eth1 | 37.863 | 42.864 | 701 | 501 |
| host3 | eth2 | 37.863 | 42.864 | 502 | 700 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.637 | test | secondary-reboot started in lab small-l34 |
| -3.025 | state | lab state before the test, try 1: pass |
| -2.995 | switch1 log | script,info networka secondary-reboot start |
| -2.957 | switch2 log | script,info networka secondary-reboot start |
| -2.950 | switch log | marker 'networka secondary-reboot start' written on switch1, switch2 |
| -2.647 | state | check before the steps: pass |
| -2.647 | state | Both switches run the RouterOS version under test. pass |
| -2.647 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -2.647 | state | Both switches run with spanning tree off. pass |
| -2.647 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| -2.647 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| -2.647 | state | Both cables of every host are eligible in its LACP bond. pass |
| -2.647 | state | Both cables of every host collect and distribute. pass |
| -0.147 | state | watching MLAG state on switch1, switch2 |
| -0.147 | state | watching host bonds on host1, host2, host3 |
| -0.147 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.144 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.144 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f7:1e:02 |
| -0.144 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f7:1e:02 |
| -0.144 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f7:1e:03 |
| -0.144 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f7:1e:03 |
| -0.142 | host3 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:f7:1e:04 |
| -0.142 | host3 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:f7:1e:04 |
| -0.073 | capture | started at host1:bond0 |
| -0.073 | capture | started at host1:eth1 |
| -0.073 | capture | started at host1:eth2 |
| -0.073 | capture | started at host2:bond0 |
| -0.072 | capture | started at host2:eth1 |
| -0.072 | capture | started at host2:eth2 |
| -0.072 | capture | started at host3:bond0 |
| -0.072 | capture | started at host3:eth1 |
| -0.072 | capture | started at host3:eth2 |
| -0.072 | capture | started at switch1:eth1 |
| -0.018 | host1-to-host2-via-switch2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.015 | host2-to-host3-via-switch2 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.012 | host1-to-host2-via-switch1 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.008 | host2-to-host3-via-switch1 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.005 | host1-to-host3-via-switch2 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host1-to-host3-via-switch1 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.122 | quiet window | clean |
| 4.122 | step | Baseline |
| 9.122 | step | Reboot switch2 |
| 9.207 | reboot | dispatching the reboot to switch2 |
| 9.246 | switch1 log | bridge,warning "bridge" peer rebooted |
| 9.246 | switch1 log | bridge,warning "bridge" peer link down |
| 9.247 | switch2 log | bridge,warning "bridge" peer disconnected |
| 9.249 | switch2 log | bridge,warning "bridge" peer link down |
| 9.250 | reboot | switch2 command returned: accepted |
| 9.854 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 9.857 | switch2 MLAG | unreachable: Device did not acknowledge the command |
| 9.857 | host1 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:f7:1e:02 → 52:54:00:dc:43:02; between 8.857 and 9.923 s |
| 9.858 | host2 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:f7:1e:03 → 52:54:00:dc:43:03; between 8.858 and 9.908 s |
| 9.860 | host3 eth2 | aggregator 2 → 1, eligible yes → no, partner system 52:54:00:f7:1e:04 → 52:54:00:dc:43:04; between 8.859 and 9.916 s |
| 15.858 | host1 eth2 | partner system 52:54:00:dc:43:02 → 00:00:00:00:00:00; between 14.858 and 15.905 s |
| 15.860 | host2 eth2 | partner system 52:54:00:dc:43:03 → 00:00:00:00:00:00; between 14.859 and 15.915 s |
| 15.861 | host3 eth2 | partner system 52:54:00:dc:43:04 → 00:00:00:00:00:00; between 14.860 and 15.908 s |
| 15.864 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.858 | host1 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:dc:43:02; between 15.858 and 16.908 s |
| 16.860 | host2 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:dc:43:03; between 15.859 and 16.925 s |
| 16.861 | host3 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:dc:43:04; between 15.860 and 16.926 s |
| 17.556 | switch2 log | interface,info lo link up |
| 17.556 | switch2 log | interface,info mgmt link up |
| 17.556 | switch2 log | interface,info host1 link up |
| 17.556 | switch2 log | interface,info host2 link up |
| 17.556 | switch2 log | interface,info host3 link up |
| 19.701 | recovery | full lab state after reboot of switch2: fail |
| 22.325 | switch2 log | bridge,warning "bridge" peer link down |
| 24.258 | switch2 log | interface,info host1 link down |
| 24.258 | switch2 log | interface,info host1 link up |
| 24.266 | switch2 log | interface,info host2 link down |
| 24.266 | switch2 log | interface,info host2 link up |
| 24.271 | switch2 log | interface,info host3 link down |
| 24.275 | switch2 log | interface,info host3 link up |
| 24.315 | host1-to-host2-via-switch2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination; lost requests seen at host1:eth1 0 of 2, host1:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, host3:eth1 0 of 2, host3:eth2 0 of 2, switch1:eth1 0 of 2 |
| 24.323 | host2-to-host3-via-switch2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination; lost requests seen at host1:eth1 0 of 2, host1:eth2 0 of 2, host2:eth1 0 of 2, host2:eth2 2 of 2, host3:eth1 0 of 2, host3:eth2 0 of 2, switch1:eth1 0 of 2 |
| 24.331 | host1-to-host3-via-switch2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination; lost requests seen at host1:eth1 0 of 2, host1:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, host3:eth1 0 of 2, host3:eth2 0 of 2, switch1:eth1 0 of 2 |
| 24.856 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.859 | host1 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:dc:43:02 → 52:54:00:f7:1e:02; between 23.858 and 24.914 s |
| 24.861 | host2 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:dc:43:03 → 52:54:00:f7:1e:03; between 23.860 and 24.926 s |
| 24.862 | host3 eth2 | aggregator 1 → 2, eligible no → yes, partner system 52:54:00:dc:43:04 → 52:54:00:f7:1e:04; between 23.861 and 24.916 s |
| 25.141 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 26.081 | recovery | full lab state after reboot of switch2: pass |
| 38.081 | step | Reboot recovery |
| 43.082 | state | MLAG-state sampling stopped |
| 43.082 | state | host-bond sampling stopped |
| 43.082 | steps | last step ended |
| 43.985 | state | check after the steps: pass |
| 43.985 | state | Both switches run the RouterOS version under test. pass |
| 43.985 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 43.985 | state | Both switches run with spanning tree off. pass |
| 43.985 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| 43.985 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| 43.985 | state | Both cables of every host are eligible in its LACP bond. pass |
| 43.985 | state | Both cables of every host collect and distribute. pass |
| 43.985 | streams | measurement ended; captures wait for final replies |
| 46.384 | stopped | captures and streams stopped |
| 46.406 | switch1 log | script,info networka secondary-reboot end |
| 46.441 | switch2 log | script,info networka secondary-reboot end |
| 46.449 | switch log | marker 'networka secondary-reboot end' written on switch1, switch2 |
