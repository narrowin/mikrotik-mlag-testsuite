# PASS — primary-reboot

Reboot the MLAG primary switch1 with ping, UDP and TCP on both cables of every host. Prove the stream paths first, verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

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
| Reboot switch1 | host1:bond0 → host2:bond0 | 4 s | 26 at one ping every 100 ms | 2.60004 to 2.80802 s | pass |
| Reboot switch1 | host2:bond0 → host3:bond0 | 4 s | 26 at one ping every 100 ms | 2.60001 to 2.80803 s | pass |
| Reboot switch1 | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:bond0 → host3:bond0 | 4 s | 26 at one ping every 100 ms | 2.60001 to 2.80702 s | pass |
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

- Uptime before dispatch was 51 s. The switch reported 5 s at +8.33584 s.
- Full lab state was pass at +15.9586 s, against a 120 s limit.

## Transport streams

### host1-host2-udp-via-switch1 · UDP · PASS

**forward** · 813 received · 104064 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 4 s | 561 | 510 | 51 datagrams lost at one every 50 ms, an outage of 2.5 to 2.6 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 811 received · 103808 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 4 s | 561 | 508 | 53 datagrams lost at one every 50 ms, an outage of 2.6 to 2.7 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch1 · TCP · PASS

**forward** · 864 received · 221184 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 7.3 s | 561 | 508 | 53 records late, an outage of 3.12 to 3.17 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 864 received · 221184 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 7.3 s | 561 | 508 | 53 records late, an outage of 3.118 to 3.168 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host2-udp-via-switch2 · UDP · PASS

**forward** · 864 received · 110592 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 0 s | 561 | 561 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 864 received · 110592 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 0 s | 561 | 561 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch2 · TCP · PASS

**forward** · 864 received · 221184 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 0 s | 561 | 561 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 864 received · 221184 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 0 s | 561 | 561 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch1 · UDP · PASS

**forward** · 811 received · 103808 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 4 s | 561 | 508 | 53 datagrams lost at one every 50 ms, an outage of 2.6 to 2.7 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 811 received · 103808 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 4 s | 561 | 508 | 53 datagrams lost at one every 50 ms, an outage of 2.6 to 2.7 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch1 · TCP · PASS

**forward** · 864 received · 221184 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 7.3 s | 561 | 506 | 55 records late, an outage of 3.202 to 3.252 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 864 received · 221184 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 7.3 s | 561 | 508 | 53 records late, an outage of 3.121 to 3.171 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch2 · UDP · PASS

**forward** · 864 received · 110592 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 0 s | 561 | 561 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 864 received · 110592 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 0 s | 561 | 561 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch2 · TCP · PASS

**forward** · 864 received · 221184 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 0 s | 561 | 561 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 864 received · 221184 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 0 s | 561 | 561 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch1 · UDP · PASS

**forward** · 813 received · 104064 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 4 s | 561 | 510 | 51 datagrams lost at one every 50 ms, an outage of 2.5 to 2.6 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 811 received · 103808 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 4 s | 561 | 508 | 53 datagrams lost at one every 50 ms, an outage of 2.6 to 2.7 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch1 · TCP · PASS

**forward** · 864 received · 221184 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 7.3 s | 561 | 508 | 53 records late, an outage of 3.115 to 3.165 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 864 received · 221184 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 7.3 s | 561 | 508 | 53 records late, an outage of 3.113 to 3.163 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch2 · UDP · PASS

**forward** · 864 received · 110592 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 0 s | 561 | 561 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 864 received · 110592 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 0 s | 561 | 561 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch2 · TCP · PASS

**forward** · 864 received · 221184 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 0 s | 561 | 561 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 864 received · 221184 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 0 s | 561 | 561 | no record late | pass |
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
- switch1:eth1 · 214 frames (100 from 52:54:00:15:9c:01, 114 from 52:54:00:44:66:01), most in 10 s: 74, from 16.6254 s (Reboot switch1), most in 1 s: 35 · pass.
- switch2:eth1 · 214 frames (100 from 52:54:00:15:9c:01, 114 from 52:54:00:44:66:01), most in 10 s: 74, from 16.6254 s (Reboot switch1), most in 1 s: 35 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 38 samples, 2 unreachable, longest interval 5.0074 s.
- switch2 · 43 samples, 0 unreachable, longest interval 1.00212 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: none; first unreachable sample: switch1 at 9.857 s; traffic back: host1-to-host2-via-switch2 no outage, host2-to-host3-via-switch2 no outage, host1-to-host2-via-switch1 at 11.953 s, host2-to-host3-via-switch1 at 11.953 s, host1-to-host3-via-switch2 no outage, host1-to-host3-via-switch1 at 11.961 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.144 | 3.856 | 164 | 121 |
| switch1 | ether2 | -0.144 | 3.856 | 18 | 18 |
| switch1 | ether3 | -0.144 | 3.856 | 487 | 568 |
| switch1 | ether4 | -0.144 | 3.856 | 563 | 488 |
| switch1 | ether5 | -0.144 | 3.856 | 568 | 562 |
| switch1 | host1 | -0.144 | 3.856 | 487 | 568 |
| switch1 | host2 | -0.144 | 3.856 | 563 | 488 |
| switch1 | host3 | -0.144 | 3.856 | 568 | 562 |
| switch1 | mgmt | -0.144 | 3.856 | 164 | 121 |
| switch2 | ether1 | -0.144 | 3.857 | 175 | 128 |
| switch2 | ether2 | -0.144 | 3.857 | 18 | 18 |
| switch2 | ether3 | -0.144 | 3.857 | 414 | 573 |
| switch2 | ether4 | -0.144 | 3.857 | 571 | 413 |
| switch2 | ether5 | -0.144 | 3.857 | 492 | 491 |
| switch2 | host1 | -0.144 | 3.857 | 414 | 573 |
| switch2 | host2 | -0.144 | 3.857 | 571 | 413 |
| switch2 | host3 | -0.144 | 3.857 | 492 | 491 |
| switch2 | mgmt | -0.144 | 3.857 | 175 | 128 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.856 | 8.856 | 48 | 33 |
| switch1 | ether2 | 3.856 | 8.856 | 12 | 12 |
| switch1 | ether3 | 3.856 | 8.856 | 601 | 701 |
| switch1 | ether4 | 3.856 | 8.856 | 688 | 601 |
| switch1 | ether5 | 3.856 | 8.856 | 700 | 689 |
| switch1 | host1 | 3.856 | 8.856 | 601 | 701 |
| switch1 | host2 | 3.856 | 8.856 | 688 | 601 |
| switch1 | host3 | 3.856 | 8.856 | 700 | 689 |
| switch1 | mgmt | 3.856 | 8.856 | 48 | 32 |
| switch2 | ether1 | 3.857 | 8.857 | 46 | 30 |
| switch2 | ether2 | 3.857 | 8.857 | 10 | 10 |
| switch2 | ether3 | 3.857 | 8.857 | 400 | 561 |
| switch2 | ether4 | 3.857 | 8.857 | 562 | 402 |
| switch2 | ether5 | 3.857 | 8.857 | 482 | 481 |
| switch2 | host1 | 3.857 | 8.857 | 501 | 701 |
| switch2 | host2 | 3.857 | 8.857 | 700 | 501 |
| switch2 | host3 | 3.857 | 8.857 | 599 | 601 |
| switch2 | mgmt | 3.857 | 8.857 | 52 | 34 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 8.856 | 36.921 | 354 | 264 |
| switch1 | ether2 | 8.856 | 36.921 | 70 | 65 |
| switch1 | ether3 | 8.856 | 36.921 | 2236 | 2603 |
| switch1 | ether4 | 8.856 | 36.921 | 2597 | 2232 |
| switch1 | ether5 | 8.856 | 36.921 | 2607 | 2593 |
| switch1 | bridge | 8.856 | 36.921 | 3 | 2 |
| switch1 | host1 | 8.856 | 36.921 | 2236 | 2603 |
| switch1 | host2 | 8.856 | 36.921 | 2597 | 2232 |
| switch1 | host3 | 8.856 | 36.921 | 2607 | 2593 |
| switch1 | mgmt | 8.856 | 36.921 | 326 | 246 |
| switch2 | ether1 | 8.857 | 36.861 | 332 | 255 |
| switch2 | ether2 | 8.857 | 36.861 | 83 | 75 |
| switch2 | ether3 | 8.857 | 36.861 | 3671 | 4960 |
| switch2 | ether4 | 8.857 | 36.861 | 4940 | 3683 |
| switch2 | ether5 | 8.857 | 36.861 | 4367 | 4370 |
| switch2 | bridge | 8.857 | 36.861 | 2 | 10 |
| switch2 | host1 | 8.857 | 36.861 | 3570 | 4820 |
| switch2 | host2 | 8.857 | 36.861 | 4802 | 3584 |
| switch2 | host3 | 8.857 | 36.861 | 4250 | 4250 |
| switch2 | mgmt | 8.857 | 36.861 | 326 | 250 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 36.921 | 41.922 | 47 | 34 |
| switch1 | ether2 | 36.921 | 41.922 | 12 | 12 |
| switch1 | ether3 | 36.921 | 41.922 | 600 | 701 |
| switch1 | ether4 | 36.921 | 41.922 | 691 | 601 |
| switch1 | ether5 | 36.921 | 41.922 | 700 | 692 |
| switch1 | host1 | 36.921 | 41.922 | 600 | 701 |
| switch1 | host2 | 36.921 | 41.922 | 691 | 601 |
| switch1 | host3 | 36.921 | 41.922 | 700 | 692 |
| switch1 | mgmt | 36.921 | 41.922 | 47 | 34 |
| switch2 | ether1 | 36.861 | 41.864 | 47 | 31 |
| switch2 | ether2 | 36.861 | 41.864 | 12 | 12 |
| switch2 | ether3 | 36.861 | 41.864 | 501 | 702 |
| switch2 | ether4 | 36.861 | 41.864 | 702 | 502 |
| switch2 | ether5 | 36.861 | 41.864 | 602 | 601 |
| switch2 | host1 | 36.861 | 41.864 | 501 | 702 |
| switch2 | host2 | 36.861 | 41.864 | 702 | 502 |
| switch2 | host3 | 36.861 | 41.864 | 602 | 601 |
| switch2 | mgmt | 36.861 | 41.864 | 47 | 31 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 43 samples, 0 unreachable, longest interval 1.00045 s.
- host2 · 43 samples, 0 unreachable, longest interval 1.0004 s.
- host3 · 43 samples, 0 unreachable, longest interval 1.00026 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.143 | 3.858 | 566 | 485 |
| host1 | eth2 | -0.143 | 3.858 | 566 | 406 |
| host2 | eth1 | -0.142 | 3.858 | 485 | 559 |
| host2 | eth2 | -0.142 | 3.858 | 404 | 564 |
| host3 | eth1 | -0.138 | 3.862 | 554 | 560 |
| host3 | eth2 | -0.138 | 3.862 | 480 | 481 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.858 | 8.859 | 695 | 596 |
| host1 | eth2 | 3.858 | 8.859 | 695 | 497 |
| host2 | eth1 | 3.858 | 8.860 | 601 | 692 |
| host2 | eth2 | 3.858 | 8.860 | 503 | 702 |
| host3 | eth1 | 3.862 | 8.863 | 691 | 701 |
| host3 | eth2 | 3.862 | 8.863 | 601 | 600 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 8.859 | 36.862 | 2844 | 2295 |
| host1 | eth2 | 8.859 | 36.862 | 4824 | 3586 |
| host2 | eth1 | 8.860 | 36.862 | 2445 | 2662 |
| host2 | eth2 | 8.860 | 36.862 | 3586 | 4817 |
| host3 | eth1 | 8.863 | 36.865 | 2785 | 2672 |
| host3 | eth2 | 8.863 | 36.865 | 4250 | 4259 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 36.862 | 41.862 | 707 | 604 |
| host1 | eth2 | 36.862 | 41.862 | 705 | 505 |
| host2 | eth1 | 36.862 | 41.863 | 595 | 685 |
| host2 | eth2 | 36.862 | 41.863 | 495 | 693 |
| host3 | eth1 | 36.865 | 41.866 | 694 | 700 |
| host3 | eth2 | 36.865 | 41.866 | 601 | 601 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -2.98443 to 45.4719 s, switch2 -2.95973 to 45.4991 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.594 | test | primary-reboot started in lab small-l34 |
| -3.016 | state | lab state before the test, try 1: pass |
| -2.984 | switch1 log | script,info networka primary-reboot start |
| -2.960 | switch2 log | script,info networka primary-reboot start |
| -2.958 | switch log | marker 'networka primary-reboot start' written on switch1, switch2 |
| -2.666 | state | check before the steps: pass |
| -2.666 | state | Both switches run the RouterOS version under test. pass |
| -2.666 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -2.666 | state | Both switches run with spanning tree off. pass |
| -2.666 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| -2.666 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| -2.666 | state | Both cables of every host are eligible in its LACP bond. pass |
| -2.666 | state | Both cables of every host collect and distribute. pass |
| -0.145 | state | watching MLAG state on switch1, switch2 |
| -0.145 | state | watching host bonds on host1, host2, host3 |
| -0.144 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.144 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.143 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:9c:02 |
| -0.143 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:9c:02 |
| -0.142 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:9c:03 |
| -0.142 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:9c:03 |
| -0.138 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:9c:04 |
| -0.138 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:9c:04 |
| -0.122 | capture | started at host2:bond0 |
| -0.070 | capture | started at host1:bond0 |
| -0.070 | capture | started at host1:eth1 |
| -0.070 | capture | started at host1:eth2 |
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
| 4.070 | quiet window | clean |
| 4.070 | step | Baseline |
| 9.070 | step | Reboot switch1 |
| 9.167 | reboot | dispatching the reboot to switch1 |
| 9.211 | reboot | switch1 command returned: accepted |
| 9.353 | host2-to-host3-via-switch1 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.808 s, request absent at destination; lost requests seen at host1:eth1 0 of 26, host1:eth2 0 of 26, host2:eth1 26 of 26, host2:eth2 0 of 26, host3:eth1 0 of 26, host3:eth2 0 of 26, switch2:eth1 0 of 26 |
| 9.353 | host1-to-host2-via-switch1 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.808 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 25 of 26, host1:eth2 1 of 26, host2:eth1 0 of 26, host2:eth2 1 of 26, host3:eth1 0 of 26, host3:eth2 0 of 26, switch2:eth1 0 of 26; lost replies seen at host1:eth1 0 of 26, host1:eth2 0 of 26, host2:eth1 1 of 26, host2:eth2 0 of 26, host3:eth1 0 of 26, host3:eth2 0 of 26, switch2:eth1 0 of 26 |
| 9.361 | host1-to-host3-via-switch1 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.807 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 25 of 26, host1:eth2 1 of 26, host2:eth1 0 of 26, host2:eth2 0 of 26, host3:eth1 0 of 26, host3:eth2 1 of 26, switch2:eth1 0 of 26; lost replies seen at host1:eth1 0 of 26, host1:eth2 0 of 26, host2:eth1 0 of 26, host2:eth2 0 of 26, host3:eth1 1 of 26, host3:eth2 0 of 26, switch2:eth1 0 of 26 |
| 9.857 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 11.859 | host1 eth1 | eligible yes → no; between 10.859 and 11.924 s |
| 12.860 | host2 eth1 | eligible yes → no; between 11.859 and 12.914 s |
| 12.863 | host3 eth1 | eligible yes → no; between 11.862 and 12.913 s |
| 15.860 | host1 eth1 | aggregator 1 → 2, partner system 52:54:00:15:9c:02 → 00:00:00:00:00:00; between 14.859 and 15.925 s |
| 15.860 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:15:9c:03 → 00:00:00:00:00:00; between 14.860 and 15.925 s |
| 15.863 | host3 eth1 | aggregator 1 → 2, partner system 52:54:00:15:9c:04 → 00:00:00:00:00:00; between 14.863 and 15.928 s |
| 15.864 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 16.622 | switch2 log | bridge,warning "bridge" peer disconnected |
| 16.625 | switch2 log | bridge,warning "bridge" peer link down |
| 16.860 | host1 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:15:9c:02; between 15.859 and 16.915 s |
| 16.860 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:15:9c:03; between 15.860 and 16.925 s |
| 16.864 | host3 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:15:9c:04; between 15.863 and 16.918 s |
| 18.762 | recovery | full lab state after reboot of switch1: fail |
| 18.860 | host1 eth1 | eligible no → yes; between 17.859 and 18.915 s |
| 18.860 | host2 eth1 | eligible no → yes; between 17.860 and 18.916 s |
| 18.864 | host3 eth1 | eligible no → yes; between 17.863 and 18.909 s |
| 25.126 | recovery | full lab state after reboot of switch1: pass |
| 37.126 | step | Reboot recovery |
| 42.127 | state | MLAG-state sampling stopped |
| 42.127 | state | host-bond sampling stopped |
| 42.128 | steps | last step ended |
| 43.032 | state | check after the steps: pass |
| 43.032 | state | Both switches run the RouterOS version under test. pass |
| 43.032 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 43.032 | state | Both switches run with spanning tree off. pass |
| 43.032 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| 43.032 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| 43.032 | state | Both cables of every host are eligible in its LACP bond. pass |
| 43.032 | state | Both cables of every host collect and distribute. pass |
| 43.033 | streams | measurement ended; captures wait for final replies |
| 45.443 | stopped | captures and streams stopped |
| 45.472 | switch1 log | script,info networka primary-reboot end |
| 45.499 | switch2 log | script,info networka primary-reboot end |
| 45.514 | switch log | marker 'networka primary-reboot end' written on switch1, switch2 |
