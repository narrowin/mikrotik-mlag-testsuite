# FAIL — reboot-b-primary

Reboot switch-b1 in its checked MLAG primary role of pair B and measure both directions between the hosts.

- Step Reboot switch-b1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b1 | host1:bond0 → host2:bond0 | 5 s | 127 at one ping every 100 ms | 7.696 to 7.90402 s | fail |
| Reboot switch-b1 | host2:bond0 → host1:bond0 | 5 s | 127 at one ping every 100 ms | 7.696 to 7.90403 s | fail |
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

- Uptime before dispatch was 221 s. The switch reported 6 s at +9.22481 s.
- Full lab state was pass at +16.5994 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 44 samples, 0 unreachable, longest interval 1.00012 s.
- switch-a2 · 44 samples, 0 unreachable, longest interval 1.00018 s.
- switch-b1 · 39 samples, 2 unreachable, longest interval 5.00897 s.
- switch-b2 · 44 samples, 0 unreachable, longest interval 1.00137 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b1**: first state other than connected: switch-b2 connecting at 8.884 s; first unreachable sample: switch-b1 at 8.883 s; traffic back: host1-to-host2 at 15.906 s, host2-to-host1 at 15.914 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.119 | 3.882 | 59 | 52 |
| switch-a1 | ether2 | -0.119 | 3.882 | 17 | 10 |
| switch-a1 | ether3 | -0.119 | 3.882 | 76 | 77 |
| switch-a1 | ether4 | -0.119 | 3.882 | 80 | 72 |
| switch-a1 | host2 | -0.119 | 3.882 | 80 | 72 |
| switch-a1 | inter-pair | -0.119 | 3.882 | 76 | 77 |
| switch-a1 | lo | -0.119 | 3.882 | 1 | 1 |
| switch-a1 | mgmt | -0.119 | 3.882 | 60 | 53 |
| switch-a2 | ether1 | -0.118 | 3.882 | 150 | 108 |
| switch-a2 | ether2 | -0.118 | 3.882 | 10 | 17 |
| switch-a2 | ether3 | -0.118 | 3.882 | 4 | 4 |
| switch-a2 | ether4 | -0.118 | 3.882 | 4 | 4 |
| switch-a2 | host2 | -0.118 | 3.882 | 4 | 4 |
| switch-a2 | inter-pair | -0.118 | 3.882 | 4 | 4 |
| switch-a2 | mgmt | -0.118 | 3.882 | 150 | 108 |
| switch-b1 | ether1 | -0.118 | 3.883 | 65 | 55 |
| switch-b1 | ether2 | -0.118 | 3.883 | 19 | 10 |
| switch-b1 | ether3 | -0.118 | 3.883 | 72 | 73 |
| switch-b1 | ether4 | -0.118 | 3.883 | 76 | 67 |
| switch-b1 | host1 | -0.118 | 3.883 | 76 | 67 |
| switch-b1 | inter-pair | -0.118 | 3.883 | 72 | 73 |
| switch-b1 | lo | -0.118 | 3.883 | 1 | 1 |
| switch-b1 | mgmt | -0.118 | 3.883 | 66 | 56 |
| switch-b2 | ether1 | -0.117 | 3.883 | 66 | 51 |
| switch-b2 | ether2 | -0.117 | 3.883 | 10 | 19 |
| switch-b2 | ether3 | -0.117 | 3.883 | 4 | 3 |
| switch-b2 | ether4 | -0.117 | 3.883 | 3 | 3 |
| switch-b2 | host1 | -0.117 | 3.883 | 3 | 3 |
| switch-b2 | inter-pair | -0.117 | 3.883 | 4 | 3 |
| switch-b2 | mgmt | -0.117 | 3.883 | 65 | 50 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.882 | 7.882 | 29 | 28 |
| switch-a1 | ether2 | 3.882 | 7.882 | 8 | 10 |
| switch-a1 | ether3 | 3.882 | 7.882 | 80 | 79 |
| switch-a1 | ether4 | 3.882 | 7.882 | 80 | 80 |
| switch-a1 | host2 | 3.882 | 7.882 | 80 | 80 |
| switch-a1 | inter-pair | 3.882 | 7.882 | 80 | 79 |
| switch-a1 | mgmt | 3.882 | 7.882 | 29 | 28 |
| switch-a2 | ether1 | 3.882 | 7.883 | 30 | 29 |
| switch-a2 | ether2 | 3.882 | 7.883 | 10 | 8 |
| switch-a2 | ether3 | 3.882 | 7.883 | 4 | 3 |
| switch-a2 | ether4 | 3.882 | 7.883 | 4 | 4 |
| switch-a2 | host2 | 3.882 | 7.883 | 4 | 4 |
| switch-a2 | inter-pair | 3.882 | 7.883 | 4 | 3 |
| switch-a2 | mgmt | 3.882 | 7.883 | 30 | 29 |
| switch-b1 | ether1 | 3.883 | 7.883 | 30 | 27 |
| switch-b1 | ether2 | 3.883 | 7.883 | 9 | 9 |
| switch-b1 | ether3 | 3.883 | 7.883 | 82 | 81 |
| switch-b1 | ether4 | 3.883 | 7.883 | 82 | 82 |
| switch-b1 | host1 | 3.883 | 7.883 | 82 | 82 |
| switch-b1 | inter-pair | 3.883 | 7.883 | 82 | 81 |
| switch-b1 | mgmt | 3.883 | 7.883 | 30 | 27 |
| switch-b2 | ether1 | 3.883 | 7.884 | 31 | 29 |
| switch-b2 | ether2 | 3.883 | 7.884 | 10 | 10 |
| switch-b2 | ether3 | 3.883 | 7.884 | 4 | 4 |
| switch-b2 | ether4 | 3.883 | 7.884 | 4 | 4 |
| switch-b2 | host1 | 3.883 | 7.884 | 4 | 4 |
| switch-b2 | inter-pair | 3.883 | 7.884 | 4 | 4 |
| switch-b2 | mgmt | 3.883 | 7.884 | 31 | 29 |

**Reboot switch-b1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.882 | 39.885 | 315 | 272 |
| switch-a1 | ether2 | 7.882 | 39.885 | 89 | 85 |
| switch-a1 | ether3 | 7.882 | 39.885 | 511 | 398 |
| switch-a1 | ether4 | 7.882 | 39.885 | 403 | 570 |
| switch-a1 | host2 | 7.882 | 39.885 | 403 | 570 |
| switch-a1 | inter-pair | 7.882 | 39.885 | 511 | 398 |
| switch-a1 | lo | 7.882 | 39.885 | 1 | 1 |
| switch-a1 | mgmt | 7.882 | 39.885 | 317 | 272 |
| switch-a2 | ether1 | 7.883 | 39.886 | 312 | 278 |
| switch-a2 | ether2 | 7.883 | 39.886 | 85 | 89 |
| switch-a2 | ether3 | 7.883 | 39.886 | 34 | 88 |
| switch-a2 | ether4 | 7.883 | 39.886 | 90 | 30 |
| switch-a2 | host2 | 7.883 | 39.886 | 90 | 30 |
| switch-a2 | inter-pair | 7.883 | 39.886 | 34 | 88 |
| switch-a2 | lo | 7.883 | 39.886 | 1 | 1 |
| switch-a2 | mgmt | 7.883 | 39.886 | 314 | 278 |
| switch-b1 | ether1 | 7.883 | 40.178 | 361 | 298 |
| switch-b1 | ether2 | 7.883 | 40.178 | 94 | 89 |
| switch-b1 | ether3 | 7.883 | 40.178 | 374 | 436 |
| switch-b1 | ether4 | 7.883 | 40.178 | 387 | 386 |
| switch-b1 | bridge | 7.883 | 40.178 | 10 | 0 |
| switch-b1 | host1 | 7.883 | 40.178 | 387 | 386 |
| switch-b1 | inter-pair | 7.883 | 40.178 | 374 | 436 |
| switch-b1 | lo | 7.883 | 40.178 | 1 | 1 |
| switch-b1 | mgmt | 7.883 | 40.178 | 335 | 277 |
| switch-b2 | ether1 | 7.884 | 39.888 | 313 | 271 |
| switch-b2 | ether2 | 7.884 | 39.888 | 92 | 101 |
| switch-b2 | ether3 | 7.884 | 39.888 | 87 | 34 |
| switch-b2 | ether4 | 7.884 | 39.888 | 71 | 116 |
| switch-b2 | bridge | 7.884 | 39.888 | 4 | 0 |
| switch-b2 | host1 | 7.884 | 39.888 | 71 | 116 |
| switch-b2 | inter-pair | 7.884 | 39.888 | 87 | 34 |
| switch-b2 | lo | 7.884 | 39.888 | 1 | 1 |
| switch-b2 | mgmt | 7.884 | 39.888 | 315 | 271 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 39.885 | 42.886 | 24 | 22 |
| switch-a1 | ether2 | 39.885 | 42.886 | 6 | 10 |
| switch-a1 | ether3 | 39.885 | 42.886 | 61 | 61 |
| switch-a1 | ether4 | 39.885 | 42.886 | 61 | 61 |
| switch-a1 | host2 | 39.885 | 42.886 | 61 | 61 |
| switch-a1 | inter-pair | 39.885 | 42.886 | 61 | 61 |
| switch-a1 | mgmt | 39.885 | 42.886 | 24 | 22 |
| switch-a2 | ether1 | 39.886 | 42.886 | 24 | 21 |
| switch-a2 | ether2 | 39.886 | 42.886 | 10 | 6 |
| switch-a2 | ether3 | 39.886 | 42.886 | 2 | 7 |
| switch-a2 | ether4 | 39.886 | 42.886 | 6 | 3 |
| switch-a2 | host2 | 39.886 | 42.886 | 6 | 3 |
| switch-a2 | inter-pair | 39.886 | 42.886 | 2 | 7 |
| switch-a2 | mgmt | 39.886 | 42.886 | 24 | 21 |
| switch-b1 | ether1 | 40.178 | 43.179 | 29 | 23 |
| switch-b1 | ether2 | 40.178 | 43.179 | 7 | 11 |
| switch-b1 | ether3 | 40.178 | 43.179 | 61 | 61 |
| switch-b1 | ether4 | 40.178 | 43.179 | 61 | 61 |
| switch-b1 | host1 | 40.178 | 43.179 | 61 | 61 |
| switch-b1 | inter-pair | 40.178 | 43.179 | 61 | 61 |
| switch-b1 | mgmt | 40.178 | 43.179 | 29 | 23 |
| switch-b2 | ether1 | 39.888 | 42.889 | 23 | 23 |
| switch-b2 | ether2 | 39.888 | 42.889 | 11 | 7 |
| switch-b2 | ether3 | 39.888 | 42.889 | 8 | 3 |
| switch-b2 | ether4 | 39.888 | 42.889 | 8 | 3 |
| switch-b2 | host1 | 39.888 | 42.889 | 8 | 3 |
| switch-b2 | inter-pair | 39.888 | 42.889 | 8 | 3 |
| switch-b2 | lo | 39.888 | 42.889 | 1 | 1 |
| switch-b2 | mgmt | 39.888 | 42.889 | 25 | 25 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 44 samples, 0 unreachable, longest interval 1.0013 s.
- host2 · 44 samples, 0 unreachable, longest interval 1.00199 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.117 | 3.885 | 80 | 89 |
| host1 | eth2 | -0.117 | 3.885 | 4 | 4 |
| host2 | eth1 | -0.116 | 3.885 | 80 | 88 |
| host2 | eth2 | -0.116 | 3.885 | 4 | 4 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.885 | 7.885 | 82 | 82 |
| host1 | eth2 | 3.885 | 7.885 | 4 | 3 |
| host2 | eth1 | 3.885 | 7.885 | 82 | 82 |
| host2 | eth2 | 3.885 | 7.885 | 3 | 4 |

**Reboot switch-b1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.885 | 39.890 | 434 | 410 |
| host1 | eth2 | 7.885 | 39.890 | 116 | 71 |
| host2 | eth1 | 7.885 | 39.892 | 571 | 403 |
| host2 | eth2 | 7.885 | 39.892 | 31 | 90 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 39.890 | 42.890 | 61 | 61 |
| host1 | eth2 | 39.890 | 42.890 | 3 | 8 |
| host2 | eth1 | 39.892 | 42.893 | 60 | 60 |
| host2 | eth2 | 39.892 | 42.893 | 3 | 6 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.163 | test | reboot-b-primary started in lab two-pair |
| -0.522 | state | lab state before the test, try 1: pass |
| -0.488 | switch-a1 log | script,info networka reboot-b-primary start |
| -0.446 | switch-a2 log | script,info networka reboot-b-primary start |
| -0.424 | switch-b1 log | script,info networka reboot-b-primary start |
| -0.384 | switch-b2 log | script,info networka reboot-b-primary start |
| -0.379 | switch log | marker 'networka reboot-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.119 | state | check before the steps: pass |
| -0.119 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.119 | state | All four switches run with spanning tree off. pass |
| -0.119 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.119 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.119 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.119 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.119 | state | watching host bonds on host1, host2 |
| -0.119 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.118 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.118 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.117 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.117 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f9:b3:03 |
| -0.117 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f9:b3:03 |
| -0.116 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:50:06:03 |
| -0.116 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:50:06:03 |
| -0.061 | capture | started at host1:bond0 |
| -0.061 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.895 | quiet window | clean |
| 3.895 | step | Baseline |
| 7.895 | step | Reboot switch-b1 |
| 7.985 | reboot | dispatching the reboot to switch-b1 |
| 8.024 | switch-b2 log | bridge,warning "bridge" peer rebooted |
| 8.024 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.027 | switch-b1 log | bridge,warning "bridge" peer disconnected |
| 8.027 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.028 | reboot | switch-b1 command returned: accepted |
| 8.210 | host1-to-host2 | 75 pings lost at one ping every 100 ms, traffic stopped for 7.696 to 7.904 s, reply absent at source, request absent at destination |
| 8.218 | host2-to-host1 | 75 pings lost at one ping every 100 ms, traffic stopped for 7.696 to 7.904 s, request absent at destination |
| 8.883 | switch-b1 MLAG | unreachable: Device did not acknowledge the command |
| 8.884 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 10.887 | host1 eth1 | eligible yes → no; between 9.886 and 10.937 s |
| 13.887 | host1 eth1 | aggregator 1 → 2, partner system 52:54:00:f9:b3:03 → 00:00:00:00:00:00; between 12.886 and 13.955 s |
| 14.892 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.887 | host1 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:f9:b3:03; between 14.887 and 15.935 s |
| 16.295 | switch-b1 log | interface,info lo link up |
| 16.295 | switch-b1 log | interface,info mgmt link up |
| 16.295 | switch-b1 log | interface,info inter-pair link up |
| 16.295 | switch-b1 log | interface,info host1 link up |
| 17.659 | host1-to-host2 | 52 pings lost at one ping every 100 ms, traffic stopped for 5.303 to 5.516 s, request absent at destination |
| 17.682 | host2-to-host1 | 52 pings lost at one ping every 100 ms, traffic stopped for 5.304 to 5.512 s, request absent at destination |
| 18.411 | recovery | full lab state after reboot of switch-b1: fail |
| 21.002 | switch-b1 log | bridge,warning "bridge" peer link down |
| 23.029 | switch-b1 log | interface,info inter-pair link down |
| 23.030 | switch-b1 log | interface,info inter-pair link up |
| 23.036 | switch-b1 log | interface,info host1 link down |
| 23.038 | switch-b1 log | interface,info host1 link up |
| 23.177 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.887 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.888 | host1 eth1 | eligible no → yes; between 22.887 and 23.938 s |
| 24.584 | recovery | full lab state after reboot of switch-b1: pass |
| 40.585 | step | Reboot recovery |
| 43.586 | state | MLAG-state sampling stopped |
| 43.586 | state | host-bond sampling stopped |
| 43.586 | steps | last step ended |
| 44.444 | state | check after the steps: pass |
| 44.444 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 44.444 | state | All four switches run with spanning tree off. pass |
| 44.444 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 44.444 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 44.444 | state | Both cables of every host are eligible in its LACP bond. pass |
| 44.444 | streams | measurement ended; captures wait for final replies |
| 44.954 | stopped | captures and streams stopped |
| 44.978 | switch-a1 log | script,info networka reboot-b-primary end |
| 45.013 | switch-a2 log | script,info networka reboot-b-primary end |
| 45.037 | switch-b1 log | script,info networka reboot-b-primary end |
| 45.078 | switch-b2 log | script,info networka reboot-b-primary end |
| 45.083 | switch log | marker 'networka reboot-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
