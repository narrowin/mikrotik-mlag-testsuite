# PASS — primary-reboot-cables-down

Reboot the MLAG primary switch1, its cables following it as the ports of a switch on hardware do, with ping, UDP and TCP on both cables of every host. Prove the stream paths first, verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:bond0 → host2:bond0 | 4 s | 3 at one ping every 100 ms | 0.208201 to 0.416037 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host3:bond0 | 4 s | 3 at one ping every 100 ms | 0.209802 to 0.417148 s | pass |
| Reboot switch1 with its cables down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:bond0 → host3:bond0 | 4 s | 4 at one ping every 100 ms | 0.209011 to 0.416017 s | pass |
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

Reboot switch1 with its cables down · pass

- Uptime before dispatch was 60 s. The switch reported 9 s at +12.5768 s.
- QEMU reported the switch's reset at +0.337275 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 were down at both ends by +0.493006 s.
- The switch started its port behind switch1:eth1 at +7.45118 s, and that cable was up at both ends by +7.51 s.
- The switch started its port behind switch1:eth2 at +7.45826 s, and that cable was up at both ends by +7.52359 s.
- The switch started its port behind switch1:eth3 at +7.46889 s, and that cable was up at both ends by +7.54209 s.
- The switch started its port behind switch1:eth4 at +7.47165 s, and that cable was up at both ends by +7.53865 s.
- Full lab state was pass at +20.1898 s, against a 120 s limit.

## Transport streams

### host1-host2-udp-via-switch1 · UDP · PASS

**forward** · 949 received · 121472 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 4 s | 647 | 638 | 9 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 951 received · 121728 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 4 s | 647 | 640 | 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch1 · TCP · PASS

**forward** · 958 received · 245248 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 7.3 s | 647 | 644 | 3 records late, an outage of 0.615 to 0.665 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 958 received · 245248 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 7.3 s | 647 | 644 | 3 records late, an outage of 0.631 to 0.681 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host2-udp-via-switch2 · UDP · PASS

**forward** · 958 received · 122624 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 0 s | 647 | 647 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 958 received · 122624 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 0 s | 647 | 647 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch2 · TCP · PASS

**forward** · 958 received · 245248 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 0 s | 647 | 647 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 958 received · 245248 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 0 s | 647 | 647 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch1 · UDP · PASS

**forward** · 951 received · 121728 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 4 s | 647 | 640 | 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 951 received · 121728 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 4 s | 647 | 640 | 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch1 · TCP · PASS

**forward** · 958 received · 245248 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 7.3 s | 647 | 644 | 3 records late, an outage of 0.614 to 0.664 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 958 received · 245248 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 7.3 s | 647 | 645 | 2 records late, an outage of 0.582 to 0.632 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch2 · UDP · PASS

**forward** · 958 received · 122624 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 0 s | 647 | 647 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 958 received · 122624 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 0 s | 647 | 647 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch2 · TCP · PASS

**forward** · 958 received · 245248 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 0 s | 647 | 647 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 958 received · 245248 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 0 s | 647 | 647 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch1 · UDP · PASS

**forward** · 949 received · 121472 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 4 s | 647 | 638 | 9 datagrams lost at one every 50 ms, an outage of 0.301 to 0.4 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 951 received · 121728 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 4 s | 647 | 640 | 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch1 · TCP · PASS

**forward** · 958 received · 245248 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 7.3 s | 647 | 644 | 3 records late, an outage of 0.614 to 0.664 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 958 received · 245248 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 7.3 s | 647 | 644 | 3 records late, an outage of 0.615 to 0.665 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch2 · UDP · PASS

**forward** · 958 received · 122624 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 0 s | 647 | 647 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 958 received · 122624 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 0 s | 647 | 647 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch2 · TCP · PASS

**forward** · 958 received · 245248 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 0 s | 647 | 647 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 958 received · 245248 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 0 s | 647 | 647 | no record late | pass |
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
- switch1:eth1 · 192 frames (94 from 52:54:00:06:5c:01, 98 from 52:54:00:94:59:01), most in 10 s: 68, from 24.385 s (Reboot switch1 with its cables down), most in 1 s: 29 · pass.
- switch2:eth1 · 192 frames (94 from 52:54:00:06:5c:01, 98 from 52:54:00:94:59:01), most in 10 s: 68, from 24.385 s (Reboot switch1 with its cables down), most in 1 s: 29 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 40 samples, 2 unreachable, longest interval 6 s.
- switch2 · 47 samples, 0 unreachable, longest interval 1.0001 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 9.549 s; first unreachable sample: switch1 at 9.548 s; traffic back: host1-to-host2-via-switch2 no outage, host2-to-host3-via-switch2 no outage, host1-to-host2-via-switch1 at 9.768 s, host2-to-host3-via-switch1 at 9.770 s, host1-to-host3-via-switch2 no outage, host1-to-host3-via-switch1 at 9.777 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.452 | 3.548 | 176 | 131 |
| switch1 | ether2 | -0.452 | 3.548 | 24 | 24 |
| switch1 | ether3 | -0.452 | 3.548 | 376 | 371 |
| switch1 | ether4 | -0.452 | 3.548 | 375 | 388 |
| switch1 | ether5 | -0.452 | 3.548 | 397 | 371 |
| switch1 | bridge | -0.452 | 3.548 | 0 | 3 |
| switch1 | host1 | -0.452 | 3.548 | 376 | 371 |
| switch1 | host2 | -0.452 | 3.548 | 375 | 388 |
| switch1 | host3 | -0.452 | 3.548 | 397 | 371 |
| switch1 | lo | -0.452 | 3.548 | 1 | 1 |
| switch1 | mgmt | -0.452 | 3.548 | 178 | 129 |
| switch2 | ether1 | -0.451 | 3.549 | 170 | 125 |
| switch2 | ether2 | -0.451 | 3.549 | 24 | 24 |
| switch2 | ether3 | -0.451 | 3.549 | 372 | 362 |
| switch2 | ether4 | -0.451 | 3.549 | 370 | 367 |
| switch2 | ether5 | -0.451 | 3.549 | 312 | 307 |
| switch2 | bridge | -0.451 | 3.549 | 0 | 3 |
| switch2 | host1 | -0.451 | 3.549 | 493 | 483 |
| switch2 | host2 | -0.451 | 3.549 | 491 | 488 |
| switch2 | host3 | -0.451 | 3.549 | 413 | 408 |
| switch2 | lo | -0.451 | 3.549 | 1 | 1 |
| switch2 | mgmt | -0.451 | 3.549 | 181 | 131 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.548 | 8.548 | 47 | 31 |
| switch1 | ether2 | 3.548 | 8.548 | 13 | 14 |
| switch1 | ether3 | 3.548 | 8.548 | 602 | 601 |
| switch1 | ether4 | 3.548 | 8.548 | 600 | 629 |
| switch1 | ether5 | 3.548 | 8.548 | 630 | 601 |
| switch1 | host1 | 3.548 | 8.548 | 602 | 601 |
| switch1 | host2 | 3.548 | 8.548 | 600 | 629 |
| switch1 | host3 | 3.548 | 8.548 | 630 | 601 |
| switch1 | mgmt | 3.548 | 8.548 | 47 | 31 |
| switch2 | ether1 | 3.549 | 8.549 | 46 | 32 |
| switch2 | ether2 | 3.549 | 8.549 | 14 | 13 |
| switch2 | ether3 | 3.549 | 8.549 | 602 | 599 |
| switch2 | ether4 | 3.549 | 8.549 | 600 | 601 |
| switch2 | ether5 | 3.549 | 8.549 | 501 | 501 |
| switch2 | host1 | 3.549 | 8.549 | 481 | 478 |
| switch2 | host2 | 3.549 | 8.549 | 479 | 480 |
| switch2 | host3 | 3.549 | 8.549 | 400 | 400 |
| switch2 | mgmt | 3.549 | 8.549 | 38 | 25 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 8.548 | 40.548 | 369 | 275 |
| switch1 | ether2 | 8.548 | 40.548 | 67 | 63 |
| switch1 | ether3 | 8.548 | 40.548 | 1559 | 1572 |
| switch1 | ether4 | 8.548 | 40.548 | 1561 | 1604 |
| switch1 | ether5 | 8.548 | 40.548 | 1613 | 1557 |
| switch1 | bridge | 8.548 | 40.548 | 8 | 8 |
| switch1 | host1 | 8.548 | 40.548 | 1559 | 1572 |
| switch1 | host2 | 8.548 | 40.548 | 1561 | 1604 |
| switch1 | host3 | 8.548 | 40.548 | 1613 | 1557 |
| switch1 | lo | 8.548 | 40.548 | 1 | 1 |
| switch1 | mgmt | 8.548 | 40.548 | 343 | 253 |
| switch2 | ether1 | 8.549 | 40.549 | 370 | 273 |
| switch2 | ether2 | 8.549 | 40.549 | 73 | 79 |
| switch2 | ether3 | 8.549 | 40.549 | 5907 | 5885 |
| switch2 | ether4 | 8.549 | 40.549 | 5893 | 6020 |
| switch2 | ether5 | 8.549 | 40.549 | 5380 | 5266 |
| switch2 | bridge | 8.549 | 40.549 | 4 | 14 |
| switch2 | host1 | 8.549 | 40.549 | 6024 | 6001 |
| switch2 | host2 | 8.549 | 40.549 | 6012 | 6138 |
| switch2 | host3 | 8.549 | 40.549 | 5477 | 5365 |
| switch2 | lo | 8.549 | 40.549 | 1 | 1 |
| switch2 | mgmt | 8.549 | 40.549 | 375 | 274 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 40.548 | 45.548 | 45 | 33 |
| switch1 | ether2 | 40.548 | 45.548 | 11 | 11 |
| switch1 | ether3 | 40.548 | 45.548 | 600 | 601 |
| switch1 | ether4 | 40.548 | 45.548 | 599 | 624 |
| switch1 | ether5 | 40.548 | 45.548 | 623 | 600 |
| switch1 | host1 | 40.548 | 45.548 | 600 | 601 |
| switch1 | host2 | 40.548 | 45.548 | 599 | 624 |
| switch1 | host3 | 40.548 | 45.548 | 623 | 600 |
| switch1 | mgmt | 40.548 | 45.548 | 45 | 33 |
| switch2 | ether1 | 40.549 | 45.549 | 41 | 31 |
| switch2 | ether2 | 40.549 | 45.549 | 11 | 11 |
| switch2 | ether3 | 40.549 | 45.549 | 601 | 601 |
| switch2 | ether4 | 40.549 | 45.549 | 601 | 601 |
| switch2 | ether5 | 40.549 | 45.549 | 501 | 501 |
| switch2 | host1 | 40.549 | 45.549 | 602 | 602 |
| switch2 | host2 | 40.549 | 45.549 | 601 | 601 |
| switch2 | host3 | 40.549 | 45.549 | 502 | 502 |
| switch2 | mgmt | 40.549 | 45.549 | 42 | 33 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 47 samples, 0 unreachable, longest interval 1.00094 s.
- host2 · 47 samples, 0 unreachable, longest interval 1.00107 s.
- host3 · 47 samples, 0 unreachable, longest interval 1.00154 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.450 | 3.551 | 479 | 482 |
| host1 | eth2 | -0.450 | 3.551 | 475 | 477 |
| host2 | eth1 | -0.450 | 3.552 | 504 | 477 |
| host2 | eth2 | -0.450 | 3.552 | 476 | 475 |
| host3 | eth1 | -0.448 | 3.554 | 478 | 500 |
| host3 | eth2 | -0.448 | 3.554 | 394 | 394 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.551 | 8.552 | 596 | 598 |
| host1 | eth2 | 3.551 | 8.552 | 596 | 599 |
| host2 | eth1 | 3.552 | 8.552 | 627 | 597 |
| host2 | eth2 | 3.552 | 8.552 | 599 | 597 |
| host3 | eth1 | 3.554 | 8.555 | 602 | 633 |
| host3 | eth2 | 3.554 | 8.555 | 502 | 501 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 8.552 | 40.556 | 1806 | 1763 |
| host1 | eth2 | 8.552 | 40.556 | 5882 | 5909 |
| host2 | eth1 | 8.552 | 40.557 | 1838 | 1759 |
| host2 | eth2 | 8.552 | 40.557 | 6018 | 5896 |
| host3 | eth1 | 8.555 | 40.560 | 1781 | 1816 |
| host3 | eth2 | 8.555 | 40.560 | 5266 | 5380 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 40.556 | 45.558 | 597 | 599 |
| host1 | eth2 | 40.556 | 45.558 | 601 | 600 |
| host2 | eth1 | 40.557 | 45.558 | 630 | 605 |
| host2 | eth2 | 40.557 | 45.558 | 602 | 601 |
| host3 | eth1 | 40.560 | 45.560 | 599 | 627 |
| host3 | eth2 | 40.560 | 45.560 | 501 | 500 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -3.66509 to 49.9513 s, switch2 -3.62372 to 49.9806 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -4.439 | test | primary-reboot-cables-down started in lab small-l34 |
| -3.693 | state | lab state before the test, try 1: pass |
| -3.665 | switch1 log | script,info networka primary-reboot-cables-down start |
| -3.624 | switch2 log | script,info networka primary-reboot-cables-down start |
| -3.617 | switch log | marker 'networka primary-reboot-cables-down start' written on switch1, switch2 |
| -3.326 | state | check before the steps: pass |
| -3.326 | state | Both switches run the RouterOS version under test. pass |
| -3.326 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -3.326 | state | Both switches run with spanning tree off. pass |
| -3.326 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| -3.326 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| -3.326 | state | Both cables of every host are eligible in its LACP bond. pass |
| -3.326 | state | Both cables of every host collect and distribute. pass |
| -0.453 | state | watching MLAG state on switch1, switch2 |
| -0.452 | state | watching host bonds on host1, host2, host3 |
| -0.452 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.451 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.450 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:94:59:02 |
| -0.450 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:94:59:02 |
| -0.450 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:94:59:03 |
| -0.450 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:94:59:03 |
| -0.448 | host3 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:94:59:04 |
| -0.448 | host3 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:94:59:04 |
| -0.076 | capture | started at host1:bond0 |
| -0.076 | capture | started at host1:eth1 |
| -0.076 | capture | started at host1:eth2 |
| -0.076 | capture | started at host2:bond0 |
| -0.076 | capture | started at host2:eth1 |
| -0.076 | capture | started at host2:eth2 |
| -0.076 | capture | started at host3:bond0 |
| -0.076 | capture | started at host3:eth1 |
| -0.076 | capture | started at host3:eth2 |
| -0.076 | capture | started at switch1:eth1 |
| -0.075 | capture | started at switch2:eth1 |
| -0.021 | host1-to-host2-via-switch2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.017 | host2-to-host3-via-switch2 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.014 | host1-to-host2-via-switch1 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.010 | host2-to-host3-via-switch1 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.006 | host1-to-host3-via-switch2 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host1-to-host3-via-switch1 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.193 | quiet window | clean |
| 4.193 | step | Baseline |
| 9.193 | step | Reboot switch1 with its cables down |
| 9.333 | reboot | dispatching the reboot to switch1 |
| 9.375 | switch2 log | bridge,warning "bridge" peer rebooted |
| 9.375 | switch2 log | bridge,warning "bridge" peer link down |
| 9.377 | switch1 log | bridge,warning "bridge" peer disconnected |
| 9.377 | switch1 log | bridge,warning "bridge" peer link down |
| 9.379 | reboot | switch1 command returned: accepted |
| 9.548 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 9.549 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 9.560 | host1-to-host2-via-switch1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at host1:eth1 3 of 3, host1:eth2 0 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, host3:eth1 0 of 3, host3:eth2 0 of 3, switch2:eth1 0 of 3 |
| 9.560 | host2-to-host3-via-switch1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.21 to 0.417 s, request absent at destination; lost requests seen at host1:eth1 0 of 3, host1:eth2 0 of 3, host2:eth1 3 of 3, host2:eth2 0 of 3, host3:eth1 0 of 3, host3:eth2 0 of 3, switch2:eth1 0 of 3 |
| 9.568 | host1-to-host3-via-switch1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.209 to 0.416 s, request absent at destination; lost requests seen at host1:eth1 3 of 3, host1:eth2 0 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, host3:eth1 0 of 3, host3:eth2 0 of 3, switch2:eth1 0 of 3 |
| 9.670 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 down |
| 9.814 | cable | switch1:eth2 set down |
| 9.816 | cable | switch1:eth3 set down |
| 9.819 | cable | switch1:eth4 set down |
| 9.820 | cable | switch1:eth2 down at both ends, seen at host1:eth1 after 7 ms |
| 9.825 | cable | switch1:eth1 set down |
| 9.825 | cable | switch1:eth1 down at both ends |
| 9.826 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 10 ms |
| 9.826 | cable | switch1:eth4 down at both ends, seen at host3:eth1 after 7 ms |
| 9.981 | switch2 log | interface,info ether2 link down |
| 10.552 | host1 eth1 | carrier yes → no, eligible yes → no; between 9.551 and 10.617 s |
| 10.552 | host2 eth1 | carrier yes → no, eligible yes → no; between 9.552 and 10.617 s |
| 10.555 | host3 eth1 | carrier yes → no, eligible yes → no; between 9.554 and 10.620 s |
| 16.548 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 16.784 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 16.791 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 16.802 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 16.805 | reboot | switch1 started its port behind switch1:eth4; setting the cable up |
| 16.843 | cable | switch1:eth1 set up |
| 16.843 | cable | switch1:eth1 up at both ends |
| 16.848 | cable | switch1:eth2 set up |
| 16.857 | cable | switch1:eth2 up at both ends, seen at host1:eth1 after 8 ms |
| 16.868 | cable | switch1:eth4 set up |
| 16.872 | cable | switch1:eth4 up at both ends, seen at host3:eth1 after 3 ms |
| 16.872 | cable | switch1:eth3 set up |
| 16.875 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 3 ms |
| 16.982 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 17.553 | host1 eth1 | carrier no → yes, aggregator 2 → 1, partner system 52:54:00:94:59:02 → 00:00:00:00:00:00; between 16.552 and 17.618 s |
| 17.554 | host2 eth1 | carrier no → yes, aggregator 2 → 1, partner system 52:54:00:94:59:03 → 00:00:00:00:00:00; between 16.553 and 17.619 s |
| 17.556 | host3 eth1 | carrier no → yes, aggregator 2 → 1, partner system 52:54:00:94:59:04 → 00:00:00:00:00:00; between 16.555 and 17.621 s |
| 22.794 | switch1 log | bridge,warning "bridge" peer link down |
| 23.221 | recovery | full lab state after reboot of switch1: fail |
| 24.392 | switch1 log | interface,info host1 link up |
| 24.402 | switch1 log | interface,info host2 link up |
| 24.412 | switch1 log | interface,info host3 link up |
| 24.548 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.549 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.788 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 24.788 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 24.788 | switch1 log | interface,info ether5 link up (speed 10G, full duplex) |
| 25.554 | host1 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:94:59:02; between 24.553 and 25.602 s |
| 25.554 | host2 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:94:59:03; between 24.554 and 25.611 s |
| 25.558 | host3 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:94:59:04; between 24.558 and 25.623 s |
| 26.936 | host1-to-host3-via-switch1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination; lost requests seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, host3:eth1 1 of 1, host3:eth2 0 of 1, switch2:eth1 0 of 1 |
| 27.554 | host1 eth1 | eligible no → yes; between 26.554 and 27.610 s |
| 27.555 | host2 eth1 | eligible no → yes; between 26.554 and 27.610 s |
| 27.559 | host3 eth1 | eligible no → yes; between 26.558 and 27.625 s |
| 29.523 | recovery | full lab state after reboot of switch1: pass |
| 41.523 | step | Reboot recovery |
| 46.524 | state | MLAG-state sampling stopped |
| 46.524 | state | host-bond sampling stopped |
| 46.525 | steps | last step ended |
| 47.426 | state | check after the steps: pass |
| 47.426 | state | Both switches run the RouterOS version under test. pass |
| 47.426 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 47.426 | state | Both switches run with spanning tree off. pass |
| 47.426 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| 47.426 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| 47.426 | state | Both cables of every host are eligible in its LACP bond. pass |
| 47.426 | state | Both cables of every host collect and distribute. pass |
| 47.427 | streams | measurement ended; captures wait for final replies |
| 49.929 | stopped | captures and streams stopped |
| 49.951 | switch1 log | script,info networka primary-reboot-cables-down end |
| 49.981 | switch2 log | script,info networka primary-reboot-cables-down end |
| 49.985 | switch log | marker 'networka primary-reboot-cables-down end' written on switch1, switch2 |
