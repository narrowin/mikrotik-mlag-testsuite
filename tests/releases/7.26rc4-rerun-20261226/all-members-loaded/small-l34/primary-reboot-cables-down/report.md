# FAIL — primary-reboot-cables-down

Reboot the MLAG primary switch1, its cables following it as the ports of a switch on hardware do, with ping, UDP and TCP on both cables of every host. Prove the stream paths first, verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

- Step Reboot switch1 with its cables down is fail.
- Transport stream host1-host2-udp-via-switch2: forward, Reboot switch1 with its cables down: 14 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram; reverse, Reboot switch1 with its cables down: 14 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram.
- Transport stream host1-host2-tcp-via-switch2: forward, Reboot switch1 with its cables down: 8 records late, an outage of 0.71 to 0.76 s, and a 0 s limit allows no lost or late record; reverse, Reboot switch1 with its cables down: 10 records late, an outage of 0.756 to 0.806 s, and a 0 s limit allows no lost or late record.
- Transport stream host2-host3-udp-via-switch2: forward, Reboot switch1 with its cables down: 14 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram; reverse, Reboot switch1 with its cables down: 14 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram.
- Transport stream host2-host3-tcp-via-switch2: forward, Reboot switch1 with its cables down: 6 records late, an outage of 0.791 to 0.841 s, and a 0 s limit allows no lost or late record; reverse, Reboot switch1 with its cables down: 10 records late, an outage of 0.76 to 0.81 s, and a 0 s limit allows no lost or late record.
- Transport stream host1-host3-udp-via-switch2: forward, Reboot switch1 with its cables down: 14 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram; reverse, Reboot switch1 with its cables down: 14 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram.
- Transport stream host1-host3-tcp-via-switch2: forward, Reboot switch1 with its cables down: 8 records late, an outage of 0.709 to 0.759 s, and a 0 s limit allows no lost or late record; reverse, Reboot switch1 with its cables down: 9 records late, an outage of 0.753 to 0.803 s, and a 0 s limit allows no lost or late record.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:bond0 → host2:bond0 | 0 s | 7 at one ping every 100 ms | 0.308913 to 0.511889 s | fail |
| Reboot switch1 with its cables down | host2:bond0 → host3:bond0 | 0 s | 6 at one ping every 100 ms | 0.208985 to 0.416004 s | fail |
| Reboot switch1 with its cables down | host1:bond0 → host2:bond0 | 4 s | 9 at one ping every 100 ms | 0.415833 to 0.6239 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host3:bond0 | 4 s | 9 at one ping every 100 ms | 0.416824 to 0.624891 s | pass |
| Reboot switch1 with its cables down | host1:bond0 → host3:bond0 | 0 s | 7 at one ping every 100 ms | 0.312037 to 0.520025 s | fail |
| Reboot switch1 with its cables down | host1:bond0 → host3:bond0 | 4 s | 9 at one ping every 100 ms | 0.416877 to 0.623886 s | pass |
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

- Uptime before dispatch was 80 s. The switch reported 10 s at +13.9155 s.
- QEMU reported the switch's reset at +0.295551 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 were down at both ends by +0.381632 s.
- The switch started its port behind switch1:eth1 at +8.82926 s, and that cable was up at both ends by +8.86216 s.
- The switch started its port behind switch1:eth2 at +8.83251 s, and that cable was up at both ends by +8.86702 s.
- The switch started its port behind switch1:eth3 at +8.83576 s, and that cable was up at both ends by +8.86899 s.
- The switch started its port behind switch1:eth4 at +8.84208 s, and that cable was up at both ends by +8.87122 s.
- Full lab state was pass at +21.6096 s, against a 120 s limit.

## Transport streams

### host1-host2-udp-via-switch1 · UDP · PASS

**forward** · 956 received · 122368 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 4 s | 675 | 657 | 18 datagrams lost at one every 50 ms, an outage of 0.5 to 0.6 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 17 | 17 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 956 received · 122368 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 4 s | 675 | 657 | 18 datagrams lost at one every 50 ms, an outage of 0.5 to 0.6 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 17 | 17 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch1 · TCP · PASS

**forward** · 974 received · 249344 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 7.3 s | 675 | 666 | 9 records late, an outage of 0.71 to 0.76 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 17 | 17 | no record late | pass |

**reverse** · 974 received · 249344 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 7.3 s | 675 | 667 | 8 records late, an outage of 0.705 to 0.755 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 17 | 17 | no record late | pass |

### host1-host2-udp-via-switch2 · UDP · FAIL

forward, Reboot switch1 with its cables down: 14 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram; reverse, Reboot switch1 with its cables down: 14 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram

**forward** · 960 received · 122880 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 0 s | 675 | 661 | 14 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 17 | 17 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 960 received · 122880 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 0 s | 675 | 661 | 14 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 17 | 17 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch2 · TCP · FAIL

forward, Reboot switch1 with its cables down: 8 records late, an outage of 0.71 to 0.76 s, and a 0 s limit allows no lost or late record; reverse, Reboot switch1 with its cables down: 10 records late, an outage of 0.756 to 0.806 s, and a 0 s limit allows no lost or late record

**forward** · 974 received · 249344 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 0 s | 675 | 667 | 8 records late, an outage of 0.71 to 0.76 s, and a 0 s limit allows no lost or late record | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 17 | 17 | no record late | pass |

**reverse** · 974 received · 249344 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 0 s | 675 | 665 | 10 records late, an outage of 0.756 to 0.806 s, and a 0 s limit allows no lost or late record | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 17 | 17 | no record late | pass |

### host2-host3-udp-via-switch1 · UDP · PASS

**forward** · 956 received · 122368 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 4 s | 675 | 657 | 18 datagrams lost at one every 50 ms, an outage of 0.5 to 0.6 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 17 | 17 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 956 received · 122368 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 4 s | 675 | 657 | 18 datagrams lost at one every 50 ms, an outage of 0.5 to 0.6 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 17 | 17 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch1 · TCP · PASS

**forward** · 974 received · 249344 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 7.3 s | 674 | 666 | 8 records late, an outage of 0.71 to 0.759 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 101 | 101 | no record late | pass |
| after the steps | 0 s | 17 | 17 | no record late | pass |

**reverse** · 974 received · 249344 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 7.3 s | 674 | 666 | 8 records late, an outage of 0.71 to 0.76 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 101 | 101 | no record late | pass |
| after the steps | 0 s | 17 | 17 | no record late | pass |

### host2-host3-udp-via-switch2 · UDP · FAIL

forward, Reboot switch1 with its cables down: 14 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram; reverse, Reboot switch1 with its cables down: 14 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram

**forward** · 960 received · 122880 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 0 s | 675 | 661 | 14 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 17 | 17 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 960 received · 122880 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 0 s | 675 | 661 | 14 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 17 | 17 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch2 · TCP · FAIL

forward, Reboot switch1 with its cables down: 6 records late, an outage of 0.791 to 0.841 s, and a 0 s limit allows no lost or late record; reverse, Reboot switch1 with its cables down: 10 records late, an outage of 0.76 to 0.81 s, and a 0 s limit allows no lost or late record

**forward** · 974 received · 249344 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 0 s | 674 | 668 | 6 records late, an outage of 0.791 to 0.841 s, and a 0 s limit allows no lost or late record | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 974 received · 249344 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 0 s | 675 | 665 | 10 records late, an outage of 0.76 to 0.81 s, and a 0 s limit allows no lost or late record | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 17 | 17 | no record late | pass |

### host1-host3-udp-via-switch1 · UDP · PASS

**forward** · 956 received · 122368 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 4 s | 674 | 656 | 18 datagrams lost at one every 50 ms, an outage of 0.5 to 0.6 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 956 received · 122368 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 4 s | 675 | 657 | 18 datagrams lost at one every 50 ms, an outage of 0.5 to 0.6 s, within 4 s · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 17 | 17 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch1 · TCP · PASS

**forward** · 974 received · 249344 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 7.3 s | 675 | 667 | 8 records late, an outage of 0.706 to 0.756 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 17 | 17 | no record late | pass |

**reverse** · 974 received · 249344 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 7.3 s | 675 | 667 | 8 records late, an outage of 0.714 to 0.764 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 17 | 17 | no record late | pass |

### host1-host3-udp-via-switch2 · UDP · FAIL

forward, Reboot switch1 with its cables down: 14 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram; reverse, Reboot switch1 with its cables down: 14 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram

**forward** · 960 received · 122880 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 0 s | 674 | 660 | 14 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 960 received · 122880 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 with its cables down | 0 s | 675 | 661 | 14 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 17 | 17 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch2 · TCP · FAIL

forward, Reboot switch1 with its cables down: 8 records late, an outage of 0.709 to 0.759 s, and a 0 s limit allows no lost or late record; reverse, Reboot switch1 with its cables down: 9 records late, an outage of 0.753 to 0.803 s, and a 0 s limit allows no lost or late record

**forward** · 974 received · 249344 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 0 s | 674 | 666 | 8 records late, an outage of 0.709 to 0.759 s, and a 0 s limit allows no lost or late record | fail |
| Reboot recovery | 0 s | 101 | 101 | no record late | pass |
| after the steps | 0 s | 17 | 17 | no record late | pass |

**reverse** · 974 received · 249344 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 with its cables down | 0 s | 675 | 666 | 9 records late, an outage of 0.753 to 0.803 s, and a 0 s limit allows no lost or late record | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 17 | 17 | no record late | pass |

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
- host1-to-host3-via-switch1 requests at host1:eth1 · 49 of 49 delivered pings.
- host1-to-host3-via-switch1 requests at host3:eth1 · 49 of 49 delivered pings.
- host1-to-host3-via-switch1 replies at host3:eth1 · 49 of 49 delivered pings.
- host1-to-host3-via-switch1 replies at host1:eth1 · 49 of 49 delivered pings.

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
- switch1:eth1 · 202 frames (99 from 52:54:00:0b:d6:01, 103 from 52:54:00:a4:1c:01), most in 10 s: 70, from 24.9069 s (Reboot switch1 with its cables down), most in 1 s: 27 · pass.
- switch2:eth1 · 200 frames (98 from 52:54:00:0b:d6:01, 102 from 52:54:00:a4:1c:01), most in 10 s: 70, from 24.9069 s (Reboot switch1 with its cables down), most in 1 s: 27 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 42 samples, 2 unreachable, longest interval 5.00521 s.
- switch2 · 48 samples, 0 unreachable, longest interval 1.00012 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 9.867 s; first unreachable sample: switch1 at 9.866 s; traffic back: host1-to-host2-via-switch2 at 9.757 s, host2-to-host3-via-switch2 at 25.468 s, host1-to-host2-via-switch1 at 9.668 s, host2-to-host3-via-switch1 at 9.668 s, host1-to-host3-via-switch2 at 25.476 s, host1-to-host3-via-switch1 at 9.676 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.135 | 3.865 | 185 | 133 |
| switch1 | ether2 | -0.135 | 3.865 | 19 | 19 |
| switch1 | ether3 | -0.135 | 3.865 | 488 | 569 |
| switch1 | ether4 | -0.135 | 3.865 | 568 | 490 |
| switch1 | ether5 | -0.135 | 3.865 | 568 | 567 |
| switch1 | host1 | -0.135 | 3.865 | 488 | 569 |
| switch1 | host2 | -0.135 | 3.865 | 568 | 490 |
| switch1 | host3 | -0.135 | 3.865 | 568 | 567 |
| switch1 | mgmt | -0.135 | 3.865 | 185 | 133 |
| switch2 | ether1 | -0.134 | 3.867 | 187 | 131 |
| switch2 | ether2 | -0.134 | 3.867 | 15 | 15 |
| switch2 | ether3 | -0.134 | 3.867 | 428 | 309 |
| switch2 | ether4 | -0.134 | 3.867 | 368 | 370 |
| switch2 | ether5 | -0.134 | 3.867 | 310 | 428 |
| switch2 | host1 | -0.134 | 3.867 | 569 | 410 |
| switch2 | host2 | -0.134 | 3.867 | 489 | 491 |
| switch2 | host3 | -0.134 | 3.867 | 410 | 570 |
| switch2 | mgmt | -0.134 | 3.867 | 195 | 136 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.865 | 8.866 | 47 | 31 |
| switch1 | ether2 | 3.865 | 8.866 | 13 | 12 |
| switch1 | ether3 | 3.865 | 8.866 | 600 | 701 |
| switch1 | ether4 | 3.865 | 8.866 | 701 | 601 |
| switch1 | ether5 | 3.865 | 8.866 | 700 | 701 |
| switch1 | host1 | 3.865 | 8.866 | 600 | 701 |
| switch1 | host2 | 3.865 | 8.866 | 701 | 601 |
| switch1 | host3 | 3.865 | 8.866 | 700 | 701 |
| switch1 | mgmt | 3.865 | 8.866 | 47 | 31 |
| switch2 | ether1 | 3.867 | 8.867 | 55 | 37 |
| switch2 | ether2 | 3.867 | 8.867 | 14 | 15 |
| switch2 | ether3 | 3.867 | 8.867 | 842 | 602 |
| switch2 | ether4 | 3.867 | 8.867 | 623 | 722 |
| switch2 | ether5 | 3.867 | 8.867 | 601 | 744 |
| switch2 | host1 | 3.867 | 8.867 | 701 | 501 |
| switch2 | host2 | 3.867 | 8.867 | 502 | 601 |
| switch2 | host3 | 3.867 | 8.867 | 501 | 602 |
| switch2 | mgmt | 3.867 | 8.867 | 47 | 32 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 8.866 | 42.155 | 407 | 292 |
| switch1 | ether2 | 8.866 | 42.155 | 59 | 52 |
| switch1 | ether3 | 8.866 | 42.155 | 1749 | 2034 |
| switch1 | ether4 | 8.866 | 42.155 | 2039 | 1752 |
| switch1 | ether5 | 8.866 | 42.155 | 2031 | 2042 |
| switch1 | bridge | 8.866 | 42.155 | 8 | 2 |
| switch1 | host1 | 8.866 | 42.155 | 1749 | 2034 |
| switch1 | host2 | 8.866 | 42.155 | 2039 | 1752 |
| switch1 | host3 | 8.866 | 42.155 | 2031 | 2042 |
| switch1 | lo | 8.866 | 42.155 | 1 | 1 |
| switch1 | mgmt | 8.866 | 42.155 | 379 | 269 |
| switch2 | ether1 | 8.867 | 41.870 | 372 | 285 |
| switch2 | ether2 | 8.867 | 41.870 | 60 | 70 |
| switch2 | ether3 | 8.867 | 41.870 | 6549 | 5732 |
| switch2 | ether4 | 8.867 | 41.870 | 6161 | 6022 |
| switch2 | ether5 | 8.867 | 41.870 | 5633 | 6878 |
| switch2 | bridge | 8.867 | 41.870 | 4 | 8 |
| switch2 | host1 | 8.867 | 41.870 | 6549 | 5732 |
| switch2 | host2 | 8.867 | 41.870 | 6161 | 6022 |
| switch2 | host3 | 8.867 | 41.870 | 5633 | 6878 |
| switch2 | lo | 8.867 | 41.870 | 1 | 1 |
| switch2 | mgmt | 8.867 | 41.870 | 374 | 285 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 42.155 | 47.156 | 42 | 32 |
| switch1 | ether2 | 42.155 | 47.156 | 17 | 12 |
| switch1 | ether3 | 42.155 | 47.156 | 605 | 700 |
| switch1 | ether4 | 42.155 | 47.156 | 705 | 600 |
| switch1 | ether5 | 42.155 | 47.156 | 705 | 700 |
| switch1 | host1 | 42.155 | 47.156 | 605 | 700 |
| switch1 | host2 | 42.155 | 47.156 | 705 | 600 |
| switch1 | host3 | 42.155 | 47.156 | 705 | 700 |
| switch1 | lo | 42.155 | 47.156 | 1 | 1 |
| switch1 | mgmt | 42.155 | 47.156 | 44 | 34 |
| switch2 | ether1 | 41.870 | 46.871 | 43 | 31 |
| switch2 | ether2 | 41.870 | 46.871 | 12 | 17 |
| switch2 | ether3 | 41.870 | 46.871 | 700 | 500 |
| switch2 | ether4 | 41.870 | 46.871 | 600 | 600 |
| switch2 | ether5 | 41.870 | 46.871 | 500 | 700 |
| switch2 | bridge | 41.870 | 46.871 | 0 | 4 |
| switch2 | host1 | 41.870 | 46.871 | 700 | 500 |
| switch2 | host2 | 41.870 | 46.871 | 600 | 600 |
| switch2 | host3 | 41.870 | 46.871 | 500 | 700 |
| switch2 | mgmt | 41.870 | 46.871 | 43 | 31 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 48 samples, 0 unreachable, longest interval 1.0004 s.
- host2 · 48 samples, 0 unreachable, longest interval 1.00031 s.
- host3 · 48 samples, 0 unreachable, longest interval 1.00027 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.133 | 3.867 | 559 | 480 |
| host1 | eth2 | -0.133 | 3.867 | 400 | 559 |
| host2 | eth1 | -0.132 | 3.868 | 476 | 555 |
| host2 | eth2 | -0.132 | 3.868 | 476 | 474 |
| host3 | eth1 | -0.131 | 3.869 | 566 | 564 |
| host3 | eth2 | -0.131 | 3.869 | 565 | 403 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.867 | 8.867 | 701 | 600 |
| host1 | eth2 | 3.867 | 8.867 | 501 | 701 |
| host2 | eth1 | 3.868 | 8.868 | 601 | 703 |
| host2 | eth2 | 3.868 | 8.868 | 602 | 502 |
| host3 | eth1 | 3.869 | 8.870 | 701 | 701 |
| host3 | eth2 | 3.869 | 8.870 | 602 | 502 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 8.867 | 41.871 | 2105 | 1797 |
| host1 | eth2 | 8.867 | 41.871 | 5734 | 6562 |
| host2 | eth1 | 8.868 | 41.871 | 1813 | 2090 |
| host2 | eth2 | 8.868 | 41.871 | 6024 | 6170 |
| host3 | eth1 | 8.870 | 41.873 | 2101 | 2075 |
| host3 | eth2 | 8.870 | 41.873 | 6877 | 5636 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 41.871 | 46.872 | 701 | 605 |
| host1 | eth2 | 41.871 | 46.872 | 502 | 701 |
| host2 | eth1 | 41.871 | 46.872 | 602 | 707 |
| host2 | eth2 | 41.871 | 46.872 | 602 | 603 |
| host3 | eth1 | 41.873 | 46.873 | 704 | 710 |
| host3 | eth2 | 41.873 | 46.873 | 704 | 503 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -2.27283 to 50.8877 s, switch2 -2.24149 to 50.911 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.836 | test | primary-reboot-cables-down started in lab small-l34 |
| -2.298 | state | lab state before the test, try 1: pass |
| -2.273 | switch1 log | script,info networka primary-reboot-cables-down start |
| -2.241 | switch2 log | script,info networka primary-reboot-cables-down start |
| -2.238 | switch log | marker 'networka primary-reboot-cables-down start' written on switch1, switch2 |
| -1.940 | state | check before the steps: pass |
| -1.940 | state | Both switches run the RouterOS version under test. pass |
| -1.940 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -1.940 | state | Both switches run with spanning tree off. pass |
| -1.940 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| -1.940 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| -1.940 | state | Both cables of every host are eligible in its LACP bond. pass |
| -1.940 | state | Both cables of every host collect and distribute. pass |
| -0.136 | state | watching MLAG state on switch1, switch2 |
| -0.136 | state | watching host bonds on host1, host2, host3 |
| -0.135 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.134 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.133 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:1c:02 |
| -0.133 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:1c:02 |
| -0.132 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:1c:03 |
| -0.132 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:1c:03 |
| -0.131 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:1c:04 |
| -0.131 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:1c:04 |
| -0.115 | capture | started at host1:bond0 |
| -0.115 | capture | started at host1:eth1 |
| -0.065 | capture | started at host1:eth2 |
| -0.065 | capture | started at host2:bond0 |
| -0.065 | capture | started at host2:eth1 |
| -0.065 | capture | started at host2:eth2 |
| -0.065 | capture | started at host3:bond0 |
| -0.065 | capture | started at host3:eth1 |
| -0.065 | capture | started at host3:eth2 |
| -0.065 | capture | started at switch1:eth1 |
| -0.065 | capture | started at switch2:eth1 |
| -0.012 | host1-to-host2-via-switch2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.010 | host2-to-host3-via-switch2 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.008 | host1-to-host2-via-switch1 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.005 | host2-to-host3-via-switch1 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.003 | host1-to-host3-via-switch2 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host1-to-host3-via-switch1 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.954 | quiet window | clean |
| 3.954 | step | Baseline |
| 8.955 | step | Reboot switch1 with its cables down |
| 9.062 | reboot | dispatching the reboot to switch1 |
| 9.098 | switch2 log | bridge,warning "bridge" peer rebooted |
| 9.100 | switch2 log | bridge,warning "bridge" peer link down |
| 9.100 | switch1 log | bridge,warning "bridge" peer disconnected |
| 9.101 | switch1 log | bridge,warning "bridge" peer link down |
| 9.107 | reboot | switch1 command returned: accepted |
| 9.252 | host1-to-host2-via-switch1 | 5 pings lost at one ping every 100 ms, traffic stopped for 0.416 to 0.624 s, request absent at destination; lost requests seen at host1:eth1 2 of 5, host1:eth2 2 of 5, host2:eth1 0 of 5, host2:eth2 0 of 5, host3:eth1 0 of 5, host3:eth2 0 of 5, switch2:eth1 0 of 5 |
| 9.252 | host2-to-host3-via-switch1 | 5 pings lost at one ping every 100 ms, traffic stopped for 0.417 to 0.625 s, request absent at destination; lost requests seen at host1:eth1 0 of 5, host1:eth2 0 of 5, host2:eth1 2 of 5, host2:eth2 2 of 5, host3:eth1 0 of 5, host3:eth2 0 of 5, switch2:eth1 0 of 5 |
| 9.260 | host1-to-host3-via-switch1 | 5 pings lost at one ping every 100 ms, traffic stopped for 0.417 to 0.624 s, request absent at destination; lost requests seen at host1:eth1 2 of 5, host1:eth2 2 of 5, host2:eth1 0 of 5, host2:eth2 0 of 5, host3:eth1 0 of 5, host3:eth2 0 of 5, switch2:eth1 0 of 5 |
| 9.358 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 down |
| 9.440 | cable | switch1:eth2 set down |
| 9.440 | cable | switch1:eth3 set down |
| 9.441 | cable | switch1:eth4 set down |
| 9.442 | cable | switch1:eth1 set down |
| 9.442 | cable | switch1:eth1 down at both ends |
| 9.442 | cable | switch1:eth2 down at both ends, seen at host1:eth1 after 2 ms |
| 9.443 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 3 ms |
| 9.444 | cable | switch1:eth4 down at both ends, seen at host3:eth1 after 2 ms |
| 9.448 | host1-to-host2-via-switch2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.309 to 0.512 s, request absent at destination; lost requests seen at host1:eth1 0 of 4, host1:eth2 3 of 4, host2:eth1 0 of 4, host2:eth2 0 of 4, host3:eth1 0 of 4, host3:eth2 0 of 4, switch2:eth1 0 of 4 |
| 9.452 | host2-to-host3-via-switch2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.209 to 0.415 s, request absent at destination; lost requests seen at host1:eth1 0 of 3, host1:eth2 0 of 3, host2:eth1 0 of 3, host2:eth2 2 of 3, host3:eth1 0 of 3, host3:eth2 0 of 3, switch2:eth1 0 of 3 |
| 9.460 | host1-to-host3-via-switch2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.415 s, request absent at destination; lost requests seen at host1:eth1 0 of 3, host1:eth2 2 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, host3:eth1 0 of 3, host3:eth2 0 of 3, switch2:eth1 0 of 3 |
| 9.711 | switch2 log | interface,info ether2 link down |
| 9.866 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 9.867 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 9.868 | host1 eth1 | carrier yes → no, eligible yes → no; between 8.867 and 9.932 s |
| 9.868 | host1 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:a4:1c:02 → 52:54:00:0b:d6:02; between 8.867 and 9.932 s |
| 9.869 | host2 eth1 | carrier yes → no, eligible yes → no; between 8.868 and 9.933 s |
| 9.869 | host2 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:a4:1c:03 → 52:54:00:0b:d6:03; between 8.868 and 9.933 s |
| 9.870 | host3 eth1 | carrier yes → no, eligible yes → no; between 8.870 and 9.925 s |
| 9.870 | host3 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:a4:1c:04 → 52:54:00:0b:d6:04; between 8.870 and 9.925 s |
| 10.868 | host1 eth2 | eligible no → yes; between 9.867 and 10.922 s |
| 10.869 | host2 eth2 | eligible no → yes; between 9.868 and 10.913 s |
| 10.870 | host3 eth2 | eligible no → yes; between 9.870 and 10.935 s |
| 15.871 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 17.891 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 17.895 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 17.898 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 17.904 | reboot | switch1 started its port behind switch1:eth4; setting the cable up |
| 17.924 | cable | switch1:eth1 set up |
| 17.924 | cable | switch1:eth1 up at both ends |
| 17.927 | cable | switch1:eth2 set up |
| 17.929 | cable | switch1:eth3 set up |
| 17.929 | cable | switch1:eth2 up at both ends, seen at host1:eth1 after 2 ms |
| 17.931 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 2 ms |
| 17.932 | cable | switch1:eth4 set up |
| 17.933 | cable | switch1:eth4 up at both ends, seen at host3:eth1 after 2 ms |
| 18.704 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 18.869 | host1 eth1 | carrier no → yes, partner system 52:54:00:a4:1c:02 → 00:00:00:00:00:00; between 17.868 and 18.916 s |
| 18.869 | host2 eth1 | carrier no → yes, partner system 52:54:00:a4:1c:03 → 00:00:00:00:00:00; between 17.869 and 18.916 s |
| 18.871 | host3 eth1 | carrier no → yes, partner system 52:54:00:a4:1c:04 → 00:00:00:00:00:00; between 17.870 and 18.935 s |
| 18.899 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 23.902 | switch1 log | bridge,warning "bridge" peer link down |
| 24.340 | recovery | full lab state after reboot of switch1: fail |
| 24.912 | switch1 log | interface,info host1 link up |
| 24.920 | switch1 log | interface,info host2 link up |
| 24.925 | switch1 log | interface,info host3 link up |
| 25.154 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.163 | host2-to-host3-via-switch1 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, request absent at destination; lost requests seen at host1:eth1 0 of 4, host1:eth2 0 of 4, host2:eth1 0 of 4, host2:eth2 4 of 4, host3:eth1 0 of 4, host3:eth2 0 of 4, switch2:eth1 0 of 4 |
| 25.164 | host1-to-host2-via-switch1 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, request absent at destination; lost requests seen at host1:eth1 0 of 4, host1:eth2 4 of 4, host2:eth1 0 of 4, host2:eth2 0 of 4, host3:eth1 0 of 4, host3:eth2 0 of 4, switch2:eth1 0 of 4 |
| 25.164 | host1-to-host3-via-switch2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, request absent at destination; lost requests seen at host1:eth1 0 of 4, host1:eth2 4 of 4, host2:eth1 0 of 4, host2:eth2 0 of 4, host3:eth1 0 of 4, host3:eth2 0 of 4, switch2:eth1 0 of 4 |
| 25.172 | host1-to-host3-via-switch1 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, request absent at destination; lost requests seen at host1:eth1 0 of 4, host1:eth2 4 of 4, host2:eth1 0 of 4, host2:eth2 0 of 4, host3:eth1 0 of 4, host3:eth2 0 of 4, switch2:eth1 0 of 4 |
| 25.252 | host1-to-host2-via-switch2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at host1:eth1 0 of 3, host1:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, host3:eth1 0 of 3, host3:eth2 0 of 3, switch2:eth1 0 of 3 |
| 25.259 | host2-to-host3-via-switch2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at host1:eth1 0 of 3, host1:eth2 0 of 3, host2:eth1 0 of 3, host2:eth2 3 of 3, host3:eth1 0 of 3, host3:eth2 0 of 3, switch2:eth1 0 of 3 |
| 25.869 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 25.870 | host1 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:a4:1c:02; between 24.869 and 25.924 s |
| 25.870 | host1 eth2 | aggregator 2 → 1, partner system 52:54:00:0b:d6:02 → 52:54:00:a4:1c:02; between 24.869 and 25.924 s |
| 25.870 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:a4:1c:03; between 24.869 and 25.919 s |
| 25.870 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:0b:d6:03 → 52:54:00:a4:1c:03; between 24.869 and 25.919 s |
| 25.871 | host3 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:a4:1c:04; between 24.871 and 25.918 s |
| 25.871 | host3 eth2 | aggregator 2 → 1, partner system 52:54:00:0b:d6:04 → 52:54:00:a4:1c:04; between 24.871 and 25.918 s |
| 25.893 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 25.893 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 25.893 | switch1 log | interface,info ether5 link up (speed 10G, full duplex) |
| 27.870 | host1 eth1 | eligible no → yes; between 26.869 and 27.934 s |
| 27.870 | host2 eth1 | eligible no → yes; between 26.869 and 27.925 s |
| 27.871 | host3 eth1 | eligible no → yes; between 26.871 and 27.936 s |
| 30.672 | recovery | full lab state after reboot of switch1: pass |
| 42.672 | step | Reboot recovery |
| 47.673 | state | MLAG-state sampling stopped |
| 47.673 | state | host-bond sampling stopped |
| 47.673 | steps | last step ended |
| 48.563 | state | check after the steps: pass |
| 48.563 | state | Both switches run the RouterOS version under test. pass |
| 48.563 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 48.563 | state | Both switches run with spanning tree off. pass |
| 48.563 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| 48.563 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| 48.563 | state | Both cables of every host are eligible in its LACP bond. pass |
| 48.563 | state | Both cables of every host collect and distribute. pass |
| 48.563 | streams | measurement ended; captures wait for final replies |
| 50.866 | stopped | captures and streams stopped |
| 50.888 | switch1 log | script,info networka primary-reboot-cables-down end |
| 50.911 | switch2 log | script,info networka primary-reboot-cables-down end |
| 50.912 | switch log | marker 'networka primary-reboot-cables-down end' written on switch1, switch2 |
