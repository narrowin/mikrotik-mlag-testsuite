# FAIL — reboot-b-primary

Reboot switch-b1 in its checked MLAG primary role of pair B and measure both directions between the hosts.

- Step Reboot switch-b1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b1 | host1:bond0 → host2:bond0 | 5 s | 116 at one ping every 100 ms | 6.12221 to 6.33229 s | fail |
| Reboot switch-b1 | host2:bond0 → host1:bond0 | 5 s | 115 at one ping every 100 ms | 6.033 to 6.24409 s | fail |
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

- Uptime before dispatch was 235 s. The switch reported 5 s at +8.39045 s.
- Full lab state was pass at +22.8702 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 51 samples, 0 unreachable, longest interval 1.00059 s.
- switch-a2 · 51 samples, 0 unreachable, longest interval 1.0005 s.
- switch-b1 · 45 samples, 2 unreachable, longest interval 5.004 s.
- switch-b2 · 51 samples, 0 unreachable, longest interval 1.00075 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b1**: first state other than connected: switch-b2 connecting at 8.873 s; first unreachable sample: switch-b1 at 8.882 s; traffic back: host1-to-host2 at 14.332 s, host2-to-host1 at 14.243 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a2 connected, switch-a1 connected, switch-b2 connected, switch-b1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.129 | 3.872 | 29 | 25 |
| switch-a1 | ether2 | -0.129 | 3.872 | 15 | 17 |
| switch-a1 | ether3 | -0.129 | 3.872 | 79 | 74 |
| switch-a1 | ether4 | -0.129 | 3.872 | 79 | 74 |
| switch-a1 | host2 | -0.129 | 3.872 | 79 | 74 |
| switch-a1 | inter-pair | -0.129 | 3.872 | 79 | 74 |
| switch-a1 | lo | -0.129 | 3.872 | 1 | 1 |
| switch-a1 | mgmt | -0.129 | 3.872 | 31 | 27 |
| switch-a2 | ether1 | -0.129 | 3.871 | 31 | 31 |
| switch-a2 | ether2 | -0.129 | 3.871 | 17 | 15 |
| switch-a2 | ether3 | -0.129 | 3.871 | 4 | 9 |
| switch-a2 | ether4 | -0.129 | 3.871 | 8 | 4 |
| switch-a2 | host2 | -0.129 | 3.871 | 8 | 4 |
| switch-a2 | inter-pair | -0.129 | 3.871 | 4 | 9 |
| switch-a2 | mgmt | -0.129 | 3.871 | 31 | 31 |
| switch-b1 | ether1 | -0.128 | 3.882 | 31 | 28 |
| switch-b1 | ether2 | -0.128 | 3.882 | 14 | 15 |
| switch-b1 | ether3 | -0.128 | 3.882 | 69 | 75 |
| switch-b1 | ether4 | -0.128 | 3.882 | 73 | 70 |
| switch-b1 | host1 | -0.128 | 3.882 | 73 | 70 |
| switch-b1 | inter-pair | -0.128 | 3.882 | 69 | 75 |
| switch-b1 | mgmt | -0.128 | 3.882 | 30 | 27 |
| switch-b2 | ether1 | -0.128 | 3.873 | 31 | 30 |
| switch-b2 | ether2 | -0.128 | 3.873 | 15 | 14 |
| switch-b2 | ether3 | -0.128 | 3.873 | 9 | 3 |
| switch-b2 | ether4 | -0.128 | 3.873 | 9 | 4 |
| switch-b2 | host1 | -0.128 | 3.873 | 9 | 4 |
| switch-b2 | inter-pair | -0.128 | 3.873 | 9 | 3 |
| switch-b2 | lo | -0.128 | 3.873 | 1 | 1 |
| switch-b2 | mgmt | -0.128 | 3.873 | 32 | 31 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.872 | 7.872 | 31 | 28 |
| switch-a1 | ether2 | 3.872 | 7.872 | 10 | 11 |
| switch-a1 | ether3 | 3.872 | 7.872 | 82 | 81 |
| switch-a1 | ether4 | 3.872 | 7.872 | 82 | 81 |
| switch-a1 | host2 | 3.872 | 7.872 | 82 | 81 |
| switch-a1 | inter-pair | 3.872 | 7.872 | 82 | 81 |
| switch-a1 | mgmt | 3.872 | 7.872 | 31 | 28 |
| switch-a2 | ether1 | 3.871 | 7.872 | 32 | 30 |
| switch-a2 | ether2 | 3.871 | 7.872 | 11 | 10 |
| switch-a2 | ether3 | 3.871 | 7.872 | 3 | 3 |
| switch-a2 | ether4 | 3.871 | 7.872 | 3 | 3 |
| switch-a2 | host2 | 3.871 | 7.872 | 3 | 3 |
| switch-a2 | inter-pair | 3.871 | 7.872 | 3 | 3 |
| switch-a2 | mgmt | 3.871 | 7.872 | 32 | 30 |
| switch-b1 | ether1 | 3.882 | 7.882 | 33 | 31 |
| switch-b1 | ether2 | 3.882 | 7.882 | 10 | 10 |
| switch-b1 | ether3 | 3.882 | 7.882 | 82 | 81 |
| switch-b1 | ether4 | 3.882 | 7.882 | 82 | 82 |
| switch-b1 | host1 | 3.882 | 7.882 | 82 | 82 |
| switch-b1 | inter-pair | 3.882 | 7.882 | 82 | 81 |
| switch-b1 | mgmt | 3.882 | 7.882 | 33 | 31 |
| switch-b2 | ether1 | 3.873 | 7.873 | 31 | 28 |
| switch-b2 | ether2 | 3.873 | 7.873 | 10 | 10 |
| switch-b2 | ether3 | 3.873 | 7.873 | 4 | 4 |
| switch-b2 | ether4 | 3.873 | 7.873 | 3 | 4 |
| switch-b2 | host1 | 3.873 | 7.873 | 3 | 4 |
| switch-b2 | inter-pair | 3.873 | 7.873 | 4 | 4 |
| switch-b2 | mgmt | 3.873 | 7.873 | 31 | 28 |

**Reboot switch-b1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.872 | 46.877 | 406 | 356 |
| switch-a1 | ether2 | 7.872 | 46.877 | 201 | 105 |
| switch-a1 | ether3 | 7.872 | 46.877 | 639 | 503 |
| switch-a1 | ether4 | 7.872 | 46.877 | 504 | 728 |
| switch-a1 | host2 | 7.872 | 46.877 | 504 | 728 |
| switch-a1 | inter-pair | 7.872 | 46.877 | 639 | 503 |
| switch-a1 | lo | 7.872 | 46.877 | 1 | 1 |
| switch-a1 | mgmt | 7.872 | 46.877 | 408 | 355 |
| switch-a2 | ether1 | 7.872 | 46.876 | 410 | 361 |
| switch-a2 | ether2 | 7.872 | 46.876 | 105 | 201 |
| switch-a2 | ether3 | 7.872 | 46.876 | 133 | 161 |
| switch-a2 | ether4 | 7.872 | 46.876 | 164 | 38 |
| switch-a2 | host2 | 7.872 | 46.876 | 164 | 38 |
| switch-a2 | inter-pair | 7.872 | 46.876 | 133 | 161 |
| switch-a2 | lo | 7.872 | 46.876 | 1 | 1 |
| switch-a2 | mgmt | 7.872 | 46.876 | 412 | 360 |
| switch-b1 | ether1 | 7.882 | 45.987 | 446 | 377 |
| switch-b1 | ether2 | 7.882 | 45.987 | 84 | 74 |
| switch-b1 | ether3 | 7.882 | 45.987 | 455 | 559 |
| switch-b1 | ether4 | 7.882 | 45.987 | 460 | 446 |
| switch-b1 | bridge | 7.882 | 45.987 | 11 | 0 |
| switch-b1 | host1 | 7.882 | 45.987 | 460 | 446 |
| switch-b1 | inter-pair | 7.882 | 45.987 | 455 | 559 |
| switch-b1 | lo | 7.882 | 45.987 | 2 | 2 |
| switch-b1 | mgmt | 7.882 | 45.987 | 422 | 358 |
| switch-b2 | ether1 | 7.873 | 46.878 | 414 | 375 |
| switch-b2 | ether2 | 7.873 | 46.878 | 83 | 97 |
| switch-b2 | ether3 | 7.873 | 46.878 | 160 | 132 |
| switch-b2 | ether4 | 7.873 | 46.878 | 112 | 158 |
| switch-b2 | bridge | 7.873 | 46.878 | 4 | 0 |
| switch-b2 | host1 | 7.873 | 46.878 | 112 | 158 |
| switch-b2 | inter-pair | 7.873 | 46.878 | 160 | 132 |
| switch-b2 | lo | 7.873 | 46.878 | 1 | 1 |
| switch-b2 | mgmt | 7.873 | 46.878 | 416 | 374 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 46.877 | 49.877 | 23 | 22 |
| switch-a1 | ether2 | 46.877 | 49.877 | 6 | 6 |
| switch-a1 | ether3 | 46.877 | 49.877 | 61 | 61 |
| switch-a1 | ether4 | 46.877 | 49.877 | 61 | 61 |
| switch-a1 | host2 | 46.877 | 49.877 | 61 | 61 |
| switch-a1 | inter-pair | 46.877 | 49.877 | 61 | 61 |
| switch-a1 | mgmt | 46.877 | 49.877 | 23 | 22 |
| switch-a2 | ether1 | 46.876 | 49.876 | 25 | 22 |
| switch-a2 | ether2 | 46.876 | 49.876 | 6 | 6 |
| switch-a2 | ether3 | 46.876 | 49.876 | 2 | 2 |
| switch-a2 | ether4 | 46.876 | 49.876 | 2 | 3 |
| switch-a2 | host2 | 46.876 | 49.876 | 2 | 3 |
| switch-a2 | inter-pair | 46.876 | 49.876 | 2 | 2 |
| switch-a2 | mgmt | 46.876 | 49.876 | 25 | 22 |
| switch-b1 | ether1 | 45.987 | 48.988 | 24 | 24 |
| switch-b1 | ether2 | 45.987 | 48.988 | 6 | 6 |
| switch-b1 | ether3 | 45.987 | 48.988 | 60 | 61 |
| switch-b1 | ether4 | 45.987 | 48.988 | 60 | 61 |
| switch-b1 | host1 | 45.987 | 48.988 | 60 | 61 |
| switch-b1 | inter-pair | 45.987 | 48.988 | 60 | 61 |
| switch-b1 | mgmt | 45.987 | 48.988 | 24 | 24 |
| switch-b2 | ether1 | 46.878 | 49.878 | 25 | 23 |
| switch-b2 | ether2 | 46.878 | 49.878 | 8 | 8 |
| switch-b2 | ether3 | 46.878 | 49.878 | 3 | 3 |
| switch-b2 | ether4 | 46.878 | 49.878 | 3 | 3 |
| switch-b2 | host1 | 46.878 | 49.878 | 3 | 3 |
| switch-b2 | inter-pair | 46.878 | 49.878 | 3 | 3 |
| switch-b2 | mgmt | 46.878 | 49.878 | 25 | 23 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 51 samples, 0 unreachable, longest interval 1.00636 s.
- host2 · 51 samples, 0 unreachable, longest interval 1.00497 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.127 | 3.882 | 80 | 84 |
| host1 | eth2 | -0.127 | 3.882 | 4 | 8 |
| host2 | eth1 | -0.126 | 3.880 | 80 | 85 |
| host2 | eth2 | -0.126 | 3.880 | 4 | 8 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.882 | 7.883 | 81 | 82 |
| host1 | eth2 | 3.882 | 7.883 | 3 | 4 |
| host2 | eth1 | 3.880 | 7.880 | 82 | 82 |
| host2 | eth2 | 3.880 | 7.880 | 4 | 4 |

**Reboot switch-b1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.883 | 46.888 | 524 | 507 |
| host1 | eth2 | 7.883 | 46.888 | 159 | 111 |
| host2 | eth1 | 7.880 | 46.886 | 727 | 504 |
| host2 | eth2 | 7.880 | 46.886 | 37 | 163 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 46.888 | 49.888 | 61 | 61 |
| host1 | eth2 | 46.888 | 49.888 | 3 | 3 |
| host2 | eth1 | 46.886 | 49.887 | 61 | 61 |
| host2 | eth2 | 46.886 | 49.887 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.377 | test | reboot-b-primary started in lab two-pair-strict-min-links-1 |
| -1.760 | state | lab state before the test, try 1: pass |
| -1.734 | switch-a1 log | script,info networka reboot-b-primary start |
| -1.697 | switch-a2 log | script,info networka reboot-b-primary start |
| -1.673 | switch-b1 log | script,info networka reboot-b-primary start |
| -1.642 | switch-b2 log | script,info networka reboot-b-primary start |
| -1.639 | switch log | marker 'networka reboot-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.130 | state | check before the steps: pass |
| -0.130 | state | All four switches run RouterOS 7.26rc2. pass |
| -0.130 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.130 | state | All four switches run with spanning tree off. pass |
| -0.130 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.130 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.130 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.130 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.130 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.129 | state | watching host bonds on host1, host2 |
| -0.129 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.129 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.128 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.128 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.127 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:4e:e0:03 |
| -0.127 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:4e:e0:03 |
| -0.126 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:df:3e:03 |
| -0.126 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:df:3e:03 |
| -0.068 | capture | started at host1:bond0 |
| -0.068 | capture | started at host2:bond0 |
| -0.010 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.004 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.946 | quiet window | clean |
| 3.946 | step | Baseline |
| 7.946 | step | Reboot switch-b1 |
| 8.050 | reboot | dispatching the reboot to switch-b1 |
| 8.082 | switch-b2 log | bridge,warning "bridge" peer rebooted |
| 8.082 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.083 | reboot | switch-b1 command returned: accepted |
| 8.083 | switch-b1 log | bridge,warning "bridge" peer disconnected |
| 8.084 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.210 | host1-to-host2 | 61 pings lost at one ping every 100 ms, traffic stopped for 6.122 to 6.332 s, request absent at destination |
| 8.210 | host2-to-host1 | 59 pings lost at one ping every 100 ms, traffic stopped for 6.033 to 6.244 s, request absent at destination |
| 8.873 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.882 | switch-b1 MLAG | unreachable: Device did not acknowledge the command |
| 8.883 | host1 eth2 | aggregator 2 → 1, eligible yes → no, partner system 52:54:00:4e:e0:03 → 52:54:00:32:ce:03; between 7.882 and 8.948 s |
| 11.398 | switch-a1 log | interface,info inter-pair link down |
| 11.885 | host1 eth1 | eligible yes → no; between 10.885 and 11.950 s |
| 14.885 | host1 eth1 | partner system 52:54:00:4e:e0:03 → 00:00:00:00:00:00; between 13.885 and 14.951 s |
| 14.885 | host1 eth2 | eligible no → yes; between 13.885 and 14.951 s |
| 14.886 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.886 | host1 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:4e:e0:03; between 14.885 and 15.950 s |
| 16.100 | switch-b1 log | interface,info lo link up |
| 16.100 | switch-b1 log | interface,info mgmt link up |
| 16.100 | switch-b1 log | interface,info host1 link up |
| 17.668 | switch-a1 log | interface,info inter-pair link up |
| 17.674 | host2-to-host1 | 56 pings lost at one ping every 100 ms, traffic stopped for 5.72 to 5.928 s, request absent at destination |
| 17.754 | host1-to-host2 | 55 pings lost at one ping every 100 ms, traffic stopped for 5.616 to 5.828 s, reply absent at source |
| 17.912 | recovery | full lab state after reboot of switch-b1: fail |
| 20.800 | switch-b1 log | bridge,warning "bridge" peer link down |
| 23.097 | switch-b1 log | interface,info inter-pair link up |
| 23.104 | switch-b1 log | interface,info host1 link down |
| 23.106 | switch-b1 log | interface,info host1 link up |
| 23.876 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.886 | host1 eth1 | eligible no → yes; between 22.886 and 23.952 s |
| 23.886 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:32:ce:03 → 52:54:00:4e:e0:03; between 22.886 and 23.952 s |
| 23.985 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.453 | recovery | full lab state after reboot of switch-b1: fail |
| 30.920 | recovery | full lab state after reboot of switch-b1: pass |
| 46.921 | step | Reboot recovery |
| 49.922 | state | MLAG-state sampling stopped |
| 49.952 | state | host-bond sampling stopped |
| 49.952 | steps | last step ended |
| 52.046 | state | check after the steps: pass |
| 52.046 | state | All four switches run RouterOS 7.26rc2. pass |
| 52.046 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 52.046 | state | All four switches run with spanning tree off. pass |
| 52.046 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 52.046 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 52.046 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 52.046 | state | Both cables of every host are eligible in its LACP bond. pass |
| 52.046 | streams | measurement ended; captures wait for final replies |
| 52.557 | stopped | captures and streams stopped |
| 52.596 | switch-a1 log | script,info networka reboot-b-primary end |
| 52.621 | switch-a2 log | script,info networka reboot-b-primary end |
| 52.643 | switch-b1 log | script,info networka reboot-b-primary end |
| 52.671 | switch-b2 log | script,info networka reboot-b-primary end |
| 52.677 | switch log | marker 'networka reboot-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
