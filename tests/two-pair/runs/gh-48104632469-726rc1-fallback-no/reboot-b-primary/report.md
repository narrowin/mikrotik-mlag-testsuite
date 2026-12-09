# FAIL — reboot-b-primary

Reboot switch-b1 in its checked MLAG primary role of pair B and measure both directions between the hosts.

- Step Reboot switch-b1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b1 | host1:bond0 → host2:bond0 | 5 s | 172 at one ping every 100 ms | 17.784 to 17.9931 s | fail |
| Reboot switch-b1 | host2:bond0 → host1:bond0 | 5 s | 172 at one ping every 100 ms | 17.784 to 17.9921 s | fail |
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

- Uptime before dispatch was 166 s. The switch reported 13 s at +16.2363 s.
- Full lab state was pass at +23.6223 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 51 samples, 0 unreachable, longest interval 1.00032 s.
- switch-a2 · 51 samples, 0 unreachable, longest interval 1.0005 s.
- switch-b1 · 40 samples, 3 unreachable, longest interval 5.00977 s.
- switch-b2 · 51 samples, 0 unreachable, longest interval 1.00251 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b1**: first state other than connected: switch-b2 connecting at 8.891 s; first unreachable sample: switch-b1 at 8.887 s; traffic back: host1-to-host2 at 25.997 s, host2-to-host1 at 25.997 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.115 | 2.885 | 23 | 22 |
| switch-a1 | ether2 | -0.115 | 2.885 | 6 | 6 |
| switch-a1 | ether3 | -0.115 | 2.885 | 55 | 55 |
| switch-a1 | ether4 | -0.115 | 2.885 | 55 | 54 |
| switch-a1 | host2 | -0.115 | 2.885 | 55 | 54 |
| switch-a1 | inter-pair | -0.115 | 2.885 | 55 | 55 |
| switch-a1 | mgmt | -0.115 | 2.885 | 22 | 21 |
| switch-a2 | ether1 | -0.115 | 2.885 | 42 | 33 |
| switch-a2 | ether2 | -0.115 | 2.885 | 6 | 6 |
| switch-a2 | ether3 | -0.115 | 2.885 | 2 | 3 |
| switch-a2 | ether4 | -0.115 | 2.885 | 2 | 3 |
| switch-a2 | host2 | -0.115 | 2.885 | 2 | 3 |
| switch-a2 | inter-pair | -0.115 | 2.885 | 2 | 3 |
| switch-a2 | mgmt | -0.115 | 2.885 | 42 | 33 |
| switch-b1 | ether1 | -0.114 | 2.886 | 23 | 20 |
| switch-b1 | ether2 | -0.114 | 2.886 | 6 | 6 |
| switch-b1 | ether3 | -0.114 | 2.886 | 59 | 59 |
| switch-b1 | ether4 | -0.114 | 2.886 | 58 | 59 |
| switch-b1 | host1 | -0.114 | 2.886 | 58 | 59 |
| switch-b1 | inter-pair | -0.114 | 2.886 | 59 | 59 |
| switch-b1 | mgmt | -0.114 | 2.886 | 22 | 19 |
| switch-b2 | ether1 | -0.113 | 2.888 | 24 | 23 |
| switch-b2 | ether2 | -0.113 | 2.888 | 6 | 6 |
| switch-b2 | ether3 | -0.113 | 2.888 | 3 | 2 |
| switch-b2 | ether4 | -0.113 | 2.888 | 3 | 3 |
| switch-b2 | host1 | -0.113 | 2.888 | 3 | 3 |
| switch-b2 | inter-pair | -0.113 | 2.888 | 3 | 2 |
| switch-b2 | mgmt | -0.113 | 2.888 | 23 | 22 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.885 | 6.885 | 32 | 30 |
| switch-a1 | ether2 | 2.885 | 6.885 | 10 | 10 |
| switch-a1 | ether3 | 2.885 | 6.885 | 81 | 81 |
| switch-a1 | ether4 | 2.885 | 6.885 | 81 | 82 |
| switch-a1 | host2 | 2.885 | 6.885 | 81 | 82 |
| switch-a1 | inter-pair | 2.885 | 6.885 | 81 | 81 |
| switch-a1 | mgmt | 2.885 | 6.885 | 32 | 30 |
| switch-a2 | ether1 | 2.885 | 6.886 | 30 | 28 |
| switch-a2 | ether2 | 2.885 | 6.886 | 10 | 10 |
| switch-a2 | ether3 | 2.885 | 6.886 | 4 | 4 |
| switch-a2 | ether4 | 2.885 | 6.886 | 4 | 3 |
| switch-a2 | host2 | 2.885 | 6.886 | 4 | 3 |
| switch-a2 | inter-pair | 2.885 | 6.886 | 4 | 4 |
| switch-a2 | mgmt | 2.885 | 6.886 | 29 | 27 |
| switch-b1 | ether1 | 2.886 | 6.887 | 31 | 28 |
| switch-b1 | ether2 | 2.886 | 6.887 | 9 | 9 |
| switch-b1 | ether3 | 2.886 | 6.887 | 81 | 81 |
| switch-b1 | ether4 | 2.886 | 6.887 | 82 | 82 |
| switch-b1 | host1 | 2.886 | 6.887 | 82 | 82 |
| switch-b1 | inter-pair | 2.886 | 6.887 | 81 | 81 |
| switch-b1 | mgmt | 2.886 | 6.887 | 31 | 28 |
| switch-b2 | ether1 | 2.888 | 6.890 | 29 | 27 |
| switch-b2 | ether2 | 2.888 | 6.890 | 9 | 9 |
| switch-b2 | ether3 | 2.888 | 6.890 | 4 | 4 |
| switch-b2 | ether4 | 2.888 | 6.890 | 3 | 4 |
| switch-b2 | host1 | 2.888 | 6.890 | 3 | 4 |
| switch-b2 | inter-pair | 2.888 | 6.890 | 4 | 4 |
| switch-b2 | mgmt | 2.888 | 6.890 | 29 | 27 |

**Reboot switch-b1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.885 | 46.889 | 379 | 330 |
| switch-a1 | ether2 | 6.885 | 46.889 | 115 | 109 |
| switch-a1 | ether3 | 6.885 | 46.889 | 719 | 466 |
| switch-a1 | ether4 | 6.885 | 46.889 | 478 | 787 |
| switch-a1 | host2 | 6.885 | 46.889 | 478 | 787 |
| switch-a1 | inter-pair | 6.885 | 46.889 | 719 | 466 |
| switch-a1 | lo | 6.885 | 46.889 | 1 | 1 |
| switch-a1 | mgmt | 6.885 | 46.889 | 381 | 329 |
| switch-a2 | ether1 | 6.886 | 46.890 | 376 | 339 |
| switch-a2 | ether2 | 6.886 | 46.890 | 109 | 115 |
| switch-a2 | ether3 | 6.886 | 46.890 | 42 | 198 |
| switch-a2 | ether4 | 6.886 | 46.890 | 201 | 39 |
| switch-a2 | host2 | 6.886 | 46.890 | 201 | 39 |
| switch-a2 | inter-pair | 6.886 | 46.890 | 42 | 198 |
| switch-a2 | lo | 6.886 | 46.890 | 1 | 1 |
| switch-a2 | mgmt | 6.886 | 46.890 | 378 | 338 |
| switch-b1 | ether1 | 6.887 | 47.179 | 352 | 290 |
| switch-b1 | ether2 | 6.887 | 47.179 | 85 | 71 |
| switch-b1 | ether3 | 6.887 | 47.179 | 446 | 489 |
| switch-b1 | ether4 | 6.887 | 47.179 | 495 | 435 |
| switch-b1 | bridge | 6.887 | 47.179 | 2 | 0 |
| switch-b1 | host1 | 6.887 | 47.179 | 495 | 435 |
| switch-b1 | inter-pair | 6.887 | 47.179 | 446 | 489 |
| switch-b1 | lo | 6.887 | 47.179 | 2 | 2 |
| switch-b1 | mgmt | 6.887 | 47.179 | 328 | 273 |
| switch-b2 | ether1 | 6.890 | 46.896 | 380 | 336 |
| switch-b2 | ether2 | 6.890 | 46.896 | 80 | 93 |
| switch-b2 | ether3 | 6.890 | 46.896 | 198 | 42 |
| switch-b2 | ether4 | 6.890 | 46.896 | 51 | 189 |
| switch-b2 | bridge | 6.890 | 46.896 | 4 | 0 |
| switch-b2 | host1 | 6.890 | 46.896 | 51 | 189 |
| switch-b2 | inter-pair | 6.890 | 46.896 | 198 | 42 |
| switch-b2 | lo | 6.890 | 46.896 | 2 | 2 |
| switch-b2 | mgmt | 6.890 | 46.896 | 384 | 337 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 46.889 | 49.890 | 25 | 24 |
| switch-a1 | ether2 | 46.889 | 49.890 | 8 | 13 |
| switch-a1 | ether3 | 46.889 | 49.890 | 61 | 61 |
| switch-a1 | ether4 | 46.889 | 49.890 | 61 | 61 |
| switch-a1 | host2 | 46.889 | 49.890 | 61 | 61 |
| switch-a1 | inter-pair | 46.889 | 49.890 | 61 | 61 |
| switch-a1 | mgmt | 46.889 | 49.890 | 25 | 24 |
| switch-a2 | ether1 | 46.890 | 49.890 | 23 | 20 |
| switch-a2 | ether2 | 46.890 | 49.890 | 13 | 8 |
| switch-a2 | ether3 | 46.890 | 49.890 | 7 | 3 |
| switch-a2 | ether4 | 46.890 | 49.890 | 7 | 3 |
| switch-a2 | host2 | 46.890 | 49.890 | 7 | 3 |
| switch-a2 | inter-pair | 46.890 | 49.890 | 7 | 3 |
| switch-a2 | lo | 46.890 | 49.890 | 1 | 1 |
| switch-a2 | mgmt | 46.890 | 49.890 | 25 | 22 |
| switch-b1 | ether1 | 47.179 | 50.179 | 28 | 21 |
| switch-b1 | ether2 | 47.179 | 50.179 | 8 | 12 |
| switch-b1 | ether3 | 47.179 | 50.179 | 61 | 61 |
| switch-b1 | ether4 | 47.179 | 50.179 | 61 | 61 |
| switch-b1 | host1 | 47.179 | 50.179 | 61 | 61 |
| switch-b1 | inter-pair | 47.179 | 50.179 | 61 | 61 |
| switch-b1 | mgmt | 47.179 | 50.179 | 28 | 21 |
| switch-b2 | ether1 | 46.896 | 49.896 | 24 | 23 |
| switch-b2 | ether2 | 46.896 | 49.896 | 12 | 8 |
| switch-b2 | ether3 | 46.896 | 49.896 | 3 | 7 |
| switch-b2 | ether4 | 46.896 | 49.896 | 7 | 3 |
| switch-b2 | host1 | 46.896 | 49.896 | 7 | 3 |
| switch-b2 | inter-pair | 46.896 | 49.896 | 3 | 7 |
| switch-b2 | mgmt | 46.896 | 49.896 | 24 | 23 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 51 samples, 0 unreachable, longest interval 1.00287 s.
- host2 · 51 samples, 0 unreachable, longest interval 1.00187 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.114 | 2.886 | 61 | 60 |
| host1 | eth2 | -0.114 | 2.886 | 3 | 3 |
| host2 | eth1 | -0.114 | 2.887 | 61 | 61 |
| host2 | eth2 | -0.114 | 2.887 | 3 | 2 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.886 | 6.887 | 80 | 80 |
| host1 | eth2 | 2.886 | 6.887 | 4 | 3 |
| host2 | eth1 | 2.887 | 6.888 | 80 | 79 |
| host2 | eth2 | 2.887 | 6.888 | 3 | 4 |

**Reboot switch-b1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.887 | 46.895 | 479 | 517 |
| host1 | eth2 | 6.887 | 46.895 | 189 | 51 |
| host2 | eth1 | 6.888 | 46.893 | 788 | 481 |
| host2 | eth2 | 6.888 | 46.893 | 39 | 201 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 46.895 | 49.896 | 61 | 60 |
| host1 | eth2 | 46.895 | 49.896 | 3 | 7 |
| host2 | eth1 | 46.893 | 49.893 | 61 | 60 |
| host2 | eth2 | 46.893 | 49.893 | 3 | 7 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.131 | test | reboot-b-primary started in lab two-pair |
| -1.404 | state | lab state before the test, try 1: pass |
| -1.373 | switch-a1 log | script,info networka reboot-b-primary start |
| -1.334 | switch-a2 log | script,info networka reboot-b-primary start |
| -1.299 | switch-b1 log | script,info networka reboot-b-primary start |
| -1.270 | switch-b2 log | script,info networka reboot-b-primary start |
| -1.268 | switch log | marker 'networka reboot-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.116 | state | check before the steps: pass |
| -0.116 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.116 | state | All four switches run with spanning tree off. pass |
| -0.116 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.116 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.116 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.116 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.116 | state | watching host bonds on host1, host2 |
| -0.115 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.115 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.114 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.114 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:e1:66:03 |
| -0.114 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:e1:66:03 |
| -0.114 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c1:05:03 |
| -0.114 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c1:05:03 |
| -0.113 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.883 | quiet window | clean |
| 3.883 | step | Baseline |
| 7.883 | step | Reboot switch-b1 |
| 7.973 | reboot | dispatching the reboot to switch-b1 |
| 8.008 | switch-b2 log | bridge,warning "bridge" peer rebooted |
| 8.008 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.010 | switch-b1 log | bridge,warning "bridge" peer disconnected |
| 8.010 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.016 | reboot | switch-b1 command returned: accepted |
| 8.213 | host1-to-host2 | 172 pings lost at one ping every 100 ms, traffic stopped for 17.784 to 17.993 s, reply absent at source, request absent at destination |
| 8.213 | host2-to-host1 | 172 pings lost at one ping every 100 ms, traffic stopped for 17.784 to 17.992 s, request absent at destination |
| 8.887 | switch-b1 MLAG | unreachable: Device did not acknowledge the command |
| 8.891 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 10.891 | host1 eth1 | eligible yes → no |
| 13.891 | host1 eth1 | aggregator 2 → 1, partner system 52:54:00:e1:66:03 → 00:00:00:00:00:00 |
| 19.902 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.893 | host1 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:e1:66:03 |
| 23.893 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.437 | switch-b1 log | interface,info lo link up |
| 24.437 | switch-b1 log | interface,info mgmt link up |
| 24.437 | switch-b1 log | interface,info inter-pair link up |
| 24.437 | switch-b1 log | interface,info host1 link up |
| 24.553 | switch-b1 log | script,error collector logging could not find the active management route |
| 25.440 | recovery | full lab state after reboot of switch-b1: fail |
| 26.894 | host1 eth1 | eligible no → yes |
| 31.595 | recovery | full lab state after reboot of switch-b1: pass |
| 47.595 | step | Reboot recovery |
| 50.596 | state | MLAG-state sampling stopped |
| 50.596 | state | host-bond sampling stopped |
| 50.597 | steps | last step ended |
| 52.376 | state | check after the steps: pass |
| 52.376 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 52.376 | state | All four switches run with spanning tree off. pass |
| 52.376 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 52.376 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 52.376 | state | Both cables of every host are eligible in its LACP bond. pass |
| 52.376 | streams | measurement ended; captures wait for final replies |
| 52.892 | stopped | captures and streams stopped |
| 52.928 | switch-a1 log | script,info networka reboot-b-primary end |
| 52.959 | switch-a2 log | script,info networka reboot-b-primary end |
| 52.996 | switch-b1 log | script,info networka reboot-b-primary end |
| 53.035 | switch-b2 log | script,info networka reboot-b-primary end |
| 53.036 | switch log | marker 'networka reboot-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
