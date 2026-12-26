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
| Reboot switch1 with its cables down | host1:bond0 → host2:bond0 | 4 s | 2 at one ping every 100 ms | 0.105008 to 0.312014 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host3:bond0 | 4 s | 3 at one ping every 100 ms | 0.104883 to 0.311994 s | pass |
| Reboot switch1 with its cables down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:bond0 → host3:bond0 | 4 s | 3 at one ping every 100 ms | 0.103148 to 0.311996 s | pass |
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

- Uptime before dispatch was 84 s. The switch reported 8 s at +11.785 s.
- QEMU reported the switch's reset at +0.301983 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 were down at both ends by +0.425248 s.
- The switch started its port behind switch1:eth1 at +6.67049 s, and that cable was up at both ends by +6.72485 s.
- The switch started its port behind switch1:eth2 at +6.67122 s, and that cable was up at both ends by +6.73363 s.
- The switch started its port behind switch1:eth3 at +6.67482 s, and that cable was up at both ends by +6.73323 s.
- The switch started its port behind switch1:eth4 at +6.69137 s, and that cable was up at both ends by +6.7403 s.
- Full lab state was pass at +13.1398 s, against a 120 s limit.

## Transport streams

### host1-host2-udp-via-switch1 · UDP · PASS

**forward** · 803 received · 102784 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 4 s | 505 | 500 | 5 datagrams lost at one every 50 ms, an outage of 0.2 to 0.3 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 803 received · 102784 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 4 s | 505 | 500 | 5 datagrams lost at one every 50 ms, an outage of 0.2 to 0.3 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch1 · TCP · PASS

**forward** · 808 received · 206848 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 7.3 s | 505 | 503 | 2 records late, an outage of 0.576 to 0.626 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 808 received · 206848 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 7.3 s | 505 | 502 | 3 records late, an outage of 0.612 to 0.662 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host2-udp-via-switch2 · UDP · PASS

**forward** · 808 received · 103424 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 0 s | 505 | 505 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 808 received · 103424 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 0 s | 505 | 505 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch2 · TCP · PASS

**forward** · 808 received · 206848 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 0 s | 505 | 505 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 808 received · 206848 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 0 s | 505 | 505 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch1 · UDP · PASS

**forward** · 801 received · 102528 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 4 s | 505 | 498 | 7 datagrams lost at one every 50 ms, an outage of 0.2 to 0.3 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 803 received · 102784 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 4 s | 505 | 500 | 5 datagrams lost at one every 50 ms, an outage of 0.2 to 0.3 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch1 · TCP · PASS

**forward** · 808 received · 206848 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 7.3 s | 505 | 503 | 2 records late, an outage of 0.576 to 0.626 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 808 received · 206848 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 7.3 s | 505 | 502 | 3 records late, an outage of 0.612 to 0.662 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch2 · UDP · PASS

**forward** · 808 received · 103424 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 0 s | 505 | 505 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 808 received · 103424 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 0 s | 505 | 505 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch2 · TCP · PASS

**forward** · 808 received · 206848 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 0 s | 505 | 505 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 808 received · 206848 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 0 s | 505 | 505 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch1 · UDP · PASS

**forward** · 800 received · 102400 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 4 s | 505 | 497 | 8 datagrams lost at one every 50 ms, an outage of 0.25 to 0.35 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 803 received · 102784 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 4 s | 505 | 500 | 5 datagrams lost at one every 50 ms, an outage of 0.2 to 0.3 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch1 · TCP · PASS

**forward** · 808 received · 206848 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 7.3 s | 505 | 502 | 3 records late, an outage of 0.614 to 0.664 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 808 received · 206848 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 7.3 s | 505 | 502 | 3 records late, an outage of 0.613 to 0.663 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch2 · UDP · PASS

**forward** · 808 received · 103424 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 0 s | 505 | 505 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 808 received · 103424 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 0 s | 505 | 505 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch2 · TCP · PASS

**forward** · 808 received · 206848 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 0 s | 505 | 505 | no record late | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 808 received · 206848 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 0 s | 505 | 505 | no record late | pass |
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
- switch1:eth1 · 195 frames (97 from 52:54:00:15:9c:01, 98 from 52:54:00:44:66:01), most in 10 s: 72, from 16.8861 s (Reboot switch1 with its cables down), most in 1 s: 29 · pass.
- switch2:eth1 · 195 frames (97 from 52:54:00:15:9c:01, 98 from 52:54:00:44:66:01), most in 10 s: 72, from 16.8861 s (Reboot switch1 with its cables down), most in 1 s: 29 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 35 samples, 2 unreachable, longest interval 5.00601 s.
- switch2 · 40 samples, 0 unreachable, longest interval 1.00016 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 peer port not running at 10.855 s; first unreachable sample: switch1 at 9.855 s; traffic back: host1-to-host2-via-switch2 no outage, host2-to-host3-via-switch2 no outage, host1-to-host2-via-switch1 at 9.560 s, host2-to-host3-via-switch1 at 9.560 s, host1-to-host3-via-switch2 no outage, host1-to-host3-via-switch1 at 9.568 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.146 | 3.854 | 183 | 130 |
| switch1 | ether2 | -0.146 | 3.854 | 32 | 32 |
| switch1 | ether3 | -0.146 | 3.854 | 494 | 577 |
| switch1 | ether4 | -0.146 | 3.854 | 495 | 496 |
| switch1 | ether5 | -0.146 | 3.854 | 576 | 495 |
| switch1 | host1 | -0.146 | 3.854 | 494 | 577 |
| switch1 | host2 | -0.146 | 3.854 | 495 | 496 |
| switch1 | host3 | -0.146 | 3.854 | 576 | 495 |
| switch1 | mgmt | -0.146 | 3.854 | 183 | 130 |
| switch2 | ether1 | -0.146 | 3.855 | 187 | 131 |
| switch2 | ether2 | -0.146 | 3.855 | 30 | 30 |
| switch2 | ether3 | -0.146 | 3.855 | 415 | 576 |
| switch2 | ether4 | -0.146 | 3.855 | 574 | 476 |
| switch2 | ether5 | -0.146 | 3.855 | 557 | 496 |
| switch2 | host1 | -0.146 | 3.855 | 415 | 576 |
| switch2 | host2 | -0.146 | 3.855 | 574 | 476 |
| switch2 | host3 | -0.146 | 3.855 | 557 | 496 |
| switch2 | mgmt | -0.146 | 3.855 | 187 | 130 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.854 | 8.855 | 48 | 30 |
| switch1 | ether2 | 3.854 | 8.855 | 10 | 13 |
| switch1 | ether3 | 3.854 | 8.855 | 601 | 701 |
| switch1 | ether4 | 3.854 | 8.855 | 601 | 601 |
| switch1 | ether5 | 3.854 | 8.855 | 701 | 601 |
| switch1 | bridge | 3.854 | 8.855 | 0 | 2 |
| switch1 | host1 | 3.854 | 8.855 | 601 | 701 |
| switch1 | host2 | 3.854 | 8.855 | 601 | 601 |
| switch1 | host3 | 3.854 | 8.855 | 701 | 601 |
| switch1 | mgmt | 3.854 | 8.855 | 48 | 30 |
| switch2 | ether1 | 3.855 | 8.855 | 41 | 26 |
| switch2 | ether2 | 3.855 | 8.855 | 11 | 8 |
| switch2 | ether3 | 3.855 | 8.855 | 404 | 557 |
| switch2 | ether4 | 3.855 | 8.855 | 562 | 448 |
| switch2 | ether5 | 3.855 | 8.855 | 530 | 480 |
| switch2 | host1 | 3.855 | 8.855 | 404 | 557 |
| switch2 | host2 | 3.855 | 8.855 | 562 | 448 |
| switch2 | host3 | 3.855 | 8.855 | 530 | 480 |
| switch2 | mgmt | 3.855 | 8.855 | 42 | 28 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 8.855 | 34.108 | 296 | 209 |
| switch1 | ether2 | 8.855 | 34.108 | 67 | 59 |
| switch1 | ether3 | 8.855 | 34.108 | 1736 | 2033 |
| switch1 | ether4 | 8.855 | 34.108 | 1740 | 1740 |
| switch1 | ether5 | 8.855 | 34.108 | 2032 | 1733 |
| switch1 | bridge | 8.855 | 34.108 | 6 | 4 |
| switch1 | host1 | 8.855 | 34.108 | 1736 | 2034 |
| switch1 | host2 | 8.855 | 34.108 | 1740 | 1741 |
| switch1 | host3 | 8.855 | 34.108 | 2032 | 1734 |
| switch1 | mgmt | 8.855 | 34.108 | 269 | 189 |
| switch2 | ether1 | 8.855 | 33.858 | 276 | 209 |
| switch2 | ether2 | 8.855 | 33.858 | 65 | 74 |
| switch2 | ether3 | 8.855 | 33.858 | 3797 | 5000 |
| switch2 | ether4 | 8.855 | 33.858 | 4814 | 4184 |
| switch2 | ether5 | 8.855 | 33.858 | 4876 | 4311 |
| switch2 | bridge | 8.855 | 33.858 | 4 | 11 |
| switch2 | host1 | 8.855 | 33.858 | 3797 | 5000 |
| switch2 | host2 | 8.855 | 33.858 | 4814 | 4184 |
| switch2 | host3 | 8.855 | 33.858 | 4876 | 4311 |
| switch2 | mgmt | 8.855 | 33.858 | 275 | 206 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 34.108 | 39.109 | 44 | 32 |
| switch1 | ether2 | 34.108 | 39.109 | 12 | 16 |
| switch1 | ether3 | 34.108 | 39.109 | 601 | 700 |
| switch1 | ether4 | 34.108 | 39.109 | 600 | 600 |
| switch1 | ether5 | 34.108 | 39.109 | 700 | 601 |
| switch1 | bridge | 34.108 | 39.109 | 0 | 2 |
| switch1 | host1 | 34.108 | 39.109 | 601 | 700 |
| switch1 | host2 | 34.108 | 39.109 | 600 | 600 |
| switch1 | host3 | 34.108 | 39.109 | 700 | 601 |
| switch1 | mgmt | 34.108 | 39.109 | 44 | 32 |
| switch2 | ether1 | 33.858 | 38.858 | 43 | 32 |
| switch2 | ether2 | 33.858 | 38.858 | 15 | 12 |
| switch2 | ether3 | 33.858 | 38.858 | 508 | 701 |
| switch2 | ether4 | 33.858 | 38.858 | 704 | 587 |
| switch2 | ether5 | 33.858 | 38.858 | 689 | 605 |
| switch2 | host1 | 33.858 | 38.858 | 508 | 701 |
| switch2 | host2 | 33.858 | 38.858 | 704 | 587 |
| switch2 | host3 | 33.858 | 38.858 | 689 | 605 |
| switch2 | mgmt | 33.858 | 38.858 | 44 | 34 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 40 samples, 0 unreachable, longest interval 1.00021 s.
- host2 · 40 samples, 0 unreachable, longest interval 1.00276 s.
- host3 · 40 samples, 0 unreachable, longest interval 1.00058 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.145 | 3.855 | 561 | 480 |
| host1 | eth2 | -0.145 | 3.855 | 564 | 402 |
| host2 | eth1 | -0.144 | 3.859 | 483 | 481 |
| host2 | eth2 | -0.144 | 3.859 | 463 | 562 |
| host3 | eth1 | -0.144 | 3.857 | 483 | 563 |
| host3 | eth2 | -0.144 | 3.857 | 485 | 545 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.855 | 8.855 | 699 | 600 |
| host1 | eth2 | 3.855 | 8.855 | 696 | 507 |
| host2 | eth1 | 3.859 | 8.859 | 603 | 604 |
| host2 | eth2 | 3.859 | 8.859 | 565 | 707 |
| host3 | eth1 | 3.857 | 8.857 | 602 | 702 |
| host3 | eth2 | 3.857 | 8.857 | 604 | 664 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 8.855 | 33.858 | 2131 | 1799 |
| host1 | eth2 | 8.855 | 33.858 | 4859 | 3695 |
| host2 | eth1 | 8.859 | 33.862 | 1826 | 1803 |
| host2 | eth2 | 8.859 | 33.862 | 4073 | 4677 |
| host3 | eth1 | 8.857 | 33.860 | 1819 | 2106 |
| host3 | eth2 | 8.857 | 33.860 | 4189 | 4749 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 33.858 | 38.858 | 703 | 604 |
| host1 | eth2 | 33.858 | 38.858 | 705 | 513 |
| host2 | eth1 | 33.862 | 38.862 | 598 | 599 |
| host2 | eth2 | 33.862 | 38.862 | 584 | 701 |
| host3 | eth1 | 33.860 | 38.861 | 601 | 701 |
| host3 | eth2 | 33.860 | 38.861 | 605 | 686 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -2.94053 to 42.641 s, switch2 -2.90965 to 42.6758 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.539 | test | primary-reboot-cables-down started in lab small-l34 |
| -2.964 | state | lab state before the test, try 1: pass |
| -2.941 | switch1 log | script,info networka primary-reboot-cables-down start |
| -2.910 | switch2 log | script,info networka primary-reboot-cables-down start |
| -2.906 | switch log | marker 'networka primary-reboot-cables-down start' written on switch1, switch2 |
| -2.616 | state | check before the steps: pass |
| -2.616 | state | Both switches run the RouterOS version under test. pass |
| -2.616 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -2.616 | state | Both switches run with spanning tree off. pass |
| -2.616 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| -2.616 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| -2.616 | state | Both cables of every host are eligible in its LACP bond. pass |
| -2.616 | state | Both cables of every host collect and distribute. pass |
| -0.147 | state | watching MLAG state on switch1, switch2 |
| -0.146 | state | watching host bonds on host1, host2, host3 |
| -0.146 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.146 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.145 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:9c:02 |
| -0.145 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:9c:02 |
| -0.144 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:9c:03 |
| -0.144 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:9c:03 |
| -0.144 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:9c:04 |
| -0.144 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:9c:04 |
| -0.120 | capture | started at host1:bond0 |
| -0.120 | capture | started at host1:eth1 |
| -0.120 | capture | started at host2:bond0 |
| -0.120 | capture | started at host2:eth1 |
| -0.069 | capture | started at host1:eth2 |
| -0.069 | capture | started at host2:eth2 |
| -0.069 | capture | started at host3:bond0 |
| -0.069 | capture | started at host3:eth1 |
| -0.069 | capture | started at host3:eth2 |
| -0.069 | capture | started at switch1:eth1 |
| -0.069 | capture | started at switch2:eth1 |
| -0.016 | host1-to-host2-via-switch2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.013 | host2-to-host3-via-switch2 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.010 | host1-to-host2-via-switch1 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.007 | host2-to-host3-via-switch1 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.004 | host1-to-host3-via-switch2 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host1-to-host3-via-switch1 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.088 | quiet window | clean |
| 4.088 | step | Baseline |
| 9.089 | step | Reboot switch1 with its cables down |
| 9.210 | reboot | dispatching the reboot to switch1 |
| 9.256 | reboot | switch1 command returned: accepted |
| 9.455 | host1-to-host2-via-switch1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.312 s, request absent at destination; lost requests seen at host1:eth1 2 of 2, host1:eth2 0 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, host3:eth1 0 of 2, host3:eth2 0 of 2, switch2:eth1 0 of 2 |
| 9.456 | host2-to-host3-via-switch1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.312 s, request absent at destination; lost requests seen at host1:eth1 0 of 2, host1:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, host3:eth1 0 of 2, host3:eth2 0 of 2, switch2:eth1 0 of 2 |
| 9.464 | host1-to-host3-via-switch1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, request absent at destination; lost requests seen at host1:eth1 2 of 2, host1:eth2 0 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, host3:eth1 0 of 2, host3:eth2 0 of 2, switch2:eth1 0 of 2 |
| 9.512 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 down |
| 9.621 | cable | switch1:eth3 set down |
| 9.623 | cable | switch1:eth4 set down |
| 9.626 | cable | switch1:eth2 set down |
| 9.627 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 6 ms |
| 9.628 | cable | switch1:eth4 down at both ends, seen at host3:eth1 after 5 ms |
| 9.629 | cable | switch1:eth2 down at both ends, seen at host1:eth1 after 3 ms |
| 9.635 | cable | switch1:eth1 set down |
| 9.635 | cable | switch1:eth1 down at both ends |
| 9.855 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 9.856 | host1 eth1 | carrier yes → no, eligible yes → no; between 8.855 and 9.903 s |
| 9.857 | host3 eth1 | carrier yes → no, eligible yes → no; between 8.857 and 9.912 s |
| 9.859 | host2 eth1 | carrier yes → no, eligible yes → no; between 8.859 and 9.924 s |
| 10.624 | switch2 log | interface,info ether2 link down |
| 10.629 | switch2 log | bridge,warning "bridge" peer link down |
| 10.855 | switch2 MLAG | mlag-state peer port not running, mlag-active-role — |
| 10.856 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:15:9c:02 → 52:54:00:44:66:02; between 9.855 and 10.911 s |
| 10.857 | host3 eth2 | aggregator 1 → 2, partner system 52:54:00:15:9c:04 → 52:54:00:44:66:04; between 9.857 and 10.912 s |
| 10.859 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:15:9c:03 → 52:54:00:44:66:03; between 9.859 and 10.909 s |
| 15.861 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 15.880 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 15.881 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 15.885 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 15.901 | reboot | switch1 started its port behind switch1:eth4; setting the cable up |
| 15.935 | cable | switch1:eth1 set up |
| 15.935 | cable | switch1:eth1 up at both ends |
| 15.936 | cable | switch1:eth3 set up |
| 15.938 | cable | switch1:eth2 set up |
| 15.943 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 7 ms |
| 15.944 | cable | switch1:eth2 up at both ends, seen at host1:eth1 after 6 ms |
| 15.948 | cable | switch1:eth4 set up |
| 15.950 | cable | switch1:eth4 up at both ends, seen at host3:eth1 after 2 ms |
| 16.622 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 16.856 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.856 | host1 eth1 | carrier no → yes, partner system 52:54:00:15:9c:02 → 00:00:00:00:00:00; between 15.856 and 16.911 s |
| 16.858 | host3 eth1 | carrier no → yes, partner system 52:54:00:15:9c:04 → 00:00:00:00:00:00; between 15.857 and 16.904 s |
| 16.860 | host2 eth1 | carrier no → yes, partner system 52:54:00:15:9c:03 → 00:00:00:00:00:00; between 15.859 and 16.915 s |
| 17.856 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 17.856 | host1 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:15:9c:02; between 16.856 and 17.925 s |
| 17.856 | host1 eth2 | aggregator 2 → 1, partner system 52:54:00:44:66:02 → 52:54:00:15:9c:02; between 16.856 and 17.925 s |
| 17.858 | host3 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:15:9c:04; between 16.857 and 17.913 s |
| 17.858 | host3 eth2 | aggregator 2 → 1, partner system 52:54:00:44:66:04 → 52:54:00:15:9c:04; between 16.857 and 17.913 s |
| 17.860 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:15:9c:03; between 16.860 and 17.914 s |
| 17.860 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:44:66:03 → 52:54:00:15:9c:03; between 16.860 and 17.914 s |
| 19.439 | host2-to-host3-via-switch1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at host1:eth1 0 of 1, host1:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, host3:eth1 1 of 1, host3:eth2 0 of 1, switch2:eth1 0 of 1 |
| 19.447 | host1-to-host3-via-switch1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, host3:eth1 1 of 1, host3:eth2 0 of 1, switch2:eth1 0 of 1 |
| 19.857 | host1 eth1 | eligible no → yes; between 18.856 and 19.911 s |
| 19.858 | host3 eth1 | eligible no → yes; between 18.858 and 19.913 s |
| 19.860 | host2 eth1 | eligible no → yes; between 18.860 and 19.925 s |
| 22.350 | recovery | full lab state after reboot of switch1: pass |
| 34.350 | step | Reboot recovery |
| 39.351 | state | MLAG-state sampling stopped |
| 39.351 | state | host-bond sampling stopped |
| 39.352 | steps | last step ended |
| 40.239 | state | check after the steps: pass |
| 40.239 | state | Both switches run the RouterOS version under test. pass |
| 40.239 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 40.239 | state | Both switches run with spanning tree off. pass |
| 40.239 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| 40.239 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| 40.239 | state | Both cables of every host are eligible in its LACP bond. pass |
| 40.239 | state | Both cables of every host collect and distribute. pass |
| 40.240 | streams | measurement ended; captures wait for final replies |
| 42.618 | stopped | captures and streams stopped |
| 42.641 | switch1 log | script,info networka primary-reboot-cables-down end |
| 42.676 | switch2 log | script,info networka primary-reboot-cables-down end |
| 42.685 | switch log | marker 'networka primary-reboot-cables-down end' written on switch1, switch2 |
