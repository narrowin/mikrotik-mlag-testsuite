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
| Reboot switch2 | host1:bond0 → host2:bond0 | 4 s | 23 at one ping every 100 ms | 2.28803 to 2.49602 s | pass |
| Reboot switch2 | host2:bond0 → host3:bond0 | 4 s | 23 at one ping every 100 ms | 2.28802 to 2.49601 s | pass |
| Reboot switch2 | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:bond0 → host3:bond0 | 4 s | 23 at one ping every 100 ms | 2.28905 to 2.49701 s | pass |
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

- Uptime before dispatch was 463 s. The switch reported 5 s at +8.14676 s.
- Full lab state was pass at +15.7382 s, against a 120 s limit.

## Transport streams

### host1-host2-udp-via-switch1 · UDP · PASS

**forward** · 860 received · 110080 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 0 s | 557 | 557 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 860 received · 110080 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 0 s | 557 | 557 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch1 · TCP · PASS

**forward** · 860 received · 220160 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 0 s | 557 | 557 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 860 received · 220160 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 0 s | 557 | 557 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host2-udp-via-switch2 · UDP · PASS

**forward** · 813 received · 104064 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 4 s | 557 | 510 | 47 datagrams lost at one every 50 ms, an outage of 2.3 to 2.4 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 813 received · 104064 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 4 s | 557 | 510 | 47 datagrams lost at one every 50 ms, an outage of 2.3 to 2.4 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch2 · TCP · PASS

**forward** · 860 received · 220160 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 7.3 s | 557 | 501 | 56 records late, an outage of 3.26 to 3.31 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 860 received · 220160 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 7.3 s | 557 | 504 | 53 records late, an outage of 3.122 to 3.172 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch1 · UDP · PASS

**forward** · 860 received · 110080 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 0 s | 557 | 557 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 860 received · 110080 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 0 s | 557 | 557 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch1 · TCP · PASS

**forward** · 860 received · 220160 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 0 s | 557 | 557 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 860 received · 220160 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 0 s | 557 | 557 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch2 · UDP · PASS

**forward** · 813 received · 104064 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 4 s | 557 | 510 | 47 datagrams lost at one every 50 ms, an outage of 2.3 to 2.4 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 813 received · 104064 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 4 s | 557 | 510 | 47 datagrams lost at one every 50 ms, an outage of 2.3 to 2.4 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch2 · TCP · PASS

**forward** · 860 received · 220160 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 7.3 s | 557 | 504 | 53 records late, an outage of 3.125 to 3.175 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 860 received · 220160 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 7.3 s | 557 | 504 | 53 records late, an outage of 3.125 to 3.175 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch1 · UDP · PASS

**forward** · 860 received · 110080 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 0 s | 557 | 557 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 860 received · 110080 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 0 s | 557 | 557 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch1 · TCP · PASS

**forward** · 860 received · 220160 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 0 s | 557 | 557 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 860 received · 220160 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 0 s | 557 | 557 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch2 · UDP · PASS

**forward** · 813 received · 104064 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 4 s | 557 | 510 | 47 datagrams lost at one every 50 ms, an outage of 2.3 to 2.4 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 813 received · 104064 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 4 s | 557 | 510 | 47 datagrams lost at one every 50 ms, an outage of 2.3 to 2.4 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch2 · TCP · PASS

**forward** · 860 received · 220160 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 7.3 s | 557 | 504 | 53 records late, an outage of 3.13 to 3.18 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 860 received · 220160 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 7.3 s | 557 | 504 | 53 records late, an outage of 3.129 to 3.179 s, within 7.3 s | pass |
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
- switch1:eth1 · 218 frames (115 from 52:54:00:15:9c:01, 103 from 52:54:00:44:66:01), most in 10 s: 72, from 16.5825 s (Reboot switch2), most in 1 s: 33 · pass.
- switch2:eth1 · 218 frames (115 from 52:54:00:15:9c:01, 103 from 52:54:00:44:66:01), most in 10 s: 72, from 16.5825 s (Reboot switch2), most in 1 s: 33 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 43 samples, 0 unreachable, longest interval 1.00015 s.
- switch2 · 38 samples, 2 unreachable, longest interval 5.00828 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch2**: first state other than connected: none; first unreachable sample: switch2 at 9.855 s; traffic back: host1-to-host2-via-switch2 at 11.635 s, host2-to-host3-via-switch2 at 11.627 s, host1-to-host2-via-switch1 no outage, host2-to-host3-via-switch1 no outage, host1-to-host3-via-switch2 at 11.644 s, host1-to-host3-via-switch1 no outage; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.147 | 3.854 | 191 | 133 |
| switch1 | ether2 | -0.147 | 3.854 | 17 | 17 |
| switch1 | ether3 | -0.147 | 3.854 | 488 | 494 |
| switch1 | ether4 | -0.147 | 3.854 | 489 | 412 |
| switch1 | ether5 | -0.147 | 3.854 | 415 | 487 |
| switch1 | host1 | -0.147 | 3.854 | 488 | 494 |
| switch1 | host2 | -0.147 | 3.854 | 489 | 412 |
| switch1 | host3 | -0.147 | 3.854 | 415 | 487 |
| switch1 | mgmt | -0.147 | 3.854 | 191 | 133 |
| switch2 | ether1 | -0.146 | 3.854 | 190 | 131 |
| switch2 | ether2 | -0.146 | 3.854 | 17 | 17 |
| switch2 | ether3 | -0.146 | 3.854 | 430 | 573 |
| switch2 | ether4 | -0.146 | 3.854 | 491 | 489 |
| switch2 | ether5 | -0.146 | 3.854 | 571 | 431 |
| switch2 | host1 | -0.146 | 3.854 | 430 | 573 |
| switch2 | host2 | -0.146 | 3.854 | 491 | 489 |
| switch2 | host3 | -0.146 | 3.854 | 571 | 431 |
| switch2 | mgmt | -0.146 | 3.854 | 190 | 131 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.854 | 8.854 | 46 | 29 |
| switch1 | ether2 | 3.854 | 8.854 | 12 | 12 |
| switch1 | ether3 | 3.854 | 8.854 | 598 | 601 |
| switch1 | ether4 | 3.854 | 8.854 | 599 | 498 |
| switch1 | ether5 | 3.854 | 8.854 | 500 | 600 |
| switch1 | host1 | 3.854 | 8.854 | 598 | 601 |
| switch1 | host2 | 3.854 | 8.854 | 599 | 498 |
| switch1 | host3 | 3.854 | 8.854 | 500 | 600 |
| switch1 | mgmt | 3.854 | 8.854 | 46 | 29 |
| switch2 | ether1 | 3.854 | 8.855 | 47 | 30 |
| switch2 | ether2 | 3.854 | 8.855 | 12 | 12 |
| switch2 | ether3 | 3.854 | 8.855 | 509 | 701 |
| switch2 | ether4 | 3.854 | 8.855 | 602 | 601 |
| switch2 | ether5 | 3.854 | 8.855 | 701 | 510 |
| switch2 | host1 | 3.854 | 8.855 | 509 | 701 |
| switch2 | host2 | 3.854 | 8.855 | 602 | 601 |
| switch2 | host3 | 3.854 | 8.855 | 701 | 510 |
| switch2 | mgmt | 3.854 | 8.855 | 47 | 30 |

**Reboot switch2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 8.854 | 36.857 | 318 | 252 |
| switch1 | ether2 | 8.854 | 36.857 | 84 | 81 |
| switch1 | ether3 | 8.854 | 36.857 | 4058 | 4311 |
| switch1 | ether4 | 8.854 | 36.857 | 4170 | 3607 |
| switch1 | ether5 | 8.854 | 36.857 | 3740 | 4079 |
| switch1 | bridge | 8.854 | 36.857 | 2 | 11 |
| switch1 | host1 | 8.854 | 36.857 | 4058 | 4311 |
| switch1 | host2 | 8.854 | 36.857 | 4170 | 3607 |
| switch1 | host3 | 8.854 | 36.857 | 3740 | 4079 |
| switch1 | mgmt | 8.854 | 36.857 | 318 | 250 |
| switch2 | ether1 | 8.855 | 36.102 | 370 | 260 |
| switch2 | ether2 | 8.855 | 36.102 | 70 | 65 |
| switch2 | ether3 | 8.855 | 36.102 | 1786 | 2451 |
| switch2 | ether4 | 8.855 | 36.102 | 2110 | 2102 |
| switch2 | ether5 | 8.855 | 36.102 | 2453 | 1788 |
| switch2 | bridge | 8.855 | 36.102 | 9 | 5 |
| switch2 | host1 | 8.855 | 36.102 | 1786 | 2451 |
| switch2 | host2 | 8.855 | 36.102 | 2110 | 2102 |
| switch2 | host3 | 8.855 | 36.102 | 2453 | 1788 |
| switch2 | mgmt | 8.855 | 36.102 | 341 | 241 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 36.857 | 41.858 | 49 | 35 |
| switch1 | ether2 | 36.857 | 41.858 | 12 | 12 |
| switch1 | ether3 | 36.857 | 41.858 | 600 | 604 |
| switch1 | ether4 | 36.857 | 41.858 | 600 | 502 |
| switch1 | ether5 | 36.857 | 41.858 | 503 | 601 |
| switch1 | host1 | 36.857 | 41.858 | 600 | 604 |
| switch1 | host2 | 36.857 | 41.858 | 600 | 502 |
| switch1 | host3 | 36.857 | 41.858 | 503 | 601 |
| switch1 | mgmt | 36.857 | 41.858 | 49 | 35 |
| switch2 | ether1 | 36.102 | 41.103 | 46 | 31 |
| switch2 | ether2 | 36.102 | 41.103 | 12 | 12 |
| switch2 | ether3 | 36.102 | 41.103 | 510 | 701 |
| switch2 | ether4 | 36.102 | 41.103 | 600 | 601 |
| switch2 | ether5 | 36.102 | 41.103 | 700 | 511 |
| switch2 | host1 | 36.102 | 41.103 | 510 | 701 |
| switch2 | host2 | 36.102 | 41.103 | 600 | 601 |
| switch2 | host3 | 36.102 | 41.103 | 700 | 511 |
| switch2 | mgmt | 36.102 | 41.103 | 46 | 31 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 43 samples, 0 unreachable, longest interval 1.0007 s.
- host2 · 43 samples, 0 unreachable, longest interval 1.00137 s.
- host3 · 43 samples, 0 unreachable, longest interval 1.00073 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.146 | 3.856 | 483 | 479 |
| host1 | eth2 | -0.146 | 3.856 | 559 | 420 |
| host2 | eth1 | -0.144 | 3.856 | 403 | 482 |
| host2 | eth2 | -0.144 | 3.856 | 483 | 484 |
| host3 | eth1 | -0.145 | 3.857 | 479 | 404 |
| host3 | eth2 | -0.145 | 3.857 | 422 | 559 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.856 | 8.857 | 605 | 602 |
| host1 | eth2 | 3.856 | 8.857 | 706 | 510 |
| host2 | eth1 | 3.856 | 8.858 | 498 | 599 |
| host2 | eth2 | 3.856 | 8.858 | 598 | 597 |
| host3 | eth1 | 3.857 | 8.858 | 604 | 504 |
| host3 | eth2 | 3.857 | 8.858 | 512 | 705 |

**Reboot switch2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 8.857 | 36.860 | 4312 | 4070 |
| host1 | eth2 | 8.857 | 36.860 | 2818 | 1937 |
| host2 | eth1 | 8.858 | 36.861 | 3609 | 4183 |
| host2 | eth2 | 8.858 | 36.861 | 2420 | 2290 |
| host3 | eth1 | 8.858 | 36.860 | 4076 | 3750 |
| host3 | eth2 | 8.858 | 36.860 | 2051 | 2654 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 36.860 | 41.860 | 601 | 600 |
| host1 | eth2 | 36.860 | 41.860 | 696 | 507 |
| host2 | eth1 | 36.861 | 41.862 | 504 | 604 |
| host2 | eth2 | 36.861 | 41.862 | 603 | 601 |
| host3 | eth1 | 36.860 | 41.861 | 607 | 507 |
| host3 | eth2 | 36.860 | 41.861 | 514 | 705 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -3.00789 to 45.2325 s, switch2 -2.97663 to 45.2582 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.621 | test | secondary-reboot started in lab small-l34 |
| -3.047 | state | lab state before the test, try 1: pass |
| -3.008 | switch1 log | script,info networka secondary-reboot start |
| -2.977 | switch2 log | script,info networka secondary-reboot start |
| -2.971 | switch log | marker 'networka secondary-reboot start' written on switch1, switch2 |
| -2.667 | state | check before the steps: pass |
| -2.667 | state | Both switches run the RouterOS version under test. pass |
| -2.667 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -2.667 | state | Both switches run with spanning tree off. pass |
| -2.667 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| -2.667 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| -2.667 | state | Both cables of every host are eligible in its LACP bond. pass |
| -2.667 | state | Both cables of every host collect and distribute. pass |
| -0.147 | state | watching MLAG state on switch1, switch2 |
| -0.147 | state | watching host bonds on host1, host2, host3 |
| -0.147 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.146 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.146 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:9c:02 |
| -0.146 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:9c:02 |
| -0.145 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:9c:04 |
| -0.145 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:9c:04 |
| -0.144 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:9c:03 |
| -0.144 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:9c:03 |
| -0.121 | capture | started at host1:bond0 |
| -0.120 | capture | started at host1:eth1 |
| -0.120 | capture | started at host1:eth2 |
| -0.070 | capture | started at host2:bond0 |
| -0.070 | capture | started at host2:eth1 |
| -0.070 | capture | started at host2:eth2 |
| -0.070 | capture | started at host3:bond0 |
| -0.070 | capture | started at host3:eth1 |
| -0.070 | capture | started at host3:eth2 |
| -0.070 | capture | started at switch1:eth1 |
| -0.070 | capture | started at switch2:eth1 |
| -0.016 | host1-to-host2-via-switch2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.013 | host2-to-host3-via-switch2 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.010 | host1-to-host2-via-switch1 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.007 | host2-to-host3-via-switch1 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.004 | host1-to-host3-via-switch2 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host1-to-host3-via-switch1 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.083 | quiet window | clean |
| 4.084 | step | Baseline |
| 9.084 | step | Reboot switch2 |
| 9.180 | reboot | dispatching the reboot to switch2 |
| 9.223 | reboot | switch2 command returned: accepted |
| 9.339 | host2-to-host3-via-switch2 | 23 pings lost at one ping every 100 ms, traffic stopped for 2.288 to 2.496 s, request absent at destination; lost requests seen at host1:eth1 0 of 23, host1:eth2 0 of 23, host2:eth1 0 of 23, host2:eth2 23 of 23, host3:eth1 0 of 23, host3:eth2 0 of 23, switch1:eth1 0 of 23 |
| 9.347 | host1-to-host2-via-switch2 | 23 pings lost at one ping every 100 ms, traffic stopped for 2.288 to 2.496 s, request absent at destination; lost requests seen at host1:eth1 0 of 23, host1:eth2 23 of 23, host2:eth1 0 of 23, host2:eth2 0 of 23, host3:eth1 0 of 23, host3:eth2 0 of 23, switch1:eth1 0 of 23 |
| 9.355 | host1-to-host3-via-switch2 | 23 pings lost at one ping every 100 ms, traffic stopped for 2.289 to 2.497 s, request absent at destination; lost requests seen at host1:eth1 0 of 23, host1:eth2 23 of 23, host2:eth1 0 of 23, host2:eth2 0 of 23, host3:eth1 0 of 23, host3:eth2 0 of 23, switch1:eth1 0 of 23 |
| 9.855 | switch2 MLAG | unreachable: Device did not acknowledge the command |
| 11.857 | host1 eth2 | eligible yes → no; between 10.856 and 11.912 s |
| 11.858 | host3 eth2 | eligible yes → no; between 10.857 and 11.907 s |
| 11.859 | host2 eth2 | eligible yes → no; between 10.858 and 11.924 s |
| 14.857 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:15:9c:02 → 00:00:00:00:00:00; between 13.857 and 14.906 s |
| 14.858 | host3 eth2 | aggregator 1 → 2, partner system 52:54:00:15:9c:04 → 00:00:00:00:00:00; between 13.858 and 14.923 s |
| 14.859 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:15:9c:03 → 00:00:00:00:00:00; between 13.858 and 14.906 s |
| 15.863 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 16.581 | switch1 log | bridge,warning "bridge" peer disconnected |
| 16.582 | switch1 log | bridge,warning "bridge" peer link down |
| 16.858 | host1 eth2 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:15:9c:02; between 15.857 and 16.927 s |
| 16.858 | host3 eth2 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:15:9c:04; between 15.858 and 16.923 s |
| 16.859 | host2 eth2 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:15:9c:03; between 15.859 and 16.924 s |
| 17.606 | switch2 log | interface,info lo link up |
| 17.606 | switch2 log | interface,info mgmt link up |
| 17.606 | switch2 log | interface,info host1 link up |
| 17.606 | switch2 log | interface,info host2 link up |
| 17.606 | switch2 log | interface,info host3 link up |
| 17.606 | switch2 log | interface,info host1 link down |
| 17.606 | switch2 log | interface,info host1 link up |
| 17.606 | switch2 log | interface,info host2 link down |
| 17.606 | switch2 log | interface,info host2 link up |
| 17.606 | switch2 log | interface,info host3 link down |
| 17.606 | switch2 log | interface,info host3 link up |
| 18.625 | recovery | full lab state after reboot of switch2: fail |
| 18.858 | host1 eth2 | eligible no → yes; between 17.857 and 18.904 s |
| 18.859 | host3 eth2 | eligible no → yes; between 17.858 and 18.914 s |
| 18.859 | host2 eth2 | eligible no → yes; between 17.859 and 18.924 s |
| 24.918 | recovery | full lab state after reboot of switch2: pass |
| 36.919 | step | Reboot recovery |
| 41.919 | state | MLAG-state sampling stopped |
| 41.926 | state | host-bond sampling stopped |
| 41.926 | steps | last step ended |
| 42.817 | state | check after the steps: pass |
| 42.817 | state | Both switches run the RouterOS version under test. pass |
| 42.817 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 42.817 | state | Both switches run with spanning tree off. pass |
| 42.817 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| 42.817 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| 42.817 | state | Both cables of every host are eligible in its LACP bond. pass |
| 42.817 | state | Both cables of every host collect and distribute. pass |
| 42.817 | streams | measurement ended; captures wait for final replies |
| 45.212 | stopped | captures and streams stopped |
| 45.233 | switch1 log | script,info networka secondary-reboot end |
| 45.258 | switch2 log | script,info networka secondary-reboot end |
| 45.273 | switch log | marker 'networka secondary-reboot end' written on switch1, switch2 |
