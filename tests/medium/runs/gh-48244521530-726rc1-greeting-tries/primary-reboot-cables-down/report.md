# PASS — primary-reboot-cables-down

Reboot switch1 in its checked MLAG primary role with its cables down from its first missed SSH greeting, right after the reboot command returns, until the greeting returns. Measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 2 at one ping every 100 ms | 0.104011 to 0.312024 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 1 at one ping every 100 ms | 0 to 0.208008 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208005 s | pass |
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

- Uptime before dispatch was 56 s. The switch reported 18 s at +21.3784 s.
- The switch stopped answering at +0.0423918 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.0889898 s. It answered again at +16.3077 s, and the cables were up by +16.3498 s.
- Full lab state was pass at +21.9183 s, against a 60 s limit.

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

- switch1 · 39 samples, 3 unreachable, longest interval 5.00514 s.
- switch2 · 50 samples, 0 unreachable, longest interval 1.00013 s.
- access-switch · 50 samples, 0 unreachable, longest interval 1.0005 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.754 s; first unreachable sample: switch1 at 8.754 s; traffic back: host1-to-host2 at 27.237 s, host2-to-host1 at 27.141 s, host1-via-switch1-to-host2 at 27.141 s, host1-via-switch2-to-host2 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.247 | 3.754 | 69 | 54 |
| switch1 | ether2 | -0.247 | 3.754 | 27 | 27 |
| switch1 | ether3 | -0.247 | 3.754 | 94 | 39 |
| switch1 | ether4 | -0.247 | 3.754 | 44 | 88 |
| switch1 | access-switch | -0.247 | 3.754 | 94 | 39 |
| switch1 | host2 | -0.247 | 3.754 | 44 | 88 |
| switch1 | lo | -0.247 | 3.754 | 1 | 1 |
| switch1 | mgmt | -0.247 | 3.754 | 71 | 55 |
| switch2 | ether1 | -0.246 | 3.754 | 71 | 61 |
| switch2 | ether2 | -0.246 | 3.754 | 31 | 31 |
| switch2 | ether3 | -0.246 | 3.754 | 51 | 126 |
| switch2 | ether4 | -0.246 | 3.754 | 129 | 47 |
| switch2 | access-switch | -0.246 | 3.754 | 51 | 126 |
| switch2 | host2 | -0.246 | 3.754 | 129 | 47 |
| switch2 | lo | -0.246 | 3.754 | 1 | 1 |
| switch2 | mgmt | -0.246 | 3.754 | 73 | 62 |
| access-switch | ether1 | -0.246 | 3.755 | 69 | 61 |
| access-switch | ether2 | -0.246 | 3.755 | 51 | 127 |
| access-switch | ether3 | -0.246 | 3.755 | 126 | 51 |
| access-switch | ether4 | -0.246 | 3.755 | 165 | 155 |
| access-switch | lo | -0.246 | 3.755 | 1 | 1 |
| access-switch | mgmt | -0.246 | 3.755 | 71 | 62 |
| access-switch | uplink | -0.246 | 3.755 | 177 | 178 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.754 | 7.754 | 28 | 27 |
| switch1 | ether2 | 3.754 | 7.754 | 12 | 12 |
| switch1 | ether3 | 3.754 | 7.754 | 125 | 44 |
| switch1 | ether4 | 3.754 | 7.754 | 43 | 122 |
| switch1 | access-switch | 3.754 | 7.754 | 125 | 44 |
| switch1 | host2 | 3.754 | 7.754 | 54 | 151 |
| switch1 | mgmt | 3.754 | 7.754 | 38 | 33 |
| switch2 | ether1 | 3.754 | 7.754 | 33 | 28 |
| switch2 | ether2 | 3.754 | 7.754 | 12 | 12 |
| switch2 | ether3 | 3.754 | 7.754 | 43 | 121 |
| switch2 | ether4 | 3.754 | 7.754 | 121 | 43 |
| switch2 | access-switch | 3.754 | 7.754 | 43 | 121 |
| switch2 | host2 | 3.754 | 7.754 | 121 | 43 |
| switch2 | mgmt | 3.754 | 7.754 | 33 | 28 |
| access-switch | ether1 | 3.755 | 7.755 | 30 | 28 |
| access-switch | ether2 | 3.755 | 7.755 | 44 | 122 |
| access-switch | ether3 | 3.755 | 7.755 | 121 | 43 |
| access-switch | ether4 | 3.755 | 7.755 | 155 | 157 |
| access-switch | mgmt | 3.755 | 7.755 | 30 | 28 |
| access-switch | uplink | 3.755 | 7.755 | 165 | 165 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.754 | 46.043 | 311 | 275 |
| switch1 | ether2 | 7.754 | 46.043 | 80 | 78 |
| switch1 | ether3 | 7.754 | 46.043 | 564 | 207 |
| switch1 | ether4 | 7.754 | 46.043 | 210 | 556 |
| switch1 | access-switch | 7.754 | 46.043 | 564 | 207 |
| switch1 | bridge | 7.754 | 46.043 | 2 | 0 |
| switch1 | host2 | 7.754 | 46.043 | 210 | 556 |
| switch1 | lo | 7.754 | 46.043 | 2 | 2 |
| switch1 | mgmt | 7.754 | 46.043 | 284 | 239 |
| switch2 | ether1 | 7.754 | 45.758 | 330 | 295 |
| switch2 | ether2 | 7.754 | 45.758 | 83 | 88 |
| switch2 | ether3 | 7.754 | 45.758 | 955 | 1325 |
| switch2 | ether4 | 7.754 | 45.758 | 1332 | 952 |
| switch2 | access-switch | 7.754 | 45.758 | 955 | 1325 |
| switch2 | bridge | 7.754 | 45.758 | 4 | 0 |
| switch2 | host2 | 7.754 | 45.758 | 1332 | 952 |
| switch2 | lo | 7.754 | 45.758 | 1 | 1 |
| switch2 | mgmt | 7.754 | 45.758 | 331 | 292 |
| access-switch | ether1 | 7.755 | 45.759 | 323 | 289 |
| access-switch | ether2 | 7.755 | 45.759 | 214 | 592 |
| access-switch | ether3 | 7.755 | 45.759 | 1323 | 954 |
| access-switch | ether4 | 7.755 | 45.759 | 1480 | 1469 |
| access-switch | lo | 7.755 | 45.759 | 1 | 1 |
| access-switch | mgmt | 7.755 | 45.759 | 324 | 286 |
| access-switch | uplink | 7.755 | 45.759 | 1537 | 1546 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 46.043 | 49.044 | 24 | 23 |
| switch1 | ether2 | 46.043 | 49.044 | 6 | 6 |
| switch1 | ether3 | 46.043 | 49.044 | 90 | 32 |
| switch1 | ether4 | 46.043 | 49.044 | 32 | 90 |
| switch1 | access-switch | 46.043 | 49.044 | 90 | 32 |
| switch1 | host2 | 46.043 | 49.044 | 32 | 90 |
| switch1 | mgmt | 46.043 | 49.044 | 24 | 23 |
| switch2 | ether1 | 45.758 | 48.758 | 24 | 21 |
| switch2 | ether2 | 45.758 | 48.758 | 6 | 6 |
| switch2 | ether3 | 45.758 | 48.758 | 32 | 88 |
| switch2 | ether4 | 45.758 | 48.758 | 87 | 32 |
| switch2 | access-switch | 45.758 | 48.758 | 32 | 88 |
| switch2 | host2 | 45.758 | 48.758 | 87 | 32 |
| switch2 | mgmt | 45.758 | 48.758 | 24 | 21 |
| access-switch | ether1 | 45.759 | 48.759 | 26 | 23 |
| access-switch | ether2 | 45.759 | 48.759 | 32 | 88 |
| access-switch | ether3 | 45.759 | 48.759 | 90 | 33 |
| access-switch | ether4 | 45.759 | 48.759 | 116 | 116 |
| access-switch | mgmt | 45.759 | 48.759 | 26 | 23 |
| access-switch | uplink | 45.759 | 48.759 | 122 | 121 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 50 samples, 0 unreachable, longest interval 1.00045 s.
- host2 · 50 samples, 0 unreachable, longest interval 1.00019 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.243 | 3.757 | 115 | 46 |
| host2 | eth2 | -0.243 | 3.757 | 43 | 125 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.757 | 7.757 | 123 | 44 |
| host2 | eth2 | 3.757 | 7.757 | 44 | 123 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.757 | 45.761 | 578 | 223 |
| host2 | eth2 | 7.757 | 45.761 | 951 | 1329 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 45.761 | 48.761 | 90 | 31 |
| host2 | eth2 | 45.761 | 48.761 | 33 | 90 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.630 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.091 | state | lab state before the test, try 1: fail |
| -0.861 | state | lab state before the test, try 2: pass |
| -0.832 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.803 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.770 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.769 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.247 | state | check before the steps: pass |
| -0.247 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.247 | state | All three switches run with spanning tree off. pass |
| -0.247 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.247 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.247 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.247 | state | watching host bonds on host1, host2 |
| -0.247 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.246 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.246 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.246 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.243 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:96:00:03 |
| -0.243 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:96:00:03 |
| -0.078 | capture | started at access-switch:eth1 |
| -0.078 | capture | started at access-switch:eth2 |
| -0.078 | capture | started at host1:eth1 |
| -0.078 | capture | started at host1:via-switch1 |
| -0.078 | capture | started at host1:via-switch2 |
| -0.078 | capture | started at host2:bond0 |
| -0.078 | capture | started at host2:eth1 |
| -0.078 | capture | started at host2:eth2 |
| -0.024 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.021 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.018 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.016 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.080 | quiet window | clean |
| 4.080 | step | Baseline |
| 8.080 | step | Reboot switch1 with its cables down |
| 8.169 | reboot | dispatching the reboot to switch1 |
| 8.199 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.200 | switch2 log | bridge,warning "bridge" peer link down |
| 8.201 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.201 | switch1 log | bridge,warning "bridge" peer link down |
| 8.202 | reboot | switch1 command returned: accepted |
| 8.212 | reboot | switch1 stopped answering; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.247 | cable | switch1:eth3 set down |
| 8.250 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 3 ms |
| 8.257 | cable | switch1:eth1 set down |
| 8.257 | cable | switch1:eth1 down at both ends |
| 8.258 | cable | switch1:eth2 set down |
| 8.258 | cable | switch1:eth2 down at both ends |
| 8.649 | switch2 log | interface,info ether2 link down |
| 8.754 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.754 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.758 | host2 eth1 | carrier yes → no, eligible yes → no |
| 8.758 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:96:00:03 → 52:54:00:26:2c:03 |
| 8.860 | access-switch log | interface,info ether2 link down |
| 19.761 | switch1 MLAG | mlag-state peer port not running, mlag-active-role — |
| 23.756 | switch2 MLAG | mlag-state peer port not running, mlag-active-role — |
| 24.477 | reboot | switch1 answers again; setting its cables up |
| 24.510 | cable | switch1:eth3 set up |
| 24.513 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 4 ms |
| 24.519 | cable | switch1:eth2 set up |
| 24.519 | cable | switch1:eth2 up at both ends |
| 24.519 | cable | switch1:eth1 set up |
| 24.519 | cable | switch1:eth1 up at both ends |
| 24.649 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 24.650 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 24.656 | switch1 log | interface,info access-switch link up |
| 24.661 | switch1 log | interface,info host2 link up |
| 24.756 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.759 | host2 eth1 | carrier no → yes |
| 24.871 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 25.042 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.656 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 25.656 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 25.759 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:26:2c:03 → 52:54:00:96:00:03 |
| 27.133 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source |
| 27.141 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 27.141 | host1-via-switch1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 27.759 | host2 eth1 | eligible no → yes |
| 30.088 | recovery | full lab state after reboot of switch1: pass |
| 46.088 | step | Reboot recovery |
| 49.089 | state | MLAG-state sampling stopped |
| 49.089 | state | host-bond sampling stopped |
| 49.089 | steps | last step ended |
| 50.240 | state | check after the steps: pass |
| 50.240 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 50.240 | state | All three switches run with spanning tree off. pass |
| 50.240 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 50.240 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 50.240 | streams | measurement ended; captures wait for final replies |
| 50.754 | stopped | captures and streams stopped |
| 50.792 | access-switch log | script,info networka primary-reboot-cables-down end |
| 50.820 | switch1 log | script,info networka primary-reboot-cables-down end |
| 50.858 | switch2 log | script,info networka primary-reboot-cables-down end |
| 50.864 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
