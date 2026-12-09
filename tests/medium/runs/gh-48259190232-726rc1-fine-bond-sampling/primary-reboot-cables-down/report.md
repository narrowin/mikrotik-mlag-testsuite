# PASS — primary-reboot-cables-down

Reboot switch1 in its checked MLAG primary role with its cables down from its first missed SSH greeting, right after the reboot command returns, until the greeting returns. Measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208037 s | pass |
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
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

- Uptime before dispatch was 57 s. The switch reported 10 s at +13.3416 s.
- The switch stopped answering at +0.0547708 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.11353 s. It answered again at +8.23745 s, and the cables were up by +8.29749 s.
- The connection that got the greeting was opened at +4.12011 s, made at +8.22614 s and got it at +8.23712 s, 0.0109808 s after it was made.
- Full lab state was pass at +19.8609 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at access-switch:eth1 · 39 of 39 delivered pings.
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

- switch1 · 43 samples, 2 unreachable, longest interval 5.00453 s.
- switch2 · 48 samples, 0 unreachable, longest interval 1.00014 s.
- access-switch · 48 samples, 0 unreachable, longest interval 1.00018 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.737 s; first unreachable sample: switch1 at 8.736 s; traffic back: host1-to-host2 no outage, host2-to-host1 no outage, host1-via-switch1-to-host2 at 25.871 s, host1-via-switch2-to-host2 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.264 | 3.736 | 71 | 61 |
| switch1 | ether2 | -0.264 | 3.736 | 28 | 28 |
| switch1 | ether3 | -0.264 | 3.736 | 127 | 51 |
| switch1 | ether4 | -0.264 | 3.736 | 55 | 120 |
| switch1 | access-switch | -0.264 | 3.736 | 127 | 51 |
| switch1 | host2 | -0.264 | 3.736 | 55 | 120 |
| switch1 | lo | -0.264 | 3.736 | 1 | 1 |
| switch1 | mgmt | -0.264 | 3.736 | 73 | 61 |
| switch2 | ether1 | -0.264 | 3.736 | 71 | 63 |
| switch2 | ether2 | -0.264 | 3.736 | 28 | 28 |
| switch2 | ether3 | -0.264 | 3.736 | 55 | 126 |
| switch2 | ether4 | -0.264 | 3.736 | 130 | 48 |
| switch2 | access-switch | -0.264 | 3.736 | 55 | 126 |
| switch2 | host2 | -0.264 | 3.736 | 130 | 48 |
| switch2 | lo | -0.264 | 3.736 | 1 | 1 |
| switch2 | mgmt | -0.264 | 3.736 | 73 | 64 |
| access-switch | ether1 | -0.264 | 3.737 | 69 | 63 |
| access-switch | ether2 | -0.264 | 3.737 | 51 | 127 |
| access-switch | ether3 | -0.264 | 3.737 | 126 | 54 |
| access-switch | ether4 | -0.264 | 3.737 | 166 | 155 |
| access-switch | lo | -0.264 | 3.737 | 1 | 1 |
| access-switch | mgmt | -0.264 | 3.737 | 71 | 64 |
| access-switch | uplink | -0.264 | 3.737 | 177 | 181 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.736 | 7.736 | 34 | 28 |
| switch1 | ether2 | 3.736 | 7.736 | 10 | 10 |
| switch1 | ether3 | 3.736 | 7.736 | 121 | 43 |
| switch1 | ether4 | 3.736 | 7.736 | 43 | 120 |
| switch1 | access-switch | 3.736 | 7.736 | 121 | 43 |
| switch1 | host2 | 3.736 | 7.736 | 43 | 120 |
| switch1 | mgmt | 3.736 | 7.736 | 34 | 28 |
| switch2 | ether1 | 3.736 | 7.737 | 35 | 29 |
| switch2 | ether2 | 3.736 | 7.737 | 10 | 10 |
| switch2 | ether3 | 3.736 | 7.737 | 44 | 120 |
| switch2 | ether4 | 3.736 | 7.737 | 120 | 43 |
| switch2 | access-switch | 3.736 | 7.737 | 44 | 120 |
| switch2 | host2 | 3.736 | 7.737 | 120 | 43 |
| switch2 | mgmt | 3.736 | 7.737 | 35 | 29 |
| access-switch | ether1 | 3.737 | 7.737 | 30 | 28 |
| access-switch | ether2 | 3.737 | 7.737 | 43 | 121 |
| access-switch | ether3 | 3.737 | 7.737 | 120 | 44 |
| access-switch | ether4 | 3.737 | 7.737 | 155 | 157 |
| access-switch | mgmt | 3.737 | 7.737 | 30 | 28 |
| access-switch | uplink | 3.737 | 7.737 | 163 | 165 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.736 | 43.970 | 378 | 325 |
| switch1 | ether2 | 7.736 | 43.970 | 73 | 76 |
| switch1 | ether3 | 7.736 | 43.970 | 531 | 201 |
| switch1 | ether4 | 7.736 | 43.970 | 199 | 530 |
| switch1 | access-switch | 7.736 | 43.970 | 531 | 201 |
| switch1 | bridge | 7.736 | 43.970 | 9 | 0 |
| switch1 | host2 | 7.736 | 43.970 | 199 | 530 |
| switch1 | lo | 7.736 | 43.970 | 1 | 1 |
| switch1 | mgmt | 7.736 | 43.970 | 348 | 295 |
| switch2 | ether1 | 7.737 | 43.739 | 321 | 299 |
| switch2 | ether2 | 7.737 | 43.739 | 81 | 81 |
| switch2 | ether3 | 7.737 | 43.739 | 894 | 1248 |
| switch2 | ether4 | 7.737 | 43.739 | 1253 | 889 |
| switch2 | access-switch | 7.737 | 43.739 | 894 | 1248 |
| switch2 | bridge | 7.737 | 43.739 | 4 | 0 |
| switch2 | host2 | 7.737 | 43.739 | 1253 | 889 |
| switch2 | lo | 7.737 | 43.739 | 1 | 1 |
| switch2 | mgmt | 7.737 | 43.739 | 323 | 297 |
| access-switch | ether1 | 7.737 | 43.740 | 318 | 289 |
| access-switch | ether2 | 7.737 | 43.740 | 212 | 564 |
| access-switch | ether3 | 7.737 | 43.740 | 1248 | 894 |
| access-switch | ether4 | 7.737 | 43.740 | 1400 | 1390 |
| access-switch | lo | 7.737 | 43.740 | 1 | 1 |
| access-switch | mgmt | 7.737 | 43.740 | 319 | 286 |
| access-switch | uplink | 7.737 | 43.740 | 1460 | 1458 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 43.970 | 46.970 | 24 | 24 |
| switch1 | ether2 | 43.970 | 46.970 | 11 | 6 |
| switch1 | ether3 | 43.970 | 46.970 | 94 | 32 |
| switch1 | ether4 | 43.970 | 46.970 | 36 | 90 |
| switch1 | access-switch | 43.970 | 46.970 | 94 | 32 |
| switch1 | host2 | 43.970 | 46.970 | 36 | 90 |
| switch1 | lo | 43.970 | 46.970 | 1 | 1 |
| switch1 | mgmt | 43.970 | 46.970 | 26 | 26 |
| switch2 | ether1 | 43.739 | 46.740 | 24 | 23 |
| switch2 | ether2 | 43.739 | 46.740 | 6 | 11 |
| switch2 | ether3 | 43.739 | 46.740 | 34 | 92 |
| switch2 | ether4 | 43.739 | 46.740 | 92 | 34 |
| switch2 | access-switch | 43.739 | 46.740 | 34 | 92 |
| switch2 | host2 | 43.739 | 46.740 | 92 | 34 |
| switch2 | mgmt | 43.739 | 46.740 | 24 | 23 |
| access-switch | ether1 | 43.740 | 46.740 | 24 | 19 |
| access-switch | ether2 | 43.740 | 46.740 | 31 | 95 |
| access-switch | ether3 | 43.740 | 46.740 | 92 | 34 |
| access-switch | ether4 | 43.740 | 46.740 | 122 | 118 |
| access-switch | mgmt | 43.740 | 46.740 | 24 | 19 |
| access-switch | uplink | 43.740 | 46.740 | 123 | 129 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 472 samples, 0 unreachable, longest interval 0.288812 s.
- host2 · 473 samples, 0 unreachable, longest interval 0.128838 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.062 | 4.041 | 125 | 54 |
| host2 | eth2 | -0.062 | 4.041 | 47 | 129 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 4.041 | 8.045 | 123 | 45 |
| host2 | eth2 | 4.041 | 8.045 | 43 | 123 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 8.045 | 44.065 | 558 | 213 |
| host2 | eth2 | 8.045 | 44.065 | 890 | 1253 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 44.065 | 47.067 | 90 | 37 |
| host2 | eth2 | 44.065 | 47.067 | 34 | 92 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.697 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.149 | state | lab state before the test, try 1: fail |
| -0.918 | state | lab state before the test, try 2: pass |
| -0.879 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.844 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.809 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.800 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.265 | state | check before the steps: pass |
| -0.265 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.265 | state | All three switches run with spanning tree off. pass |
| -0.265 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.265 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.265 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.265 | state | watching host bonds on host1, host2 |
| -0.264 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.264 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.264 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.263 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.262 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:09:22:03 |
| -0.262 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:09:22:03 |
| -0.145 | capture | started at access-switch:eth2 |
| -0.145 | capture | started at host1:eth1 |
| -0.095 | capture | started at access-switch:eth1 |
| -0.095 | capture | started at host1:via-switch1 |
| -0.095 | capture | started at host1:via-switch2 |
| -0.095 | capture | started at host2:bond0 |
| -0.095 | capture | started at host2:eth1 |
| -0.095 | capture | started at host2:eth2 |
| -0.041 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.037 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.034 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.031 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.127 | quiet window | clean |
| 4.127 | step | Baseline |
| 8.127 | step | Reboot switch1 with its cables down |
| 8.229 | reboot | dispatching the reboot to switch1 |
| 8.263 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.264 | switch2 log | bridge,warning "bridge" peer link down |
| 8.265 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.266 | switch1 log | bridge,warning "bridge" peer link down |
| 8.272 | reboot | switch1 command returned: accepted |
| 8.284 | reboot | switch1 stopped answering; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.335 | cable | switch1:eth3 set down |
| 8.340 | cable | switch1:eth1 set down |
| 8.341 | cable | switch1:eth1 down at both ends |
| 8.341 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 6 ms |
| 8.342 | cable | switch1:eth2 set down |
| 8.343 | cable | switch1:eth2 down at both ends |
| 8.346 | host2 eth1 | carrier yes → no; between 8.246 and 8.395 s |
| 8.446 | host2 eth1 | eligible yes → no; between 8.346 and 8.496 s |
| 8.546 | host2 eth2 | partner system 52:54:00:09:22:03 → 52:54:00:07:ba:03; between 8.446 and 8.600 s |
| 8.646 | host2 eth2 | aggregator 2 → 1; between 8.546 and 8.700 s |
| 8.736 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.737 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.773 | switch2 log | interface,info ether2 link down |
| 8.843 | access-switch log | interface,info ether2 link down |
| 14.741 | switch1 MLAG | mlag-state peer port not running, mlag-active-role — |
| 16.466 | reboot | switch1 answers again, greeting 0.0109808 s after its connection was made; setting its cables up |
| 16.514 | cable | switch1:eth3 set up |
| 16.518 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 4 ms |
| 16.522 | cable | switch1:eth2 set up |
| 16.522 | cable | switch1:eth2 up at both ends |
| 16.526 | cable | switch1:eth1 set up |
| 16.526 | cable | switch1:eth1 up at both ends |
| 16.552 | host2 eth1 | carrier no → yes, partner system 52:54:00:09:22:03 → 00:00:00:00:00:00; between 16.452 and 16.606 s |
| 16.772 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 16.843 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 17.346 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 17.968 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 22.339 | recovery | full lab state after reboot of switch1: fail |
| 22.352 | switch1 log | bridge,warning "bridge" peer link down |
| 23.369 | switch1 log | interface,info access-switch link up |
| 23.377 | switch1 log | interface,info host2 link up |
| 23.393 | host2 eth2 | partner system 52:54:00:07:ba:03 → 52:54:00:09:22:03; between 23.293 and 23.457 s |
| 23.593 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:09:22:03; between 23.493 and 23.657 s |
| 23.738 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.968 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.373 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 24.373 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 25.871 | host1-via-switch1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 25.895 | host2 eth1 | eligible no → yes; between 25.795 and 25.944 s |
| 28.090 | recovery | full lab state after reboot of switch1: pass |
| 44.090 | step | Reboot recovery |
| 47.091 | state | MLAG-state sampling stopped |
| 47.132 | state | host-bond sampling stopped |
| 47.132 | steps | last step ended |
| 48.252 | state | check after the steps: pass |
| 48.252 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 48.252 | state | All three switches run with spanning tree off. pass |
| 48.252 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 48.252 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 48.253 | streams | measurement ended; captures wait for final replies |
| 48.765 | stopped | captures and streams stopped |
| 48.797 | access-switch log | script,info networka primary-reboot-cables-down end |
| 48.828 | switch1 log | script,info networka primary-reboot-cables-down end |
| 48.871 | switch2 log | script,info networka primary-reboot-cables-down end |
| 48.873 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
