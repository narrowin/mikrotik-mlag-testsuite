# FAIL — primary-reboot

Reboot switch1 in its checked MLAG primary role and measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

- Step Reboot switch1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:eth1 → host2:bond0 | 5 s | 82 at one ping every 100 ms | 5.92801 to 6.13601 s | fail. 4 duplicated pings |
| Reboot switch1 | host2:bond0 → host1:eth1 | 5 s | 82 at one ping every 100 ms | 5.92801 to 6.13602 s | fail. 4 duplicated pings |
| Reboot switch1 | host1:via-switch1 → host2:bond0 | 5 s | 84 at one ping every 100 ms | 6.03202 to 6.24101 s | fail |
| Reboot switch1 | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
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

Reboot switch1 · pass

- Uptime before dispatch was 49 s. The switch reported 4 s at +7.35497 s.
- Full lab state was pass at +19.0356 s, against a 60 s limit.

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

- switch1 · 43 samples, 2 unreachable, longest interval 5.00739 s.
- switch2 · 47 samples, 0 unreachable, longest interval 1.00014 s.
- access-switch · 47 samples, 0 unreachable, longest interval 1.00022 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: switch2 connecting at 8.860 s; first unreachable sample: switch1 at 8.860 s; traffic back: host1-to-host2 at 22.765 s, host2-to-host1 at 22.773 s, host1-via-switch1-to-host2 at 22.773 s, host1-via-switch2-to-host2 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.141 | 3.859 | 52 | 47 |
| switch1 | ether2 | -0.141 | 3.859 | 10 | 15 |
| switch1 | ether3 | -0.141 | 3.859 | 103 | 37 |
| switch1 | ether4 | -0.141 | 3.859 | 37 | 102 |
| switch1 | access-switch | -0.141 | 3.859 | 103 | 37 |
| switch1 | host2 | -0.141 | 3.859 | 37 | 102 |
| switch1 | mgmt | -0.141 | 3.859 | 52 | 46 |
| switch2 | ether1 | -0.141 | 3.860 | 32 | 31 |
| switch2 | ether2 | -0.141 | 3.860 | 15 | 10 |
| switch2 | ether3 | -0.141 | 3.860 | 46 | 115 |
| switch2 | ether4 | -0.141 | 3.860 | 119 | 41 |
| switch2 | access-switch | -0.141 | 3.860 | 46 | 115 |
| switch2 | host2 | -0.141 | 3.860 | 119 | 41 |
| switch2 | lo | -0.141 | 3.860 | 1 | 1 |
| switch2 | mgmt | -0.141 | 3.860 | 34 | 32 |
| access-switch | ether1 | -0.140 | 3.860 | 32 | 26 |
| access-switch | ether2 | -0.140 | 3.860 | 41 | 115 |
| access-switch | ether3 | -0.140 | 3.860 | 115 | 46 |
| access-switch | ether4 | -0.140 | 3.860 | 152 | 148 |
| access-switch | mgmt | -0.140 | 3.860 | 32 | 25 |
| access-switch | uplink | -0.140 | 3.860 | 156 | 161 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.859 | 7.860 | 32 | 31 |
| switch1 | ether2 | 3.859 | 7.860 | 14 | 14 |
| switch1 | ether3 | 3.859 | 7.860 | 120 | 47 |
| switch1 | ether4 | 3.859 | 7.860 | 46 | 121 |
| switch1 | access-switch | 3.859 | 7.860 | 120 | 47 |
| switch1 | host2 | 3.859 | 7.860 | 46 | 121 |
| switch1 | mgmt | 3.859 | 7.860 | 32 | 31 |
| switch2 | ether1 | 3.860 | 7.860 | 30 | 27 |
| switch2 | ether2 | 3.860 | 7.860 | 14 | 14 |
| switch2 | ether3 | 3.860 | 7.860 | 41 | 123 |
| switch2 | ether4 | 3.860 | 7.860 | 122 | 42 |
| switch2 | access-switch | 3.860 | 7.860 | 41 | 123 |
| switch2 | host2 | 3.860 | 7.860 | 122 | 42 |
| switch2 | mgmt | 3.860 | 7.860 | 30 | 27 |
| access-switch | ether1 | 3.860 | 7.860 | 31 | 30 |
| access-switch | ether2 | 3.860 | 7.860 | 47 | 118 |
| access-switch | ether3 | 3.860 | 7.860 | 123 | 41 |
| access-switch | ether4 | 3.860 | 7.860 | 157 | 152 |
| access-switch | lo | 3.860 | 7.860 | 1 | 1 |
| access-switch | mgmt | 3.860 | 7.860 | 33 | 32 |
| access-switch | uplink | 3.860 | 7.860 | 170 | 159 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.860 | 42.885 | 392 | 321 |
| switch1 | ether2 | 7.860 | 42.885 | 80 | 77 |
| switch1 | ether3 | 7.860 | 42.885 | 593 | 277 |
| switch1 | ether4 | 7.860 | 42.885 | 232 | 701 |
| switch1 | access-switch | 7.860 | 42.885 | 593 | 277 |
| switch1 | bridge | 7.860 | 42.885 | 10 | 0 |
| switch1 | host2 | 7.860 | 42.885 | 232 | 701 |
| switch1 | lo | 7.860 | 42.885 | 1 | 1 |
| switch1 | mgmt | 7.860 | 42.885 | 366 | 301 |
| switch2 | ether1 | 7.860 | 42.863 | 329 | 301 |
| switch2 | ether2 | 7.860 | 42.863 | 84 | 91 |
| switch2 | ether3 | 7.860 | 42.863 | 557 | 1031 |
| switch2 | ether4 | 7.860 | 42.863 | 1027 | 545 |
| switch2 | access-switch | 7.860 | 42.863 | 557 | 1031 |
| switch2 | bridge | 7.860 | 42.863 | 4 | 0 |
| switch2 | host2 | 7.860 | 42.863 | 1027 | 545 |
| switch2 | lo | 7.860 | 42.863 | 1 | 1 |
| switch2 | mgmt | 7.860 | 42.863 | 331 | 301 |
| access-switch | ether1 | 7.860 | 42.864 | 312 | 290 |
| access-switch | ether2 | 7.860 | 42.864 | 321 | 638 |
| access-switch | ether3 | 7.860 | 42.864 | 1031 | 557 |
| access-switch | ether4 | 7.860 | 42.864 | 1128 | 1280 |
| access-switch | lo | 7.860 | 42.864 | 1 | 1 |
| access-switch | mgmt | 7.860 | 42.864 | 314 | 290 |
| access-switch | uplink | 7.860 | 42.864 | 1352 | 1195 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 42.885 | 45.885 | 23 | 22 |
| switch1 | ether2 | 42.885 | 45.885 | 13 | 8 |
| switch1 | ether3 | 42.885 | 45.885 | 95 | 32 |
| switch1 | ether4 | 42.885 | 45.885 | 37 | 90 |
| switch1 | access-switch | 42.885 | 45.885 | 95 | 32 |
| switch1 | host2 | 42.885 | 45.885 | 37 | 90 |
| switch1 | lo | 42.885 | 45.885 | 1 | 1 |
| switch1 | mgmt | 42.885 | 45.885 | 25 | 24 |
| switch2 | ether1 | 42.863 | 45.864 | 24 | 23 |
| switch2 | ether2 | 42.863 | 45.864 | 8 | 13 |
| switch2 | ether3 | 42.863 | 45.864 | 32 | 90 |
| switch2 | ether4 | 42.863 | 45.864 | 90 | 32 |
| switch2 | access-switch | 42.863 | 45.864 | 32 | 90 |
| switch2 | host2 | 42.863 | 45.864 | 90 | 32 |
| switch2 | mgmt | 42.863 | 45.864 | 24 | 23 |
| access-switch | ether1 | 42.864 | 45.864 | 24 | 22 |
| access-switch | ether2 | 42.864 | 45.864 | 32 | 94 |
| access-switch | ether3 | 42.864 | 45.864 | 90 | 32 |
| access-switch | ether4 | 42.864 | 45.864 | 120 | 116 |
| access-switch | mgmt | 42.864 | 45.864 | 24 | 22 |
| access-switch | uplink | 42.864 | 45.864 | 122 | 126 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 47 samples, 0 unreachable, longest interval 1.00104 s.
- host2 · 47 samples, 0 unreachable, longest interval 1.0007 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.139 | 3.861 | 118 | 41 |
| host2 | eth2 | -0.139 | 3.861 | 42 | 122 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.861 | 7.862 | 121 | 47 |
| host2 | eth2 | 3.861 | 7.862 | 43 | 125 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.862 | 42.865 | 793 | 250 |
| host2 | eth2 | 7.862 | 42.865 | 544 | 1024 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 42.865 | 45.866 | 90 | 36 |
| host2 | eth2 | 42.865 | 45.866 | 32 | 90 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.020 | test | primary-reboot started in lab medium-mlag |
| -0.500 | state | lab state before the test, try 1: pass |
| -0.466 | access-switch log | script,info networka primary-reboot start |
| -0.435 | switch1 log | script,info networka primary-reboot start |
| -0.400 | switch2 log | script,info networka primary-reboot start |
| -0.392 | switch log | marker 'networka primary-reboot start' written on access-switch, switch1, switch2 |
| -0.142 | state | check before the steps: pass |
| -0.142 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.142 | state | All three switches run with spanning tree off. pass |
| -0.142 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.142 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.141 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.141 | state | watching host bonds on host1, host2 |
| -0.141 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.141 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.140 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.140 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.139 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f7:61:03 |
| -0.139 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f7:61:03 |
| -0.116 | capture | started at access-switch:eth1 |
| -0.115 | capture | started at access-switch:eth2 |
| -0.115 | capture | started at host1:eth1 |
| -0.115 | capture | started at host1:via-switch1 |
| -0.065 | capture | started at host1:via-switch2 |
| -0.065 | capture | started at host2:bond0 |
| -0.065 | capture | started at host2:eth1 |
| -0.065 | capture | started at host2:eth2 |
| -0.011 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.008 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.087 | quiet window | clean |
| 4.087 | step | Baseline |
| 8.088 | step | Reboot switch1 |
| 8.174 | reboot | dispatching the reboot to switch1 |
| 8.211 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.211 | switch2 log | bridge,warning "bridge" peer link down |
| 8.212 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.212 | switch1 log | bridge,warning "bridge" peer link down |
| 8.217 | reboot | switch1 command returned: accepted |
| 8.413 | host1-to-host2 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 24, access-switch:eth2 24 of 24, host2:eth1 0 of 24, host2:eth2 24 of 24; lost replies seen at access-switch:eth1 0 of 24, access-switch:eth2 0 of 24, host2:eth1 24 of 24, host2:eth2 0 of 24 |
| 8.421 | host2-to-host1 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 24, access-switch:eth2 0 of 24, host2:eth1 24 of 24, host2:eth2 0 of 24 |
| 8.421 | host1-via-switch1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, request absent at destination; lost requests seen at access-switch:eth1 25 of 25, access-switch:eth2 0 of 25, host2:eth1 0 of 25, host2:eth2 0 of 25 |
| 8.860 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.860 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 10.863 | host2 eth1 | eligible yes → no; between 9.862 and 10.927 s |
| 14.867 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.128 | switch1 log | interface,info lo link up |
| 15.128 | switch1 log | interface,info mgmt link up |
| 15.128 | switch1 log | interface,info access-switch link up |
| 15.128 | switch1 log | interface,info host2 link up |
| 16.129 | recovery | full lab state after reboot of switch1: fail |
| 16.741 | host1-via-switch1-to-host2 | 59 pings lost at one ping every 100 ms, traffic stopped for 6.032 to 6.241 s, request absent at destination; lost requests seen at access-switch:eth1 59 of 59, access-switch:eth2 0 of 59, host2:eth1 0 of 59, host2:eth2 0 of 59 |
| 16.837 | host1-to-host2 | 58 pings lost at one ping every 100 ms, traffic stopped for 5.928 to 6.136 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 58, access-switch:eth2 58 of 58, host2:eth1 0 of 58, host2:eth2 58 of 58; lost replies seen at access-switch:eth1 0 of 58, access-switch:eth2 0 of 58, host2:eth1 58 of 58, host2:eth2 0 of 58 |
| 16.845 | host2-to-host1 | 58 pings lost at one ping every 100 ms, traffic stopped for 5.928 to 6.136 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 58, access-switch:eth2 0 of 58, host2:eth1 58 of 58, host2:eth2 0 of 58 |
| 19.797 | switch1 log | bridge,warning "bridge" peer link down |
| 21.662 | recovery | full lab state after reboot of switch1: fail |
| 23.214 | switch1 log | interface,info access-switch link down |
| 23.214 | switch1 log | interface,info access-switch link up |
| 23.218 | switch1 log | interface,info host2 link down |
| 23.220 | switch1 log | interface,info host2 link up |
| 23.862 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.864 | host2 eth1 | eligible no → yes; between 22.863 and 23.918 s |
| 23.883 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 27.210 | recovery | full lab state after reboot of switch1: pass |
| 43.210 | step | Reboot recovery |
| 46.211 | state | MLAG-state sampling stopped |
| 46.211 | state | host-bond sampling stopped |
| 46.211 | steps | last step ended |
| 47.061 | state | check after the steps: pass |
| 47.061 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 47.061 | state | All three switches run with spanning tree off. pass |
| 47.061 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 47.061 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 47.061 | streams | measurement ended; captures wait for final replies |
| 47.575 | stopped | captures and streams stopped |
| 47.603 | access-switch log | script,info networka primary-reboot end |
| 47.645 | switch1 log | script,info networka primary-reboot end |
| 47.687 | switch2 log | script,info networka primary-reboot end |
| 47.694 | switch log | marker 'networka primary-reboot end' written on access-switch, switch1, switch2 |
