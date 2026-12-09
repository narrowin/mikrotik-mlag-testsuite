# FAIL — reboot-b-primary

Reboot switch-b1 in its checked MLAG primary role of pair B and measure both directions between the hosts.

- Step Reboot switch-b1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b1 | host1:bond0 → host2:bond0 | 5 s | 133 at one ping every 100 ms | 8.296 to 8.50402 s | fail |
| Reboot switch-b1 | host2:bond0 → host1:bond0 | 5 s | 131 at one ping every 100 ms | 8.32391 to 8.52803 s | fail |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch-b1

Reboot switch-b1 · pass

- Uptime before dispatch was 239 s. The switch reported 6 s at +9.30796 s.
- Full lab state was pass at +17.2821 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 45 samples, 0 unreachable, longest interval 1.00025 s.
- switch-a2 · 45 samples, 0 unreachable, longest interval 1.00029 s.
- switch-b1 · 40 samples, 2 unreachable, longest interval 5.00742 s.
- switch-b2 · 45 samples, 0 unreachable, longest interval 1.00032 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b1**: first state other than connected: switch-b2 connecting at 8.885 s; first unreachable sample: switch-b1 at 8.884 s; traffic back: host1-to-host2 at 16.404 s, host2-to-host1 at 16.436 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-b1 connected, switch-b2 connected, switch-a2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.117 | 2.883 | 22 | 21 |
| switch-a1 | ether2 | -0.117 | 2.883 | 8 | 8 |
| switch-a1 | ether3 | -0.117 | 2.883 | 51 | 51 |
| switch-a1 | ether4 | -0.117 | 2.883 | 51 | 50 |
| switch-a1 | host2 | -0.117 | 2.883 | 51 | 50 |
| switch-a1 | inter-pair | -0.117 | 2.883 | 51 | 51 |
| switch-a1 | mgmt | -0.117 | 2.883 | 21 | 20 |
| switch-a2 | ether1 | -0.116 | 2.885 | 22 | 20 |
| switch-a2 | ether2 | -0.116 | 2.885 | 8 | 8 |
| switch-a2 | ether3 | -0.116 | 2.885 | 3 | 3 |
| switch-a2 | ether4 | -0.116 | 2.885 | 3 | 3 |
| switch-a2 | host2 | -0.116 | 2.885 | 3 | 3 |
| switch-a2 | inter-pair | -0.116 | 2.885 | 3 | 3 |
| switch-a2 | mgmt | -0.116 | 2.885 | 22 | 20 |
| switch-b1 | ether1 | -0.116 | 2.884 | 24 | 20 |
| switch-b1 | ether2 | -0.116 | 2.884 | 6 | 6 |
| switch-b1 | ether3 | -0.116 | 2.884 | 51 | 51 |
| switch-b1 | ether4 | -0.116 | 2.884 | 51 | 50 |
| switch-b1 | host1 | -0.116 | 2.884 | 51 | 50 |
| switch-b1 | inter-pair | -0.116 | 2.884 | 51 | 51 |
| switch-b1 | mgmt | -0.116 | 2.884 | 23 | 19 |
| switch-b2 | ether1 | -0.116 | 2.884 | 23 | 21 |
| switch-b2 | ether2 | -0.116 | 2.884 | 6 | 6 |
| switch-b2 | ether3 | -0.116 | 2.884 | 3 | 3 |
| switch-b2 | ether4 | -0.116 | 2.884 | 3 | 3 |
| switch-b2 | host1 | -0.116 | 2.884 | 3 | 3 |
| switch-b2 | inter-pair | -0.116 | 2.884 | 3 | 3 |
| switch-b2 | mgmt | -0.116 | 2.884 | 22 | 20 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.883 | 6.884 | 30 | 27 |
| switch-a1 | ether2 | 2.883 | 6.884 | 10 | 14 |
| switch-a1 | ether3 | 2.883 | 6.884 | 79 | 80 |
| switch-a1 | ether4 | 2.883 | 6.884 | 79 | 80 |
| switch-a1 | host2 | 2.883 | 6.884 | 79 | 80 |
| switch-a1 | inter-pair | 2.883 | 6.884 | 79 | 80 |
| switch-a1 | mgmt | 2.883 | 6.884 | 30 | 27 |
| switch-a2 | ether1 | 2.885 | 6.885 | 30 | 30 |
| switch-a2 | ether2 | 2.885 | 6.885 | 14 | 10 |
| switch-a2 | ether3 | 2.885 | 6.885 | 4 | 8 |
| switch-a2 | ether4 | 2.885 | 6.885 | 8 | 4 |
| switch-a2 | host2 | 2.885 | 6.885 | 8 | 4 |
| switch-a2 | inter-pair | 2.885 | 6.885 | 4 | 8 |
| switch-a2 | mgmt | 2.885 | 6.885 | 30 | 30 |
| switch-b1 | ether1 | 2.884 | 6.884 | 31 | 27 |
| switch-b1 | ether2 | 2.884 | 6.884 | 10 | 15 |
| switch-b1 | ether3 | 2.884 | 6.884 | 82 | 81 |
| switch-b1 | ether4 | 2.884 | 6.884 | 82 | 82 |
| switch-b1 | host1 | 2.884 | 6.884 | 82 | 82 |
| switch-b1 | inter-pair | 2.884 | 6.884 | 82 | 81 |
| switch-b1 | mgmt | 2.884 | 6.884 | 31 | 27 |
| switch-b2 | ether1 | 2.884 | 6.885 | 30 | 29 |
| switch-b2 | ether2 | 2.884 | 6.885 | 15 | 10 |
| switch-b2 | ether3 | 2.884 | 6.885 | 8 | 4 |
| switch-b2 | ether4 | 2.884 | 6.885 | 8 | 4 |
| switch-b2 | host1 | 2.884 | 6.885 | 8 | 4 |
| switch-b2 | inter-pair | 2.884 | 6.885 | 8 | 4 |
| switch-b2 | lo | 2.884 | 6.885 | 1 | 1 |
| switch-b2 | mgmt | 2.884 | 6.885 | 32 | 31 |

**Reboot switch-b1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.884 | 40.888 | 350 | 298 |
| switch-a1 | ether2 | 6.884 | 40.888 | 93 | 89 |
| switch-a1 | ether3 | 6.884 | 40.888 | 557 | 429 |
| switch-a1 | ether4 | 6.884 | 40.888 | 434 | 585 |
| switch-a1 | host2 | 6.884 | 40.888 | 434 | 585 |
| switch-a1 | inter-pair | 6.884 | 40.888 | 557 | 429 |
| switch-a1 | lo | 6.884 | 40.888 | 1 | 1 |
| switch-a1 | mgmt | 6.884 | 40.888 | 352 | 297 |
| switch-a2 | ether1 | 6.885 | 40.889 | 345 | 305 |
| switch-a2 | ether2 | 6.885 | 40.889 | 91 | 95 |
| switch-a2 | ether3 | 6.885 | 40.889 | 36 | 68 |
| switch-a2 | ether4 | 6.885 | 40.889 | 71 | 32 |
| switch-a2 | host2 | 6.885 | 40.889 | 71 | 32 |
| switch-a2 | inter-pair | 6.885 | 40.889 | 36 | 68 |
| switch-a2 | lo | 6.885 | 40.889 | 1 | 1 |
| switch-a2 | mgmt | 6.885 | 40.889 | 347 | 304 |
| switch-b1 | ether1 | 6.884 | 41.164 | 365 | 296 |
| switch-b1 | ether2 | 6.884 | 41.164 | 100 | 138 |
| switch-b1 | ether3 | 6.884 | 41.164 | 416 | 480 |
| switch-b1 | ether4 | 6.884 | 41.164 | 431 | 380 |
| switch-b1 | bridge | 6.884 | 41.164 | 11 | 0 |
| switch-b1 | host1 | 6.884 | 41.164 | 431 | 380 |
| switch-b1 | inter-pair | 6.884 | 41.164 | 416 | 480 |
| switch-b1 | lo | 6.884 | 41.164 | 1 | 1 |
| switch-b1 | mgmt | 6.884 | 41.164 | 338 | 277 |
| switch-b2 | ether1 | 6.885 | 40.888 | 334 | 299 |
| switch-b2 | ether2 | 6.885 | 40.888 | 145 | 107 |
| switch-b2 | ether3 | 6.885 | 40.888 | 68 | 36 |
| switch-b2 | ether4 | 6.885 | 40.888 | 73 | 142 |
| switch-b2 | bridge | 6.885 | 40.888 | 4 | 0 |
| switch-b2 | host1 | 6.885 | 40.888 | 73 | 142 |
| switch-b2 | inter-pair | 6.885 | 40.888 | 68 | 36 |
| switch-b2 | lo | 6.885 | 40.888 | 1 | 1 |
| switch-b2 | mgmt | 6.885 | 40.888 | 336 | 298 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 40.888 | 43.888 | 23 | 19 |
| switch-a1 | ether2 | 40.888 | 43.888 | 8 | 8 |
| switch-a1 | ether3 | 40.888 | 43.888 | 60 | 61 |
| switch-a1 | ether4 | 40.888 | 43.888 | 61 | 61 |
| switch-a1 | host2 | 40.888 | 43.888 | 61 | 61 |
| switch-a1 | inter-pair | 40.888 | 43.888 | 60 | 61 |
| switch-a1 | mgmt | 40.888 | 43.888 | 23 | 19 |
| switch-a2 | ether1 | 40.889 | 43.889 | 23 | 23 |
| switch-a2 | ether2 | 40.889 | 43.889 | 6 | 6 |
| switch-a2 | ether3 | 40.889 | 43.889 | 2 | 3 |
| switch-a2 | ether4 | 40.889 | 43.889 | 2 | 3 |
| switch-a2 | host2 | 40.889 | 43.889 | 2 | 3 |
| switch-a2 | inter-pair | 40.889 | 43.889 | 2 | 3 |
| switch-a2 | mgmt | 40.889 | 43.889 | 23 | 23 |
| switch-b1 | ether1 | 41.164 | 44.164 | 25 | 21 |
| switch-b1 | ether2 | 41.164 | 44.164 | 8 | 8 |
| switch-b1 | ether3 | 41.164 | 44.164 | 60 | 60 |
| switch-b1 | ether4 | 41.164 | 44.164 | 60 | 60 |
| switch-b1 | host1 | 41.164 | 44.164 | 60 | 60 |
| switch-b1 | inter-pair | 41.164 | 44.164 | 60 | 60 |
| switch-b1 | mgmt | 41.164 | 44.164 | 25 | 21 |
| switch-b2 | ether1 | 40.888 | 43.888 | 24 | 23 |
| switch-b2 | ether2 | 40.888 | 43.888 | 8 | 8 |
| switch-b2 | ether3 | 40.888 | 43.888 | 3 | 2 |
| switch-b2 | ether4 | 40.888 | 43.888 | 3 | 3 |
| switch-b2 | host1 | 40.888 | 43.888 | 3 | 3 |
| switch-b2 | inter-pair | 40.888 | 43.888 | 3 | 2 |
| switch-b2 | mgmt | 40.888 | 43.888 | 24 | 23 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 45 samples, 0 unreachable, longest interval 1.00106 s.
- host2 · 45 samples, 0 unreachable, longest interval 1.00578 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.115 | 2.885 | 61 | 61 |
| host1 | eth2 | -0.115 | 2.885 | 3 | 3 |
| host2 | eth1 | -0.115 | 2.891 | 61 | 61 |
| host2 | eth2 | -0.115 | 2.891 | 3 | 2 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.885 | 6.885 | 80 | 79 |
| host1 | eth2 | 2.885 | 6.885 | 4 | 9 |
| host2 | eth1 | 2.891 | 6.891 | 80 | 80 |
| host2 | eth2 | 2.891 | 6.891 | 4 | 8 |

**Reboot switch-b1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.885 | 40.890 | 418 | 445 |
| host1 | eth2 | 6.885 | 40.890 | 141 | 73 |
| host2 | eth1 | 6.891 | 40.895 | 585 | 435 |
| host2 | eth2 | 6.891 | 40.895 | 33 | 71 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 40.890 | 43.891 | 60 | 60 |
| host1 | eth2 | 40.890 | 43.891 | 3 | 3 |
| host2 | eth1 | 40.895 | 43.895 | 60 | 59 |
| host2 | eth2 | 40.895 | 43.895 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.245 | test | reboot-b-primary started in lab two-pair-strict |
| -1.707 | state | lab state before the test, try 1: pass |
| -1.663 | switch-a1 log | script,info networka reboot-b-primary start |
| -1.626 | switch-a2 log | script,info networka reboot-b-primary start |
| -1.588 | switch-b1 log | script,info networka reboot-b-primary start |
| -1.550 | switch-b2 log | script,info networka reboot-b-primary start |
| -1.540 | switch log | marker 'networka reboot-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.118 | state | check before the steps: pass |
| -0.118 | state | All four switches run RouterOS 7.26rc2. pass |
| -0.118 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.118 | state | All four switches run with spanning tree off. pass |
| -0.118 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.118 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.118 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.118 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.117 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.117 | state | watching host bonds on host1, host2 |
| -0.117 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.116 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.116 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.116 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.115 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f8:29:03 |
| -0.115 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f8:29:03 |
| -0.115 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:aa:37:03 |
| -0.115 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:aa:37:03 |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.820 | quiet window | clean |
| 3.820 | step | Baseline |
| 7.821 | step | Reboot switch-b1 |
| 7.896 | reboot | dispatching the reboot to switch-b1 |
| 7.936 | switch-b2 log | bridge,warning "bridge" peer rebooted |
| 7.937 | switch-b2 log | bridge,warning "bridge" peer link down |
| 7.938 | switch-b1 log | bridge,warning "bridge" peer disconnected |
| 7.939 | switch-b1 log | bridge,warning "bridge" peer link down |
| 7.944 | reboot | switch-b1 command returned: accepted |
| 8.108 | host1-to-host2 | 82 pings lost at one ping every 100 ms, traffic stopped for 8.296 to 8.504 s, reply absent at source, request absent at destination |
| 8.112 | host2-to-host1 | 81 pings lost at one ping every 100 ms, traffic stopped for 8.324 to 8.528 s, request absent at destination |
| 8.884 | switch-b1 MLAG | unreachable: Device did not acknowledge the command |
| 8.885 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.886 | host1 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:f8:29:03 → 52:54:00:77:5f:03; between 7.885 and 8.934 s |
| 10.887 | host1 eth1 | eligible yes → no; between 9.886 and 10.942 s |
| 13.888 | host1 eth1 | partner system 52:54:00:f8:29:03 → 00:00:00:00:00:00; between 12.887 and 13.953 s |
| 13.888 | host1 eth2 | eligible no → yes; between 12.887 and 13.953 s |
| 14.892 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.888 | host1 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:f8:29:03; between 14.887 and 15.942 s |
| 16.717 | switch-b1 log | interface,info lo link up |
| 16.717 | switch-b1 log | interface,info mgmt link up |
| 16.717 | switch-b1 log | interface,info inter-pair link up |
| 16.717 | switch-b1 log | interface,info host1 link up |
| 18.068 | host1-to-host2 | 51 pings lost at one ping every 100 ms, traffic stopped for 5.2 to 5.412 s, reply absent at source, request absent at destination |
| 18.100 | host2-to-host1 | 50 pings lost at one ping every 100 ms, traffic stopped for 5.096 to 5.304 s, request absent at destination |
| 18.672 | recovery | full lab state after reboot of switch-b1: fail |
| 21.486 | switch-b1 log | bridge,warning "bridge" peer link down |
| 22.944 | switch-b1 log | interface,info inter-pair link down |
| 22.945 | switch-b1 log | interface,info inter-pair link up |
| 22.956 | switch-b1 log | interface,info host1 link down |
| 22.959 | switch-b1 log | interface,info host1 link up |
| 23.162 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.886 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.889 | host1 eth1 | eligible no → yes; between 22.888 and 23.943 s |
| 23.889 | host1 eth2 | aggregator 2 → 1, partner system 52:54:00:77:5f:03 → 52:54:00:f8:29:03; between 22.888 and 23.943 s |
| 25.178 | recovery | full lab state after reboot of switch-b1: pass |
| 41.179 | step | Reboot recovery |
| 44.179 | state | MLAG-state sampling stopped |
| 44.179 | state | host-bond sampling stopped |
| 44.180 | steps | last step ended |
| 46.253 | state | check after the steps: pass |
| 46.253 | state | All four switches run RouterOS 7.26rc2. pass |
| 46.253 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 46.253 | state | All four switches run with spanning tree off. pass |
| 46.253 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 46.253 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 46.253 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 46.253 | state | Both cables of every host are eligible in its LACP bond. pass |
| 46.253 | streams | measurement ended; captures wait for final replies |
| 46.764 | stopped | captures and streams stopped |
| 46.785 | switch-a1 log | script,info networka reboot-b-primary end |
| 46.824 | switch-a2 log | script,info networka reboot-b-primary end |
| 46.853 | switch-b1 log | script,info networka reboot-b-primary end |
| 46.887 | switch-b2 log | script,info networka reboot-b-primary end |
| 46.888 | switch log | marker 'networka reboot-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
