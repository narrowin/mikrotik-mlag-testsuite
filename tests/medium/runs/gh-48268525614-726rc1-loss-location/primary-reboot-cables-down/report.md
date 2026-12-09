# FAIL — primary-reboot-cables-down

Reboot switch1 in its checked MLAG primary role with its cables down from its first missed SSH greeting, right after the reboot command returns, until the greeting returns. Measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

- Step Reboot switch1 with its cables down is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 3 at one ping every 100 ms | 0.207039 to 0.416026 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 3 at one ping every 100 ms | 0.208017 to 0.416035 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 3 at one ping every 100 ms | 0.208002 to 0.416016 s | pass |
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 0 s | 4 at one ping every 100 ms | 0.312025 to 0.520038 s | fail |
| Reboot recovery | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch1

Reboot switch1 with its cables down · pass

- Uptime before dispatch was 61 s. The switch reported 19 s at +22.2451 s.
- The switch stopped answering at +0.058399 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.107647 s. It answered again at +17.1526 s, and the cables were up by +17.2103 s.
- The connection that got the greeting was opened at +17.1399 s, made at +17.1403 s and got it at +17.1521 s, 0.0117942 s after it was made.
- Full lab state was pass at +22.9716 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at access-switch:eth2 · 38 of 38 delivered pings.
- host1-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at access-switch:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at host2:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at access-switch:eth1 · 39 of 39 delivered pings.
- host2-to-host1 replies at access-switch:eth2 · 39 of 39 delivered pings.
- host2-to-host1 replies at host2:eth2 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 requests at access-switch:eth1 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 requests at host2:eth1 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 replies at access-switch:eth1 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 39 samples, 4 unreachable, longest interval 5.00525 s.
- switch2 · 51 samples, 0 unreachable, longest interval 1.00059 s.
- access-switch · 51 samples, 0 unreachable, longest interval 1.00014 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: access-switch None at 8.820 s; first unreachable sample: switch1 at 8.820 s; traffic back: host1-to-host2 at 26.884 s, host2-to-host1 at 26.924 s, host1-via-switch1-to-host2 at 26.908 s, host1-via-switch2-to-host2 at 26.932 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, access-switch None, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.181 | 3.820 | 125 | 96 |
| switch1 | ether2 | -0.181 | 3.820 | 39 | 35 |
| switch1 | ether3 | -0.181 | 3.820 | 101 | 46 |
| switch1 | ether4 | -0.181 | 3.820 | 51 | 99 |
| switch1 | access-switch | -0.181 | 3.820 | 101 | 46 |
| switch1 | host2 | -0.181 | 3.820 | 51 | 99 |
| switch1 | lo | -0.181 | 3.820 | 1 | 1 |
| switch1 | mgmt | -0.181 | 3.820 | 127 | 95 |
| switch2 | ether1 | -0.180 | 3.820 | 70 | 65 |
| switch2 | ether2 | -0.180 | 3.820 | 38 | 41 |
| switch2 | ether3 | -0.180 | 3.820 | 58 | 130 |
| switch2 | ether4 | -0.180 | 3.820 | 134 | 51 |
| switch2 | access-switch | -0.180 | 3.820 | 58 | 130 |
| switch2 | host2 | -0.180 | 3.820 | 134 | 51 |
| switch2 | lo | -0.180 | 3.820 | 1 | 1 |
| switch2 | mgmt | -0.180 | 3.820 | 72 | 65 |
| access-switch | ether1 | -0.180 | 3.820 | 137 | 106 |
| access-switch | ether2 | -0.180 | 3.820 | 63 | 136 |
| access-switch | ether3 | -0.180 | 3.820 | 141 | 61 |
| access-switch | ether4 | -0.180 | 3.820 | 174 | 174 |
| access-switch | lo | -0.180 | 3.820 | 1 | 1 |
| access-switch | mgmt | -0.180 | 3.820 | 139 | 101 |
| access-switch | uplink | -0.180 | 3.820 | 204 | 197 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.820 | 7.820 | 30 | 27 |
| switch1 | ether2 | 3.820 | 7.820 | 11 | 11 |
| switch1 | ether3 | 3.820 | 7.820 | 120 | 44 |
| switch1 | ether4 | 3.820 | 7.820 | 44 | 119 |
| switch1 | access-switch | 3.820 | 7.820 | 120 | 44 |
| switch1 | host2 | 3.820 | 7.820 | 44 | 119 |
| switch1 | mgmt | 3.820 | 7.820 | 30 | 27 |
| switch2 | ether1 | 3.820 | 7.821 | 33 | 29 |
| switch2 | ether2 | 3.820 | 7.821 | 10 | 10 |
| switch2 | ether3 | 3.820 | 7.821 | 44 | 122 |
| switch2 | ether4 | 3.820 | 7.821 | 122 | 43 |
| switch2 | access-switch | 3.820 | 7.821 | 44 | 122 |
| switch2 | host2 | 3.820 | 7.821 | 122 | 43 |
| switch2 | mgmt | 3.820 | 7.821 | 33 | 28 |
| access-switch | ether1 | 3.820 | 7.820 | 31 | 30 |
| access-switch | ether2 | 3.820 | 7.820 | 44 | 122 |
| access-switch | ether3 | 3.820 | 7.820 | 122 | 44 |
| access-switch | ether4 | 3.820 | 7.820 | 158 | 160 |
| access-switch | mgmt | 3.820 | 7.820 | 30 | 28 |
| access-switch | uplink | 3.820 | 7.820 | 166 | 166 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.820 | 47.072 | 310 | 490 |
| switch1 | ether2 | 7.820 | 47.072 | 66 | 67 |
| switch1 | ether3 | 7.820 | 47.072 | 536 | 193 |
| switch1 | ether4 | 7.820 | 47.072 | 198 | 527 |
| switch1 | access-switch | 7.820 | 47.072 | 536 | 193 |
| switch1 | bridge | 7.820 | 47.072 | 2 | 0 |
| switch1 | host2 | 7.820 | 47.072 | 198 | 527 |
| switch1 | lo | 7.820 | 47.072 | 2 | 2 |
| switch1 | mgmt | 7.820 | 47.072 | 283 | 237 |
| switch2 | ether1 | 7.821 | 46.825 | 323 | 292 |
| switch2 | ether2 | 7.821 | 46.825 | 74 | 76 |
| switch2 | ether3 | 7.821 | 46.825 | 1004 | 1368 |
| switch2 | ether4 | 7.821 | 46.825 | 1364 | 1005 |
| switch2 | access-switch | 7.821 | 46.825 | 1004 | 1368 |
| switch2 | bridge | 7.821 | 46.825 | 4 | 0 |
| switch2 | host2 | 7.821 | 46.825 | 1364 | 1005 |
| switch2 | lo | 7.821 | 46.825 | 1 | 1 |
| switch2 | mgmt | 7.821 | 46.825 | 324 | 290 |
| access-switch | ether1 | 7.820 | 46.824 | 331 | 298 |
| access-switch | ether2 | 7.820 | 46.824 | 204 | 569 |
| access-switch | ether3 | 7.820 | 46.824 | 1367 | 1004 |
| access-switch | ether4 | 7.820 | 46.824 | 1509 | 1505 |
| access-switch | lo | 7.820 | 46.824 | 1 | 1 |
| access-switch | mgmt | 7.820 | 46.824 | 332 | 296 |
| access-switch | uplink | 7.820 | 46.824 | 1571 | 1573 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 47.072 | 50.073 | 24 | 23 |
| switch1 | ether2 | 47.072 | 50.073 | 8 | 8 |
| switch1 | ether3 | 47.072 | 50.073 | 89 | 31 |
| switch1 | ether4 | 47.072 | 50.073 | 31 | 88 |
| switch1 | access-switch | 47.072 | 50.073 | 89 | 31 |
| switch1 | host2 | 47.072 | 50.073 | 31 | 88 |
| switch1 | mgmt | 47.072 | 50.073 | 24 | 23 |
| switch2 | ether1 | 46.825 | 49.825 | 23 | 21 |
| switch2 | ether2 | 46.825 | 49.825 | 6 | 6 |
| switch2 | ether3 | 46.825 | 49.825 | 33 | 90 |
| switch2 | ether4 | 46.825 | 49.825 | 89 | 33 |
| switch2 | access-switch | 46.825 | 49.825 | 33 | 90 |
| switch2 | host2 | 46.825 | 49.825 | 89 | 33 |
| switch2 | mgmt | 46.825 | 49.825 | 23 | 21 |
| access-switch | ether1 | 46.824 | 49.824 | 24 | 24 |
| access-switch | ether2 | 46.824 | 49.824 | 32 | 90 |
| access-switch | ether3 | 46.824 | 49.824 | 91 | 33 |
| access-switch | ether4 | 46.824 | 49.824 | 117 | 117 |
| access-switch | mgmt | 46.824 | 49.824 | 24 | 24 |
| access-switch | uplink | 46.824 | 49.824 | 123 | 123 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 504 samples, 0 unreachable, longest interval 0.107743 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.079 | 4.126 | 128 | 47 |
| host2 | eth2 | -0.079 | 4.126 | 48 | 129 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 4.126 | 8.130 | 121 | 44 |
| host2 | eth2 | 4.126 | 8.130 | 43 | 122 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 8.130 | 47.179 | 557 | 214 |
| host2 | eth2 | 8.130 | 47.179 | 1005 | 1364 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 47.179 | 50.183 | 90 | 32 |
| host2 | eth2 | 47.179 | 50.183 | 33 | 92 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.588 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.058 | state | lab state before the test, try 1: fail |
| -0.827 | state | lab state before the test, try 2: pass |
| -0.797 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.754 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.719 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.718 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.182 | state | check before the steps: pass |
| -0.182 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.182 | state | All three switches run with spanning tree off. pass |
| -0.182 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.182 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.181 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.181 | state | watching host bonds on host2 |
| -0.181 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.180 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.180 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.179 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:85:bc:03 |
| -0.179 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:85:bc:03 |
| -0.067 | capture | started at access-switch:eth1 |
| -0.067 | capture | started at access-switch:eth2 |
| -0.067 | capture | started at host1:eth1 |
| -0.067 | capture | started at host1:via-switch1 |
| -0.067 | capture | started at host1:via-switch2 |
| -0.067 | capture | started at host2:bond0 |
| -0.067 | capture | started at host2:eth1 |
| -0.067 | capture | started at host2:eth2 |
| -0.013 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.010 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.007 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.005 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.141 | quiet window | clean |
| 4.141 | step | Baseline |
| 8.141 | step | Reboot switch1 with its cables down |
| 8.237 | reboot | dispatching the reboot to switch1 |
| 8.274 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.275 | switch2 log | bridge,warning "bridge" peer link down |
| 8.277 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.278 | switch1 log | bridge,warning "bridge" peer link down |
| 8.280 | reboot | switch1 command returned: accepted |
| 8.295 | reboot | switch1 stopped answering; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.332 | host2 eth1 | carrier yes → no; between 8.230 and 8.397 s |
| 8.335 | cable | switch1:eth2 set down |
| 8.335 | cable | switch1:eth2 down at both ends |
| 8.339 | cable | switch1:eth3 set down |
| 8.343 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 4 ms |
| 8.345 | cable | switch1:eth1 set down |
| 8.345 | cable | switch1:eth1 down at both ends |
| 8.381 | access-switch log | interface,info ether2 link down |
| 8.424 | switch2 log | interface,info ether2 link down |
| 8.432 | host2 eth1 | eligible yes → no; between 8.332 and 8.497 s |
| 8.532 | host2 eth2 | partner system 52:54:00:85:bc:03 → 52:54:00:93:72:03; between 8.432 and 8.597 s |
| 8.632 | host2 eth2 | aggregator 1 → 2; between 8.532 and 8.687 s |
| 8.820 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.821 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 23.823 | switch2 MLAG | mlag-state peer port not running, mlag-active-role — |
| 24.836 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 25.390 | reboot | switch1 answers again, greeting 0.0117942 s after its connection was made; setting its cables up |
| 25.434 | cable | switch1:eth3 set up |
| 25.438 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 3 ms |
| 25.445 | cable | switch1:eth1 set up |
| 25.446 | cable | switch1:eth1 up at both ends |
| 25.447 | cable | switch1:eth2 set up |
| 25.447 | cable | switch1:eth2 up at both ends |
| 25.449 | host2 eth1 | carrier no → yes, partner system 52:54:00:85:bc:03 → 00:00:00:00:00:00; between 25.349 and 25.514 s |
| 25.546 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 26.388 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 26.428 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 26.437 | switch1 log | interface,info access-switch link up |
| 26.444 | switch1 log | interface,info host2 link up |
| 26.547 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 26.547 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 26.620 | host1-via-switch2-to-host2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 4, access-switch:eth2 4 of 4, host2:eth1 0 of 4, host2:eth2 0 of 4 |
| 26.650 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:85:bc:03; between 26.550 and 26.705 s |
| 26.677 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.207 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 26.700 | host1-via-switch1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 26.716 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 0 of 3, host2:eth1 0 of 3, host2:eth2 3 of 3 |
| 26.751 | host2 eth2 | eligible yes → no, partner system 52:54:00:93:72:03 → 52:54:00:85:bc:03; between 26.650 and 26.805 s |
| 26.823 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 26.851 | host2 eth2 | aggregator 2 → 1; between 26.750 and 26.905 s |
| 27.051 | host2 eth2 | eligible no → yes; between 26.950 and 27.096 s |
| 27.070 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 28.953 | host2 eth1 | eligible no → yes; between 28.852 and 29.007 s |
| 31.209 | recovery | full lab state after reboot of switch1: pass |
| 47.209 | step | Reboot recovery |
| 50.210 | state | MLAG-state sampling stopped |
| 50.237 | state | host-bond sampling stopped |
| 50.237 | steps | last step ended |
| 51.370 | state | check after the steps: pass |
| 51.370 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 51.370 | state | All three switches run with spanning tree off. pass |
| 51.370 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 51.370 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 51.370 | streams | measurement ended; captures wait for final replies |
| 51.881 | stopped | captures and streams stopped |
| 51.909 | access-switch log | script,info networka primary-reboot-cables-down end |
| 51.946 | switch1 log | script,info networka primary-reboot-cables-down end |
| 51.985 | switch2 log | script,info networka primary-reboot-cables-down end |
| 51.990 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
