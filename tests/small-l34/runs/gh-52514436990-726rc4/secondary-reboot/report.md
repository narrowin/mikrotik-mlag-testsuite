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
| Reboot switch2 | host1:bond0 → host2:bond0 | 4 s | 31 at one ping every 100 ms | 3.01601 to 3.22842 s | pass |
| Reboot switch2 | host2:bond0 → host3:bond0 | 4 s | 31 at one ping every 100 ms | 3.01599 to 3.22744 s | pass |
| Reboot switch2 | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:bond0 → host3:bond0 | 4 s | 31 at one ping every 100 ms | 3.016 to 3.22401 s | pass |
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

- Uptime before dispatch was 59 s. The switch reported 5 s at +8.36865 s.
- Full lab state was pass at +22.4104 s, against a 120 s limit.

## Transport streams

### host1-host2-udp-via-switch1 · UDP · PASS

**forward** · 993 received · 127104 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 0 s | 690 | 690 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 993 received · 127104 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 0 s | 690 | 690 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch1 · TCP · PASS

**forward** · 993 received · 254208 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 0 s | 690 | 690 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 993 received · 254208 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 0 s | 690 | 690 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host2-udp-via-switch2 · UDP · PASS

**forward** · 929 received · 118912 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 4 s | 690 | 626 | 64 datagrams lost at one every 50 ms, an outage of 3 to 3.1 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 930 received · 119040 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 4 s | 690 | 627 | 63 datagrams lost at one every 50 ms, an outage of 3 to 3.1 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch2 · TCP · PASS

**forward** · 993 received · 254208 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 7.3 s | 690 | 638 | 52 records late, an outage of 3.098 to 3.148 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 993 received · 254208 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 7.3 s | 690 | 638 | 52 records late, an outage of 3.096 to 3.146 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch1 · UDP · PASS

**forward** · 993 received · 127104 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 0 s | 690 | 690 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 993 received · 127104 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 0 s | 690 | 690 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch1 · TCP · PASS

**forward** · 993 received · 254208 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 0 s | 690 | 690 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 993 received · 254208 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 0 s | 690 | 690 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch2 · UDP · PASS

**forward** · 929 received · 118912 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 4 s | 690 | 626 | 64 datagrams lost at one every 50 ms, an outage of 3 to 3.1 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 931 received · 119168 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 4 s | 690 | 628 | 62 datagrams lost at one every 50 ms, an outage of 3 to 3.1 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch2 · TCP · PASS

**forward** · 993 received · 254208 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 7.3 s | 690 | 637 | 53 records late, an outage of 3.101 to 3.151 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 993 received · 254208 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 7.3 s | 690 | 637 | 53 records late, an outage of 3.102 to 3.152 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch1 · UDP · PASS

**forward** · 993 received · 127104 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 0 s | 690 | 690 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 993 received · 127104 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 0 s | 690 | 690 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch1 · TCP · PASS

**forward** · 993 received · 254208 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 0 s | 690 | 690 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 993 received · 254208 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 0 s | 690 | 690 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch2 · UDP · PASS

**forward** · 929 received · 118912 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 4 s | 690 | 626 | 64 datagrams lost at one every 50 ms, an outage of 3 to 3.1 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 931 received · 119168 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch2 | 4 s | 690 | 628 | 62 datagrams lost at one every 50 ms, an outage of 3 to 3.1 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch2 · TCP · PASS

**forward** · 993 received · 254208 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 7.3 s | 690 | 637 | 53 records late, an outage of 3.101 to 3.151 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 993 received · 254208 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch2 | 7.3 s | 690 | 638 | 52 records late, an outage of 3.099 to 3.149 s, within 7.3 s | pass |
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
- switch1:eth1 · 200 frames (103 from 52:54:00:93:07:01, 97 from 52:54:00:d0:83:01), most in 10 s: 64, from 23.7289 s (Reboot switch2), most in 1 s: 28 · pass.
- switch2:eth1 · 200 frames (103 from 52:54:00:93:07:01, 97 from 52:54:00:d0:83:01), most in 10 s: 64, from 23.7289 s (Reboot switch2), most in 1 s: 28 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 49 samples, 0 unreachable, longest interval 1.0001 s.
- switch2 · 43 samples, 2 unreachable, longest interval 6 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch2**: first state other than connected: switch1 connecting at 9.852 s; first unreachable sample: switch2 at 9.853 s; traffic back: host1-to-host2-via-switch2 at 12.366 s, host2-to-host3-via-switch2 at 12.366 s, host1-to-host2-via-switch1 no outage, host2-to-host3-via-switch1 no outage, host1-to-host3-via-switch2 at 12.374 s, host1-to-host3-via-switch1 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.148 | 3.852 | 189 | 139 |
| switch1 | ether2 | -0.148 | 3.852 | 24 | 24 |
| switch1 | ether3 | -0.148 | 3.852 | 377 | 377 |
| switch1 | ether4 | -0.148 | 3.852 | 320 | 433 |
| switch1 | ether5 | -0.148 | 3.852 | 441 | 313 |
| switch1 | bridge | -0.148 | 3.852 | 0 | 3 |
| switch1 | host1 | -0.148 | 3.852 | 377 | 377 |
| switch1 | host2 | -0.148 | 3.852 | 320 | 433 |
| switch1 | host3 | -0.148 | 3.852 | 441 | 313 |
| switch1 | lo | -0.148 | 3.852 | 1 | 1 |
| switch1 | mgmt | -0.148 | 3.852 | 191 | 137 |
| switch2 | ether1 | -0.147 | 3.853 | 198 | 146 |
| switch2 | ether2 | -0.147 | 3.853 | 26 | 26 |
| switch2 | ether3 | -0.147 | 3.853 | 416 | 572 |
| switch2 | ether4 | -0.147 | 3.853 | 576 | 415 |
| switch2 | ether5 | -0.147 | 3.853 | 499 | 492 |
| switch2 | bridge | -0.147 | 3.853 | 0 | 3 |
| switch2 | host1 | -0.147 | 3.853 | 416 | 572 |
| switch2 | host2 | -0.147 | 3.853 | 576 | 415 |
| switch2 | host3 | -0.147 | 3.853 | 499 | 492 |
| switch2 | lo | -0.147 | 3.853 | 1 | 1 |
| switch2 | mgmt | -0.147 | 3.853 | 200 | 145 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.852 | 8.852 | 47 | 29 |
| switch1 | ether2 | 3.852 | 8.852 | 13 | 14 |
| switch1 | ether3 | 3.852 | 8.852 | 600 | 601 |
| switch1 | ether4 | 3.852 | 8.852 | 503 | 700 |
| switch1 | ether5 | 3.852 | 8.852 | 701 | 502 |
| switch1 | host1 | 3.852 | 8.852 | 600 | 601 |
| switch1 | host2 | 3.852 | 8.852 | 503 | 700 |
| switch1 | host3 | 3.852 | 8.852 | 701 | 502 |
| switch1 | mgmt | 3.852 | 8.852 | 47 | 29 |
| switch2 | ether1 | 3.853 | 8.853 | 49 | 32 |
| switch2 | ether2 | 3.853 | 8.853 | 14 | 13 |
| switch2 | ether3 | 3.853 | 8.853 | 503 | 698 |
| switch2 | ether4 | 3.853 | 8.853 | 702 | 501 |
| switch2 | ether5 | 3.853 | 8.853 | 600 | 601 |
| switch2 | host1 | 3.853 | 8.853 | 503 | 698 |
| switch2 | host2 | 3.853 | 8.853 | 702 | 501 |
| switch2 | host3 | 3.853 | 8.853 | 600 | 601 |
| switch2 | mgmt | 3.853 | 8.853 | 49 | 32 |

**Reboot switch2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 8.852 | 42.852 | 419 | 308 |
| switch1 | ether2 | 8.852 | 42.852 | 67 | 79 |
| switch1 | ether3 | 8.852 | 42.852 | 5326 | 5819 |
| switch1 | ether4 | 8.852 | 42.852 | 5136 | 6005 |
| switch1 | ether5 | 8.852 | 42.852 | 6236 | 4898 |
| switch1 | bridge | 8.852 | 42.852 | 4 | 12 |
| switch1 | host1 | 8.852 | 42.852 | 5326 | 5819 |
| switch1 | host2 | 8.852 | 42.852 | 5136 | 6005 |
| switch1 | host3 | 8.852 | 42.852 | 6236 | 4898 |
| switch1 | lo | 8.852 | 42.852 | 1 | 1 |
| switch1 | mgmt | 8.852 | 42.852 | 421 | 308 |
| switch2 | ether1 | 8.853 | 42.853 | 439 | 326 |
| switch2 | ether2 | 8.853 | 42.853 | 70 | 60 |
| switch2 | ether3 | 8.853 | 42.853 | 1776 | 2484 |
| switch2 | ether4 | 8.853 | 42.853 | 2471 | 1783 |
| switch2 | ether5 | 8.853 | 42.853 | 2123 | 2123 |
| switch2 | bridge | 8.853 | 42.853 | 10 | 5 |
| switch2 | host1 | 8.853 | 42.853 | 1776 | 2484 |
| switch2 | host2 | 8.853 | 42.853 | 2471 | 1783 |
| switch2 | host3 | 8.853 | 42.853 | 2123 | 2123 |
| switch2 | lo | 8.853 | 42.853 | 1 | 1 |
| switch2 | mgmt | 8.853 | 42.853 | 411 | 304 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 42.852 | 47.852 | 43 | 34 |
| switch1 | ether2 | 42.852 | 47.852 | 11 | 16 |
| switch1 | ether3 | 42.852 | 47.852 | 600 | 603 |
| switch1 | ether4 | 42.852 | 47.852 | 502 | 701 |
| switch1 | ether5 | 42.852 | 47.852 | 701 | 501 |
| switch1 | bridge | 42.852 | 47.852 | 0 | 4 |
| switch1 | host1 | 42.852 | 47.852 | 600 | 603 |
| switch1 | host2 | 42.852 | 47.852 | 502 | 701 |
| switch1 | host3 | 42.852 | 47.852 | 701 | 501 |
| switch1 | mgmt | 42.852 | 47.852 | 43 | 34 |
| switch2 | ether1 | 42.853 | 47.853 | 45 | 34 |
| switch2 | ether2 | 42.853 | 47.853 | 16 | 11 |
| switch2 | ether3 | 42.853 | 47.853 | 508 | 702 |
| switch2 | ether4 | 42.853 | 47.853 | 707 | 501 |
| switch2 | ether5 | 42.853 | 47.853 | 606 | 603 |
| switch2 | host1 | 42.853 | 47.853 | 508 | 702 |
| switch2 | host2 | 42.853 | 47.853 | 707 | 501 |
| switch2 | host3 | 42.853 | 47.853 | 606 | 603 |
| switch2 | lo | 42.853 | 47.853 | 1 | 1 |
| switch2 | mgmt | 42.853 | 47.853 | 47 | 36 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 49 samples, 0 unreachable, longest interval 1.00077 s.
- host2 · 49 samples, 0 unreachable, longest interval 1.00123 s.
- host3 · 49 samples, 0 unreachable, longest interval 1.00188 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.148 | 3.853 | 481 | 479 |
| host1 | eth2 | -0.148 | 3.853 | 561 | 399 |
| host2 | eth1 | -0.147 | 3.854 | 565 | 403 |
| host2 | eth2 | -0.147 | 3.854 | 404 | 563 |
| host3 | eth1 | -0.145 | 3.855 | 403 | 565 |
| host3 | eth2 | -0.145 | 3.855 | 483 | 484 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.853 | 8.854 | 609 | 606 |
| host1 | eth2 | 3.853 | 8.854 | 705 | 507 |
| host2 | eth1 | 3.854 | 8.855 | 698 | 506 |
| host2 | eth2 | 3.854 | 8.855 | 499 | 701 |
| host3 | eth1 | 3.855 | 8.858 | 499 | 696 |
| host3 | eth2 | 3.855 | 8.858 | 598 | 597 |

**Reboot switch2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 8.854 | 42.858 | 5817 | 5340 |
| host1 | eth2 | 8.854 | 42.858 | 2869 | 1912 |
| host2 | eth1 | 8.855 | 42.859 | 6008 | 5147 |
| host2 | eth2 | 8.855 | 42.859 | 2090 | 2658 |
| host3 | eth1 | 8.858 | 42.863 | 4898 | 6251 |
| host3 | eth2 | 8.858 | 42.863 | 2424 | 2280 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 42.858 | 47.859 | 600 | 599 |
| host1 | eth2 | 42.858 | 47.859 | 699 | 503 |
| host2 | eth1 | 42.859 | 47.860 | 698 | 500 |
| host2 | eth2 | 42.859 | 47.860 | 499 | 703 |
| host3 | eth1 | 42.863 | 47.863 | 505 | 706 |
| host3 | eth2 | 42.863 | 47.863 | 607 | 610 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -3.03749 to 51.9028 s, switch2 -2.98893 to 51.9246 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.775 | test | secondary-reboot started in lab small-l34 |
| -3.071 | state | lab state before the test, try 1: pass |
| -3.037 | switch1 log | script,info networka secondary-reboot start |
| -2.989 | switch2 log | script,info networka secondary-reboot start |
| -2.985 | switch log | marker 'networka secondary-reboot start' written on switch1, switch2 |
| -2.682 | state | check before the steps: pass |
| -2.682 | state | Both switches run the RouterOS version under test. pass |
| -2.682 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -2.682 | state | Both switches run with spanning tree off. pass |
| -2.682 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| -2.682 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| -2.682 | state | Both cables of every host are eligible in its LACP bond. pass |
| -2.682 | state | Both cables of every host collect and distribute. pass |
| -0.149 | state | watching MLAG state on switch1, switch2 |
| -0.149 | state | watching host bonds on host1, host2, host3 |
| -0.148 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.148 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:d0:83:02 |
| -0.148 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:d0:83:02 |
| -0.147 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.147 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:d0:83:03 |
| -0.147 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:d0:83:03 |
| -0.145 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:d0:83:04 |
| -0.145 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:d0:83:04 |
| -0.121 | capture | started at host1:bond0 |
| -0.121 | capture | started at host1:eth1 |
| -0.120 | capture | started at host1:eth2 |
| -0.120 | capture | started at host2:bond0 |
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
| 4.092 | quiet window | clean |
| 4.092 | step | Baseline |
| 9.093 | step | Reboot switch2 |
| 9.189 | reboot | dispatching the reboot to switch2 |
| 9.221 | switch1 log | bridge,warning "bridge" peer rebooted |
| 9.221 | switch1 log | bridge,warning "bridge" peer link down |
| 9.222 | reboot | switch2 command returned: accepted |
| 9.224 | switch2 log | bridge,warning "bridge" peer disconnected |
| 9.224 | switch2 log | bridge,warning "bridge" peer link down |
| 9.350 | host1-to-host2-via-switch2 | 30 pings lost at one ping every 100 ms, traffic stopped for 3.016 to 3.228 s, request absent at destination; lost requests seen at host1:eth1 0 of 30, host1:eth2 30 of 30, host2:eth1 0 of 30, host2:eth2 0 of 30, host3:eth1 0 of 30, host3:eth2 0 of 30, switch1:eth1 0 of 30 |
| 9.350 | host2-to-host3-via-switch2 | 30 pings lost at one ping every 100 ms, traffic stopped for 3.016 to 3.227 s, request absent at destination; lost requests seen at host1:eth1 0 of 30, host1:eth2 0 of 30, host2:eth1 0 of 30, host2:eth2 30 of 30, host3:eth1 0 of 30, host3:eth2 0 of 30, switch1:eth1 0 of 30 |
| 9.358 | host1-to-host3-via-switch2 | 30 pings lost at one ping every 100 ms, traffic stopped for 3.016 to 3.224 s, request absent at destination; lost requests seen at host1:eth1 0 of 30, host1:eth2 30 of 30, host2:eth1 0 of 30, host2:eth2 0 of 30, host3:eth1 0 of 30, host3:eth2 0 of 30, switch1:eth1 0 of 30 |
| 9.852 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 9.853 | switch2 MLAG | unreachable: Device did not acknowledge the command |
| 12.855 | host1 eth2 | eligible yes → no; between 11.854 and 12.919 s |
| 12.855 | host2 eth2 | eligible yes → no; between 11.855 and 12.920 s |
| 12.858 | host3 eth2 | eligible yes → no; between 11.858 and 12.923 s |
| 15.855 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:d0:83:02 → 00:00:00:00:00:00; between 14.854 and 15.920 s |
| 15.855 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:d0:83:03 → 00:00:00:00:00:00; between 14.855 and 15.920 s |
| 15.858 | host3 eth2 | aggregator 1 → 2, partner system 52:54:00:d0:83:04 → 00:00:00:00:00:00; between 14.858 and 15.914 s |
| 16.853 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.855 | host1 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:93:07:02; between 15.855 and 16.910 s |
| 16.855 | host2 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:93:07:03; between 15.855 and 16.903 s |
| 16.859 | host3 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:93:07:04; between 15.858 and 16.913 s |
| 18.845 | recovery | full lab state after reboot of switch2: fail |
| 21.732 | switch2 log | bridge,warning "bridge" peer link down |
| 24.229 | switch2 log | interface,info host1 link down |
| 24.229 | switch2 log | interface,info host1 link up |
| 24.234 | switch2 log | interface,info host2 link down |
| 24.235 | switch2 log | interface,info host2 link up |
| 24.239 | switch2 log | interface,info host3 link down |
| 24.242 | switch2 log | interface,info host3 link up |
| 24.534 | host2-to-host3-via-switch2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination; lost requests seen at host1:eth1 0 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1, host3:eth1 0 of 1, host3:eth2 0 of 1, switch1:eth1 0 of 1 |
| 24.534 | host1-to-host2-via-switch2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination; lost requests seen at host1:eth1 0 of 1, host1:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, host3:eth1 0 of 1, host3:eth2 0 of 1, switch1:eth1 0 of 1 |
| 24.543 | host1-to-host3-via-switch2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at host1:eth1 0 of 1, host1:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, host3:eth1 0 of 1, host3:eth2 0 of 1, switch1:eth1 0 of 1 |
| 24.852 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.853 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.856 | host1 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:93:07:02 → 52:54:00:d0:83:02; between 23.856 and 24.912 s |
| 24.858 | host2 eth2 | aggregator 1 → 2, eligible no → yes, partner system 52:54:00:93:07:03 → 52:54:00:d0:83:03; between 23.857 and 24.934 s |
| 24.860 | host3 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:93:07:04 → 52:54:00:d0:83:04; between 23.860 and 24.925 s |
| 25.224 | recovery | full lab state after reboot of switch2: fail |
| 31.599 | recovery | full lab state after reboot of switch2: pass |
| 43.599 | step | Reboot recovery |
| 48.600 | state | MLAG-state sampling stopped |
| 48.600 | state | host-bond sampling stopped |
| 48.601 | steps | last step ended |
| 49.489 | state | check after the steps: pass |
| 49.489 | state | Both switches run the RouterOS version under test. pass |
| 49.489 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 49.489 | state | Both switches run with spanning tree off. pass |
| 49.489 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| 49.489 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| 49.489 | state | Both cables of every host are eligible in its LACP bond. pass |
| 49.489 | state | Both cables of every host collect and distribute. pass |
| 49.490 | streams | measurement ended; captures wait for final replies |
| 51.882 | stopped | captures and streams stopped |
| 51.903 | switch1 log | script,info networka secondary-reboot end |
| 51.925 | switch2 log | script,info networka secondary-reboot end |
| 51.928 | switch log | marker 'networka secondary-reboot end' written on switch1, switch2 |
