# FAIL — primary-reboot

Reboot the MLAG primary switch1 with ping, UDP and TCP on both cables of every host. Prove the stream paths first, verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

- Step Reboot switch1 is fail.
- Transport stream host1-host2-udp-via-switch1: forward, Reboot switch1: 123 datagrams lost at one every 50 ms, an outage of 6.05 to 6.15 s, above 4 s; reverse, Reboot switch1: 123 datagrams lost at one every 50 ms, an outage of 6.1 to 6.2 s, above 4 s.
- Transport stream host1-host2-udp-via-switch2: forward, Reboot switch1: 119 datagrams lost at one every 50 ms, an outage of 5.9 to 6 s, and a 0 s limit allows no lost or late datagram; reverse, Reboot switch1: 119 datagrams lost at one every 50 ms, an outage of 5.9 to 6 s, and a 0 s limit allows no lost or late datagram.
- Transport stream host1-host2-tcp-via-switch2: forward, Reboot switch1: 109 records late, an outage of 5.903 to 5.953 s, and a 0 s limit allows no lost or late record; reverse, Reboot switch1: 115 records late, an outage of 6.209 to 6.259 s, and a 0 s limit allows no lost or late record.
- Transport stream host2-host3-udp-via-switch1: forward, Reboot switch1: 127 datagrams lost at one every 50 ms, an outage of 6.3 to 6.4 s, above 4 s; reverse, Reboot switch1: 127 datagrams lost at one every 50 ms, an outage of 6.3 to 6.4 s, above 4 s.
- Transport stream host2-host3-tcp-via-switch1: forward, Reboot switch1: 179 records late, an outage of 9.402 to 9.452 s, above 7.3 s; reverse, Reboot switch1: 185 records late, an outage of 9.73 to 9.78 s, above 7.3 s.
- Transport stream host2-host3-udp-via-switch2: forward, Reboot switch1: 129 datagrams lost at one every 50 ms, an outage of 6.4 to 6.5 s, and a 0 s limit allows no lost or late datagram; reverse, Reboot switch1: 127 datagrams lost at one every 50 ms, an outage of 6.3 to 6.4 s, and a 0 s limit allows no lost or late datagram.
- Transport stream host2-host3-tcp-via-switch2: forward, Reboot switch1: 179 records late, an outage of 9.406 to 9.456 s, and a 0 s limit allows no lost or late record; reverse, Reboot switch1: 122 records late, an outage of 6.578 to 6.628 s, and a 0 s limit allows no lost or late record.
- Transport stream host1-host3-udp-via-switch1: forward, Reboot switch1: 128 datagrams lost at one every 50 ms, an outage of 6.3 to 6.4 s, above 4 s; reverse, Reboot switch1: 127 datagrams lost at one every 50 ms, an outage of 6.3 to 6.4 s, above 4 s.
- Transport stream host1-host3-tcp-via-switch1: forward, Reboot switch1: 181 records late, an outage of 9.506 to 9.556 s, above 7.3 s; reverse, Reboot switch1: 179 records late, an outage of 9.403 to 9.453 s, above 7.3 s.
- Transport stream host1-host3-udp-via-switch2: forward, Reboot switch1: 129 datagrams lost at one every 50 ms, an outage of 6.4 to 6.5 s, and a 0 s limit allows no lost or late datagram; reverse, Reboot switch1: 127 datagrams lost at one every 50 ms, an outage of 6.3 to 6.4 s, and a 0 s limit allows no lost or late datagram.
- Transport stream host1-host3-tcp-via-switch2: forward, Reboot switch1: 123 records late, an outage of 6.636 to 6.684 s, and a 0 s limit allows no lost or late record; reverse, Reboot switch1: 121 records late, an outage of 6.536 to 6.586 s, and a 0 s limit allows no lost or late record.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:bond0 → host2:bond0 | 0 s | 58 at one ping every 100 ms | 5.81301 to 6.01744 s | fail |
| Reboot switch1 | host2:bond0 → host3:bond0 | 0 s | 63 at one ping every 100 ms | 6.32803 to 6.53604 s | fail |
| Reboot switch1 | host1:bond0 → host2:bond0 | 4 s | 60 at one ping every 100 ms | 6.01989 to 6.22507 s | fail |
| Reboot switch1 | host2:bond0 → host3:bond0 | 4 s | 62 at one ping every 100 ms | 6.22403 to 6.43199 s | fail |
| Reboot switch1 | host1:bond0 → host3:bond0 | 0 s | 63 at one ping every 100 ms | 6.32902 to 6.53686 s | fail |
| Reboot switch1 | host1:bond0 → host3:bond0 | 4 s | 62 at one ping every 100 ms | 6.22402 to 6.433 s | fail |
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

- Uptime before dispatch was 59 s. The switch reported 6 s at +9.19113 s.
- Full lab state was pass at +16.8057 s, against a 120 s limit.

## Transport streams

### host1-host2-udp-via-switch1 · UDP · FAIL

forward, Reboot switch1: 123 datagrams lost at one every 50 ms, an outage of 6.05 to 6.15 s, above 4 s; reverse, Reboot switch1: 123 datagrams lost at one every 50 ms, an outage of 6.1 to 6.2 s, above 4 s

**forward** · 759 received · 97152 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 4 s | 578 | 455 | 123 datagrams lost at one every 50 ms, an outage of 6.05 to 6.15 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 759 received · 97152 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 4 s | 578 | 455 | 123 datagrams lost at one every 50 ms, an outage of 6.1 to 6.2 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch1 · TCP · PASS

**forward** · 882 received · 225792 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 7.3 s | 578 | 465 | 113 records late, an outage of 6.103 to 6.153 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 882 received · 225792 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 7.3 s | 578 | 464 | 114 records late, an outage of 6.155 to 6.205 s, within 7.3 s | pass |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host2-udp-via-switch2 · UDP · FAIL

forward, Reboot switch1: 119 datagrams lost at one every 50 ms, an outage of 5.9 to 6 s, and a 0 s limit allows no lost or late datagram; reverse, Reboot switch1: 119 datagrams lost at one every 50 ms, an outage of 5.9 to 6 s, and a 0 s limit allows no lost or late datagram

**forward** · 763 received · 97664 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 0 s | 578 | 459 | 119 datagrams lost at one every 50 ms, an outage of 5.9 to 6 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 763 received · 97664 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 0 s | 578 | 459 | 119 datagrams lost at one every 50 ms, an outage of 5.9 to 6 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host2-tcp-via-switch2 · TCP · FAIL

forward, Reboot switch1: 109 records late, an outage of 5.903 to 5.953 s, and a 0 s limit allows no lost or late record; reverse, Reboot switch1: 115 records late, an outage of 6.209 to 6.259 s, and a 0 s limit allows no lost or late record

**forward** · 882 received · 225792 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 0 s | 578 | 469 | 109 records late, an outage of 5.903 to 5.953 s, and a 0 s limit allows no lost or late record | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 882 received · 225792 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 0 s | 578 | 463 | 115 records late, an outage of 6.209 to 6.259 s, and a 0 s limit allows no lost or late record | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch1 · UDP · FAIL

forward, Reboot switch1: 127 datagrams lost at one every 50 ms, an outage of 6.3 to 6.4 s, above 4 s; reverse, Reboot switch1: 127 datagrams lost at one every 50 ms, an outage of 6.3 to 6.4 s, above 4 s

**forward** · 755 received · 96640 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 4 s | 578 | 451 | 127 datagrams lost at one every 50 ms, an outage of 6.3 to 6.4 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 755 received · 96640 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 4 s | 578 | 451 | 127 datagrams lost at one every 50 ms, an outage of 6.3 to 6.4 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch1 · TCP · FAIL

forward, Reboot switch1: 179 records late, an outage of 9.402 to 9.452 s, above 7.3 s; reverse, Reboot switch1: 185 records late, an outage of 9.73 to 9.78 s, above 7.3 s

**forward** · 882 received · 225792 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 7.3 s | 578 | 399 | 179 records late, an outage of 9.402 to 9.452 s, above 7.3 s | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 882 received · 225792 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 7.3 s | 578 | 393 | 185 records late, an outage of 9.73 to 9.78 s, above 7.3 s | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host2-host3-udp-via-switch2 · UDP · FAIL

forward, Reboot switch1: 129 datagrams lost at one every 50 ms, an outage of 6.4 to 6.5 s, and a 0 s limit allows no lost or late datagram; reverse, Reboot switch1: 127 datagrams lost at one every 50 ms, an outage of 6.3 to 6.4 s, and a 0 s limit allows no lost or late datagram

**forward** · 753 received · 96384 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 0 s | 578 | 449 | 129 datagrams lost at one every 50 ms, an outage of 6.4 to 6.5 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 755 received · 96640 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 0 s | 578 | 451 | 127 datagrams lost at one every 50 ms, an outage of 6.3 to 6.4 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host2-host3-tcp-via-switch2 · TCP · FAIL

forward, Reboot switch1: 179 records late, an outage of 9.406 to 9.456 s, and a 0 s limit allows no lost or late record; reverse, Reboot switch1: 122 records late, an outage of 6.578 to 6.628 s, and a 0 s limit allows no lost or late record

**forward** · 882 received · 225792 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 0 s | 578 | 399 | 179 records late, an outage of 9.406 to 9.456 s, and a 0 s limit allows no lost or late record | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 882 received · 225792 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 0 s | 578 | 456 | 122 records late, an outage of 6.578 to 6.628 s, and a 0 s limit allows no lost or late record | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch1 · UDP · FAIL

forward, Reboot switch1: 128 datagrams lost at one every 50 ms, an outage of 6.3 to 6.4 s, above 4 s; reverse, Reboot switch1: 127 datagrams lost at one every 50 ms, an outage of 6.3 to 6.4 s, above 4 s

**forward** · 754 received · 96512 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 4 s | 578 | 450 | 128 datagrams lost at one every 50 ms, an outage of 6.3 to 6.4 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 755 received · 96640 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 4 s | 578 | 451 | 127 datagrams lost at one every 50 ms, an outage of 6.3 to 6.4 s, above 4 s · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch1 · TCP · FAIL

forward, Reboot switch1: 181 records late, an outage of 9.506 to 9.556 s, above 7.3 s; reverse, Reboot switch1: 179 records late, an outage of 9.403 to 9.453 s, above 7.3 s

**forward** · 882 received · 225792 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 7.3 s | 578 | 397 | 181 records late, an outage of 9.506 to 9.556 s, above 7.3 s | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 882 received · 225792 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 7.3 s | 578 | 399 | 179 records late, an outage of 9.403 to 9.453 s, above 7.3 s | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

### host1-host3-udp-via-switch2 · UDP · FAIL

forward, Reboot switch1: 129 datagrams lost at one every 50 ms, an outage of 6.4 to 6.5 s, and a 0 s limit allows no lost or late datagram; reverse, Reboot switch1: 127 datagrams lost at one every 50 ms, an outage of 6.3 to 6.4 s, and a 0 s limit allows no lost or late datagram

**forward** · 753 received · 96384 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 0 s | 578 | 449 | 129 datagrams lost at one every 50 ms, an outage of 6.4 to 6.5 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

**reverse** · 755 received · 96640 payload bytes

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 61 | 61 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Baseline | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| Reboot switch1 | 0 s | 578 | 451 | 127 datagrams lost at one every 50 ms, an outage of 6.3 to 6.4 s, and a 0 s limit allows no lost or late datagram · 0 late, 0 duplicated, 0 reordered | fail |
| Reboot recovery | 0 s | 100 | 100 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |
| after the steps | 0 s | 18 | 18 | no datagram lost · 0 late, 0 duplicated, 0 reordered | pass |

### host1-host3-tcp-via-switch2 · TCP · FAIL

forward, Reboot switch1: 123 records late, an outage of 6.636 to 6.684 s, and a 0 s limit allows no lost or late record; reverse, Reboot switch1: 121 records late, an outage of 6.536 to 6.586 s, and a 0 s limit allows no lost or late record

**forward** · 882 received · 225792 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 0 s | 578 | 455 | 123 records late, an outage of 6.636 to 6.684 s, and a 0 s limit allows no lost or late record | fail |
| Reboot recovery | 0 s | 100 | 100 | no record late | pass |
| after the steps | 0 s | 18 | 18 | no record late | pass |

**reverse** · 882 received · 225792 payload bytes · original socket retained

| Step | Limit | Sent | Delivered | Measured | Verdict |
| --- | --- | --- | --- | --- | --- |
| quiet window | 0 s | 60 | 60 | no record late | pass |
| Baseline | 0 s | 100 | 100 | no record late | pass |
| Reboot switch1 | 0 s | 578 | 457 | 121 records late, an outage of 6.536 to 6.586 s, and a 0 s limit allows no lost or late record | fail |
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

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 38 samples, 2 unreachable, longest interval 5.00628 s.
- switch2 · 44 samples, 0 unreachable, longest interval 1.00013 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: switch2 connecting at 9.851 s; first unreachable sample: switch1 at 9.848 s; traffic back: host1-to-host2-via-switch2 at 15.465 s, host2-to-host3-via-switch2 at 15.676 s, host1-to-host2-via-switch1 at 15.473 s, host2-to-host3-via-switch1 at 15.684 s, host1-to-host3-via-switch2 at 15.685 s, host1-to-host3-via-switch1 at 15.692 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.152 | 3.848 | 169 | 117 |
| switch1 | ether2 | -0.152 | 3.848 | 20 | 25 |
| switch1 | ether3 | -0.152 | 3.848 | 371 | 375 |
| switch1 | ether4 | -0.152 | 3.848 | 372 | 386 |
| switch1 | ether5 | -0.152 | 3.848 | 385 | 373 |
| switch1 | bridge | -0.152 | 3.848 | 0 | 4 |
| switch1 | host1 | -0.152 | 3.848 | 371 | 375 |
| switch1 | host2 | -0.152 | 3.848 | 372 | 386 |
| switch1 | host3 | -0.152 | 3.848 | 385 | 373 |
| switch1 | mgmt | -0.152 | 3.848 | 169 | 117 |
| switch2 | ether1 | -0.150 | 3.850 | 164 | 120 |
| switch2 | ether2 | -0.150 | 3.850 | 27 | 22 |
| switch2 | ether3 | -0.150 | 3.850 | 494 | 494 |
| switch2 | ether4 | -0.150 | 3.850 | 417 | 570 |
| switch2 | ether5 | -0.150 | 3.850 | 578 | 411 |
| switch2 | host1 | -0.150 | 3.850 | 494 | 494 |
| switch2 | host2 | -0.150 | 3.850 | 417 | 570 |
| switch2 | host3 | -0.150 | 3.850 | 578 | 411 |
| switch2 | lo | -0.150 | 3.850 | 1 | 1 |
| switch2 | mgmt | -0.150 | 3.850 | 166 | 122 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.848 | 8.848 | 48 | 35 |
| switch1 | ether2 | 3.848 | 8.848 | 12 | 12 |
| switch1 | ether3 | 3.848 | 8.848 | 601 | 600 |
| switch1 | ether4 | 3.848 | 8.848 | 601 | 614 |
| switch1 | ether5 | 3.848 | 8.848 | 615 | 600 |
| switch1 | host1 | 3.848 | 8.848 | 601 | 600 |
| switch1 | host2 | 3.848 | 8.848 | 601 | 614 |
| switch1 | host3 | 3.848 | 8.848 | 615 | 600 |
| switch1 | mgmt | 3.848 | 8.848 | 48 | 35 |
| switch2 | ether1 | 3.850 | 8.851 | 49 | 33 |
| switch2 | ether2 | 3.850 | 8.851 | 12 | 12 |
| switch2 | ether3 | 3.850 | 8.851 | 600 | 600 |
| switch2 | ether4 | 3.850 | 8.851 | 501 | 701 |
| switch2 | ether5 | 3.850 | 8.851 | 701 | 501 |
| switch2 | host1 | 3.850 | 8.851 | 600 | 600 |
| switch2 | host2 | 3.850 | 8.851 | 501 | 701 |
| switch2 | host3 | 3.850 | 8.851 | 701 | 501 |
| switch2 | mgmt | 3.850 | 8.851 | 49 | 33 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 8.848 | 37.126 | 372 | 270 |
| switch1 | ether2 | 8.848 | 37.126 | 60 | 48 |
| switch1 | ether3 | 8.848 | 37.126 | 1431 | 1429 |
| switch1 | ether4 | 8.848 | 37.126 | 1430 | 1466 |
| switch1 | ether5 | 8.848 | 37.126 | 1472 | 1428 |
| switch1 | bridge | 8.848 | 37.126 | 10 | 5 |
| switch1 | host1 | 8.848 | 37.126 | 1431 | 1429 |
| switch1 | host2 | 8.848 | 37.126 | 1430 | 1466 |
| switch1 | host3 | 8.848 | 37.126 | 1472 | 1428 |
| switch1 | lo | 8.848 | 37.126 | 1 | 1 |
| switch1 | mgmt | 8.848 | 37.126 | 343 | 246 |
| switch2 | ether1 | 8.851 | 37.853 | 326 | 252 |
| switch2 | ether2 | 8.851 | 37.853 | 57 | 73 |
| switch2 | ether3 | 8.851 | 37.853 | 3888 | 3891 |
| switch2 | ether4 | 8.851 | 37.853 | 3390 | 4429 |
| switch2 | ether5 | 8.851 | 37.853 | 4185 | 3340 |
| switch2 | bridge | 8.851 | 37.853 | 4 | 14 |
| switch2 | host1 | 8.851 | 37.853 | 3888 | 3891 |
| switch2 | host2 | 8.851 | 37.853 | 3390 | 4429 |
| switch2 | host3 | 8.851 | 37.853 | 4185 | 3340 |
| switch2 | lo | 8.851 | 37.853 | 1 | 1 |
| switch2 | mgmt | 8.851 | 37.853 | 328 | 252 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 37.126 | 42.126 | 48 | 35 |
| switch1 | ether2 | 37.126 | 42.126 | 12 | 12 |
| switch1 | ether3 | 37.126 | 42.126 | 600 | 600 |
| switch1 | ether4 | 37.126 | 42.126 | 600 | 615 |
| switch1 | ether5 | 37.126 | 42.126 | 614 | 601 |
| switch1 | host1 | 37.126 | 42.126 | 600 | 600 |
| switch1 | host2 | 37.126 | 42.126 | 600 | 615 |
| switch1 | host3 | 37.126 | 42.126 | 614 | 601 |
| switch1 | mgmt | 37.126 | 42.126 | 48 | 35 |
| switch2 | ether1 | 37.853 | 42.854 | 42 | 32 |
| switch2 | ether2 | 37.853 | 42.854 | 12 | 12 |
| switch2 | ether3 | 37.853 | 42.854 | 599 | 599 |
| switch2 | ether4 | 37.853 | 42.854 | 500 | 701 |
| switch2 | ether5 | 37.853 | 42.854 | 700 | 499 |
| switch2 | host1 | 37.853 | 42.854 | 599 | 599 |
| switch2 | host2 | 37.853 | 42.854 | 500 | 701 |
| switch2 | host3 | 37.853 | 42.854 | 700 | 499 |
| switch2 | mgmt | 37.853 | 42.854 | 42 | 32 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 44 samples, 0 unreachable, longest interval 1.00022 s.
- host2 · 44 samples, 0 unreachable, longest interval 1.00049 s.
- host3 · 44 samples, 0 unreachable, longest interval 1.00031 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.150 | 3.851 | 480 | 478 |
| host1 | eth2 | -0.150 | 3.851 | 476 | 478 |
| host2 | eth1 | -0.149 | 3.851 | 491 | 479 |
| host2 | eth2 | -0.149 | 3.851 | 558 | 398 |
| host3 | eth1 | -0.149 | 3.851 | 482 | 492 |
| host3 | eth2 | -0.149 | 3.851 | 402 | 564 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.851 | 8.851 | 600 | 601 |
| host1 | eth2 | 3.851 | 8.851 | 601 | 601 |
| host2 | eth1 | 3.851 | 8.852 | 615 | 601 |
| host2 | eth2 | 3.851 | 8.852 | 702 | 501 |
| host3 | eth1 | 3.851 | 8.852 | 601 | 618 |
| host3 | eth2 | 3.851 | 8.852 | 502 | 701 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 8.851 | 37.854 | 2058 | 1688 |
| host1 | eth2 | 8.851 | 37.854 | 3892 | 3936 |
| host2 | eth1 | 8.852 | 37.855 | 2037 | 1692 |
| host2 | eth2 | 8.852 | 37.855 | 4430 | 3425 |
| host3 | eth1 | 8.852 | 37.855 | 1964 | 1731 |
| host3 | eth2 | 8.852 | 37.855 | 3339 | 4245 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 37.854 | 42.854 | 601 | 602 |
| host1 | eth2 | 37.854 | 42.854 | 603 | 602 |
| host2 | eth1 | 37.855 | 42.855 | 612 | 598 |
| host2 | eth2 | 37.855 | 42.855 | 697 | 498 |
| host3 | eth1 | 37.855 | 42.856 | 598 | 611 |
| host3 | eth2 | 37.855 | 42.856 | 500 | 701 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.566 | test | primary-reboot started in lab small-l34 |
| -2.975 | state | lab state before the test, try 1: pass |
| -2.938 | switch1 log | script,info networka primary-reboot start |
| -2.908 | switch2 log | script,info networka primary-reboot start |
| -2.905 | switch log | marker 'networka primary-reboot start' written on switch1, switch2 |
| -2.610 | state | check before the steps: pass |
| -2.610 | state | Both switches run the RouterOS version under test. pass |
| -2.610 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -2.610 | state | Both switches run with spanning tree off. pass |
| -2.610 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| -2.610 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| -2.610 | state | Both cables of every host are eligible in its LACP bond. pass |
| -2.610 | state | Both cables of every host collect and distribute. pass |
| -0.153 | state | watching MLAG state on switch1, switch2 |
| -0.153 | state | watching host bonds on host1, host2, host3 |
| -0.152 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.150 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.150 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f7:1e:02 |
| -0.150 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f7:1e:02 |
| -0.149 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f7:1e:03 |
| -0.149 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f7:1e:03 |
| -0.149 | host3 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:f7:1e:04 |
| -0.149 | host3 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:f7:1e:04 |
| -0.124 | capture | started at host1:bond0 |
| -0.123 | capture | started at host1:eth1 |
| -0.123 | capture | started at host2:bond0 |
| -0.073 | capture | started at host1:eth2 |
| -0.073 | capture | started at host2:eth1 |
| -0.073 | capture | started at host2:eth2 |
| -0.073 | capture | started at host3:bond0 |
| -0.073 | capture | started at host3:eth1 |
| -0.072 | capture | started at host3:eth2 |
| -0.072 | capture | started at switch2:eth1 |
| -0.019 | host1-to-host2-via-switch2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.016 | host2-to-host3-via-switch2 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.012 | host1-to-host2-via-switch1 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.009 | host2-to-host3-via-switch1 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.006 | host1-to-host3-via-switch2 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host1-to-host3-via-switch1 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.116 | quiet window | clean |
| 4.116 | step | Baseline |
| 9.116 | step | Reboot switch1 |
| 9.209 | reboot | dispatching the reboot to switch1 |
| 9.247 | switch2 log | bridge,warning "bridge" peer rebooted |
| 9.247 | switch2 log | bridge,warning "bridge" peer link down |
| 9.251 | switch1 log | bridge,warning "bridge" peer disconnected |
| 9.253 | switch1 log | bridge,warning "bridge" peer link down |
| 9.253 | reboot | switch1 command returned: accepted |
| 9.348 | host2-to-host3-via-switch2 | 63 pings lost at one ping every 100 ms, traffic stopped for 6.328 to 6.536 s, request absent at destination; lost requests seen at host1:eth1 0 of 63, host1:eth2 0 of 63, host2:eth1 26 of 63, host2:eth2 6 of 63, host3:eth1 0 of 63, host3:eth2 3 of 63, switch2:eth1 0 of 63 |
| 9.356 | host1-to-host3-via-switch2 | 63 pings lost at one ping every 100 ms, traffic stopped for 6.329 to 6.537 s, request absent at destination; lost requests seen at host1:eth1 27 of 63, host1:eth2 5 of 63, host2:eth1 0 of 63, host2:eth2 0 of 63, host3:eth1 0 of 63, host3:eth2 3 of 63, switch2:eth1 0 of 63 |
| 9.453 | host1-to-host2-via-switch1 | 60 pings lost at one ping every 100 ms, traffic stopped for 6.02 to 6.225 s, request absent at destination; lost requests seen at host1:eth1 29 of 60, host1:eth2 0 of 60, host2:eth1 0 of 60, host2:eth2 0 of 60, host3:eth1 0 of 60, host3:eth2 0 of 60, switch2:eth1 0 of 60 |
| 9.460 | host2-to-host3-via-switch1 | 62 pings lost at one ping every 100 ms, traffic stopped for 6.224 to 6.432 s, request absent at destination; lost requests seen at host1:eth1 0 of 62, host1:eth2 0 of 62, host2:eth1 28 of 62, host2:eth2 3 of 62, host3:eth1 0 of 62, host3:eth2 0 of 62, switch2:eth1 0 of 62 |
| 9.468 | host1-to-host3-via-switch1 | 62 pings lost at one ping every 100 ms, traffic stopped for 6.224 to 6.433 s, request absent at destination; lost requests seen at host1:eth1 29 of 62, host1:eth2 2 of 62, host2:eth1 0 of 62, host2:eth2 0 of 62, host3:eth1 0 of 62, host3:eth2 0 of 62, switch2:eth1 0 of 62 |
| 9.652 | host1-to-host2-via-switch2 | 58 pings lost at one ping every 100 ms, traffic stopped for 5.813 to 6.017 s, request absent at destination; lost requests seen at host1:eth1 27 of 58, host1:eth2 0 of 58, host2:eth1 0 of 58, host2:eth2 0 of 58, host3:eth1 0 of 58, host3:eth2 0 of 58, switch2:eth1 0 of 58 |
| 9.848 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 9.851 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 9.851 | host1 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:f7:1e:02 → 52:54:00:dc:43:02; between 8.850 and 9.906 s |
| 9.852 | host2 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:f7:1e:03 → 52:54:00:dc:43:03; between 8.852 and 9.907 s |
| 9.853 | host3 eth2 | aggregator 2 → 1, eligible yes → no, partner system 52:54:00:f7:1e:04 → 52:54:00:dc:43:04; between 8.852 and 9.918 s |
| 12.851 | host1 eth1 | eligible yes → no; between 11.851 and 12.917 s |
| 12.852 | host2 eth1 | eligible yes → no; between 11.852 and 12.908 s |
| 12.853 | host3 eth1 | eligible yes → no; between 11.852 and 12.918 s |
| 15.852 | host1 eth1 | partner system 52:54:00:f7:1e:02 → 00:00:00:00:00:00; between 14.851 and 15.905 s |
| 15.852 | host1 eth2 | eligible no → yes; between 14.851 and 15.905 s |
| 15.853 | host2 eth1 | partner system 52:54:00:f7:1e:03 → 00:00:00:00:00:00; between 14.852 and 15.911 s |
| 15.853 | host2 eth2 | eligible no → yes; between 14.852 and 15.911 s |
| 15.853 | host3 eth1 | partner system 52:54:00:f7:1e:04 → 00:00:00:00:00:00; between 14.853 and 15.910 s |
| 15.853 | host3 eth2 | eligible no → yes; between 14.853 and 15.910 s |
| 15.855 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 16.852 | host1 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:f7:1e:02; between 15.851 and 16.897 s |
| 16.853 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:f7:1e:03; between 15.852 and 16.907 s |
| 16.853 | host3 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:f7:1e:04; between 15.853 and 16.908 s |
| 17.356 | switch1 log | interface,info lo link up |
| 17.356 | switch1 log | interface,info mgmt link up |
| 17.356 | switch1 log | interface,info host1 link up |
| 17.356 | switch1 log | interface,info host2 link up |
| 17.356 | switch1 log | interface,info host3 link up |
| 19.659 | recovery | full lab state after reboot of switch1: fail |
| 22.069 | switch1 log | bridge,warning "bridge" peer link down |
| 24.265 | switch1 log | interface,info host1 link down |
| 24.265 | switch1 log | interface,info host1 link up |
| 24.269 | switch1 log | interface,info host2 link down |
| 24.269 | switch1 log | interface,info host2 link up |
| 24.273 | switch1 log | interface,info host3 link down |
| 24.276 | switch1 log | interface,info host3 link up |
| 24.852 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.853 | host1 eth1 | eligible no → yes; between 23.852 and 24.917 s |
| 24.853 | host1 eth2 | aggregator 2 → 1, partner system 52:54:00:dc:43:02 → 52:54:00:f7:1e:02; between 23.852 and 24.917 s |
| 24.854 | host2 eth1 | eligible no → yes; between 23.853 and 24.908 s |
| 24.854 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:dc:43:03 → 52:54:00:f7:1e:03; between 23.853 and 24.908 s |
| 24.854 | host3 eth1 | eligible no → yes; between 23.853 and 24.901 s |
| 24.854 | host3 eth2 | aggregator 1 → 2, partner system 52:54:00:dc:43:04 → 52:54:00:f7:1e:04; between 23.853 and 24.901 s |
| 25.124 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 26.015 | recovery | full lab state after reboot of switch1: pass |
| 38.015 | step | Reboot recovery |
| 43.016 | state | MLAG-state sampling stopped |
| 43.016 | state | host-bond sampling stopped |
| 43.016 | steps | last step ended |
| 43.931 | state | check after the steps: pass |
| 43.931 | state | Both switches run the RouterOS version under test. pass |
| 43.931 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 43.931 | state | Both switches run with spanning tree off. pass |
| 43.931 | state | Both bridges have the mlag-lacp-fallback of the deploy. pass |
| 43.931 | state | Every host bond hashes on layer-3-and-4 on both switches. pass |
| 43.931 | state | Both cables of every host are eligible in its LACP bond. pass |
| 43.931 | state | Both cables of every host collect and distribute. pass |
| 43.931 | streams | measurement ended; captures wait for final replies |
| 46.401 | stopped | captures and streams stopped |
| 46.441 | switch1 log | script,info networka primary-reboot end |
| 46.466 | switch2 log | script,info networka primary-reboot end |
| 46.467 | switch log | marker 'networka primary-reboot end' written on switch1, switch2 |
