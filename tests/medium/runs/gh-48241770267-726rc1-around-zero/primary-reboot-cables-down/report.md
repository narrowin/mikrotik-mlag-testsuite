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
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.207999 s | pass |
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

- Uptime before dispatch was 57 s. The switch reported 19 s at +22.0481 s.
- The switch stopped answering at +0.054457 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.110369 s. It answered again at +16.9652 s, and the cables were up by +17.022 s.
- Full lab state was pass at +22.575 s, against a 60 s limit.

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

- switch1 · 38 samples, 4 unreachable, longest interval 5.00553 s.
- switch2 · 51 samples, 0 unreachable, longest interval 1.00013 s.
- access-switch · 51 samples, 0 unreachable, longest interval 1.00039 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.811 s; first unreachable sample: switch1 at 8.811 s; traffic back: host1-to-host2 no outage, host2-to-host1 no outage, host1-via-switch1-to-host2 at 28.689 s, host1-via-switch2-to-host2 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.190 | 3.811 | 68 | 55 |
| switch1 | ether2 | -0.190 | 3.811 | 24 | 23 |
| switch1 | ether3 | -0.190 | 3.811 | 125 | 49 |
| switch1 | ether4 | -0.190 | 3.811 | 52 | 120 |
| switch1 | access-switch | -0.190 | 3.811 | 125 | 49 |
| switch1 | host2 | -0.190 | 3.811 | 52 | 120 |
| switch1 | lo | -0.190 | 3.811 | 1 | 1 |
| switch1 | mgmt | -0.190 | 3.811 | 70 | 56 |
| switch2 | ether1 | -0.189 | 3.811 | 70 | 63 |
| switch2 | ether2 | -0.189 | 3.811 | 27 | 27 |
| switch2 | ether3 | -0.189 | 3.811 | 51 | 126 |
| switch2 | ether4 | -0.189 | 3.811 | 130 | 47 |
| switch2 | access-switch | -0.189 | 3.811 | 51 | 126 |
| switch2 | host2 | -0.189 | 3.811 | 130 | 47 |
| switch2 | lo | -0.189 | 3.811 | 1 | 1 |
| switch2 | mgmt | -0.189 | 3.811 | 72 | 63 |
| access-switch | ether1 | -0.189 | 3.811 | 72 | 64 |
| access-switch | ether2 | -0.189 | 3.811 | 52 | 127 |
| access-switch | ether3 | -0.189 | 3.811 | 127 | 52 |
| access-switch | ether4 | -0.189 | 3.811 | 165 | 155 |
| access-switch | lo | -0.189 | 3.811 | 1 | 1 |
| access-switch | mgmt | -0.189 | 3.811 | 74 | 65 |
| access-switch | uplink | -0.189 | 3.811 | 179 | 179 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.811 | 7.811 | 32 | 27 |
| switch1 | ether2 | 3.811 | 7.811 | 12 | 12 |
| switch1 | ether3 | 3.811 | 7.811 | 125 | 44 |
| switch1 | ether4 | 3.811 | 7.811 | 45 | 122 |
| switch1 | access-switch | 3.811 | 7.811 | 125 | 44 |
| switch1 | host2 | 3.811 | 7.811 | 45 | 122 |
| switch1 | mgmt | 3.811 | 7.811 | 32 | 27 |
| switch2 | ether1 | 3.811 | 7.811 | 35 | 28 |
| switch2 | ether2 | 3.811 | 7.811 | 12 | 12 |
| switch2 | ether3 | 3.811 | 7.811 | 43 | 123 |
| switch2 | ether4 | 3.811 | 7.811 | 123 | 43 |
| switch2 | access-switch | 3.811 | 7.811 | 43 | 123 |
| switch2 | host2 | 3.811 | 7.811 | 123 | 43 |
| switch2 | mgmt | 3.811 | 7.811 | 35 | 28 |
| access-switch | ether1 | 3.811 | 7.812 | 31 | 28 |
| access-switch | ether2 | 3.811 | 7.812 | 44 | 125 |
| access-switch | ether3 | 3.811 | 7.812 | 123 | 43 |
| access-switch | ether4 | 3.811 | 7.812 | 159 | 161 |
| access-switch | mgmt | 3.811 | 7.812 | 31 | 28 |
| access-switch | uplink | 3.811 | 7.812 | 167 | 168 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.811 | 46.045 | 307 | 261 |
| switch1 | ether2 | 7.811 | 46.045 | 73 | 73 |
| switch1 | ether3 | 7.811 | 46.045 | 530 | 194 |
| switch1 | ether4 | 7.811 | 46.045 | 199 | 521 |
| switch1 | access-switch | 7.811 | 46.045 | 530 | 194 |
| switch1 | bridge | 7.811 | 46.045 | 2 | 0 |
| switch1 | host2 | 7.811 | 46.045 | 199 | 521 |
| switch1 | lo | 7.811 | 46.045 | 2 | 2 |
| switch1 | mgmt | 7.811 | 46.045 | 280 | 226 |
| switch2 | ether1 | 7.811 | 46.815 | 333 | 295 |
| switch2 | ether2 | 7.811 | 46.815 | 82 | 85 |
| switch2 | ether3 | 7.811 | 46.815 | 1007 | 1365 |
| switch2 | ether4 | 7.811 | 46.815 | 1371 | 1003 |
| switch2 | access-switch | 7.811 | 46.815 | 1007 | 1365 |
| switch2 | bridge | 7.811 | 46.815 | 4 | 0 |
| switch2 | host2 | 7.811 | 46.815 | 1371 | 1003 |
| switch2 | lo | 7.811 | 46.815 | 1 | 1 |
| switch2 | mgmt | 7.811 | 46.815 | 335 | 293 |
| access-switch | ether1 | 7.812 | 46.815 | 330 | 292 |
| access-switch | ether2 | 7.812 | 46.815 | 210 | 577 |
| access-switch | ether3 | 7.812 | 46.815 | 1365 | 1007 |
| access-switch | ether4 | 7.812 | 46.815 | 1519 | 1506 |
| access-switch | lo | 7.812 | 46.815 | 1 | 1 |
| access-switch | mgmt | 7.812 | 46.815 | 331 | 289 |
| access-switch | uplink | 7.812 | 46.815 | 1575 | 1584 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 46.045 | 49.045 | 24 | 24 |
| switch1 | ether2 | 46.045 | 49.045 | 9 | 9 |
| switch1 | ether3 | 46.045 | 49.045 | 88 | 33 |
| switch1 | ether4 | 46.045 | 49.045 | 33 | 88 |
| switch1 | access-switch | 46.045 | 49.045 | 88 | 33 |
| switch1 | host2 | 46.045 | 49.045 | 33 | 88 |
| switch1 | mgmt | 46.045 | 49.045 | 24 | 24 |
| switch2 | ether1 | 46.815 | 49.815 | 25 | 22 |
| switch2 | ether2 | 46.815 | 49.815 | 7 | 7 |
| switch2 | ether3 | 46.815 | 49.815 | 32 | 91 |
| switch2 | ether4 | 46.815 | 49.815 | 90 | 32 |
| switch2 | access-switch | 46.815 | 49.815 | 32 | 91 |
| switch2 | host2 | 46.815 | 49.815 | 90 | 32 |
| switch2 | mgmt | 46.815 | 49.815 | 24 | 22 |
| access-switch | ether1 | 46.815 | 49.816 | 23 | 23 |
| access-switch | ether2 | 46.815 | 49.816 | 33 | 90 |
| access-switch | ether3 | 46.815 | 49.816 | 91 | 32 |
| access-switch | ether4 | 46.815 | 49.816 | 116 | 118 |
| access-switch | mgmt | 46.815 | 49.816 | 23 | 23 |
| access-switch | uplink | 46.815 | 49.816 | 124 | 122 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 51 samples, 0 unreachable, longest interval 1.00044 s.
- host2 · 51 samples, 0 unreachable, longest interval 1.00058 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.188 | 3.813 | 119 | 47 |
| host2 | eth2 | -0.188 | 3.813 | 45 | 128 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.813 | 7.813 | 119 | 43 |
| host2 | eth2 | 3.813 | 7.813 | 42 | 120 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.813 | 46.817 | 563 | 220 |
| host2 | eth2 | 7.813 | 46.817 | 1003 | 1371 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 46.817 | 49.818 | 90 | 33 |
| host2 | eth2 | 46.817 | 49.818 | 32 | 91 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.574 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.043 | state | lab state before the test, try 1: fail |
| -0.812 | state | lab state before the test, try 2: pass |
| -0.776 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.742 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.713 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.711 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.190 | state | check before the steps: pass |
| -0.190 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.190 | state | All three switches run with spanning tree off. pass |
| -0.190 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.190 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.190 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.190 | state | watching host bonds on host1, host2 |
| -0.190 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.189 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.189 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.189 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.188 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e3:2f:03 |
| -0.188 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e3:2f:03 |
| -0.070 | capture | started at access-switch:eth1 |
| -0.070 | capture | started at access-switch:eth2 |
| -0.070 | capture | started at host1:eth1 |
| -0.070 | capture | started at host1:via-switch1 |
| -0.070 | capture | started at host1:via-switch2 |
| -0.070 | capture | started at host2:bond0 |
| -0.070 | capture | started at host2:eth1 |
| -0.070 | capture | started at host2:eth2 |
| -0.015 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.012 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.008 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.005 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.167 | quiet window | clean |
| 4.168 | step | Baseline |
| 8.168 | step | Reboot switch1 with its cables down |
| 8.263 | reboot | dispatching the reboot to switch1 |
| 8.297 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.298 | switch2 log | bridge,warning "bridge" peer link down |
| 8.299 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.300 | switch1 log | bridge,warning "bridge" peer link down |
| 8.306 | reboot | switch1 command returned: accepted |
| 8.317 | reboot | switch1 stopped answering; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.361 | cable | switch1:eth3 set down |
| 8.366 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 4 ms |
| 8.373 | cable | switch1:eth1 set down |
| 8.373 | cable | switch1:eth1 down at both ends |
| 8.373 | cable | switch1:eth2 set down |
| 8.373 | cable | switch1:eth2 down at both ends |
| 8.811 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.811 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.813 | host2 eth1 | carrier yes → no, eligible yes → no |
| 8.813 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:e3:2f:03 → 52:54:00:59:23:03 |
| 8.989 | access-switch log | interface,info ether2 link down |
| 9.189 | switch2 log | interface,info ether2 link down |
| 23.813 | switch2 MLAG | mlag-state peer port not running, mlag-active-role — |
| 24.824 | switch1 MLAG | mlag-state peer port not running, mlag-active-role — |
| 25.035 | switch1 log | interface,info lo link up |
| 25.035 | switch1 log | interface,info mgmt link up |
| 25.228 | reboot | switch1 answers again; setting its cables up |
| 25.271 | cable | switch1:eth3 set up |
| 25.275 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 4 ms |
| 25.283 | cable | switch1:eth1 set up |
| 25.284 | cable | switch1:eth1 up at both ends |
| 25.285 | cable | switch1:eth2 set up |
| 25.285 | cable | switch1:eth2 up at both ends |
| 25.816 | host2 eth1 | carrier no → yes, partner system 52:54:00:e3:2f:03 → 00:00:00:00:00:00 |
| 25.917 | switch1 log | script,error collector logging could not find the active management route |
| 25.989 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 26.077 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 26.188 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 26.197 | switch1 log | interface,info access-switch link up |
| 26.203 | switch1 log | interface,info host2 link up |
| 26.813 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 26.816 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:e3:2f:03 |
| 26.816 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:59:23:03 → 52:54:00:e3:2f:03 |
| 27.043 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 27.077 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 27.077 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 28.689 | host1-via-switch1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 28.816 | host2 eth1 | eligible no → yes |
| 30.838 | recovery | full lab state after reboot of switch1: pass |
| 46.838 | step | Reboot recovery |
| 49.839 | state | MLAG-state sampling stopped |
| 49.882 | state | host-bond sampling stopped |
| 49.882 | steps | last step ended |
| 51.019 | state | check after the steps: pass |
| 51.019 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 51.019 | state | All three switches run with spanning tree off. pass |
| 51.019 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 51.019 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 51.019 | streams | measurement ended; captures wait for final replies |
| 51.529 | stopped | captures and streams stopped |
| 51.553 | access-switch log | script,info networka primary-reboot-cables-down end |
| 51.579 | switch1 log | script,info networka primary-reboot-cables-down end |
| 51.605 | switch2 log | script,info networka primary-reboot-cables-down end |
| 51.608 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
