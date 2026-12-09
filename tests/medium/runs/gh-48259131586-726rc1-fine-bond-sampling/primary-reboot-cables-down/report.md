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
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208017 s | pass |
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

- Uptime before dispatch was 57 s. The switch reported 10 s at +13.1656 s.
- The switch stopped answering at +0.0554559 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.113894 s. It answered again at +8.06041 s, and the cables were up by +8.11635 s.
- The connection that got the greeting was opened at +3.9208 s, made at +8.04924 s and got it at +8.06001 s, 0.0107759 s after it was made.
- Full lab state was pass at +19.7125 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at access-switch:eth2 · 38 of 38 delivered pings.
- host1-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at access-switch:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at host2:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at access-switch:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at access-switch:eth2 · 38 of 38 delivered pings.
- host2-to-host1 replies at host2:eth2 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 requests at access-switch:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 requests at host2:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 replies at access-switch:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 requests at access-switch:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 replies at access-switch:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 replies at host2:eth2 · 38 of 38 delivered pings.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 42 samples, 2 unreachable, longest interval 5.00432 s.
- switch2 · 48 samples, 0 unreachable, longest interval 1.00032 s.
- access-switch · 48 samples, 0 unreachable, longest interval 1.00047 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.807 s; first unreachable sample: switch1 at 8.806 s; traffic back: host1-to-host2 no outage, host2-to-host1 no outage, host1-via-switch1-to-host2 at 25.774 s, host1-via-switch2-to-host2 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.194 | 3.806 | 69 | 60 |
| switch1 | ether2 | -0.194 | 3.806 | 31 | 31 |
| switch1 | ether3 | -0.194 | 3.806 | 125 | 52 |
| switch1 | ether4 | -0.194 | 3.806 | 56 | 122 |
| switch1 | access-switch | -0.194 | 3.806 | 125 | 52 |
| switch1 | host2 | -0.194 | 3.806 | 56 | 122 |
| switch1 | lo | -0.194 | 3.806 | 1 | 1 |
| switch1 | mgmt | -0.194 | 3.806 | 71 | 61 |
| switch2 | ether1 | -0.194 | 3.806 | 70 | 61 |
| switch2 | ether2 | -0.194 | 3.806 | 31 | 31 |
| switch2 | ether3 | -0.194 | 3.806 | 52 | 127 |
| switch2 | ether4 | -0.194 | 3.806 | 131 | 49 |
| switch2 | access-switch | -0.194 | 3.806 | 52 | 127 |
| switch2 | host2 | -0.194 | 3.806 | 131 | 49 |
| switch2 | lo | -0.194 | 3.806 | 1 | 1 |
| switch2 | mgmt | -0.194 | 3.806 | 74 | 62 |
| access-switch | ether1 | -0.194 | 3.807 | 64 | 57 |
| access-switch | ether2 | -0.194 | 3.807 | 54 | 127 |
| access-switch | ether3 | -0.194 | 3.807 | 129 | 53 |
| access-switch | ether4 | -0.194 | 3.807 | 165 | 157 |
| access-switch | lo | -0.194 | 3.807 | 1 | 1 |
| access-switch | mgmt | -0.194 | 3.807 | 66 | 58 |
| access-switch | uplink | -0.194 | 3.807 | 183 | 180 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.806 | 7.806 | 33 | 28 |
| switch1 | ether2 | 3.806 | 7.806 | 12 | 12 |
| switch1 | ether3 | 3.806 | 7.806 | 122 | 44 |
| switch1 | ether4 | 3.806 | 7.806 | 44 | 122 |
| switch1 | access-switch | 3.806 | 7.806 | 122 | 44 |
| switch1 | host2 | 3.806 | 7.806 | 44 | 122 |
| switch1 | mgmt | 3.806 | 7.806 | 33 | 28 |
| switch2 | ether1 | 3.806 | 7.807 | 34 | 30 |
| switch2 | ether2 | 3.806 | 7.807 | 12 | 12 |
| switch2 | ether3 | 3.806 | 7.807 | 43 | 123 |
| switch2 | ether4 | 3.806 | 7.807 | 123 | 43 |
| switch2 | access-switch | 3.806 | 7.807 | 43 | 123 |
| switch2 | host2 | 3.806 | 7.807 | 123 | 43 |
| switch2 | mgmt | 3.806 | 7.807 | 32 | 29 |
| access-switch | ether1 | 3.807 | 7.808 | 35 | 35 |
| access-switch | ether2 | 3.807 | 7.808 | 44 | 122 |
| access-switch | ether3 | 3.807 | 7.808 | 123 | 43 |
| access-switch | ether4 | 3.807 | 7.808 | 159 | 161 |
| access-switch | mgmt | 3.807 | 7.808 | 35 | 34 |
| access-switch | uplink | 3.807 | 7.808 | 167 | 165 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.806 | 43.028 | 357 | 297 |
| switch1 | ether2 | 7.806 | 43.028 | 66 | 70 |
| switch1 | ether3 | 7.806 | 43.028 | 501 | 189 |
| switch1 | ether4 | 7.806 | 43.028 | 187 | 501 |
| switch1 | access-switch | 7.806 | 43.028 | 501 | 189 |
| switch1 | bridge | 7.806 | 43.028 | 9 | 0 |
| switch1 | host2 | 7.806 | 43.028 | 187 | 501 |
| switch1 | lo | 7.806 | 43.028 | 1 | 1 |
| switch1 | mgmt | 7.806 | 43.028 | 328 | 270 |
| switch2 | ether1 | 7.807 | 43.810 | 320 | 287 |
| switch2 | ether2 | 7.807 | 43.810 | 79 | 78 |
| switch2 | ether3 | 7.807 | 43.810 | 890 | 1247 |
| switch2 | ether4 | 7.807 | 43.810 | 1252 | 887 |
| switch2 | access-switch | 7.807 | 43.810 | 890 | 1247 |
| switch2 | bridge | 7.807 | 43.810 | 4 | 0 |
| switch2 | host2 | 7.807 | 43.810 | 1252 | 887 |
| switch2 | lo | 7.807 | 43.810 | 1 | 1 |
| switch2 | mgmt | 7.807 | 43.810 | 322 | 286 |
| access-switch | ether1 | 7.808 | 43.811 | 319 | 287 |
| access-switch | ether2 | 7.808 | 43.811 | 211 | 567 |
| access-switch | ether3 | 7.808 | 43.811 | 1247 | 890 |
| access-switch | ether4 | 7.808 | 43.811 | 1397 | 1389 |
| access-switch | lo | 7.808 | 43.811 | 1 | 1 |
| access-switch | mgmt | 7.808 | 43.811 | 320 | 285 |
| access-switch | uplink | 7.808 | 43.811 | 1458 | 1457 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 43.028 | 46.028 | 24 | 23 |
| switch1 | ether2 | 43.028 | 46.028 | 13 | 8 |
| switch1 | ether3 | 43.028 | 46.028 | 95 | 32 |
| switch1 | ether4 | 43.028 | 46.028 | 36 | 88 |
| switch1 | access-switch | 43.028 | 46.028 | 95 | 32 |
| switch1 | host2 | 43.028 | 46.028 | 36 | 88 |
| switch1 | lo | 43.028 | 46.028 | 1 | 1 |
| switch1 | mgmt | 43.028 | 46.028 | 26 | 25 |
| switch2 | ether1 | 43.810 | 46.810 | 23 | 22 |
| switch2 | ether2 | 43.810 | 46.810 | 6 | 11 |
| switch2 | ether3 | 43.810 | 46.810 | 32 | 90 |
| switch2 | ether4 | 43.810 | 46.810 | 90 | 32 |
| switch2 | access-switch | 43.810 | 46.810 | 32 | 90 |
| switch2 | host2 | 43.810 | 46.810 | 90 | 32 |
| switch2 | mgmt | 43.810 | 46.810 | 23 | 22 |
| access-switch | ether1 | 43.811 | 46.811 | 29 | 25 |
| access-switch | ether2 | 43.811 | 46.811 | 33 | 96 |
| access-switch | ether3 | 43.811 | 46.811 | 90 | 32 |
| access-switch | ether4 | 43.811 | 46.811 | 121 | 117 |
| access-switch | mgmt | 43.811 | 46.811 | 29 | 25 |
| access-switch | uplink | 43.811 | 46.811 | 123 | 128 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 470 samples, 0 unreachable, longest interval 0.274385 s.
- host2 · 471 samples, 0 unreachable, longest interval 0.129168 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.090 | 4.115 | 128 | 52 |
| host2 | eth2 | -0.090 | 4.115 | 48 | 134 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 4.115 | 8.119 | 120 | 44 |
| host2 | eth2 | 4.115 | 8.119 | 43 | 121 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 8.119 | 43.968 | 557 | 211 |
| host2 | eth2 | 8.119 | 43.968 | 885 | 1248 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 43.968 | 46.970 | 91 | 38 |
| host2 | eth2 | 43.968 | 46.970 | 32 | 90 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.626 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.102 | state | lab state before the test, try 1: fail |
| -0.862 | state | lab state before the test, try 2: pass |
| -0.826 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.795 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.760 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.751 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.195 | state | check before the steps: pass |
| -0.195 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.195 | state | All three switches run with spanning tree off. pass |
| -0.195 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.195 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.195 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.195 | state | watching host bonds on host1, host2 |
| -0.194 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.194 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.194 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.193 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.190 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:28:0c:03 |
| -0.190 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:28:0c:03 |
| -0.074 | capture | started at access-switch:eth1 |
| -0.074 | capture | started at access-switch:eth2 |
| -0.074 | capture | started at host1:eth1 |
| -0.073 | capture | started at host1:via-switch1 |
| -0.073 | capture | started at host1:via-switch2 |
| -0.073 | capture | started at host2:bond0 |
| -0.073 | capture | started at host2:eth1 |
| -0.073 | capture | started at host2:eth2 |
| -0.019 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.016 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.012 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.009 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.179 | quiet window | clean |
| 4.179 | step | Baseline |
| 8.179 | step | Reboot switch1 with its cables down |
| 8.277 | reboot | dispatching the reboot to switch1 |
| 8.315 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.316 | switch2 log | bridge,warning "bridge" peer link down |
| 8.317 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.318 | switch1 log | bridge,warning "bridge" peer link down |
| 8.320 | reboot | switch1 command returned: accepted |
| 8.332 | reboot | switch1 stopped answering; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.379 | cable | switch1:eth3 set down |
| 8.388 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 8 ms |
| 8.390 | cable | switch1:eth1 set down |
| 8.390 | cable | switch1:eth1 down at both ends |
| 8.391 | cable | switch1:eth2 set down |
| 8.391 | cable | switch1:eth2 down at both ends |
| 8.419 | host2 eth1 | carrier yes → no; between 8.319 and 8.483 s |
| 8.519 | host2 eth1 | eligible yes → no; between 8.419 and 8.583 s |
| 8.519 | host2 eth2 | partner system 52:54:00:28:0c:03 → 52:54:00:bf:82:03; between 8.419 and 8.583 s |
| 8.619 | host2 eth2 | aggregator 1 → 2; between 8.519 and 8.684 s |
| 8.663 | access-switch log | interface,info ether2 link down |
| 8.806 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.807 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.834 | switch2 log | interface,info ether2 link down |
| 14.811 | switch1 MLAG | mlag-state peer port not running, mlag-active-role — |
| 16.337 | reboot | switch1 answers again, greeting 0.0107759 s after its connection was made; setting its cables up |
| 16.386 | cable | switch1:eth1 set up |
| 16.386 | cable | switch1:eth1 up at both ends |
| 16.387 | cable | switch1:eth3 set up |
| 16.392 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 5 ms |
| 16.393 | cable | switch1:eth2 set up |
| 16.393 | cable | switch1:eth2 up at both ends |
| 16.426 | host2 eth1 | carrier no → yes, partner system 52:54:00:28:0c:03 → 00:00:00:00:00:00; between 16.326 and 16.491 s |
| 16.673 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 16.832 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 17.245 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 18.026 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 22.225 | recovery | full lab state after reboot of switch1: fail |
| 22.241 | switch1 log | bridge,warning "bridge" peer link down |
| 23.318 | switch1 log | interface,info access-switch link up |
| 23.325 | switch1 log | interface,info host2 link up |
| 23.390 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:28:0c:03; between 23.290 and 23.439 s |
| 23.390 | host2 eth2 | partner system 52:54:00:bf:82:03 → 52:54:00:28:0c:03; between 23.290 and 23.439 s |
| 23.490 | host2 eth1 | aggregator 1 → 2; between 23.390 and 23.544 s |
| 23.808 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.027 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.261 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 24.261 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 25.774 | host1-via-switch1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 25.792 | host2 eth1 | eligible no → yes; between 25.692 and 25.856 s |
| 27.989 | recovery | full lab state after reboot of switch1: pass |
| 43.990 | step | Reboot recovery |
| 46.990 | state | MLAG-state sampling stopped |
| 47.025 | state | host-bond sampling stopped |
| 47.025 | steps | last step ended |
| 48.161 | state | check after the steps: pass |
| 48.161 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 48.161 | state | All three switches run with spanning tree off. pass |
| 48.161 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 48.161 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 48.162 | streams | measurement ended; captures wait for final replies |
| 48.674 | stopped | captures and streams stopped |
| 48.711 | access-switch log | script,info networka primary-reboot-cables-down end |
| 48.757 | switch1 log | script,info networka primary-reboot-cables-down end |
| 48.787 | switch2 log | script,info networka primary-reboot-cables-down end |
| 48.788 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
