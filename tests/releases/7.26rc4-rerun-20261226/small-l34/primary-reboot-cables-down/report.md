# FAIL — primary-reboot-cables-down

Reboot the MLAG primary switch1, its cables following it as the ports of a switch on hardware do, with ping, UDP and TCP on both cables of every host. Prove the stream paths first, verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

- Step Reboot switch1 with its cables down is fail.
- Transport stream host1-host2-udp-via-switch2: forward, Reboot switch1 with its cables down: 8 datagrams lost at one every 50 ms, an outage of 0.35 to 0.45 s, and a 0 s limit allows no lost or late datagram; reverse, Reboot switch1 with its cables down: 8 datagrams lost at one every 50 ms, an outage of 0.35 to 0.45 s, and a 0 s limit allows no lost or late datagram.
- Transport stream host1-host2-tcp-via-switch2: forward, Reboot switch1 with its cables down: 4 records late, an outage of 0.661 to 0.712 s, and a 0 s limit allows no lost or late record; reverse, Reboot switch1 with its cables down: 4 records late, an outage of 0.695 to 0.745 s, and a 0 s limit allows no lost or late record.
- Transport stream host2-host3-udp-via-switch2: forward, Reboot switch1 with its cables down: 9 datagrams lost at one every 50 ms, an outage of 0.4 to 0.5 s, and a 0 s limit allows no lost or late datagram; reverse, Reboot switch1 with its cables down: 9 datagrams lost at one every 50 ms, an outage of 0.4 to 0.5 s, and a 0 s limit allows no lost or late datagram.
- Transport stream host2-host3-tcp-via-switch2: forward, Reboot switch1 with its cables down: 5 records late, an outage of 0.726 to 0.776 s, and a 0 s limit allows no lost or late record; reverse, Reboot switch1 with its cables down: 4 records late, an outage of 0.654 to 0.704 s, and a 0 s limit allows no lost or late record.
- Transport stream host1-host3-udp-via-switch2: forward, Reboot switch1 with its cables down: 9 datagrams lost at one every 50 ms, an outage of 0.4 to 0.5 s, and a 0 s limit allows no lost or late datagram; reverse, Reboot switch1 with its cables down: 8 datagrams lost at one every 50 ms, an outage of 0.35 to 0.45 s, and a 0 s limit allows no lost or late datagram.
- Transport stream host1-host3-tcp-via-switch2: forward, Reboot switch1 with its cables down: 6 records late, an outage of 0.755 to 0.805 s, and a 0 s limit allows no lost or late record; reverse, Reboot switch1 with its cables down: 3 records late, an outage of 0.617 to 0.667 s, and a 0 s limit allows no lost or late record.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:bond0 → host2:bond0 | 0 s | 4 at one ping every 100 ms | 0.312981 to 0.519 s | fail |
| Reboot switch1 with its cables down | host2:bond0 → host3:bond0 | 0 s | 4 at one ping every 100 ms | 0.311503 to 0.520089 s | fail |
| Reboot switch1 with its cables down | host1:bond0 → host2:bond0 | 4 s | 6 at one ping every 100 ms | 0.520012 to 0.727022 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host3:bond0 | 4 s | 6 at one ping every 100 ms | 0.52008 to 0.728009 s | pass |
| Reboot switch1 with its cables down | host1:bond0 → host3:bond0 | 0 s | 4 at one ping every 100 ms | 0.312975 to 0.520105 s | fail |
| Reboot switch1 with its cables down | host1:bond0 → host3:bond0 | 4 s | 6 at one ping every 100 ms | 0.521007 to 0.727014 s | pass |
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

- Uptime before dispatch was 87 s. The switch reported 9 s at +12.4233 s.
- QEMU reported the switch's reset at +0.309381 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 were down at both ends by +0.451248 s.
- The switch started its port behind switch1:eth1 at +7.28921 s, and that cable was up at both ends by +7.3587 s.
- The switch started its port behind switch1:eth2 at +7.30355 s, and that cable was up at both ends by +7.37625 s.
- The switch started its port behind switch1:eth3 at +7.30521 s, and that cable was up at both ends by +7.37882 s.
- The switch started its port behind switch1:eth4 at +7.30932 s, and that cable was up at both ends by +7.37792 s.
- Full lab state was pass at +20.1496 s, against a 120 s limit.

## Transport streams

### host1-host2-udp-via-switch1 · UDP · PASS

**forward** · 938 received · 120064 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 4 s | 646 | 634 | 12 datagrams lost at one every 50 ms, an outage of 0.55 to 0.65 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 938 received · 120064 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 4 s | 646 | 634 | 12 datagrams lost at one every 50 ms, an outage of 0.55 to 0.65 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch1 · TCP · PASS

**forward** · 950 received · 243200 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 7.3 s | 646 | 643 | 3 records late, an outage of 0.614 to 0.664 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 950 received · 243200 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 7.3 s | 646 | 642 | 4 records late, an outage of 0.656 to 0.706 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host2-udp-via-switch2 · UDP · FAIL

forward, Reboot switch1 with its cables down: 8 datagrams lost at one every 50 ms, an outage of 0.35 to 0.45 s, and a 0 s limit allows no lost or late datagram; reverse, Reboot switch1 with its cables down: 8 datagrams lost at one every 50 ms, an outage of 0.35 to 0.45 s, and a 0 s limit allows no lost or late datagram

**forward** · 942 received · 120576 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 0 s | 646 | 638 | 8 datagrams lost at one every 50 ms, an outage of 0.35 to 0.45 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 942 received · 120576 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 0 s | 646 | 638 | 8 datagrams lost at one every 50 ms, an outage of 0.35 to 0.45 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch2 · TCP · FAIL

forward, Reboot switch1 with its cables down: 4 records late, an outage of 0.661 to 0.712 s, and a 0 s limit allows no lost or late record; reverse, Reboot switch1 with its cables down: 4 records late, an outage of 0.695 to 0.745 s, and a 0 s limit allows no lost or late record

**forward** · 950 received · 243200 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 0 s | 646 | 642 | 4 records late, an outage of 0.661 to 0.712 s, and a 0 s limit allows no lost or late record | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 950 received · 243200 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 0 s | 646 | 642 | 4 records late, an outage of 0.695 to 0.745 s, and a 0 s limit allows no lost or late record | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch1 · UDP · PASS

**forward** · 938 received · 120064 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 4 s | 646 | 634 | 12 datagrams lost at one every 50 ms, an outage of 0.55 to 0.65 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 938 received · 120064 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 4 s | 646 | 634 | 12 datagrams lost at one every 50 ms, an outage of 0.55 to 0.65 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch1 · TCP · PASS

**forward** · 950 received · 243200 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 7.3 s | 646 | 643 | 3 records late, an outage of 0.63 to 0.68 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 950 received · 243200 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 7.3 s | 646 | 643 | 3 records late, an outage of 0.614 to 0.664 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch2 · UDP · FAIL

forward, Reboot switch1 with its cables down: 9 datagrams lost at one every 50 ms, an outage of 0.4 to 0.5 s, and a 0 s limit allows no lost or late datagram; reverse, Reboot switch1 with its cables down: 9 datagrams lost at one every 50 ms, an outage of 0.4 to 0.5 s, and a 0 s limit allows no lost or late datagram

**forward** · 941 received · 120448 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 0 s | 646 | 637 | 9 datagrams lost at one every 50 ms, an outage of 0.4 to 0.5 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 941 received · 120448 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 0 s | 646 | 637 | 9 datagrams lost at one every 50 ms, an outage of 0.4 to 0.5 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch2 · TCP · FAIL

forward, Reboot switch1 with its cables down: 5 records late, an outage of 0.726 to 0.776 s, and a 0 s limit allows no lost or late record; reverse, Reboot switch1 with its cables down: 4 records late, an outage of 0.654 to 0.704 s, and a 0 s limit allows no lost or late record

**forward** · 950 received · 243200 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 0 s | 646 | 641 | 5 records late, an outage of 0.726 to 0.776 s, and a 0 s limit allows no lost or late record | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 950 received · 243200 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 0 s | 646 | 642 | 4 records late, an outage of 0.654 to 0.704 s, and a 0 s limit allows no lost or late record | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch1 · UDP · PASS

**forward** · 938 received · 120064 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 4 s | 646 | 634 | 12 datagrams lost at one every 50 ms, an outage of 0.55 to 0.65 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 938 received · 120064 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 4 s | 646 | 634 | 12 datagrams lost at one every 50 ms, an outage of 0.55 to 0.65 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch1 · TCP · PASS

**forward** · 950 received · 243200 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 7.3 s | 646 | 643 | 3 records late, an outage of 0.614 to 0.664 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 950 received · 243200 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 7.3 s | 646 | 643 | 3 records late, an outage of 0.617 to 0.667 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch2 · UDP · FAIL

forward, Reboot switch1 with its cables down: 9 datagrams lost at one every 50 ms, an outage of 0.4 to 0.5 s, and a 0 s limit allows no lost or late datagram; reverse, Reboot switch1 with its cables down: 8 datagrams lost at one every 50 ms, an outage of 0.35 to 0.45 s, and a 0 s limit allows no lost or late datagram

**forward** · 941 received · 120448 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 0 s | 646 | 637 | 9 datagrams lost at one every 50 ms, an outage of 0.4 to 0.5 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 942 received · 120576 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 0 s | 646 | 638 | 8 datagrams lost at one every 50 ms, an outage of 0.35 to 0.45 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch2 · TCP · FAIL

forward, Reboot switch1 with its cables down: 6 records late, an outage of 0.755 to 0.805 s, and a 0 s limit allows no lost or late record; reverse, Reboot switch1 with its cables down: 3 records late, an outage of 0.617 to 0.667 s, and a 0 s limit allows no lost or late record

**forward** · 950 received · 243200 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 0 s | 646 | 640 | 6 records late, an outage of 0.755 to 0.805 s, and a 0 s limit allows no lost or late record | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 950 received · 243200 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 0 s | 646 | 643 | 3 records late, an outage of 0.617 to 0.667 s, and a 0 s limit allows no lost or late record | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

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
- host1-to-host3-via-switch1 requests at host1:eth1 · 48 of 48 delivered pings.
- host1-to-host3-via-switch1 requests at host3:eth1 · 48 of 48 delivered pings.
- host1-to-host3-via-switch1 replies at host3:eth1 · 48 of 48 delivered pings.
- host1-to-host3-via-switch1 replies at host1:eth1 · 48 of 48 delivered pings.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 204 frames (100 from 52:54:00:3b:4c:01, 104 from 52:54:00:3c:1b:01), most in 10 s: 65, from 23.5582 s (Reboot switch1 with its cables down), most in 1 s: 29 · pass.
- switch2:eth1 · 204 frames (100 from 52:54:00:3b:4c:01, 104 from 52:54:00:3c:1b:01), most in 10 s: 65, from 23.5582 s (Reboot switch1 with its cables down), most in 1 s: 29 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 42 samples, 2 unreachable, longest interval 5.00475 s.
- switch2 · 47 samples, 0 unreachable, longest interval 1.00027 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 9.849 s; first unreachable sample: switch1 at 9.846 s; traffic back: host1-to-host2-via-switch2 at 9.966 s, host2-to-host3-via-switch2 at 9.973 s, host1-to-host2-via-switch1 at 9.973 s, host2-to-host3-via-switch1 at 9.973 s, host1-to-host3-via-switch2 at 9.982 s, host1-to-host3-via-switch1 at 9.982 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.155 | 3.845 | 34 | 27 |
| switch1 | ether2 | -0.155 | 3.845 | 10 | 14 |
| switch1 | ether3 | -0.155 | 3.845 | 428 | 311 |
| switch1 | ether4 | -0.155 | 3.845 | 354 | 430 |
| switch1 | ether5 | -0.155 | 3.845 | 370 | 414 |
| switch1 | bridge | -0.155 | 3.845 | 0 | 3 |
| switch1 | host1 | -0.155 | 3.845 | 428 | 311 |
| switch1 | host2 | -0.155 | 3.845 | 354 | 430 |
| switch1 | host3 | -0.155 | 3.845 | 370 | 414 |
| switch1 | mgmt | -0.155 | 3.845 | 34 | 27 |
| switch2 | ether1 | -0.152 | 3.848 | 37 | 30 |
| switch2 | ether2 | -0.152 | 3.848 | 10 | 10 |
| switch2 | ether3 | -0.152 | 3.848 | 487 | 491 |
| switch2 | ether4 | -0.152 | 3.848 | 487 | 550 |
| switch2 | ether5 | -0.152 | 3.848 | 552 | 488 |
| switch2 | host1 | -0.152 | 3.848 | 487 | 491 |
| switch2 | host2 | -0.152 | 3.848 | 487 | 550 |
| switch2 | host3 | -0.152 | 3.848 | 552 | 488 |
| switch2 | mgmt | -0.152 | 3.848 | 37 | 30 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.845 | 8.846 | 50 | 32 |
| switch1 | ether2 | 3.845 | 8.846 | 12 | 12 |
| switch1 | ether3 | 3.845 | 8.846 | 700 | 501 |
| switch1 | ether4 | 3.845 | 8.846 | 566 | 701 |
| switch1 | ether5 | 3.845 | 8.846 | 600 | 666 |
| switch1 | host1 | 3.845 | 8.846 | 700 | 501 |
| switch1 | host2 | 3.845 | 8.846 | 566 | 701 |
| switch1 | host3 | 3.845 | 8.846 | 600 | 666 |
| switch1 | mgmt | 3.845 | 8.846 | 50 | 32 |
| switch2 | ether1 | 3.848 | 8.848 | 41 | 23 |
| switch2 | ether2 | 3.848 | 8.848 | 10 | 10 |
| switch2 | ether3 | 3.848 | 8.848 | 479 | 476 |
| switch2 | ether4 | 3.848 | 8.848 | 480 | 548 |
| switch2 | ether5 | 3.848 | 8.848 | 547 | 480 |
| switch2 | host1 | 3.848 | 8.848 | 479 | 476 |
| switch2 | host2 | 3.848 | 8.848 | 480 | 548 |
| switch2 | host3 | 3.848 | 8.848 | 547 | 480 |
| switch2 | mgmt | 3.848 | 8.848 | 41 | 23 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 8.846 | 41.116 | 406 | 292 |
| switch1 | ether2 | 8.846 | 41.116 | 71 | 64 |
| switch1 | ether3 | 8.846 | 41.116 | 1948 | 1397 |
| switch1 | ether4 | 8.846 | 41.116 | 1598 | 1951 |
| switch1 | ether5 | 8.846 | 41.116 | 1671 | 1877 |
| switch1 | bridge | 8.846 | 41.116 | 8 | 8 |
| switch1 | host1 | 8.846 | 41.116 | 1948 | 1397 |
| switch1 | host2 | 8.846 | 41.116 | 1598 | 1951 |
| switch1 | host3 | 8.846 | 41.116 | 1671 | 1877 |
| switch1 | lo | 8.846 | 41.116 | 1 | 1 |
| switch1 | mgmt | 8.846 | 41.116 | 378 | 270 |
| switch2 | ether1 | 8.848 | 40.852 | 380 | 285 |
| switch2 | ether2 | 8.848 | 40.852 | 72 | 82 |
| switch2 | ether3 | 8.848 | 40.852 | 6260 | 5626 |
| switch2 | ether4 | 8.848 | 40.852 | 5909 | 6809 |
| switch2 | ether5 | 8.848 | 40.852 | 6447 | 6274 |
| switch2 | bridge | 8.848 | 40.852 | 4 | 14 |
| switch2 | host1 | 8.848 | 40.852 | 6260 | 5626 |
| switch2 | host2 | 8.848 | 40.852 | 5909 | 6809 |
| switch2 | host3 | 8.848 | 40.852 | 6447 | 6274 |
| switch2 | lo | 8.848 | 40.852 | 1 | 1 |
| switch2 | mgmt | 8.848 | 40.852 | 382 | 285 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 41.116 | 46.116 | 42 | 32 |
| switch1 | ether2 | 41.116 | 46.116 | 12 | 12 |
| switch1 | ether3 | 41.116 | 46.116 | 701 | 501 |
| switch1 | ether4 | 41.116 | 46.116 | 569 | 701 |
| switch1 | ether5 | 41.116 | 46.116 | 601 | 669 |
| switch1 | host1 | 41.116 | 46.116 | 701 | 501 |
| switch1 | host2 | 41.116 | 46.116 | 569 | 701 |
| switch1 | host3 | 41.116 | 46.116 | 601 | 669 |
| switch1 | mgmt | 41.116 | 46.116 | 42 | 32 |
| switch2 | ether1 | 40.852 | 45.852 | 45 | 34 |
| switch2 | ether2 | 40.852 | 45.852 | 12 | 12 |
| switch2 | ether3 | 40.852 | 45.852 | 600 | 603 |
| switch2 | ether4 | 40.852 | 45.852 | 603 | 677 |
| switch2 | ether5 | 40.852 | 45.852 | 676 | 601 |
| switch2 | host1 | 40.852 | 45.852 | 600 | 603 |
| switch2 | host2 | 40.852 | 45.852 | 603 | 677 |
| switch2 | host3 | 40.852 | 45.852 | 676 | 601 |
| switch2 | mgmt | 40.852 | 45.852 | 45 | 34 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 47 samples, 0 unreachable, longest interval 1.00017 s.
- host2 · 47 samples, 0 unreachable, longest interval 1.00082 s.
- host3 · 47 samples, 0 unreachable, longest interval 1.00255 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.153 | 3.848 | 404 | 566 |
| host1 | eth2 | -0.153 | 3.848 | 485 | 485 |
| host2 | eth1 | -0.150 | 3.852 | 566 | 464 |
| host2 | eth2 | -0.150 | 3.852 | 548 | 484 |
| host3 | eth1 | -0.145 | 3.855 | 542 | 484 |
| host3 | eth2 | -0.145 | 3.855 | 484 | 547 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.848 | 8.848 | 501 | 700 |
| host1 | eth2 | 3.848 | 8.848 | 600 | 600 |
| host2 | eth1 | 3.852 | 8.852 | 700 | 563 |
| host2 | eth2 | 3.852 | 8.852 | 685 | 599 |
| host3 | eth1 | 3.855 | 8.856 | 664 | 600 |
| host3 | eth2 | 3.855 | 8.856 | 600 | 684 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 8.848 | 40.851 | 1514 | 2066 |
| host1 | eth2 | 8.848 | 40.851 | 5505 | 6144 |
| host2 | eth1 | 8.852 | 40.856 | 2097 | 1701 |
| host2 | eth2 | 8.852 | 40.856 | 6673 | 5795 |
| host3 | eth1 | 8.856 | 40.863 | 2022 | 1773 |
| host3 | eth2 | 8.856 | 40.863 | 6156 | 6316 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 40.851 | 45.852 | 501 | 701 |
| host1 | eth2 | 40.851 | 45.852 | 601 | 600 |
| host2 | eth1 | 40.856 | 45.856 | 701 | 566 |
| host2 | eth2 | 40.856 | 45.856 | 675 | 601 |
| host3 | eth1 | 40.863 | 45.863 | 667 | 601 |
| host3 | eth2 | 40.863 | 45.863 | 600 | 676 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -3.43082 to 49.7424 s, switch2 -3.3846 to 49.7786 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -4.055 | test | primary-reboot-cables-down started in lab small-l34 |
| -3.458 | state | lab state before the test, try 1: pass |
| -3.431 | switch1 log | script,info networka primary-reboot-cables-down start |
| -3.385 | switch2 log | script,info networka primary-reboot-cables-down start |
| -3.383 | switch log | marker 'networka primary-reboot-cables-down start' written on switch1, switch2 |
| -3.077 | state | check before the steps: pass |
| -3.077 | state | Both switches run the RouterOS version under test. pass |
| -3.077 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -3.077 | state | Both switches run with spanning tree off. pass |
| -3.077 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| -3.077 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| -3.077 | state | Both cables of every host are eligible in its LACP bond. pass |
| -3.077 | state | Both cables of every host collect and distribute. pass |
| -0.156 | state | watching MLAG state on switch1, switch2 |
| -0.155 | state | watching host bonds on host1, host2, host3 |
| -0.155 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.153 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:1b:02 |
| -0.153 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:1b:02 |
| -0.152 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.150 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:1b:03 |
| -0.150 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:1b:03 |
| -0.145 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:1b:04 |
| -0.145 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:1b:04 |
| -0.125 | capture | started at host1:bond0 |
| -0.125 | capture | started at host1:eth1 |
| -0.125 | capture | started at host1:eth2 |
| -0.125 | capture | started at host2:bond0 |
| -0.074 | capture | started at host2:eth1 |
| -0.074 | capture | started at host2:eth2 |
| -0.074 | capture | started at host3:bond0 |
| -0.074 | capture | started at host3:eth1 |
| -0.074 | capture | started at host3:eth2 |
| -0.074 | capture | started at switch1:eth1 |
| -0.074 | capture | started at switch2:eth1 |
| -0.020 | host1-to-host2-via-switch2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.016 | host2-to-host3-via-switch2 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.013 | host1-to-host2-via-switch1 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.010 | host2-to-host3-via-switch1 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.006 | host1-to-host3-via-switch2 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host1-to-host3-via-switch1 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.134 | quiet window | clean |
| 4.134 | step | Baseline |
| 9.134 | step | Reboot switch1 with its cables down |
| 9.257 | reboot | dispatching the reboot to switch1 |
| 9.292 | reboot | switch1 command returned: accepted |
| 9.293 | switch2 log | bridge,warning "bridge" peer rebooted |
| 9.295 | switch2 log | bridge,warning "bridge" peer link down |
| 9.297 | switch1 log | bridge,warning "bridge" peer disconnected |
| 9.298 | switch1 log | bridge,warning "bridge" peer link down |
| 9.453 | host1-to-host2-via-switch1 | 6 pings lost at one ping every 100 ms, traffic stopped for 0.52 to 0.727 s, request absent at destination; lost requests seen at host1:eth1 3 of 6, host1:eth2 2 of 6, host2:eth1 0 of 6, host2:eth2 0 of 6, host3:eth1 0 of 6, host3:eth2 0 of 6, switch2:eth1 0 of 6 |
| 9.453 | host2-to-host3-via-switch1 | 6 pings lost at one ping every 100 ms, traffic stopped for 0.52 to 0.728 s, request absent at destination; lost requests seen at host1:eth1 0 of 6, host1:eth2 0 of 6, host2:eth1 3 of 6, host2:eth2 2 of 6, host3:eth1 0 of 6, host3:eth2 0 of 6, switch2:eth1 0 of 6 |
| 9.461 | host1-to-host3-via-switch1 | 6 pings lost at one ping every 100 ms, traffic stopped for 0.521 to 0.727 s, request absent at destination; lost requests seen at host1:eth1 3 of 6, host1:eth2 2 of 6, host2:eth1 0 of 6, host2:eth2 0 of 6, host3:eth1 0 of 6, host3:eth2 0 of 6, switch2:eth1 0 of 6 |
| 9.566 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 down |
| 9.653 | host1-to-host2-via-switch2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.313 to 0.519 s, request absent at destination; lost requests seen at host1:eth1 1 of 4, host1:eth2 2 of 4, host2:eth1 0 of 4, host2:eth2 0 of 4, host3:eth1 0 of 4, host3:eth2 0 of 4, switch2:eth1 0 of 4 |
| 9.661 | host2-to-host3-via-switch2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, request absent at destination; lost requests seen at host1:eth1 0 of 4, host1:eth2 0 of 4, host2:eth1 1 of 4, host2:eth2 2 of 4, host3:eth1 0 of 4, host3:eth2 0 of 4, switch2:eth1 0 of 4 |
| 9.669 | host1-to-host3-via-switch2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.313 to 0.52 s, request absent at destination; lost requests seen at host1:eth1 1 of 4, host1:eth2 2 of 4, host2:eth1 0 of 4, host2:eth2 0 of 4, host3:eth1 0 of 4, host3:eth2 0 of 4, switch2:eth1 0 of 4 |
| 9.692 | cable | switch1:eth3 set down |
| 9.693 | cable | switch1:eth4 set down |
| 9.694 | cable | switch1:eth2 set down |
| 9.698 | cable | switch1:eth2 down at both ends, seen at host1:eth1 after 3 ms |
| 9.699 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 7 ms |
| 9.700 | cable | switch1:eth4 down at both ends, seen at host3:eth1 after 7 ms |
| 9.708 | cable | switch1:eth1 set down |
| 9.708 | cable | switch1:eth1 down at both ends |
| 9.846 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 9.848 | host1 eth1 | carrier yes → no, eligible yes → no; between 8.848 and 9.913 s |
| 9.848 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:3c:1b:02 → 52:54:00:3b:4c:02; between 8.848 and 9.913 s |
| 9.849 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 9.852 | host2 eth1 | carrier yes → no, eligible yes → no; between 8.852 and 9.918 s |
| 9.852 | host2 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:3c:1b:03 → 52:54:00:3b:4c:03; between 8.852 and 9.918 s |
| 9.857 | host3 eth1 | carrier yes → no, eligible yes → no; between 8.856 and 9.921 s |
| 9.857 | host3 eth2 | aggregator 1 → 2, partner system 52:54:00:3c:1b:04 → 52:54:00:3b:4c:04; between 8.856 and 9.921 s |
| 10.217 | switch2 log | interface,info ether2 link down |
| 10.852 | host2 eth2 | eligible no → yes; between 9.852 and 10.904 s |
| 15.851 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 16.546 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 16.561 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 16.562 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 16.566 | reboot | switch1 started its port behind switch1:eth4; setting the cable up |
| 16.615 | cable | switch1:eth1 set up |
| 16.616 | cable | switch1:eth1 up at both ends |
| 16.627 | cable | switch1:eth2 set up |
| 16.631 | cable | switch1:eth4 set up |
| 16.632 | cable | switch1:eth3 set up |
| 16.633 | cable | switch1:eth2 up at both ends, seen at host1:eth1 after 6 ms |
| 16.635 | cable | switch1:eth4 up at both ends, seen at host3:eth1 after 3 ms |
| 16.636 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 4 ms |
| 16.849 | host1 eth1 | carrier no → yes, partner system 52:54:00:3c:1b:02 → 00:00:00:00:00:00; between 15.848 and 16.904 s |
| 16.853 | host2 eth1 | carrier no → yes, partner system 52:54:00:3c:1b:03 → 00:00:00:00:00:00; between 15.852 and 16.917 s |
| 16.857 | host3 eth1 | carrier no → yes, partner system 52:54:00:3c:1b:04 → 00:00:00:00:00:00; between 15.857 and 16.904 s |
| 17.215 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 22.549 | switch1 log | bridge,warning "bridge" peer link down |
| 23.029 | recovery | full lab state after reboot of switch1: fail |
| 24.303 | switch1 log | interface,info host1 link up |
| 24.312 | switch1 log | interface,info host2 link up |
| 24.316 | switch1 log | interface,info host3 link up |
| 24.540 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 24.540 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 24.540 | switch1 log | interface,info ether5 link up (speed 10G, full duplex) |
| 24.850 | host1 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:3c:1b:02; between 23.849 and 24.906 s |
| 24.850 | host1 eth2 | aggregator 2 → 1, partner system 52:54:00:3b:4c:02 → 52:54:00:3c:1b:02; between 23.849 and 24.906 s |
| 24.850 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.854 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:3c:1b:03; between 23.853 and 24.908 s |
| 24.854 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:3b:4c:03 → 52:54:00:3c:1b:03; between 23.853 and 24.908 s |
| 24.859 | host3 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:3c:1b:04; between 23.858 and 24.923 s |
| 24.859 | host3 eth2 | aggregator 2 → 1, partner system 52:54:00:3b:4c:04 → 52:54:00:3c:1b:04; between 23.858 and 24.923 s |
| 25.114 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 26.850 | host1 eth1 | eligible no → yes; between 25.849 and 26.904 s |
| 26.854 | host2 eth1 | eligible no → yes; between 25.853 and 26.919 s |
| 26.859 | host3 eth1 | eligible no → yes; between 25.858 and 26.913 s |
| 29.407 | recovery | full lab state after reboot of switch1: pass |
| 41.407 | step | Reboot recovery |
| 46.408 | state | MLAG-state sampling stopped |
| 46.408 | state | host-bond sampling stopped |
| 46.408 | steps | last step ended |
| 47.313 | state | check after the steps: pass |
| 47.313 | state | Both switches run the RouterOS version under test. pass |
| 47.313 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 47.313 | state | Both switches run with spanning tree off. pass |
| 47.313 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| 47.313 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| 47.313 | state | Both cables of every host are eligible in its LACP bond. pass |
| 47.313 | state | Both cables of every host collect and distribute. pass |
| 47.313 | streams | measurement ended; captures wait for final replies |
| 49.720 | stopped | captures and streams stopped |
| 49.742 | switch1 log | script,info networka primary-reboot-cables-down end |
| 49.779 | switch2 log | script,info networka primary-reboot-cables-down end |
| 49.787 | switch log | marker 'networka primary-reboot-cables-down end' written on switch1, switch2 |
