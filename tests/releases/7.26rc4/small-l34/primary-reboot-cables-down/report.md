# FAIL — primary-reboot-cables-down

Reboot the MLAG primary switch1, its cables following it as the ports of a switch on hardware do, with ping, UDP and TCP on both cables of every host. Prove the stream paths first, verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

- Step Reboot switch1 with its cables down is fail.
- Transport stream host1-host2-udp-via-switch2: forward, Reboot switch1 with its cables down: 18 datagrams lost at one every 50 ms, an outage of 0.5 to 0.6 s, and a 0 s limit allows no lost or late datagram; reverse, Reboot switch1 with its cables down: 18 datagrams lost at one every 50 ms, an outage of 0.5 to 0.6 s, and a 0 s limit allows no lost or late datagram.
- Transport stream host1-host2-tcp-via-switch2: forward, Reboot switch1 with its cables down: 7 records late, an outage of 0.663 to 0.713 s, and a 0 s limit allows no lost or late record; reverse, Reboot switch1 with its cables down: 9 records late, an outage of 0.752 to 0.802 s, and a 0 s limit allows no lost or late record.
- Transport stream host2-host3-udp-via-switch2: forward, Reboot switch1 with its cables down: 13 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram; reverse, Reboot switch1 with its cables down: 13 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram.
- Transport stream host2-host3-tcp-via-switch2: forward, Reboot switch1 with its cables down: 9 records late, an outage of 0.752 to 0.802 s, and a 0 s limit allows no lost or late record; reverse, Reboot switch1 with its cables down: 7 records late, an outage of 0.664 to 0.714 s, and a 0 s limit allows no lost or late record.
- Transport stream host1-host3-udp-via-switch2: forward, Reboot switch1 with its cables down: 19 datagrams lost at one every 50 ms, an outage of 0.55 to 0.65 s, and a 0 s limit allows no lost or late datagram; reverse, Reboot switch1 with its cables down: 18 datagrams lost at one every 50 ms, an outage of 0.5 to 0.6 s, and a 0 s limit allows no lost or late datagram.
- Transport stream host1-host3-tcp-via-switch2: forward, Reboot switch1 with its cables down: 8 records late, an outage of 0.701 to 0.751 s, and a 0 s limit allows no lost or late record; reverse, Reboot switch1 with its cables down: 7 records late, an outage of 0.667 to 0.717 s, and a 0 s limit allows no lost or late record.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:bond0 → host2:bond0 | 0 s | 9 at one ping every 100 ms | 0.416017 to 0.624006 s | fail |
| Reboot switch1 with its cables down | host2:bond0 → host3:bond0 | 0 s | 8 at one ping every 100 ms | 0.312016 to 0.520019 s | fail |
| Reboot switch1 with its cables down | host1:bond0 → host2:bond0 | 4 s | 11 at one ping every 100 ms | 0.417001 to 0.624976 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host3:bond0 | 4 s | 10 at one ping every 100 ms | 0.41219 to 0.623016 s | pass |
| Reboot switch1 with its cables down | host1:bond0 → host3:bond0 | 0 s | 9 at one ping every 100 ms | 0.416104 to 0.623025 s | fail |
| Reboot switch1 with its cables down | host1:bond0 → host3:bond0 | 4 s | 12 at one ping every 100 ms | 0.520007 to 0.727992 s | pass |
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

- Uptime before dispatch was 86 s. The switch reported 9 s at +12.3074 s.
- QEMU reported the switch's reset at +0.306042 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 were down at both ends by +0.451223 s.
- The switch started its port behind switch1:eth1 at +7.19871 s, and that cable was up at both ends by +7.26423 s.
- The switch started its port behind switch1:eth2 at +7.20534 s, and that cable was up at both ends by +7.27018 s.
- The switch started its port behind switch1:eth3 at +7.20698 s, and that cable was up at both ends by +7.26401 s.
- The switch started its port behind switch1:eth4 at +7.21801 s, and that cable was up at both ends by +7.273 s.
- Full lab state was pass at +19.9016 s, against a 120 s limit.

## Transport streams

### host1-host2-udp-via-switch1 · UDP · PASS

**forward** · 924 received · 118272 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 4 s | 641 | 620 | 21 datagrams lost at one every 50 ms, an outage of 0.5 to 0.6 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 924 received · 118272 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 4 s | 641 | 620 | 21 datagrams lost at one every 50 ms, an outage of 0.5 to 0.6 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch1 · TCP · PASS

**forward** · 945 received · 241920 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 7.3 s | 641 | 635 | 6 records late, an outage of 0.612 to 0.662 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 945 received · 241920 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 7.3 s | 641 | 635 | 6 records late, an outage of 0.612 to 0.662 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host2-udp-via-switch2 · UDP · FAIL

forward, Reboot switch1 with its cables down: 18 datagrams lost at one every 50 ms, an outage of 0.5 to 0.6 s, and a 0 s limit allows no lost or late datagram; reverse, Reboot switch1 with its cables down: 18 datagrams lost at one every 50 ms, an outage of 0.5 to 0.6 s, and a 0 s limit allows no lost or late datagram

**forward** · 927 received · 118656 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 0 s | 641 | 623 | 18 datagrams lost at one every 50 ms, an outage of 0.5 to 0.6 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 927 received · 118656 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 0 s | 641 | 623 | 18 datagrams lost at one every 50 ms, an outage of 0.5 to 0.6 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch2 · TCP · FAIL

forward, Reboot switch1 with its cables down: 7 records late, an outage of 0.663 to 0.713 s, and a 0 s limit allows no lost or late record; reverse, Reboot switch1 with its cables down: 9 records late, an outage of 0.752 to 0.802 s, and a 0 s limit allows no lost or late record

**forward** · 945 received · 241920 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 0 s | 641 | 634 | 7 records late, an outage of 0.663 to 0.713 s, and a 0 s limit allows no lost or late record | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 17 | 17 | no record late | pass |

**reverse** · 945 received · 241920 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 0 s | 641 | 632 | 9 records late, an outage of 0.752 to 0.802 s, and a 0 s limit allows no lost or late record | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 17 | 17 | no record late | pass |

### host2-host3-udp-via-switch1 · UDP · PASS

**forward** · 928 received · 118784 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 4 s | 641 | 624 | 17 datagrams lost at one every 50 ms, an outage of 0.4 to 0.5 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 929 received · 118912 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 4 s | 641 | 625 | 16 datagrams lost at one every 50 ms, an outage of 0.4 to 0.5 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch1 · TCP · PASS

**forward** · 944 received · 241664 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 7.3 s | 641 | 635 | 6 records late, an outage of 0.611 to 0.661 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 17 | 17 | no record late | pass |

**reverse** · 945 received · 241920 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 7.3 s | 641 | 634 | 7 records late, an outage of 0.654 to 0.704 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch2 · UDP · FAIL

forward, Reboot switch1 with its cables down: 13 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram; reverse, Reboot switch1 with its cables down: 13 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram

**forward** · 932 received · 119296 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 0 s | 641 | 628 | 13 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 931 received · 119168 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 0 s | 641 | 628 | 13 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 17 | 17 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch2 · TCP · FAIL

forward, Reboot switch1 with its cables down: 9 records late, an outage of 0.752 to 0.802 s, and a 0 s limit allows no lost or late record; reverse, Reboot switch1 with its cables down: 7 records late, an outage of 0.664 to 0.714 s, and a 0 s limit allows no lost or late record

**forward** · 945 received · 241920 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 0 s | 641 | 632 | 9 records late, an outage of 0.752 to 0.802 s, and a 0 s limit allows no lost or late record | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 945 received · 241920 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 0 s | 641 | 634 | 7 records late, an outage of 0.664 to 0.714 s, and a 0 s limit allows no lost or late record | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch1 · UDP · PASS

**forward** · 923 received · 118144 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 4 s | 641 | 619 | 22 datagrams lost at one every 50 ms, an outage of 0.55 to 0.65 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 924 received · 118272 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 4 s | 641 | 620 | 21 datagrams lost at one every 50 ms, an outage of 0.5 to 0.6 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 17 | 17 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch1 · TCP · PASS

**forward** · 945 received · 241920 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 7.3 s | 641 | 634 | 7 records late, an outage of 0.657 to 0.707 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 945 received · 241920 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 7.3 s | 641 | 635 | 6 records late, an outage of 0.614 to 0.664 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch2 · UDP · FAIL

forward, Reboot switch1 with its cables down: 19 datagrams lost at one every 50 ms, an outage of 0.55 to 0.65 s, and a 0 s limit allows no lost or late datagram; reverse, Reboot switch1 with its cables down: 18 datagrams lost at one every 50 ms, an outage of 0.5 to 0.6 s, and a 0 s limit allows no lost or late datagram

**forward** · 926 received · 118528 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 0 s | 641 | 622 | 19 datagrams lost at one every 50 ms, an outage of 0.55 to 0.65 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 927 received · 118656 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 0 s | 641 | 623 | 18 datagrams lost at one every 50 ms, an outage of 0.5 to 0.6 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 17 | 17 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch2 · TCP · FAIL

forward, Reboot switch1 with its cables down: 8 records late, an outage of 0.701 to 0.751 s, and a 0 s limit allows no lost or late record; reverse, Reboot switch1 with its cables down: 7 records late, an outage of 0.667 to 0.717 s, and a 0 s limit allows no lost or late record

**forward** · 945 received · 241920 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 0 s | 641 | 633 | 8 records late, an outage of 0.701 to 0.751 s, and a 0 s limit allows no lost or late record | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 945 received · 241920 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 0 s | 641 | 634 | 7 records late, an outage of 0.667 to 0.717 s, and a 0 s limit allows no lost or late record | fail |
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
- host1-to-host2-via-switch2 requests at host1:eth2 · 49 of 49 delivered pings.
- host1-to-host2-via-switch2 requests at host2:eth2 · 49 of 49 delivered pings.
- host1-to-host2-via-switch2 replies at host2:eth2 · 49 of 49 delivered pings.
- host1-to-host2-via-switch2 replies at host1:eth2 · 49 of 49 delivered pings.
- host2-to-host3-via-switch2 requests at host2:eth2 · 48 of 48 delivered pings.
- host2-to-host3-via-switch2 requests at host3:eth2 · 48 of 48 delivered pings.
- host2-to-host3-via-switch2 replies at host3:eth2 · 48 of 48 delivered pings.
- host2-to-host3-via-switch2 replies at host2:eth2 · 48 of 48 delivered pings.
- host1-to-host2-via-switch1 requests at host1:eth1 · 49 of 49 delivered pings.
- host1-to-host2-via-switch1 requests at host2:eth1 · 49 of 49 delivered pings.
- host1-to-host2-via-switch1 replies at host2:eth1 · 49 of 49 delivered pings.
- host1-to-host2-via-switch1 replies at host1:eth1 · 49 of 49 delivered pings.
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

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 42 samples, 2 unreachable, longest interval 5.00512 s.
- switch2 · 47 samples, 0 unreachable, longest interval 1.00019 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 9.854 s; first unreachable sample: switch1 at 9.852 s; traffic back: host1-to-host2-via-switch2 at 24.840 s, host2-to-host3-via-switch2 at 24.936 s, host1-to-host2-via-switch1 at 24.840 s, host2-to-host3-via-switch1 at 9.868 s, host1-to-host3-via-switch2 at 24.856 s, host1-to-host3-via-switch1 at 24.944 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.149 | 3.852 | 35 | 27 |
| switch1 | ether2 | -0.149 | 3.852 | 10 | 14 |
| switch1 | ether3 | -0.149 | 3.852 | 409 | 570 |
| switch1 | ether4 | -0.149 | 3.852 | 567 | 412 |
| switch1 | ether5 | -0.149 | 3.852 | 488 | 485 |
| switch1 | bridge | -0.149 | 3.852 | 0 | 3 |
| switch1 | host1 | -0.149 | 3.852 | 409 | 570 |
| switch1 | host2 | -0.149 | 3.852 | 567 | 412 |
| switch1 | host3 | -0.149 | 3.852 | 488 | 485 |
| switch1 | mgmt | -0.149 | 3.852 | 35 | 27 |
| switch2 | ether1 | -0.147 | 3.853 | 39 | 32 |
| switch2 | ether2 | -0.147 | 3.853 | 12 | 8 |
| switch2 | ether3 | -0.147 | 3.853 | 517 | 489 |
| switch2 | ether4 | -0.147 | 3.853 | 411 | 564 |
| switch2 | ether5 | -0.147 | 3.853 | 573 | 433 |
| switch2 | host1 | -0.147 | 3.853 | 517 | 489 |
| switch2 | host2 | -0.147 | 3.853 | 411 | 564 |
| switch2 | host3 | -0.147 | 3.853 | 573 | 433 |
| switch2 | lo | -0.147 | 3.853 | 1 | 1 |
| switch2 | mgmt | -0.147 | 3.853 | 41 | 34 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.852 | 8.852 | 47 | 30 |
| switch1 | ether2 | 3.852 | 8.852 | 12 | 12 |
| switch1 | ether3 | 3.852 | 8.852 | 503 | 701 |
| switch1 | ether4 | 3.852 | 8.852 | 700 | 503 |
| switch1 | ether5 | 3.852 | 8.852 | 601 | 600 |
| switch1 | host1 | 3.852 | 8.852 | 503 | 701 |
| switch1 | host2 | 3.852 | 8.852 | 700 | 503 |
| switch1 | host3 | 3.852 | 8.852 | 601 | 600 |
| switch1 | mgmt | 3.852 | 8.852 | 47 | 30 |
| switch2 | ether1 | 3.853 | 8.854 | 50 | 33 |
| switch2 | ether2 | 3.853 | 8.854 | 12 | 12 |
| switch2 | ether3 | 3.853 | 8.854 | 613 | 603 |
| switch2 | ether4 | 3.853 | 8.854 | 503 | 700 |
| switch2 | ether5 | 3.853 | 8.854 | 700 | 513 |
| switch2 | host1 | 3.853 | 8.854 | 613 | 603 |
| switch2 | host2 | 3.853 | 8.854 | 503 | 700 |
| switch2 | host3 | 3.853 | 8.854 | 700 | 513 |
| switch2 | mgmt | 3.853 | 8.854 | 50 | 33 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 8.852 | 41.143 | 406 | 288 |
| switch1 | ether2 | 8.852 | 41.143 | 71 | 64 |
| switch1 | ether3 | 8.852 | 41.143 | 1407 | 1960 |
| switch1 | ether4 | 8.852 | 41.143 | 1953 | 1413 |
| switch1 | ether5 | 8.852 | 41.143 | 1677 | 1682 |
| switch1 | bridge | 8.852 | 41.143 | 8 | 8 |
| switch1 | host1 | 8.852 | 41.143 | 1407 | 1960 |
| switch1 | host2 | 8.852 | 41.143 | 1953 | 1413 |
| switch1 | host3 | 8.852 | 41.143 | 1677 | 1682 |
| switch1 | lo | 8.852 | 41.143 | 1 | 1 |
| switch1 | mgmt | 8.852 | 41.143 | 377 | 264 |
| switch2 | ether1 | 8.854 | 40.857 | 367 | 272 |
| switch2 | ether2 | 8.854 | 40.857 | 69 | 78 |
| switch2 | ether3 | 8.854 | 40.857 | 5544 | 6118 |
| switch2 | ether4 | 8.854 | 40.857 | 5405 | 6063 |
| switch2 | ether5 | 8.854 | 40.857 | 6297 | 5342 |
| switch2 | bridge | 8.854 | 40.857 | 4 | 14 |
| switch2 | host1 | 8.854 | 40.857 | 5544 | 6118 |
| switch2 | host2 | 8.854 | 40.857 | 5405 | 6063 |
| switch2 | host3 | 8.854 | 40.857 | 6297 | 5342 |
| switch2 | lo | 8.854 | 40.857 | 1 | 1 |
| switch2 | mgmt | 8.854 | 40.857 | 369 | 272 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 41.143 | 46.143 | 45 | 35 |
| switch1 | ether2 | 41.143 | 46.143 | 12 | 12 |
| switch1 | ether3 | 41.143 | 46.143 | 506 | 701 |
| switch1 | ether4 | 41.143 | 46.143 | 701 | 506 |
| switch1 | ether5 | 41.143 | 46.143 | 601 | 601 |
| switch1 | host1 | 41.143 | 46.143 | 506 | 701 |
| switch1 | host2 | 41.143 | 46.143 | 701 | 506 |
| switch1 | host3 | 41.143 | 46.143 | 601 | 601 |
| switch1 | mgmt | 41.143 | 46.143 | 45 | 35 |
| switch2 | ether1 | 40.857 | 45.857 | 44 | 32 |
| switch2 | ether2 | 40.857 | 45.857 | 12 | 12 |
| switch2 | ether3 | 40.857 | 45.857 | 630 | 601 |
| switch2 | ether4 | 40.857 | 45.857 | 500 | 701 |
| switch2 | ether5 | 40.857 | 45.857 | 700 | 530 |
| switch2 | host1 | 40.857 | 45.857 | 630 | 601 |
| switch2 | host2 | 40.857 | 45.857 | 500 | 701 |
| switch2 | host3 | 40.857 | 45.857 | 700 | 530 |
| switch2 | mgmt | 40.857 | 45.857 | 44 | 32 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 47 samples, 0 unreachable, longest interval 1.00021 s.
- host2 · 47 samples, 0 unreachable, longest interval 1.00028 s.
- host3 · 47 samples, 0 unreachable, longest interval 1.00018 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.147 | 3.854 | 560 | 404 |
| host1 | eth2 | -0.147 | 3.854 | 483 | 514 |
| host2 | eth1 | -0.145 | 3.855 | 406 | 564 |
| host2 | eth2 | -0.145 | 3.855 | 564 | 413 |
| host3 | eth1 | -0.144 | 3.856 | 480 | 482 |
| host3 | eth2 | -0.144 | 3.856 | 431 | 570 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.854 | 8.854 | 705 | 503 |
| host1 | eth2 | 3.854 | 8.854 | 604 | 612 |
| host2 | eth1 | 3.855 | 8.856 | 503 | 701 |
| host2 | eth2 | 3.855 | 8.856 | 700 | 501 |
| host3 | eth1 | 3.856 | 8.857 | 604 | 602 |
| host3 | eth2 | 3.856 | 8.857 | 512 | 702 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 8.854 | 40.857 | 2127 | 1500 |
| host1 | eth2 | 8.854 | 40.857 | 6119 | 5552 |
| host2 | eth1 | 8.856 | 40.859 | 1543 | 2078 |
| host2 | eth2 | 8.856 | 40.859 | 6063 | 5413 |
| host3 | eth1 | 8.857 | 40.859 | 1824 | 1786 |
| host3 | eth2 | 8.857 | 40.859 | 5345 | 6305 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 40.857 | 45.858 | 697 | 502 |
| host1 | eth2 | 40.857 | 45.858 | 598 | 630 |
| host2 | eth1 | 40.859 | 45.859 | 504 | 699 |
| host2 | eth2 | 40.859 | 45.859 | 701 | 499 |
| host3 | eth1 | 40.859 | 45.860 | 599 | 599 |
| host3 | eth2 | 40.859 | 45.860 | 528 | 700 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.611 | test | primary-reboot-cables-down started in lab small-l34 |
| -3.015 | state | lab state before the test, try 1: pass |
| -2.992 | switch1 log | script,info networka primary-reboot-cables-down start |
| -2.962 | switch2 log | script,info networka primary-reboot-cables-down start |
| -2.957 | switch log | marker 'networka primary-reboot-cables-down start' written on switch1, switch2 |
| -2.645 | state | check before the steps: pass |
| -2.645 | state | Both switches run the RouterOS version under test. pass |
| -2.645 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -2.645 | state | Both switches run with spanning tree off. pass |
| -2.645 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| -2.645 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| -2.645 | state | Both cables of every host are eligible in its LACP bond. pass |
| -2.645 | state | Both cables of every host collect and distribute. pass |
| -0.151 | state | watching MLAG state on switch1, switch2 |
| -0.150 | state | watching host bonds on host1, host2, host3 |
| -0.149 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.147 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.147 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f7:1e:02 |
| -0.147 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f7:1e:02 |
| -0.145 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f7:1e:03 |
| -0.145 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f7:1e:03 |
| -0.144 | host3 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:f7:1e:04 |
| -0.144 | host3 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:f7:1e:04 |
| -0.124 | capture | started at host1:eth1 |
| -0.073 | capture | started at host1:bond0 |
| -0.073 | capture | started at host1:eth2 |
| -0.073 | capture | started at host2:bond0 |
| -0.073 | capture | started at host2:eth1 |
| -0.073 | capture | started at host2:eth2 |
| -0.073 | capture | started at host3:bond0 |
| -0.073 | capture | started at host3:eth1 |
| -0.073 | capture | started at host3:eth2 |
| -0.072 | capture | started at switch2:eth1 |
| -0.019 | host1-to-host2-via-switch2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.015 | host2-to-host3-via-switch2 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.012 | host1-to-host2-via-switch1 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.009 | host2-to-host3-via-switch1 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.005 | host1-to-host3-via-switch2 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host1-to-host3-via-switch1 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.116 | quiet window | clean |
| 4.116 | step | Baseline |
| 9.116 | step | Reboot switch1 with its cables down |
| 9.262 | reboot | dispatching the reboot to switch1 |
| 9.297 | switch2 log | bridge,warning "bridge" peer rebooted |
| 9.300 | switch2 log | bridge,warning "bridge" peer link down |
| 9.301 | reboot | switch1 command returned: accepted |
| 9.302 | switch1 log | bridge,warning "bridge" peer disconnected |
| 9.304 | switch1 log | bridge,warning "bridge" peer link down |
| 9.456 | host1-to-host2-via-switch1 | 5 pings lost at one ping every 100 ms, traffic stopped for 0.417 to 0.624 s, request absent at destination; lost requests seen at host1:eth1 3 of 5, host1:eth2 2 of 5, host2:eth1 0 of 5, host2:eth2 0 of 5, host3:eth1 0 of 5, host3:eth2 0 of 5, switch2:eth1 0 of 5 |
| 9.456 | host2-to-host3-via-switch1 | 5 pings lost at one ping every 100 ms, traffic stopped for 0.412 to 0.623 s, request absent at destination; lost requests seen at host1:eth1 0 of 5, host1:eth2 0 of 5, host2:eth1 3 of 5, host2:eth2 1 of 5, host3:eth1 0 of 5, host3:eth2 0 of 5, switch2:eth1 0 of 5 |
| 9.456 | host1-to-host3-via-switch1 | 5 pings lost at one ping every 100 ms, traffic stopped for 0.417 to 0.624 s, request absent at destination; lost requests seen at host1:eth1 3 of 5, host1:eth2 2 of 5, host2:eth1 0 of 5, host2:eth2 0 of 5, host3:eth1 0 of 5, host3:eth2 0 of 5, switch2:eth1 0 of 5 |
| 9.552 | host1-to-host2-via-switch2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.313 to 0.52 s, request absent at destination; lost requests seen at host1:eth1 2 of 4, host1:eth2 2 of 4, host2:eth1 0 of 4, host2:eth2 0 of 4, host3:eth1 0 of 4, host3:eth2 0 of 4, switch2:eth1 0 of 4 |
| 9.553 | host2-to-host3-via-switch2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.307 to 0.513 s, request absent at destination; lost requests seen at host1:eth1 0 of 4, host1:eth2 0 of 4, host2:eth1 2 of 4, host2:eth2 1 of 4, host3:eth1 0 of 4, host3:eth2 0 of 4, switch2:eth1 0 of 4 |
| 9.568 | host1-to-host3-via-switch2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, request absent at destination; lost requests seen at host1:eth1 2 of 4, host1:eth2 2 of 4, host2:eth1 0 of 4, host2:eth2 0 of 4, host3:eth1 0 of 4, host3:eth2 0 of 4, switch2:eth1 0 of 4 |
| 9.568 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 down |
| 9.695 | cable | switch1:eth3 set down |
| 9.696 | cable | switch1:eth2 set down |
| 9.701 | cable | switch1:eth4 set down |
| 9.704 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 8 ms |
| 9.705 | cable | switch1:eth2 down at both ends, seen at host1:eth1 after 9 ms |
| 9.710 | cable | switch1:eth4 down at both ends, seen at host3:eth1 after 8 ms |
| 9.713 | cable | switch1:eth1 set down |
| 9.713 | cable | switch1:eth1 down at both ends |
| 9.852 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 9.854 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 9.855 | host1 eth1 | carrier yes → no, eligible yes → no; between 8.854 and 9.909 s |
| 9.855 | host1 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:f7:1e:02 → 52:54:00:dc:43:02; between 8.854 and 9.909 s |
| 9.856 | host2 eth1 | carrier yes → no, eligible yes → no; between 8.856 and 9.913 s |
| 9.856 | host2 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:f7:1e:03 → 52:54:00:dc:43:03; between 8.856 and 9.913 s |
| 9.857 | host3 eth1 | carrier yes → no, eligible yes → no; between 8.856 and 9.903 s |
| 9.857 | host3 eth2 | aggregator 2 → 1, eligible yes → no, partner system 52:54:00:f7:1e:04 → 52:54:00:dc:43:04; between 8.856 and 9.903 s |
| 10.174 | switch2 log | interface,info ether2 link down |
| 10.855 | host1 eth2 | eligible no → yes; between 9.854 and 10.904 s |
| 10.856 | host2 eth2 | eligible no → yes; between 9.856 and 10.911 s |
| 10.857 | host3 eth2 | eligible no → yes; between 9.856 and 10.912 s |
| 15.858 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 16.461 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 16.467 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 16.469 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 16.480 | reboot | switch1 started its port behind switch1:eth4; setting the cable up |
| 16.519 | cable | switch1:eth3 set up |
| 16.526 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 7 ms |
| 16.526 | cable | switch1:eth1 set up |
| 16.526 | cable | switch1:eth1 up at both ends |
| 16.529 | cable | switch1:eth2 set up |
| 16.532 | cable | switch1:eth4 set up |
| 16.532 | cable | switch1:eth2 up at both ends, seen at host1:eth1 after 3 ms |
| 16.535 | cable | switch1:eth4 up at both ends, seen at host3:eth1 after 3 ms |
| 16.855 | host1 eth1 | carrier no → yes, partner system 52:54:00:f7:1e:02 → 00:00:00:00:00:00; between 15.855 and 16.920 s |
| 16.857 | host2 eth1 | carrier no → yes, partner system 52:54:00:f7:1e:03 → 00:00:00:00:00:00; between 15.856 and 16.922 s |
| 16.857 | host3 eth1 | carrier no → yes, partner system 52:54:00:f7:1e:04 → 00:00:00:00:00:00; between 15.857 and 16.922 s |
| 17.170 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 22.466 | switch1 log | bridge,warning "bridge" peer link down |
| 22.888 | recovery | full lab state after reboot of switch1: fail |
| 24.310 | switch1 log | interface,info host1 link up |
| 24.316 | switch1 log | interface,info host2 link up |
| 24.322 | switch1 log | interface,info host3 link up |
| 24.424 | host1-to-host2-via-switch2 | 5 pings lost at one ping every 100 ms, traffic stopped for 0.416 to 0.624 s, request absent at destination; lost requests seen at host1:eth1 0 of 5, host1:eth2 5 of 5, host2:eth1 0 of 5, host2:eth2 0 of 5, host3:eth1 0 of 5, host3:eth2 0 of 5, switch2:eth1 0 of 5 |
| 24.424 | host1-to-host2-via-switch1 | 5 pings lost at one ping every 100 ms, traffic stopped for 0.416 to 0.625 s, request absent at destination; lost requests seen at host1:eth1 0 of 5, host1:eth2 5 of 5, host2:eth1 0 of 5, host2:eth2 0 of 5, host3:eth1 0 of 5, host3:eth2 0 of 5, switch2:eth1 0 of 5 |
| 24.424 | host1-to-host3-via-switch1 | 6 pings lost at one ping every 100 ms, traffic stopped for 0.52 to 0.728 s, request absent at destination; lost requests seen at host1:eth1 0 of 6, host1:eth2 6 of 6, host2:eth1 0 of 6, host2:eth2 0 of 6, host3:eth1 0 of 6, host3:eth2 0 of 6, switch2:eth1 0 of 6 |
| 24.440 | host1-to-host3-via-switch2 | 5 pings lost at one ping every 100 ms, traffic stopped for 0.416 to 0.623 s, request absent at destination; lost requests seen at host1:eth1 0 of 5, host1:eth2 5 of 5, host2:eth1 0 of 5, host2:eth2 0 of 5, host3:eth1 0 of 5, host3:eth2 0 of 5, switch2:eth1 0 of 5 |
| 24.459 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 24.459 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 24.459 | switch1 log | interface,info ether5 link up (speed 10G, full duplex) |
| 24.624 | host2-to-host3-via-switch2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, request absent at destination; lost requests seen at host1:eth1 0 of 4, host1:eth2 0 of 4, host2:eth1 0 of 4, host2:eth2 4 of 4, host3:eth1 0 of 4, host3:eth2 0 of 4, switch2:eth1 0 of 4 |
| 24.640 | host2-to-host3-via-switch1 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, request absent at destination; lost requests seen at host1:eth1 0 of 4, host1:eth2 0 of 4, host2:eth1 0 of 4, host2:eth2 4 of 4, host3:eth1 0 of 4, host3:eth2 0 of 4, switch2:eth1 0 of 4 |
| 24.855 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.856 | host1 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:f7:1e:02; between 23.855 and 24.903 s |
| 24.856 | host1 eth2 | aggregator 2 → 1, eligible yes → no, partner system 52:54:00:dc:43:02 → 52:54:00:f7:1e:02; between 23.855 and 24.903 s |
| 24.857 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:f7:1e:03; between 23.857 and 24.923 s |
| 24.857 | host2 eth2 | aggregator 2 → 1, eligible yes → no, partner system 52:54:00:dc:43:03 → 52:54:00:f7:1e:03; between 23.857 and 24.923 s |
| 24.858 | host3 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:f7:1e:04; between 23.858 and 24.915 s |
| 24.858 | host3 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:dc:43:04 → 52:54:00:f7:1e:04; between 23.858 and 24.915 s |
| 25.141 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.856 | host1 eth2 | eligible no → yes; between 24.855 and 25.920 s |
| 25.858 | host2 eth2 | eligible no → yes; between 24.857 and 25.907 s |
| 25.858 | host3 eth2 | eligible no → yes; between 24.858 and 25.905 s |
| 26.712 | host1-to-host3-via-switch1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, host3:eth1 0 of 1, host3:eth2 0 of 1, switch2:eth1 0 of 1 |
| 26.712 | host1-to-host2-via-switch1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, host3:eth1 0 of 1, host3:eth2 0 of 1, switch2:eth1 0 of 1 |
| 26.720 | host2-to-host3-via-switch1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at host1:eth1 0 of 1, host1:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, host3:eth1 0 of 1, host3:eth2 0 of 1, switch2:eth1 0 of 1 |
| 27.856 | host1 eth1 | eligible no → yes; between 26.855 and 27.922 s |
| 27.858 | host2 eth1 | eligible no → yes; between 26.857 and 27.912 s |
| 27.858 | host3 eth1 | eligible no → yes; between 26.858 and 27.924 s |
| 29.164 | recovery | full lab state after reboot of switch1: pass |
| 41.164 | step | Reboot recovery |
| 46.165 | state | MLAG-state sampling stopped |
| 46.165 | state | host-bond sampling stopped |
| 46.165 | steps | last step ended |
| 47.060 | state | check after the steps: pass |
| 47.060 | state | Both switches run the RouterOS version under test. pass |
| 47.060 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 47.060 | state | Both switches run with spanning tree off. pass |
| 47.060 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| 47.060 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| 47.060 | state | Both cables of every host are eligible in its LACP bond. pass |
| 47.060 | state | Both cables of every host collect and distribute. pass |
| 47.060 | streams | measurement ended; captures wait for final replies |
| 49.424 | stopped | captures and streams stopped |
| 49.460 | switch1 log | script,info networka primary-reboot-cables-down end |
| 49.489 | switch2 log | script,info networka primary-reboot-cables-down end |
| 49.490 | switch log | marker 'networka primary-reboot-cables-down end' written on switch1, switch2 |
