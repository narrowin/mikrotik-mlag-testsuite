# FAIL — primary-power-loss

Cut and restore the power of the MLAG primary switch1 with ping, UDP and TCP on both cables of every host.

- Step switch1 power lost is fail.
- Transport stream host1-host2-udp-via-switch2: forward, switch1 power lost: 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram; reverse, switch1 power lost: 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram.
- Transport stream host1-host2-tcp-via-switch2: forward, switch1 power lost: 3 records late, an outage of 0.623 to 0.673 s, and a 0 s limit allows no lost or late record; reverse, switch1 power lost: 3 records late, an outage of 0.624 to 0.674 s, and a 0 s limit allows no lost or late record.
- Transport stream host2-host3-udp-via-switch2: forward, switch1 power lost: 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram; reverse, switch1 power lost: 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram.
- Transport stream host2-host3-tcp-via-switch2: forward, switch1 power lost: 3 records late, an outage of 0.611 to 0.661 s, and a 0 s limit allows no lost or late record; reverse, switch1 power lost: 3 records late, an outage of 0.618 to 0.668 s, and a 0 s limit allows no lost or late record.
- Transport stream host1-host3-udp-via-switch2: forward, switch1 power lost: 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram; reverse, switch1 power lost: 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram.
- Transport stream host1-host3-tcp-via-switch2: forward, switch1 power lost: 3 records late, an outage of 0.616 to 0.666 s, and a 0 s limit allows no lost or late record; reverse, switch1 power lost: 3 records late, an outage of 0.608 to 0.658 s, and a 0 s limit allows no lost or late record.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power lost | host1:bond0 → host2:bond0 | 0 s | 3 at one ping every 100 ms | 0.208029 to 0.416019 s | fail |
| switch1 power lost | host2:bond0 → host3:bond0 | 0 s | 3 at one ping every 100 ms | 0.208029 to 0.416019 s | fail |
| switch1 power lost | host1:bond0 → host2:bond0 | 5 s | 3 at one ping every 100 ms | 0.208012 to 0.416 s | pass |
| switch1 power lost | host2:bond0 → host3:bond0 | 5 s | 3 at one ping every 100 ms | 0.208013 to 0.415996 s | pass |
| switch1 power lost | host1:bond0 → host3:bond0 | 0 s | 3 at one ping every 100 ms | 0.208014 to 0.416013 s | fail |
| switch1 power lost | host1:bond0 → host3:bond0 | 5 s | 3 at one ping every 100 ms | 0.208014 to 0.416013 s | pass |
| switch1 power restored | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power restored | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power restored | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power restored | host2:bond0 → host3:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.207005 s | pass |
| switch1 power restored | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power restored | host1:bond0 → host3:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.207005 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch1** · pass

- Data cables lost carrier and the guest was paused for 20.065 s.
- The new boot was detected at +38.269 s, with all lab checks passing at +39.604 s after power-on dispatch, against a 180 s recovery deadline.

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

## Transport streams

### host1-host2-udp-via-switch1 · UDP · PASS

**forward** · 1822 received · 233216 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 5 s | 412 | 405 | 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, within 5 s · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 5 s | 1113 | 1113 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1822 received · 233216 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 5 s | 412 | 405 | 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, within 5 s · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 5 s | 1113 | 1113 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch1 · TCP · PASS

**forward** · 1829 received · 468224 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 7.3 s | 412 | 409 | 3 records late, an outage of 0.617 to 0.666 s, within 7.3 s | pass |
| switch1 power restored | 7.3 s | 1113 | 1113 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1829 received · 468224 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 7.3 s | 412 | 409 | 3 records late, an outage of 0.615 to 0.665 s, within 7.3 s | pass |
| switch1 power restored | 7.3 s | 1113 | 1113 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host2-udp-via-switch2 · UDP · FAIL

forward, switch1 power lost: 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram; reverse, switch1 power lost: 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram

**forward** · 1822 received · 233216 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 0 s | 412 | 405 | 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| switch1 power restored | 0 s | 1113 | 1113 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1822 received · 233216 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 0 s | 412 | 405 | 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| switch1 power restored | 0 s | 1113 | 1113 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch2 · TCP · FAIL

forward, switch1 power lost: 3 records late, an outage of 0.623 to 0.673 s, and a 0 s limit allows no lost or late record; reverse, switch1 power lost: 3 records late, an outage of 0.624 to 0.674 s, and a 0 s limit allows no lost or late record

**forward** · 1829 received · 468224 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 0 s | 412 | 409 | 3 records late, an outage of 0.623 to 0.673 s, and a 0 s limit allows no lost or late record | fail |
| switch1 power restored | 0 s | 1113 | 1113 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1829 received · 468224 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 0 s | 412 | 409 | 3 records late, an outage of 0.624 to 0.674 s, and a 0 s limit allows no lost or late record | fail |
| switch1 power restored | 0 s | 1113 | 1113 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch1 · UDP · PASS

**forward** · 1820 received · 232960 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 5 s | 412 | 405 | 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, within 5 s · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 5 s | 1113 | 1111 | 2 datagrams lost at one every 50 ms, an outage of 0.05 to 0.15 s, within 5 s · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1822 received · 233216 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 5 s | 412 | 405 | 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, within 5 s · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 5 s | 1113 | 1113 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch1 · TCP · PASS

**forward** · 1829 received · 468224 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 7.3 s | 412 | 409 | 3 records late, an outage of 0.61 to 0.66 s, within 7.3 s | pass |
| switch1 power restored | 7.3 s | 1113 | 1113 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1829 received · 468224 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 7.3 s | 412 | 409 | 3 records late, an outage of 0.609 to 0.659 s, within 7.3 s | pass |
| switch1 power restored | 7.3 s | 1113 | 1113 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch2 · UDP · FAIL

forward, switch1 power lost: 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram; reverse, switch1 power lost: 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram

**forward** · 1822 received · 233216 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 0 s | 412 | 405 | 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| switch1 power restored | 0 s | 1113 | 1113 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1822 received · 233216 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 0 s | 412 | 405 | 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| switch1 power restored | 0 s | 1113 | 1113 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch2 · TCP · FAIL

forward, switch1 power lost: 3 records late, an outage of 0.611 to 0.661 s, and a 0 s limit allows no lost or late record; reverse, switch1 power lost: 3 records late, an outage of 0.618 to 0.668 s, and a 0 s limit allows no lost or late record

**forward** · 1829 received · 468224 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 0 s | 412 | 409 | 3 records late, an outage of 0.611 to 0.661 s, and a 0 s limit allows no lost or late record | fail |
| switch1 power restored | 0 s | 1113 | 1113 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1829 received · 468224 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 0 s | 412 | 409 | 3 records late, an outage of 0.618 to 0.668 s, and a 0 s limit allows no lost or late record | fail |
| switch1 power restored | 0 s | 1113 | 1113 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch1 · UDP · PASS

**forward** · 1820 received · 232960 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 5 s | 412 | 405 | 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, within 5 s · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 5 s | 1113 | 1111 | 2 datagrams lost at one every 50 ms, an outage of 0.05 to 0.15 s, within 5 s · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1822 received · 233216 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 5 s | 412 | 405 | 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, within 5 s · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power restored | 5 s | 1113 | 1113 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch1 · TCP · PASS

**forward** · 1829 received · 468224 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 7.3 s | 412 | 412 | no record late | pass |
| switch1 power restored | 7.3 s | 1113 | 1113 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1830 received · 468480 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 7.3 s | 412 | 409 | 3 records late, an outage of 0.643 to 0.693 s, within 7.3 s | pass |
| switch1 power restored | 7.3 s | 1113 | 1113 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch2 · UDP · FAIL

forward, switch1 power lost: 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram; reverse, switch1 power lost: 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram

**forward** · 1822 received · 233216 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 0 s | 412 | 405 | 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| switch1 power restored | 0 s | 1113 | 1113 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 1823 received · 233344 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| switch1 power lost | 0 s | 412 | 405 | 7 datagrams lost at one every 50 ms, an outage of 0.3 to 0.4 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| switch1 power restored | 0 s | 1113 | 1113 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Power recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch2 · TCP · FAIL

forward, switch1 power lost: 3 records late, an outage of 0.616 to 0.666 s, and a 0 s limit allows no lost or late record; reverse, switch1 power lost: 3 records late, an outage of 0.608 to 0.658 s, and a 0 s limit allows no lost or late record

**forward** · 1829 received · 468224 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 0 s | 412 | 409 | 3 records late, an outage of 0.616 to 0.666 s, and a 0 s limit allows no lost or late record | fail |
| switch1 power restored | 0 s | 1113 | 1113 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 1829 received · 468224 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| switch1 power lost | 0 s | 412 | 409 | 3 records late, an outage of 0.608 to 0.658 s, and a 0 s limit allows no lost or late record | fail |
| switch1 power restored | 0 s | 1113 | 1113 | no record late | pass |
| Power recovery | 0 s | 100 | 100 | no record late | pass |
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

## Path check · Power recovery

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
- switch1:eth1 · the test stops its switch, so it is not captured.
- switch2:eth1 · 323 frames (165 from 52:54:00:3b:4c:01, 158 from 52:54:00:3c:1b:01), most in 10 s: 68, from 38.8552 s (switch1 power restored), most in 1 s: 32 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 39 samples, 1 unreachable, longest interval 52.8669 s.
- switch2 · 60 samples, 0 unreachable, longest interval 32.0963 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **switch1 power lost**: first state other than connected: switch2 connecting at 9.853 s; first unreachable sample: switch1 at 9.851 s; traffic back: host1-to-host2-via-switch2 at 10.277 s, host2-to-host3-via-switch2 at 10.277 s, host1-to-host2-via-switch1 at 10.285 s, host2-to-host3-via-switch1 at 10.293 s, host1-to-host3-via-switch2 at 10.293 s, host1-to-host3-via-switch1 at 10.293 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 unreachable, switch2 peer port not running).
- **switch1 power restored**: first state other than connected: switch2 peer port not running at 29.855 s; first unreachable sample: none; traffic back: host1-to-host2-via-switch2 no outage, host2-to-host3-via-switch2 no outage, host1-to-host2-via-switch1 no outage, host2-to-host3-via-switch1 at 40.765 s, host1-to-host3-via-switch2 no outage, host1-to-host3-via-switch1 at 40.765 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch2 connected, switch1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.149 | 3.851 | 177 | 122 |
| switch1 | ether2 | -0.149 | 3.851 | 23 | 23 |
| switch1 | ether3 | -0.149 | 3.851 | 412 | 492 |
| switch1 | ether4 | -0.149 | 3.851 | 493 | 493 |
| switch1 | ether5 | -0.149 | 3.851 | 493 | 413 |
| switch1 | host1 | -0.149 | 3.851 | 412 | 492 |
| switch1 | host2 | -0.149 | 3.851 | 493 | 493 |
| switch1 | host3 | -0.149 | 3.851 | 493 | 413 |
| switch1 | mgmt | -0.149 | 3.851 | 177 | 122 |
| switch2 | ether1 | -0.148 | 3.853 | 31 | 24 |
| switch2 | ether2 | -0.148 | 3.853 | 13 | 13 |
| switch2 | ether3 | -0.148 | 3.853 | 369 | 371 |
| switch2 | ether4 | -0.148 | 3.853 | 370 | 370 |
| switch2 | ether5 | -0.148 | 3.853 | 371 | 369 |
| switch2 | host1 | -0.148 | 3.853 | 369 | 371 |
| switch2 | host2 | -0.148 | 3.853 | 370 | 370 |
| switch2 | host3 | -0.148 | 3.853 | 371 | 369 |
| switch2 | mgmt | -0.148 | 3.853 | 31 | 24 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.851 | 8.851 | 48 | 32 |
| switch1 | ether2 | 3.851 | 8.851 | 12 | 12 |
| switch1 | ether3 | 3.851 | 8.851 | 500 | 600 |
| switch1 | ether4 | 3.851 | 8.851 | 602 | 600 |
| switch1 | ether5 | 3.851 | 8.851 | 600 | 502 |
| switch1 | host1 | 3.851 | 8.851 | 500 | 600 |
| switch1 | host2 | 3.851 | 8.851 | 602 | 600 |
| switch1 | host3 | 3.851 | 8.851 | 600 | 502 |
| switch1 | mgmt | 3.851 | 8.851 | 48 | 32 |
| switch2 | ether1 | 3.853 | 8.853 | 51 | 35 |
| switch2 | ether2 | 3.853 | 8.853 | 12 | 12 |
| switch2 | ether3 | 3.853 | 8.853 | 600 | 601 |
| switch2 | ether4 | 3.853 | 8.853 | 600 | 600 |
| switch2 | ether5 | 3.853 | 8.853 | 600 | 600 |
| switch2 | host1 | 3.853 | 8.853 | 600 | 601 |
| switch2 | host2 | 3.853 | 8.853 | 600 | 600 |
| switch2 | host3 | 3.853 | 8.853 | 600 | 600 |
| switch2 | mgmt | 3.853 | 8.853 | 51 | 35 |

**switch1 power lost**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | no sample in this window | — | — | — | — |
| switch2 | ether1 | 8.853 | 28.855 | 196 | 145 |
| switch2 | ether2 | 8.853 | 28.855 | 2 | 2 |
| switch2 | ether3 | 8.853 | 28.855 | 4153 | 4582 |
| switch2 | ether4 | 8.853 | 28.855 | 4510 | 4584 |
| switch2 | ether5 | 8.853 | 28.855 | 4528 | 4212 |
| switch2 | bridge | 8.853 | 28.855 | 2 | 0 |
| switch2 | host1 | 8.853 | 28.855 | 4153 | 4582 |
| switch2 | host2 | 8.853 | 28.855 | 4510 | 4584 |
| switch2 | host3 | 8.853 | 28.855 | 4528 | 4212 |
| switch2 | lo | 8.853 | 28.855 | 1 | 1 |
| switch2 | mgmt | 8.853 | 28.855 | 198 | 147 |

**switch1 power restored**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 8.851 | 84.720 | 400 | 309 |
| switch1 | ether2 | 8.851 | 84.720 | 139 | 136 |
| switch1 | ether3 | 8.851 | 84.720 | 4353 | 5211 |
| switch1 | ether4 | 8.851 | 84.720 | 5217 | 5216 |
| switch1 | ether5 | 8.851 | 84.720 | 5222 | 4341 |
| switch1 | bridge | 8.851 | 84.720 | 6 | 12 |
| switch1 | host1 | 8.851 | 84.720 | 4353 | 5211 |
| switch1 | host2 | 8.851 | 84.720 | 5217 | 5216 |
| switch1 | host3 | 8.851 | 84.720 | 5222 | 4341 |
| switch1 | lo | 8.851 | 84.720 | 2 | 2 |
| switch1 | mgmt | 8.851 | 84.720 | 321 | 233 |
| switch2 | ether1 | 28.855 | 84.954 | 346 | 250 |
| switch2 | ether2 | 28.855 | 84.954 | 148 | 141 |
| switch2 | ether3 | 28.855 | 84.954 | 8150 | 8385 |
| switch2 | ether4 | 28.855 | 84.954 | 8401 | 8398 |
| switch2 | ether5 | 28.855 | 84.954 | 8401 | 8145 |
| switch2 | bridge | 28.855 | 84.954 | 4 | 15 |
| switch2 | host1 | 28.855 | 84.954 | 8150 | 8385 |
| switch2 | host2 | 28.855 | 84.954 | 8401 | 8398 |
| switch2 | host3 | 28.855 | 84.954 | 8401 | 8145 |
| switch2 | lo | 28.855 | 84.954 | 2 | 2 |
| switch2 | mgmt | 28.855 | 84.954 | 349 | 247 |

**Power recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 84.720 | 89.721 | 48 | 33 |
| switch1 | ether2 | 84.720 | 89.721 | 12 | 12 |
| switch1 | ether3 | 84.720 | 89.721 | 501 | 601 |
| switch1 | ether4 | 84.720 | 89.721 | 601 | 601 |
| switch1 | ether5 | 84.720 | 89.721 | 601 | 501 |
| switch1 | host1 | 84.720 | 89.721 | 501 | 601 |
| switch1 | host2 | 84.720 | 89.721 | 601 | 601 |
| switch1 | host3 | 84.720 | 89.721 | 601 | 501 |
| switch1 | mgmt | 84.720 | 89.721 | 48 | 33 |
| switch2 | ether1 | 84.954 | 89.954 | 46 | 33 |
| switch2 | ether2 | 84.954 | 89.954 | 12 | 12 |
| switch2 | ether3 | 84.954 | 89.954 | 601 | 603 |
| switch2 | ether4 | 84.954 | 89.954 | 603 | 600 |
| switch2 | ether5 | 84.954 | 89.954 | 601 | 600 |
| switch2 | host1 | 84.954 | 89.954 | 601 | 603 |
| switch2 | host2 | 84.954 | 89.954 | 603 | 600 |
| switch2 | host3 | 84.954 | 89.954 | 601 | 600 |
| switch2 | mgmt | 84.954 | 89.954 | 46 | 33 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 60 samples, 0 unreachable, longest interval 32.17 s.
- host2 · 60 samples, 0 unreachable, longest interval 32.1613 s.
- host3 · 60 samples, 0 unreachable, longest interval 32.1448 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.147 | 3.855 | 485 | 405 |
| host1 | eth2 | -0.147 | 3.855 | 485 | 484 |
| host2 | eth1 | -0.146 | 3.855 | 487 | 487 |
| host2 | eth2 | -0.146 | 3.855 | 485 | 485 |
| host3 | eth1 | -0.145 | 3.856 | 405 | 483 |
| host3 | eth2 | -0.145 | 3.856 | 484 | 483 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.855 | 8.856 | 599 | 499 |
| host1 | eth2 | 3.855 | 8.856 | 600 | 600 |
| host2 | eth1 | 3.855 | 8.856 | 595 | 597 |
| host2 | eth2 | 3.855 | 8.856 | 595 | 595 |
| host3 | eth1 | 3.856 | 8.857 | 502 | 600 |
| host3 | eth2 | 3.856 | 8.857 | 599 | 600 |

**switch1 power lost**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 8.856 | 28.858 | 62 | 54 |
| host1 | eth2 | 8.856 | 28.858 | 4696 | 4254 |
| host2 | eth1 | 8.856 | 28.857 | 68 | 66 |
| host2 | eth2 | 8.856 | 28.857 | 4705 | 4634 |
| host3 | eth1 | 8.857 | 28.859 | 52 | 63 |
| host3 | eth2 | 8.857 | 28.859 | 4318 | 4658 |

**switch1 power restored**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 28.858 | 85.030 | 5349 | 4464 |
| host1 | eth2 | 28.858 | 85.030 | 8165 | 7946 |
| host2 | eth1 | 28.857 | 85.021 | 5354 | 5350 |
| host2 | eth2 | 28.857 | 85.021 | 8175 | 8180 |
| host3 | eth1 | 28.859 | 85.007 | 4453 | 5351 |
| host3 | eth2 | 28.859 | 85.007 | 7929 | 8166 |

**Power recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 85.030 | 90.031 | 601 | 501 |
| host1 | eth2 | 85.030 | 90.031 | 603 | 601 |
| host2 | eth1 | 85.021 | 90.021 | 601 | 601 |
| host2 | eth2 | 85.021 | 90.021 | 600 | 602 |
| host3 | eth1 | 85.007 | 90.007 | 502 | 601 |
| host3 | eth2 | 85.007 | 90.007 | 602 | 600 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -3.02435 to 93.6737 s, switch2 -2.99973 to 93.6943 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.655 | test | primary-power-loss started in lab small-l34 |
| -3.049 | state | lab state before the test, try 1: pass |
| -3.024 | switch1 log | script,info networka primary-power-loss start |
| -3.000 | switch2 log | script,info networka primary-power-loss start |
| -2.998 | switch log | marker 'networka primary-power-loss start' written on switch1, switch2 |
| -2.705 | state | check before the steps: pass |
| -2.705 | state | Both switches run the RouterOS version under test. pass |
| -2.705 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -2.705 | state | Both switches run with spanning tree off. pass |
| -2.705 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| -2.705 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| -2.705 | state | Both cables of every host are eligible in its LACP bond. pass |
| -2.705 | state | Both cables of every host collect and distribute. pass |
| -0.150 | state | watching MLAG state on switch1, switch2 |
| -0.150 | state | watching host bonds on host1, host2, host3 |
| -0.149 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.148 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.147 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:1b:02 |
| -0.147 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:1b:02 |
| -0.146 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:1b:03 |
| -0.146 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:1b:03 |
| -0.145 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:1b:04 |
| -0.145 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:1b:04 |
| -0.124 | capture | started at host1:bond0 |
| -0.124 | capture | started at host1:eth1 |
| -0.124 | capture | started at host2:bond0 |
| -0.073 | capture | started at host1:eth2 |
| -0.073 | capture | started at host2:eth1 |
| -0.073 | capture | started at host2:eth2 |
| -0.073 | capture | started at host3:bond0 |
| -0.073 | capture | started at host3:eth1 |
| -0.073 | capture | started at host3:eth2 |
| -0.073 | capture | started at switch2:eth1 |
| -0.019 | host1-to-host2-via-switch2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.015 | host2-to-host3-via-switch2 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.012 | host1-to-host2-via-switch1 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.009 | host2-to-host3-via-switch1 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.005 | host1-to-host3-via-switch2 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host1-to-host3-via-switch1 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.132 | quiet window | clean |
| 4.132 | step | Baseline |
| 9.133 | step | switch1 power lost |
| 9.343 | power | cutting power to switch1 |
| 9.722 | power | switch1 off and all data cables down |
| 9.848 | switch2 log | interface,info ether2 link down |
| 9.851 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 9.853 | switch2 log | bridge,warning "bridge" peer link down |
| 9.853 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 9.856 | host2 eth1 | carrier yes → no, eligible yes → no; between 8.855 and 9.906 s |
| 9.856 | host1 eth1 | carrier yes → no, eligible yes → no; between 8.855 and 9.921 s |
| 9.857 | host3 eth1 | carrier yes → no, eligible yes → no; between 8.856 and 9.911 s |
| 10.069 | host1-to-host2-via-switch2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at host1:eth1 0 of 3, host1:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, host3:eth1 0 of 3, host3:eth2 0 of 3, switch2:eth1 0 of 3 |
| 10.069 | host2-to-host3-via-switch2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at host1:eth1 0 of 3, host1:eth2 0 of 3, host2:eth1 0 of 3, host2:eth2 3 of 3, host3:eth1 0 of 3, host3:eth2 0 of 3, switch2:eth1 0 of 3 |
| 10.077 | host1-to-host2-via-switch1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at host1:eth1 0 of 3, host1:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, host3:eth1 0 of 3, host3:eth2 0 of 3, switch2:eth1 0 of 3 |
| 10.085 | host2-to-host3-via-switch1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at host1:eth1 0 of 3, host1:eth2 0 of 3, host2:eth1 0 of 3, host2:eth2 3 of 3, host3:eth1 0 of 3, host3:eth2 0 of 3, switch2:eth1 0 of 3 |
| 10.085 | host1-to-host3-via-switch2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at host1:eth1 0 of 3, host1:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, host3:eth1 0 of 3, host3:eth2 0 of 3, switch2:eth1 0 of 3 |
| 10.085 | host1-to-host3-via-switch1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at host1:eth1 0 of 3, host1:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, host3:eth1 0 of 3, host3:eth2 0 of 3, switch2:eth1 0 of 3 |
| 10.853 | switch2 MLAG | mlag-state peer port not running, mlag-active-role — |
| 10.856 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:3c:1b:03 → 52:54:00:3b:4c:03; between 9.855 and 10.912 s |
| 10.856 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:3c:1b:02 → 52:54:00:3b:4c:02; between 9.856 and 10.906 s |
| 10.857 | host3 eth2 | aggregator 1 → 2, partner system 52:54:00:3c:1b:04 → 52:54:00:3b:4c:04; between 9.856 and 10.912 s |
| 29.723 | step | switch1 power restored |
| 29.788 | power | restoring power to switch1 |
| 30.848 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 30.855 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 30.858 | host2 eth1 | carrier no → yes, eligible no → yes; between 29.857 and 63.019 s |
| 30.858 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:3b:4c:03 → 52:54:00:3c:1b:03; between 29.857 and 63.019 s |
| 30.859 | host1 eth1 | carrier no → yes, eligible no → yes; between 29.858 and 63.029 s |
| 30.859 | host1 eth2 | aggregator 2 → 1, partner system 52:54:00:3b:4c:02 → 52:54:00:3c:1b:02; between 29.858 and 63.029 s |
| 30.860 | host3 eth1 | carrier no → yes, eligible no → yes; between 29.859 and 63.005 s |
| 30.860 | host3 eth2 | aggregator 2 → 1, partner system 52:54:00:3b:4c:04 → 52:54:00:3c:1b:04; between 29.859 and 63.005 s |
| 35.855 | switch2 log | bridge,warning "bridge" peer link down |
| 40.765 | host2-to-host3-via-switch1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination; lost requests seen at host1:eth1 0 of 1, host1:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, host3:eth1 1 of 1, host3:eth2 0 of 1, switch2:eth1 0 of 1 |
| 40.765 | host1-to-host3-via-switch1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination; lost requests seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, host3:eth1 1 of 1, host3:eth2 0 of 1, switch2:eth1 0 of 1 |
| 42.034 | switch1 log | system,error,critical router was rebooted without proper shutdown |
| 42.034 | switch1 log | interface,info lo link up |
| 42.034 | switch1 log | interface,info mgmt link up |
| 42.034 | switch1 log | interface,info host1 link up |
| 42.034 | switch1 log | interface,info host2 link up |
| 42.034 | switch1 log | interface,info host3 link up |
| 42.034 | switch1 log | interface,info host1 link down |
| 42.034 | switch1 log | interface,info host1 link up |
| 42.034 | switch1 log | interface,info host2 link down |
| 42.034 | switch1 log | interface,info host2 link up |
| 42.034 | switch1 log | interface,info host3 link down |
| 42.034 | switch1 log | interface,info host3 link up |
| 42.034 | switch1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe3c:1b00 via rest-api |
| 62.718 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 63.032 | power | switch1 running and all data cables up |
| 69.392 | recovery | full lab state after the power loss of switch1: pass |
| 85.392 | step | Power recovery |
| 90.393 | state | MLAG-state sampling stopped |
| 90.393 | state | host-bond sampling stopped |
| 90.393 | steps | last step ended |
| 91.300 | state | check after the steps: pass |
| 91.300 | state | Both switches run the RouterOS version under test. pass |
| 91.300 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 91.300 | state | Both switches run with spanning tree off. pass |
| 91.300 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| 91.300 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| 91.300 | state | Both cables of every host are eligible in its LACP bond. pass |
| 91.300 | state | Both cables of every host collect and distribute. pass |
| 91.300 | streams | measurement ended; captures wait for final replies |
| 93.651 | stopped | captures and streams stopped |
| 93.674 | switch1 log | script,info networka primary-power-loss end |
| 93.694 | switch2 log | script,info networka primary-power-loss end |
| 93.697 | switch log | marker 'networka primary-power-loss end' written on switch1, switch2 |
