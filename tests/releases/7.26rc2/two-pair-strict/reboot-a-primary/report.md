# FAIL — reboot-a-primary

Reboot switch-a1 in its checked MLAG primary role of pair A and measure both directions between the hosts.

- Step Reboot switch-a1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a1 | host1:bond0 → host2:bond0 | 5 s | 131 at one ping every 100 ms | 8.42401 to 8.63202 s | fail |
| Reboot switch-a1 | host2:bond0 → host1:bond0 | 5 s | 132 at one ping every 100 ms | 8.40804 to 8.61604 s | fail |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch-a1

Reboot switch-a1 · pass

- Uptime before dispatch was 272 s. The switch reported 6 s at +9.30916 s.
- Full lab state was pass at +17.2842 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 40 samples, 2 unreachable, longest interval 5.0069 s.
- switch-a2 · 45 samples, 0 unreachable, longest interval 1.00022 s.
- switch-b1 · 45 samples, 0 unreachable, longest interval 1.00117 s.
- switch-b2 · 45 samples, 0 unreachable, longest interval 1.00077 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a1**: first state other than connected: switch-a2 connecting at 8.887 s; first unreachable sample: switch-a1 at 8.887 s; traffic back: host1-to-host2 at 16.534 s, host2-to-host1 at 16.518 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b2 connected, switch-b1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.114 | 2.886 | 143 | 108 |
| switch-a1 | ether2 | -0.114 | 2.886 | 16 | 16 |
| switch-a1 | ether3 | -0.114 | 2.886 | 61 | 61 |
| switch-a1 | ether4 | -0.114 | 2.886 | 61 | 62 |
| switch-a1 | host2 | -0.114 | 2.886 | 61 | 62 |
| switch-a1 | inter-pair | -0.114 | 2.886 | 61 | 61 |
| switch-a1 | mgmt | -0.114 | 2.886 | 142 | 107 |
| switch-a2 | ether1 | -0.113 | 2.887 | 148 | 110 |
| switch-a2 | ether2 | -0.113 | 2.887 | 8 | 8 |
| switch-a2 | ether3 | -0.113 | 2.887 | 4 | 4 |
| switch-a2 | ether4 | -0.113 | 2.887 | 4 | 4 |
| switch-a2 | host2 | -0.113 | 2.887 | 4 | 4 |
| switch-a2 | inter-pair | -0.113 | 2.887 | 4 | 4 |
| switch-a2 | mgmt | -0.113 | 2.887 | 147 | 109 |
| switch-b1 | ether1 | -0.112 | 2.889 | 141 | 108 |
| switch-b1 | ether2 | -0.112 | 2.889 | 15 | 15 |
| switch-b1 | ether3 | -0.112 | 2.889 | 62 | 62 |
| switch-b1 | ether4 | -0.112 | 2.889 | 62 | 62 |
| switch-b1 | host1 | -0.112 | 2.889 | 62 | 62 |
| switch-b1 | inter-pair | -0.112 | 2.889 | 62 | 62 |
| switch-b1 | mgmt | -0.112 | 2.889 | 141 | 108 |
| switch-b2 | ether1 | -0.113 | 2.887 | 159 | 120 |
| switch-b2 | ether2 | -0.113 | 2.887 | 13 | 13 |
| switch-b2 | ether3 | -0.113 | 2.887 | 5 | 5 |
| switch-b2 | ether4 | -0.113 | 2.887 | 5 | 6 |
| switch-b2 | host1 | -0.113 | 2.887 | 5 | 6 |
| switch-b2 | inter-pair | -0.113 | 2.887 | 5 | 5 |
| switch-b2 | mgmt | -0.113 | 2.887 | 159 | 120 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.886 | 6.887 | 30 | 29 |
| switch-a1 | ether2 | 2.886 | 6.887 | 12 | 8 |
| switch-a1 | ether3 | 2.886 | 6.887 | 82 | 87 |
| switch-a1 | ether4 | 2.886 | 6.887 | 86 | 81 |
| switch-a1 | host2 | 2.886 | 6.887 | 86 | 81 |
| switch-a1 | inter-pair | 2.886 | 6.887 | 82 | 87 |
| switch-a1 | mgmt | 2.886 | 6.887 | 30 | 29 |
| switch-a2 | ether1 | 2.887 | 6.887 | 30 | 28 |
| switch-a2 | ether2 | 2.887 | 6.887 | 10 | 14 |
| switch-a2 | ether3 | 2.887 | 6.887 | 3 | 4 |
| switch-a2 | ether4 | 2.887 | 6.887 | 4 | 4 |
| switch-a2 | host2 | 2.887 | 6.887 | 4 | 4 |
| switch-a2 | inter-pair | 2.887 | 6.887 | 3 | 4 |
| switch-a2 | mgmt | 2.887 | 6.887 | 30 | 28 |
| switch-b1 | ether1 | 2.889 | 6.890 | 30 | 28 |
| switch-b1 | ether2 | 2.889 | 6.890 | 14 | 9 |
| switch-b1 | ether3 | 2.889 | 6.890 | 87 | 82 |
| switch-b1 | ether4 | 2.889 | 6.890 | 87 | 82 |
| switch-b1 | host1 | 2.889 | 6.890 | 87 | 82 |
| switch-b1 | inter-pair | 2.889 | 6.890 | 87 | 82 |
| switch-b1 | lo | 2.889 | 6.890 | 1 | 1 |
| switch-b1 | mgmt | 2.889 | 6.890 | 32 | 30 |
| switch-b2 | ether1 | 2.887 | 6.888 | 32 | 32 |
| switch-b2 | ether2 | 2.887 | 6.888 | 9 | 14 |
| switch-b2 | ether3 | 2.887 | 6.888 | 4 | 4 |
| switch-b2 | ether4 | 2.887 | 6.888 | 4 | 3 |
| switch-b2 | host1 | 2.887 | 6.888 | 4 | 3 |
| switch-b2 | inter-pair | 2.887 | 6.888 | 4 | 4 |
| switch-b2 | mgmt | 2.887 | 6.888 | 32 | 32 |

**Reboot switch-a1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.887 | 41.165 | 379 | 304 |
| switch-a1 | ether2 | 6.887 | 41.165 | 97 | 137 |
| switch-a1 | ether3 | 6.887 | 41.165 | 419 | 481 |
| switch-a1 | ether4 | 6.887 | 41.165 | 435 | 382 |
| switch-a1 | bridge | 6.887 | 41.165 | 11 | 0 |
| switch-a1 | host2 | 6.887 | 41.165 | 435 | 382 |
| switch-a1 | inter-pair | 6.887 | 41.165 | 419 | 481 |
| switch-a1 | lo | 6.887 | 41.165 | 1 | 1 |
| switch-a1 | mgmt | 6.887 | 41.165 | 352 | 284 |
| switch-a2 | ether1 | 6.887 | 40.891 | 349 | 311 |
| switch-a2 | ether2 | 6.887 | 40.891 | 142 | 106 |
| switch-a2 | ether3 | 6.887 | 40.891 | 67 | 37 |
| switch-a2 | ether4 | 6.887 | 40.891 | 74 | 139 |
| switch-a2 | bridge | 6.887 | 40.891 | 4 | 0 |
| switch-a2 | host2 | 6.887 | 40.891 | 74 | 139 |
| switch-a2 | inter-pair | 6.887 | 40.891 | 67 | 37 |
| switch-a2 | lo | 6.887 | 40.891 | 1 | 1 |
| switch-a2 | mgmt | 6.887 | 40.891 | 351 | 310 |
| switch-b1 | ether1 | 6.890 | 40.894 | 348 | 313 |
| switch-b1 | ether2 | 6.890 | 40.894 | 95 | 91 |
| switch-b1 | ether3 | 6.890 | 40.894 | 552 | 430 |
| switch-b1 | ether4 | 6.890 | 40.894 | 435 | 582 |
| switch-b1 | host1 | 6.890 | 40.894 | 435 | 582 |
| switch-b1 | inter-pair | 6.890 | 40.894 | 552 | 430 |
| switch-b1 | lo | 6.890 | 40.894 | 1 | 1 |
| switch-b1 | mgmt | 6.890 | 40.894 | 350 | 311 |
| switch-b2 | ether1 | 6.888 | 40.892 | 346 | 308 |
| switch-b2 | ether2 | 6.888 | 40.892 | 91 | 95 |
| switch-b2 | ether3 | 6.888 | 40.892 | 36 | 66 |
| switch-b2 | ether4 | 6.888 | 40.892 | 67 | 33 |
| switch-b2 | host1 | 6.888 | 40.892 | 67 | 33 |
| switch-b2 | inter-pair | 6.888 | 40.892 | 36 | 66 |
| switch-b2 | lo | 6.888 | 40.892 | 1 | 1 |
| switch-b2 | mgmt | 6.888 | 40.892 | 348 | 306 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 41.165 | 44.165 | 22 | 20 |
| switch-a1 | ether2 | 41.165 | 44.165 | 8 | 8 |
| switch-a1 | ether3 | 41.165 | 44.165 | 61 | 61 |
| switch-a1 | ether4 | 41.165 | 44.165 | 61 | 61 |
| switch-a1 | host2 | 41.165 | 44.165 | 61 | 61 |
| switch-a1 | inter-pair | 41.165 | 44.165 | 61 | 61 |
| switch-a1 | mgmt | 41.165 | 44.165 | 22 | 20 |
| switch-a2 | ether1 | 40.891 | 43.891 | 24 | 22 |
| switch-a2 | ether2 | 40.891 | 43.891 | 8 | 8 |
| switch-a2 | ether3 | 40.891 | 43.891 | 3 | 3 |
| switch-a2 | ether4 | 40.891 | 43.891 | 3 | 3 |
| switch-a2 | host2 | 40.891 | 43.891 | 3 | 3 |
| switch-a2 | inter-pair | 40.891 | 43.891 | 3 | 3 |
| switch-a2 | mgmt | 40.891 | 43.891 | 24 | 22 |
| switch-b1 | ether1 | 40.894 | 43.894 | 23 | 22 |
| switch-b1 | ether2 | 40.894 | 43.894 | 6 | 6 |
| switch-b1 | ether3 | 40.894 | 43.894 | 61 | 61 |
| switch-b1 | ether4 | 40.894 | 43.894 | 60 | 61 |
| switch-b1 | host1 | 40.894 | 43.894 | 60 | 61 |
| switch-b1 | inter-pair | 40.894 | 43.894 | 61 | 61 |
| switch-b1 | mgmt | 40.894 | 43.894 | 23 | 22 |
| switch-b2 | ether1 | 40.892 | 43.892 | 24 | 24 |
| switch-b2 | ether2 | 40.892 | 43.892 | 6 | 6 |
| switch-b2 | ether3 | 40.892 | 43.892 | 3 | 3 |
| switch-b2 | ether4 | 40.892 | 43.892 | 3 | 3 |
| switch-b2 | host1 | 40.892 | 43.892 | 3 | 3 |
| switch-b2 | inter-pair | 40.892 | 43.892 | 3 | 3 |
| switch-b2 | mgmt | 40.892 | 43.892 | 24 | 24 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 45 samples, 0 unreachable, longest interval 1.00074 s.
- host2 · 45 samples, 0 unreachable, longest interval 1.00683 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.113 | 2.888 | 61 | 61 |
| host1 | eth2 | -0.113 | 2.888 | 3 | 3 |
| host2 | eth1 | -0.112 | 2.895 | 61 | 60 |
| host2 | eth2 | -0.112 | 2.895 | 3 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.888 | 6.888 | 80 | 85 |
| host1 | eth2 | 2.888 | 6.888 | 4 | 4 |
| host2 | eth1 | 2.895 | 6.895 | 80 | 84 |
| host2 | eth2 | 2.895 | 6.895 | 4 | 4 |

**Reboot switch-a1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.888 | 40.893 | 583 | 436 |
| host1 | eth2 | 6.888 | 40.893 | 32 | 67 |
| host2 | eth1 | 6.895 | 40.899 | 422 | 447 |
| host2 | eth2 | 6.895 | 40.899 | 138 | 74 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 40.893 | 43.893 | 60 | 60 |
| host1 | eth2 | 40.893 | 43.893 | 3 | 3 |
| host2 | eth1 | 40.899 | 43.900 | 60 | 60 |
| host2 | eth2 | 40.899 | 43.900 | 3 | 2 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.270 | test | reboot-a-primary started in lab two-pair-strict |
| -1.717 | state | lab state before the test, try 1: pass |
| -1.695 | switch-a1 log | script,info networka reboot-a-primary start |
| -1.664 | switch-a2 log | script,info networka reboot-a-primary start |
| -1.621 | switch-b1 log | script,info networka reboot-a-primary start |
| -1.581 | switch-b2 log | script,info networka reboot-a-primary start |
| -1.574 | switch log | marker 'networka reboot-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.114 | state | check before the steps: pass |
| -0.114 | state | All four switches run RouterOS 7.26rc2. pass |
| -0.114 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.114 | state | All four switches run with spanning tree off. pass |
| -0.114 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.114 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.114 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.114 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.114 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.114 | state | watching host bonds on host1, host2 |
| -0.114 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.113 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.113 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.113 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f8:29:03 |
| -0.113 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f8:29:03 |
| -0.112 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.112 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:aa:37:03 |
| -0.112 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:aa:37:03 |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.827 | quiet window | clean |
| 3.827 | step | Baseline |
| 7.827 | step | Reboot switch-a1 |
| 7.896 | reboot | dispatching the reboot to switch-a1 |
| 7.941 | switch-a2 log | bridge,warning "bridge" peer rebooted |
| 7.941 | switch-a2 log | bridge,warning "bridge" peer link down |
| 7.943 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 7.943 | reboot | switch-a1 command returned: accepted |
| 7.943 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.110 | host1-to-host2 | 82 pings lost at one ping every 100 ms, traffic stopped for 8.424 to 8.632 s, request absent at destination |
| 8.110 | host2-to-host1 | 83 pings lost at one ping every 100 ms, traffic stopped for 8.408 to 8.616 s, reply absent at source, request absent at destination |
| 8.887 | switch-a1 MLAG | unreachable: Device did not acknowledge the command |
| 8.887 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.895 | host2 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:aa:37:03 → 52:54:00:a7:94:03; between 7.895 and 8.950 s |
| 10.896 | host2 eth1 | eligible yes → no; between 9.895 and 10.950 s |
| 14.894 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 14.896 | host2 eth1 | partner system 52:54:00:aa:37:03 → 00:00:00:00:00:00; between 13.896 and 14.945 s |
| 14.896 | host2 eth2 | eligible no → yes; between 13.896 and 14.945 s |
| 16.871 | switch-a1 log | interface,info lo link up |
| 16.871 | switch-a1 log | interface,info mgmt link up |
| 16.871 | switch-a1 log | interface,info inter-pair link up |
| 16.871 | switch-a1 log | interface,info host2 link up |
| 16.897 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:aa:37:03; between 15.896 and 16.951 s |
| 18.183 | host2-to-host1 | 49 pings lost at one ping every 100 ms, traffic stopped for 4.991 to 5.2 s, reply absent at source, request absent at destination |
| 18.198 | host1-to-host2 | 49 pings lost at one ping every 100 ms, traffic stopped for 4.992 to 5.199 s, request absent at destination |
| 18.667 | recovery | full lab state after reboot of switch-a1: fail |
| 21.608 | switch-a1 log | bridge,warning "bridge" peer link down |
| 22.947 | switch-a1 log | interface,info inter-pair link down |
| 22.947 | switch-a1 log | interface,info inter-pair link up |
| 22.953 | switch-a1 log | interface,info host2 link down |
| 22.954 | switch-a1 log | interface,info host2 link up |
| 23.163 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.889 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.898 | host2 eth1 | eligible no → yes; between 22.897 and 23.962 s |
| 23.898 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:a7:94:03 → 52:54:00:aa:37:03; between 22.897 and 23.962 s |
| 25.180 | recovery | full lab state after reboot of switch-a1: pass |
| 41.181 | step | Reboot recovery |
| 44.181 | state | MLAG-state sampling stopped |
| 44.182 | state | host-bond sampling stopped |
| 44.182 | steps | last step ended |
| 46.211 | state | check after the steps: pass |
| 46.211 | state | All four switches run RouterOS 7.26rc2. pass |
| 46.211 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 46.211 | state | All four switches run with spanning tree off. pass |
| 46.211 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 46.211 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 46.211 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 46.211 | state | Both cables of every host are eligible in its LACP bond. pass |
| 46.211 | streams | measurement ended; captures wait for final replies |
| 46.720 | stopped | captures and streams stopped |
| 46.741 | switch-a1 log | script,info networka reboot-a-primary end |
| 46.765 | switch-a2 log | script,info networka reboot-a-primary end |
| 46.790 | switch-b1 log | script,info networka reboot-a-primary end |
| 46.817 | switch-b2 log | script,info networka reboot-a-primary end |
| 46.821 | switch log | marker 'networka reboot-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
