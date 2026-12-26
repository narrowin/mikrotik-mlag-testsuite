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
| Reboot switch2 | host1:bond0 → host2:bond0 | 4 s | 24 at one ping every 100 ms | 2.28701 to 2.49591 s | pass |
| Reboot switch2 | host2:bond0 → host3:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:bond0 → host3:bond0 | 4 s | 24 at one ping every 100 ms | 2.28801 to 2.49573 s | pass |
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

- Uptime before dispatch was 453 s. The switch reported 6 s at +9.35572 s.
- Full lab state was pass at +16.9961 s, against a 120 s limit.

## Transport streams

### host1-host2-udp-via-switch1 · UDP · PASS

**forward** · 882 received · 112896 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 0 s | 582 | 582 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 882 received · 112896 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 0 s | 582 | 582 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch1 · TCP · PASS

**forward** · 882 received · 225792 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 0 s | 582 | 582 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 882 received · 225792 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 0 s | 582 | 582 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host2-udp-via-switch2 · UDP · PASS

**forward** · 832 received · 106496 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 4 s | 582 | 532 | 50 datagrams lost at one every 50 ms, an outage of 2.35 to 2.45 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 882 received · 112896 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 4 s | 582 | 582 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch2 · TCP · PASS

**forward** · 882 received · 225792 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 7.3 s | 582 | 527 | 55 records late, an outage of 3.201 to 3.251 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 882 received · 225792 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 7.3 s | 582 | 534 | 48 records late, an outage of 2.856 to 2.906 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch1 · UDP · PASS

**forward** · 882 received · 112896 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 0 s | 582 | 582 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 882 received · 112896 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 0 s | 582 | 582 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch1 · TCP · PASS

**forward** · 882 received · 225792 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 0 s | 582 | 582 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 882 received · 225792 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 0 s | 582 | 582 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch2 · UDP · PASS

**forward** · 882 received · 112896 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 4 s | 582 | 582 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 882 received · 112896 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 4 s | 582 | 582 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch2 · TCP · PASS

**forward** · 882 received · 225792 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 7.3 s | 582 | 582 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 882 received · 225792 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 7.3 s | 582 | 582 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch1 · UDP · PASS

**forward** · 882 received · 112896 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 0 s | 582 | 582 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 882 received · 112896 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 0 s | 582 | 582 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch1 · TCP · PASS

**forward** · 882 received · 225792 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 0 s | 582 | 582 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 882 received · 225792 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 0 s | 582 | 582 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch2 · UDP · PASS

**forward** · 832 received · 106496 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 4 s | 582 | 532 | 50 datagrams lost at one every 50 ms, an outage of 2.35 to 2.45 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 882 received · 112896 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 4 s | 582 | 582 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch2 · TCP · PASS

**forward** · 882 received · 225792 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 7.3 s | 582 | 530 | 52 records late, an outage of 3.1 to 3.15 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 882 received · 225792 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 7.3 s | 582 | 535 | 47 records late, an outage of 2.85 to 2.9 s, within 7.3 s | pass |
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

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 187 frames (96 from 52:54:00:0b:d6:01, 91 from 52:54:00:a4:1c:01), most in 10 s: 70, from 23.7833 s (Reboot switch2), most in 1 s: 34 · pass.
- switch2:eth1 · 187 frames (96 from 52:54:00:0b:d6:01, 91 from 52:54:00:a4:1c:01), most in 10 s: 70, from 23.7833 s (Reboot switch2), most in 1 s: 34 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 44 samples, 0 unreachable, longest interval 1.00015 s.
- switch2 · 38 samples, 2 unreachable, longest interval 5.0071 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch2**: first state other than connected: switch1 connecting at 9.865 s; first unreachable sample: switch2 at 9.866 s; traffic back: host1-to-host2-via-switch2 at 11.429 s, host2-to-host3-via-switch2 no outage, host1-to-host2-via-switch1 no outage, host2-to-host3-via-switch1 no outage, host1-to-host3-via-switch2 at 11.437 s, host1-to-host3-via-switch1 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.136 | 3.865 | 55 | 42 |
| switch1 | ether2 | -0.136 | 3.865 | 18 | 15 |
| switch1 | ether3 | -0.136 | 3.865 | 486 | 490 |
| switch1 | ether4 | -0.136 | 3.865 | 408 | 567 |
| switch1 | ether5 | -0.136 | 3.865 | 571 | 408 |
| switch1 | host1 | -0.136 | 3.865 | 486 | 490 |
| switch1 | host2 | -0.136 | 3.865 | 408 | 567 |
| switch1 | host3 | -0.136 | 3.865 | 571 | 408 |
| switch1 | mgmt | -0.136 | 3.865 | 55 | 42 |
| switch2 | ether1 | -0.135 | 3.865 | 34 | 25 |
| switch2 | ether2 | -0.135 | 3.865 | 11 | 13 |
| switch2 | ether3 | -0.135 | 3.865 | 372 | 371 |
| switch2 | ether4 | -0.135 | 3.865 | 429 | 314 |
| switch2 | ether5 | -0.135 | 3.865 | 312 | 428 |
| switch2 | host1 | -0.135 | 3.865 | 372 | 371 |
| switch2 | host2 | -0.135 | 3.865 | 429 | 314 |
| switch2 | host3 | -0.135 | 3.865 | 312 | 428 |
| switch2 | mgmt | -0.135 | 3.865 | 34 | 25 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.865 | 8.865 | 50 | 34 |
| switch1 | ether2 | 3.865 | 8.865 | 11 | 11 |
| switch1 | ether3 | 3.865 | 8.865 | 600 | 600 |
| switch1 | ether4 | 3.865 | 8.865 | 499 | 700 |
| switch1 | ether5 | 3.865 | 8.865 | 700 | 499 |
| switch1 | host1 | 3.865 | 8.865 | 600 | 600 |
| switch1 | host2 | 3.865 | 8.865 | 499 | 700 |
| switch1 | host3 | 3.865 | 8.865 | 700 | 499 |
| switch1 | mgmt | 3.865 | 8.865 | 50 | 34 |
| switch2 | ether1 | 3.865 | 8.865 | 45 | 29 |
| switch2 | ether2 | 3.865 | 8.865 | 12 | 12 |
| switch2 | ether3 | 3.865 | 8.865 | 597 | 599 |
| switch2 | ether4 | 3.865 | 8.865 | 696 | 499 |
| switch2 | ether5 | 3.865 | 8.865 | 497 | 695 |
| switch2 | host1 | 3.865 | 8.865 | 597 | 599 |
| switch2 | host2 | 3.865 | 8.865 | 696 | 499 |
| switch2 | host3 | 3.865 | 8.865 | 497 | 695 |
| switch2 | mgmt | 3.865 | 8.865 | 45 | 29 |

**Reboot switch2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 8.865 | 37.868 | 321 | 246 |
| switch1 | ether2 | 8.865 | 37.868 | 52 | 66 |
| switch1 | ether3 | 8.865 | 37.868 | 5096 | 4989 |
| switch1 | ether4 | 8.865 | 37.868 | 4826 | 5510 |
| switch1 | ether5 | 8.865 | 37.868 | 5451 | 4884 |
| switch1 | bridge | 8.865 | 37.868 | 4 | 12 |
| switch1 | host1 | 8.865 | 37.868 | 5096 | 4989 |
| switch1 | host2 | 8.865 | 37.868 | 4826 | 5510 |
| switch1 | host3 | 8.865 | 37.868 | 5451 | 4884 |
| switch1 | lo | 8.865 | 37.868 | 1 | 1 |
| switch1 | mgmt | 8.865 | 37.868 | 323 | 246 |
| switch2 | ether1 | 8.865 | 37.950 | 365 | 264 |
| switch2 | ether2 | 8.865 | 37.950 | 59 | 47 |
| switch2 | ether3 | 8.865 | 37.950 | 1669 | 1677 |
| switch2 | ether4 | 8.865 | 37.950 | 1943 | 1391 |
| switch2 | ether5 | 8.865 | 37.950 | 1394 | 1938 |
| switch2 | bridge | 8.865 | 37.950 | 10 | 2 |
| switch2 | host1 | 8.865 | 37.950 | 1669 | 1677 |
| switch2 | host2 | 8.865 | 37.950 | 1943 | 1391 |
| switch2 | host3 | 8.865 | 37.950 | 1394 | 1938 |
| switch2 | lo | 8.865 | 37.950 | 1 | 1 |
| switch2 | mgmt | 8.865 | 37.950 | 337 | 241 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 37.868 | 42.868 | 49 | 35 |
| switch1 | ether2 | 37.868 | 42.868 | 12 | 12 |
| switch1 | ether3 | 37.868 | 42.868 | 601 | 601 |
| switch1 | ether4 | 37.868 | 42.868 | 501 | 701 |
| switch1 | ether5 | 37.868 | 42.868 | 701 | 501 |
| switch1 | host1 | 37.868 | 42.868 | 601 | 601 |
| switch1 | host2 | 37.868 | 42.868 | 501 | 701 |
| switch1 | host3 | 37.868 | 42.868 | 701 | 501 |
| switch1 | mgmt | 37.868 | 42.868 | 49 | 35 |
| switch2 | ether1 | 37.950 | 42.950 | 48 | 35 |
| switch2 | ether2 | 37.950 | 42.950 | 12 | 12 |
| switch2 | ether3 | 37.950 | 42.950 | 600 | 601 |
| switch2 | ether4 | 37.950 | 42.950 | 700 | 501 |
| switch2 | ether5 | 37.950 | 42.950 | 501 | 701 |
| switch2 | host1 | 37.950 | 42.950 | 600 | 601 |
| switch2 | host2 | 37.950 | 42.950 | 700 | 501 |
| switch2 | host3 | 37.950 | 42.950 | 501 | 701 |
| switch2 | mgmt | 37.950 | 42.950 | 48 | 35 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 44 samples, 0 unreachable, longest interval 1.00045 s.
- host2 · 44 samples, 0 unreachable, longest interval 1.00069 s.
- host3 · 44 samples, 0 unreachable, longest interval 1.00052 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.133 | 3.868 | 485 | 485 |
| host1 | eth2 | -0.133 | 3.868 | 485 | 489 |
| host2 | eth1 | -0.134 | 3.867 | 560 | 400 |
| host2 | eth2 | -0.134 | 3.867 | 404 | 560 |
| host3 | eth1 | -0.133 | 3.867 | 399 | 557 |
| host3 | eth2 | -0.133 | 3.867 | 559 | 401 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.868 | 8.868 | 595 | 595 |
| host1 | eth2 | 3.868 | 8.868 | 596 | 595 |
| host2 | eth1 | 3.867 | 8.867 | 705 | 504 |
| host2 | eth2 | 3.867 | 8.867 | 505 | 705 |
| host3 | eth1 | 3.867 | 8.868 | 504 | 706 |
| host3 | eth2 | 3.867 | 8.868 | 707 | 504 |

**Reboot switch2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 8.868 | 37.871 | 4994 | 5113 |
| host1 | eth2 | 8.868 | 37.871 | 1884 | 1699 |
| host2 | eth1 | 8.867 | 37.870 | 5508 | 4827 |
| host2 | eth2 | 8.867 | 37.870 | 1415 | 1977 |
| host3 | eth1 | 8.868 | 37.871 | 4882 | 5455 |
| host3 | eth2 | 8.868 | 37.871 | 1965 | 1424 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 37.871 | 42.871 | 599 | 597 |
| host1 | eth2 | 37.871 | 42.871 | 599 | 597 |
| host2 | eth1 | 37.870 | 42.871 | 703 | 504 |
| host2 | eth2 | 37.870 | 42.871 | 502 | 704 |
| host3 | eth1 | 37.871 | 42.871 | 502 | 701 |
| host3 | eth2 | 37.871 | 42.871 | 703 | 502 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -2.30575 to 46.3156 s, switch2 -2.27075 to 46.3544 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.888 | test | secondary-reboot started in lab small-l34 |
| -2.345 | state | lab state before the test, try 1: pass |
| -2.306 | switch1 log | script,info networka secondary-reboot start |
| -2.271 | switch2 log | script,info networka secondary-reboot start |
| -2.269 | switch log | marker 'networka secondary-reboot start' written on switch1, switch2 |
| -1.957 | state | check before the steps: pass |
| -1.957 | state | Both switches run the RouterOS version under test. pass |
| -1.957 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -1.957 | state | Both switches run with spanning tree off. pass |
| -1.957 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| -1.957 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| -1.957 | state | Both cables of every host are eligible in its LACP bond. pass |
| -1.957 | state | Both cables of every host collect and distribute. pass |
| -0.136 | state | watching MLAG state on switch1, switch2 |
| -0.136 | state | watching host bonds on host1, host2, host3 |
| -0.136 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.135 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.134 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:1c:03 |
| -0.134 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:1c:03 |
| -0.133 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:1c:04 |
| -0.133 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:1c:04 |
| -0.133 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:1c:02 |
| -0.133 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:1c:02 |
| -0.116 | capture | started at host1:bond0 |
| -0.065 | capture | started at host1:eth1 |
| -0.065 | capture | started at host1:eth2 |
| -0.065 | capture | started at host2:bond0 |
| -0.065 | capture | started at host2:eth1 |
| -0.065 | capture | started at host2:eth2 |
| -0.065 | capture | started at host3:bond0 |
| -0.065 | capture | started at host3:eth1 |
| -0.065 | capture | started at host3:eth2 |
| -0.065 | capture | started at switch1:eth1 |
| -0.065 | capture | started at switch2:eth1 |
| -0.013 | host1-to-host2-via-switch2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.010 | host2-to-host3-via-switch2 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.008 | host1-to-host2-via-switch1 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.006 | host2-to-host3-via-switch1 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.003 | host1-to-host3-via-switch2 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host1-to-host3-via-switch1 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.956 | quiet window | clean |
| 3.956 | step | Baseline |
| 8.956 | step | Reboot switch2 |
| 9.038 | reboot | dispatching the reboot to switch2 |
| 9.068 | switch1 log | bridge,warning "bridge" peer rebooted |
| 9.068 | switch1 log | bridge,warning "bridge" peer link down |
| 9.069 | switch2 log | bridge,warning "bridge" peer disconnected |
| 9.070 | reboot | switch2 command returned: accepted |
| 9.071 | switch2 log | bridge,warning "bridge" peer link down |
| 9.142 | host1-to-host2-via-switch2 | 23 pings lost at one ping every 100 ms, traffic stopped for 2.287 to 2.496 s, request absent at destination; lost requests seen at host1:eth1 0 of 23, host1:eth2 23 of 23, host2:eth1 0 of 23, host2:eth2 1 of 23, host3:eth1 0 of 23, host3:eth2 0 of 23, switch1:eth1 0 of 23 |
| 9.149 | host1-to-host3-via-switch2 | 23 pings lost at one ping every 100 ms, traffic stopped for 2.288 to 2.496 s, request absent at destination; lost requests seen at host1:eth1 0 of 23, host1:eth2 23 of 23, host2:eth1 0 of 23, host2:eth2 0 of 23, host3:eth1 0 of 23, host3:eth2 1 of 23, switch1:eth1 0 of 23 |
| 9.865 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 9.866 | switch2 MLAG | unreachable: Device did not acknowledge the command |
| 9.867 | host2 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:a4:1c:03 → 52:54:00:0b:d6:03; between 8.867 and 9.932 s |
| 9.868 | host3 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:a4:1c:04 → 52:54:00:0b:d6:04; between 8.867 and 9.932 s |
| 11.868 | host1 eth2 | eligible yes → no; between 10.868 and 11.933 s |
| 14.869 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:a4:1c:02 → 00:00:00:00:00:00; between 13.868 and 14.933 s |
| 15.868 | host2 eth2 | partner system 52:54:00:0b:d6:03 → 00:00:00:00:00:00; between 14.867 and 15.932 s |
| 15.868 | host3 eth2 | partner system 52:54:00:0b:d6:04 → 00:00:00:00:00:00; between 14.868 and 15.933 s |
| 15.873 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 17.868 | host2 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:0b:d6:03; between 16.868 and 17.933 s |
| 17.869 | host3 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:0b:d6:04; between 16.868 and 17.914 s |
| 17.869 | host1 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:0b:d6:02; between 16.868 and 17.923 s |
| 17.997 | switch2 log | interface,info lo link up |
| 17.997 | switch2 log | interface,info mgmt link up |
| 17.997 | switch2 log | interface,info host1 link up |
| 17.997 | switch2 log | interface,info host2 link up |
| 17.997 | switch2 log | interface,info host3 link up |
| 19.684 | recovery | full lab state after reboot of switch2: fail |
| 22.782 | switch2 log | bridge,warning "bridge" peer link down |
| 24.075 | switch2 log | interface,info host1 link down |
| 24.075 | switch2 log | interface,info host1 link up |
| 24.079 | switch2 log | interface,info host2 link down |
| 24.079 | switch2 log | interface,info host2 link up |
| 24.083 | switch2 log | interface,info host3 link down |
| 24.085 | switch2 log | interface,info host3 link up |
| 24.117 | host1-to-host2-via-switch2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at host1:eth1 0 of 1, host1:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, host3:eth1 0 of 1, host3:eth2 0 of 1, switch1:eth1 0 of 1 |
| 24.125 | host1-to-host3-via-switch2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination; lost requests seen at host1:eth1 0 of 1, host1:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, host3:eth1 0 of 1, host3:eth2 0 of 1, switch1:eth1 0 of 1 |
| 24.867 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.869 | host2 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:0b:d6:03 → 52:54:00:a4:1c:03; between 23.868 and 24.918 s |
| 24.869 | host3 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:0b:d6:04 → 52:54:00:a4:1c:04; between 23.869 and 24.934 s |
| 24.870 | host1 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:0b:d6:02 → 52:54:00:a4:1c:02; between 23.869 and 24.924 s |
| 24.949 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 26.034 | recovery | full lab state after reboot of switch2: pass |
| 38.034 | step | Reboot recovery |
| 43.035 | state | MLAG-state sampling stopped |
| 43.035 | state | host-bond sampling stopped |
| 43.035 | steps | last step ended |
| 43.934 | state | check after the steps: pass |
| 43.934 | state | Both switches run the RouterOS version under test. pass |
| 43.934 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 43.934 | state | Both switches run with spanning tree off. pass |
| 43.934 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| 43.934 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| 43.934 | state | Both cables of every host are eligible in its LACP bond. pass |
| 43.934 | state | Both cables of every host collect and distribute. pass |
| 43.934 | streams | measurement ended; captures wait for final replies |
| 46.294 | stopped | captures and streams stopped |
| 46.316 | switch1 log | script,info networka secondary-reboot end |
| 46.354 | switch2 log | script,info networka secondary-reboot end |
| 46.360 | switch log | marker 'networka secondary-reboot end' written on switch1, switch2 |
