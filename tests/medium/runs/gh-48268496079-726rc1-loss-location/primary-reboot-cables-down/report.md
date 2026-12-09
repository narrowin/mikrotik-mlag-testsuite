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
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208025 s | pass |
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

- Uptime before dispatch was 58 s. The switch reported 10 s at +13.2921 s.
- The switch stopped answering at +0.0468863 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.112411 s. It answered again at +8.20167 s, and the cables were up by +8.26307 s.
- The connection that got the greeting was opened at +6.12293 s, made at +8.19007 s and got it at +8.20118 s, 0.0111168 s after it was made.
- Full lab state was pass at +19.7813 s, against a 60 s limit.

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

- switch1 · 43 samples, 2 unreachable, longest interval 5.0047 s.
- switch2 · 48 samples, 0 unreachable, longest interval 1.00016 s.
- access-switch · 48 samples, 0 unreachable, longest interval 1.00018 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.765 s; first unreachable sample: switch1 at 8.767 s; traffic back: host1-to-host2 no outage, host2-to-host1 no outage, host1-via-switch1-to-host2 at 25.854 s, host1-via-switch2-to-host2 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch2 connected, access-switch None, switch1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.235 | 3.766 | 71 | 63 |
| switch1 | ether2 | -0.235 | 3.766 | 29 | 29 |
| switch1 | ether3 | -0.235 | 3.766 | 129 | 51 |
| switch1 | ether4 | -0.235 | 3.766 | 55 | 121 |
| switch1 | access-switch | -0.235 | 3.766 | 129 | 51 |
| switch1 | host2 | -0.235 | 3.766 | 55 | 121 |
| switch1 | lo | -0.235 | 3.766 | 1 | 1 |
| switch1 | mgmt | -0.235 | 3.766 | 73 | 65 |
| switch2 | ether1 | -0.236 | 3.765 | 72 | 64 |
| switch2 | ether2 | -0.236 | 3.765 | 29 | 29 |
| switch2 | ether3 | -0.236 | 3.765 | 51 | 125 |
| switch2 | ether4 | -0.236 | 3.765 | 130 | 47 |
| switch2 | access-switch | -0.236 | 3.765 | 51 | 125 |
| switch2 | host2 | -0.236 | 3.765 | 130 | 47 |
| switch2 | lo | -0.236 | 3.765 | 1 | 1 |
| switch2 | mgmt | -0.236 | 3.765 | 74 | 66 |
| access-switch | ether1 | -0.235 | 3.765 | 64 | 53 |
| access-switch | ether2 | -0.235 | 3.765 | 52 | 130 |
| access-switch | ether3 | -0.235 | 3.765 | 127 | 52 |
| access-switch | ether4 | -0.235 | 3.765 | 166 | 155 |
| access-switch | lo | -0.235 | 3.765 | 1 | 1 |
| access-switch | mgmt | -0.235 | 3.765 | 66 | 55 |
| access-switch | uplink | -0.235 | 3.765 | 179 | 182 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.766 | 7.767 | 34 | 27 |
| switch1 | ether2 | 3.766 | 7.767 | 10 | 10 |
| switch1 | ether3 | 3.766 | 7.767 | 121 | 44 |
| switch1 | ether4 | 3.766 | 7.767 | 44 | 122 |
| switch1 | access-switch | 3.766 | 7.767 | 121 | 44 |
| switch1 | host2 | 3.766 | 7.767 | 44 | 122 |
| switch1 | mgmt | 3.766 | 7.767 | 34 | 26 |
| switch2 | ether1 | 3.765 | 7.765 | 34 | 27 |
| switch2 | ether2 | 3.765 | 7.765 | 10 | 10 |
| switch2 | ether3 | 3.765 | 7.765 | 43 | 121 |
| switch2 | ether4 | 3.765 | 7.765 | 121 | 43 |
| switch2 | access-switch | 3.765 | 7.765 | 43 | 121 |
| switch2 | host2 | 3.765 | 7.765 | 121 | 43 |
| switch2 | mgmt | 3.765 | 7.765 | 34 | 27 |
| access-switch | ether1 | 3.765 | 7.766 | 30 | 27 |
| access-switch | ether2 | 3.765 | 7.766 | 43 | 119 |
| access-switch | ether3 | 3.765 | 7.766 | 120 | 43 |
| access-switch | ether4 | 3.765 | 7.766 | 155 | 157 |
| access-switch | mgmt | 3.765 | 7.766 | 30 | 26 |
| access-switch | uplink | 3.765 | 7.766 | 163 | 162 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.767 | 44.042 | 382 | 320 |
| switch1 | ether2 | 7.767 | 44.042 | 73 | 76 |
| switch1 | ether3 | 7.767 | 44.042 | 532 | 202 |
| switch1 | ether4 | 7.767 | 44.042 | 199 | 532 |
| switch1 | access-switch | 7.767 | 44.042 | 532 | 202 |
| switch1 | bridge | 7.767 | 44.042 | 9 | 0 |
| switch1 | host2 | 7.767 | 44.042 | 199 | 532 |
| switch1 | lo | 7.767 | 44.042 | 1 | 1 |
| switch1 | mgmt | 7.767 | 44.042 | 351 | 289 |
| switch2 | ether1 | 7.765 | 43.769 | 324 | 291 |
| switch2 | ether2 | 7.765 | 43.769 | 81 | 81 |
| switch2 | ether3 | 7.765 | 43.769 | 895 | 1250 |
| switch2 | ether4 | 7.765 | 43.769 | 1256 | 890 |
| switch2 | access-switch | 7.765 | 43.769 | 895 | 1250 |
| switch2 | bridge | 7.765 | 43.769 | 4 | 0 |
| switch2 | host2 | 7.765 | 43.769 | 1256 | 890 |
| switch2 | lo | 7.765 | 43.769 | 1 | 1 |
| switch2 | mgmt | 7.765 | 43.769 | 326 | 289 |
| access-switch | ether1 | 7.766 | 43.769 | 314 | 282 |
| access-switch | ether2 | 7.766 | 43.769 | 213 | 566 |
| access-switch | ether3 | 7.766 | 43.769 | 1250 | 895 |
| access-switch | ether4 | 7.766 | 43.769 | 1403 | 1393 |
| access-switch | lo | 7.766 | 43.769 | 1 | 1 |
| access-switch | mgmt | 7.766 | 43.769 | 316 | 281 |
| access-switch | uplink | 7.766 | 43.769 | 1463 | 1461 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 44.042 | 47.042 | 22 | 22 |
| switch1 | ether2 | 44.042 | 47.042 | 11 | 6 |
| switch1 | ether3 | 44.042 | 47.042 | 93 | 31 |
| switch1 | ether4 | 44.042 | 47.042 | 36 | 88 |
| switch1 | access-switch | 44.042 | 47.042 | 93 | 31 |
| switch1 | host2 | 44.042 | 47.042 | 36 | 88 |
| switch1 | lo | 44.042 | 47.042 | 1 | 1 |
| switch1 | mgmt | 44.042 | 47.042 | 24 | 24 |
| switch2 | ether1 | 43.769 | 46.769 | 21 | 18 |
| switch2 | ether2 | 43.769 | 46.769 | 6 | 11 |
| switch2 | ether3 | 43.769 | 46.769 | 33 | 90 |
| switch2 | ether4 | 43.769 | 46.769 | 90 | 33 |
| switch2 | access-switch | 43.769 | 46.769 | 33 | 90 |
| switch2 | host2 | 43.769 | 46.769 | 90 | 33 |
| switch2 | mgmt | 43.769 | 46.769 | 21 | 18 |
| access-switch | ether1 | 43.769 | 46.769 | 29 | 22 |
| access-switch | ether2 | 43.769 | 46.769 | 32 | 95 |
| access-switch | ether3 | 43.769 | 46.769 | 91 | 33 |
| access-switch | ether4 | 43.769 | 46.769 | 121 | 117 |
| access-switch | mgmt | 43.769 | 46.769 | 29 | 22 |
| access-switch | uplink | 43.769 | 46.769 | 123 | 128 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 472 samples, 0 unreachable, longest interval 0.129278 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.033 | 4.073 | 121 | 46 |
| host2 | eth2 | -0.033 | 4.073 | 43 | 129 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 4.073 | 8.077 | 123 | 45 |
| host2 | eth2 | 4.073 | 8.077 | 44 | 124 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 8.077 | 44.033 | 558 | 213 |
| host2 | eth2 | 8.077 | 44.033 | 889 | 1253 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 44.033 | 47.036 | 89 | 37 |
| host2 | eth2 | 44.033 | 47.036 | 33 | 90 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.677 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.127 | state | lab state before the test, try 1: fail |
| -0.879 | state | lab state before the test, try 2: pass |
| -0.850 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.818 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.778 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.771 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.236 | state | check before the steps: pass |
| -0.236 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.236 | state | All three switches run with spanning tree off. pass |
| -0.236 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.236 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.236 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.236 | state | watching host bonds on host2 |
| -0.236 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.235 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.235 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.233 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:70:f5:03 |
| -0.233 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:70:f5:03 |
| -0.070 | capture | started at access-switch:eth1 |
| -0.070 | capture | started at access-switch:eth2 |
| -0.070 | capture | started at host1:eth1 |
| -0.070 | capture | started at host1:via-switch1 |
| -0.070 | capture | started at host1:via-switch2 |
| -0.069 | capture | started at host2:bond0 |
| -0.069 | capture | started at host2:eth1 |
| -0.069 | capture | started at host2:eth2 |
| -0.015 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.011 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.008 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.003 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.172 | quiet window | clean |
| 4.172 | step | Baseline |
| 8.172 | step | Reboot switch1 with its cables down |
| 8.272 | reboot | dispatching the reboot to switch1 |
| 8.305 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.305 | reboot | switch1 command returned: accepted |
| 8.306 | switch2 log | bridge,warning "bridge" peer link down |
| 8.308 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.309 | switch1 log | bridge,warning "bridge" peer link down |
| 8.319 | reboot | switch1 stopped answering; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.370 | cable | switch1:eth3 set down |
| 8.376 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 6 ms |
| 8.379 | host2 eth1 | carrier yes → no; between 8.277 and 8.427 s |
| 8.382 | cable | switch1:eth2 set down |
| 8.382 | cable | switch1:eth2 down at both ends |
| 8.385 | cable | switch1:eth1 set down |
| 8.385 | cable | switch1:eth1 down at both ends |
| 8.479 | host2 eth2 | partner system 52:54:00:70:f5:03 → 52:54:00:78:87:03; between 8.378 and 8.527 s |
| 8.579 | host2 eth1 | eligible yes → no; between 8.478 and 8.629 s |
| 8.579 | host2 eth2 | aggregator 1 → 2; between 8.478 and 8.629 s |
| 8.655 | access-switch log | interface,info ether2 link down |
| 8.765 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.767 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.941 | switch2 log | interface,info ether2 link down |
| 14.772 | switch1 MLAG | mlag-state peer port not running, mlag-active-role — |
| 16.474 | reboot | switch1 answers again, greeting 0.0111168 s after its connection was made; setting its cables up |
| 16.487 | host2 eth1 | carrier no → yes; between 16.386 and 16.542 s |
| 16.522 | cable | switch1:eth3 set up |
| 16.528 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 4 ms |
| 16.533 | cable | switch1:eth2 set up |
| 16.533 | cable | switch1:eth2 up at both ends |
| 16.535 | cable | switch1:eth1 set up |
| 16.535 | cable | switch1:eth1 up at both ends |
| 16.685 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 16.687 | host2 eth1 | partner system 52:54:00:70:f5:03 → 00:00:00:00:00:00; between 16.587 and 16.752 s |
| 16.941 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 17.369 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 18.039 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 22.290 | recovery | full lab state after reboot of switch1: fail |
| 22.375 | switch1 log | bridge,warning "bridge" peer link down |
| 23.383 | switch1 log | interface,info access-switch link up |
| 23.389 | switch1 log | interface,info host2 link up |
| 23.655 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:70:f5:03; between 23.555 and 23.711 s |
| 23.655 | host2 eth2 | partner system 52:54:00:78:87:03 → 52:54:00:70:f5:03; between 23.555 and 23.711 s |
| 23.756 | host2 eth2 | aggregator 2 → 1; between 23.655 and 23.820 s |
| 23.767 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.040 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.364 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 24.364 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 25.854 | host1-via-switch1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1 |
| 25.958 | host2 eth1 | eligible no → yes; between 25.857 and 26.005 s |
| 28.054 | recovery | full lab state after reboot of switch1: pass |
| 44.054 | step | Reboot recovery |
| 47.054 | state | MLAG-state sampling stopped |
| 47.100 | state | host-bond sampling stopped |
| 47.101 | steps | last step ended |
| 48.258 | state | check after the steps: pass |
| 48.258 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 48.258 | state | All three switches run with spanning tree off. pass |
| 48.258 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 48.258 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 48.258 | streams | measurement ended; captures wait for final replies |
| 48.774 | stopped | captures and streams stopped |
| 48.812 | access-switch log | script,info networka primary-reboot-cables-down end |
| 48.844 | switch1 log | script,info networka primary-reboot-cables-down end |
| 48.887 | switch2 log | script,info networka primary-reboot-cables-down end |
| 48.893 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
