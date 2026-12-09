# FAIL — reboot-a-primary

Reboot switch-a1 in its checked MLAG primary role of pair A and measure both directions between the hosts.

- Step Reboot switch-a1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a1 | host1:bond0 → host2:bond0 | 5 s | 130 at one ping every 100 ms | 7.38301 to 7.59201 s | fail |
| Reboot switch-a1 | host2:bond0 → host1:bond0 | 5 s | 131 at one ping every 100 ms | 7.36799 to 7.576 s | fail |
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

- Uptime before dispatch was 272 s. The switch reported 5 s at +8.17796 s.
- Full lab state was pass at +21.7314 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 45 samples, 2 unreachable, longest interval 5.00756 s.
- switch-a2 · 49 samples, 0 unreachable, longest interval 1.00127 s.
- switch-b1 · 49 samples, 0 unreachable, longest interval 1.00163 s.
- switch-b2 · 49 samples, 0 unreachable, longest interval 1.00105 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a1**: first state other than connected: switch-a2 connecting at 8.887 s; first unreachable sample: switch-a1 at 8.886 s; traffic back: host1-to-host2 at 15.599 s, host2-to-host1 at 15.583 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.115 | 2.885 | 136 | 100 |
| switch-a1 | ether2 | -0.115 | 2.885 | 18 | 18 |
| switch-a1 | ether3 | -0.115 | 2.885 | 63 | 63 |
| switch-a1 | ether4 | -0.115 | 2.885 | 63 | 63 |
| switch-a1 | host2 | -0.115 | 2.885 | 63 | 63 |
| switch-a1 | inter-pair | -0.115 | 2.885 | 63 | 63 |
| switch-a1 | mgmt | -0.115 | 2.885 | 135 | 98 |
| switch-a2 | ether1 | -0.115 | 2.886 | 132 | 89 |
| switch-a2 | ether2 | -0.115 | 2.886 | 10 | 10 |
| switch-a2 | ether3 | -0.115 | 2.886 | 3 | 4 |
| switch-a2 | ether4 | -0.115 | 2.886 | 4 | 4 |
| switch-a2 | host2 | -0.115 | 2.886 | 4 | 5 |
| switch-a2 | inter-pair | -0.115 | 2.886 | 4 | 5 |
| switch-a2 | mgmt | -0.115 | 2.886 | 136 | 94 |
| switch-b1 | ether1 | -0.114 | 2.886 | 120 | 87 |
| switch-b1 | ether2 | -0.114 | 2.886 | 14 | 14 |
| switch-b1 | ether3 | -0.114 | 2.886 | 43 | 43 |
| switch-b1 | ether4 | -0.114 | 2.886 | 43 | 44 |
| switch-b1 | host1 | -0.114 | 2.886 | 43 | 44 |
| switch-b1 | inter-pair | -0.114 | 2.886 | 43 | 43 |
| switch-b1 | mgmt | -0.114 | 2.886 | 119 | 85 |
| switch-b2 | ether1 | -0.114 | 2.887 | 152 | 110 |
| switch-b2 | ether2 | -0.114 | 2.887 | 14 | 14 |
| switch-b2 | ether3 | -0.114 | 2.887 | 6 | 6 |
| switch-b2 | ether4 | -0.114 | 2.887 | 6 | 6 |
| switch-b2 | host1 | -0.114 | 2.887 | 6 | 6 |
| switch-b2 | inter-pair | -0.114 | 2.887 | 6 | 6 |
| switch-b2 | mgmt | -0.114 | 2.887 | 152 | 110 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.885 | 6.886 | 33 | 31 |
| switch-a1 | ether2 | 2.885 | 6.886 | 10 | 10 |
| switch-a1 | ether3 | 2.885 | 6.886 | 82 | 82 |
| switch-a1 | ether4 | 2.885 | 6.886 | 82 | 82 |
| switch-a1 | host2 | 2.885 | 6.886 | 82 | 82 |
| switch-a1 | inter-pair | 2.885 | 6.886 | 82 | 82 |
| switch-a1 | mgmt | 2.885 | 6.886 | 33 | 30 |
| switch-a2 | ether1 | 2.886 | 6.886 | 29 | 29 |
| switch-a2 | ether2 | 2.886 | 6.886 | 8 | 8 |
| switch-a2 | ether3 | 2.886 | 6.886 | 4 | 3 |
| switch-a2 | ether4 | 2.886 | 6.886 | 3 | 4 |
| switch-a2 | host2 | 2.886 | 6.886 | 3 | 3 |
| switch-a2 | inter-pair | 2.886 | 6.886 | 3 | 2 |
| switch-a2 | mgmt | 2.886 | 6.886 | 24 | 23 |
| switch-b1 | ether1 | 2.886 | 6.886 | 38 | 38 |
| switch-b1 | ether2 | 2.886 | 6.886 | 12 | 12 |
| switch-b1 | ether3 | 2.886 | 6.886 | 101 | 101 |
| switch-b1 | ether4 | 2.886 | 6.886 | 101 | 101 |
| switch-b1 | host1 | 2.886 | 6.886 | 101 | 101 |
| switch-b1 | inter-pair | 2.886 | 6.886 | 101 | 101 |
| switch-b1 | mgmt | 2.886 | 6.886 | 38 | 38 |
| switch-b2 | ether1 | 2.887 | 6.887 | 29 | 29 |
| switch-b2 | ether2 | 2.887 | 6.887 | 10 | 10 |
| switch-b2 | ether3 | 2.887 | 6.887 | 3 | 4 |
| switch-b2 | ether4 | 2.887 | 6.887 | 3 | 4 |
| switch-b2 | host1 | 2.887 | 6.887 | 3 | 4 |
| switch-b2 | inter-pair | 2.887 | 6.887 | 3 | 4 |
| switch-b2 | mgmt | 2.887 | 6.887 | 30 | 29 |

**Reboot switch-a1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.886 | 45.129 | 443 | 368 |
| switch-a1 | ether2 | 6.886 | 45.129 | 111 | 155 |
| switch-a1 | ether3 | 6.886 | 45.129 | 505 | 571 |
| switch-a1 | ether4 | 6.886 | 45.129 | 523 | 465 |
| switch-a1 | bridge | 6.886 | 45.129 | 11 | 0 |
| switch-a1 | host2 | 6.886 | 45.129 | 523 | 465 |
| switch-a1 | inter-pair | 6.886 | 45.129 | 505 | 571 |
| switch-a1 | lo | 6.886 | 45.129 | 2 | 2 |
| switch-a1 | mgmt | 6.886 | 45.129 | 420 | 350 |
| switch-a2 | ether1 | 6.886 | 44.892 | 382 | 338 |
| switch-a2 | ether2 | 6.886 | 44.892 | 162 | 122 |
| switch-a2 | ether3 | 6.886 | 44.892 | 56 | 41 |
| switch-a2 | ether4 | 6.886 | 44.892 | 78 | 140 |
| switch-a2 | bridge | 6.886 | 44.892 | 4 | 0 |
| switch-a2 | host2 | 6.886 | 44.892 | 78 | 140 |
| switch-a2 | inter-pair | 6.886 | 44.892 | 56 | 41 |
| switch-a2 | lo | 6.886 | 44.892 | 1 | 1 |
| switch-a2 | mgmt | 6.886 | 44.892 | 384 | 337 |
| switch-b1 | ether1 | 6.886 | 44.894 | 384 | 345 |
| switch-b1 | ether2 | 6.886 | 44.894 | 112 | 99 |
| switch-b1 | ether3 | 6.886 | 44.894 | 620 | 517 |
| switch-b1 | ether4 | 6.886 | 44.894 | 525 | 650 |
| switch-b1 | host1 | 6.886 | 44.894 | 525 | 650 |
| switch-b1 | inter-pair | 6.886 | 44.894 | 620 | 517 |
| switch-b1 | lo | 6.886 | 44.894 | 2 | 2 |
| switch-b1 | mgmt | 6.886 | 44.894 | 388 | 346 |
| switch-b2 | ether1 | 6.887 | 44.892 | 380 | 335 |
| switch-b2 | ether2 | 6.887 | 44.892 | 99 | 112 |
| switch-b2 | ether3 | 6.887 | 44.892 | 40 | 55 |
| switch-b2 | ether4 | 6.887 | 44.892 | 59 | 37 |
| switch-b2 | host1 | 6.887 | 44.892 | 59 | 37 |
| switch-b2 | inter-pair | 6.887 | 44.892 | 40 | 55 |
| switch-b2 | lo | 6.887 | 44.892 | 1 | 1 |
| switch-b2 | mgmt | 6.887 | 44.892 | 381 | 333 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 45.129 | 48.129 | 24 | 24 |
| switch-a1 | ether2 | 45.129 | 48.129 | 6 | 6 |
| switch-a1 | ether3 | 45.129 | 48.129 | 61 | 61 |
| switch-a1 | ether4 | 45.129 | 48.129 | 60 | 61 |
| switch-a1 | host2 | 45.129 | 48.129 | 60 | 61 |
| switch-a1 | inter-pair | 45.129 | 48.129 | 61 | 61 |
| switch-a1 | mgmt | 45.129 | 48.129 | 24 | 24 |
| switch-a2 | ether1 | 44.892 | 47.892 | 24 | 23 |
| switch-a2 | ether2 | 44.892 | 47.892 | 6 | 6 |
| switch-a2 | ether3 | 44.892 | 47.892 | 3 | 2 |
| switch-a2 | ether4 | 44.892 | 47.892 | 3 | 3 |
| switch-a2 | host2 | 44.892 | 47.892 | 3 | 3 |
| switch-a2 | inter-pair | 44.892 | 47.892 | 3 | 2 |
| switch-a2 | mgmt | 44.892 | 47.892 | 24 | 23 |
| switch-b1 | ether1 | 44.894 | 47.894 | 27 | 22 |
| switch-b1 | ether2 | 44.894 | 47.894 | 8 | 8 |
| switch-b1 | ether3 | 44.894 | 47.894 | 61 | 61 |
| switch-b1 | ether4 | 44.894 | 47.894 | 61 | 61 |
| switch-b1 | host1 | 44.894 | 47.894 | 61 | 61 |
| switch-b1 | inter-pair | 44.894 | 47.894 | 61 | 61 |
| switch-b1 | mgmt | 44.894 | 47.894 | 27 | 22 |
| switch-b2 | ether1 | 44.892 | 47.892 | 23 | 21 |
| switch-b2 | ether2 | 44.892 | 47.892 | 8 | 8 |
| switch-b2 | ether3 | 44.892 | 47.892 | 2 | 3 |
| switch-b2 | ether4 | 44.892 | 47.892 | 2 | 3 |
| switch-b2 | host1 | 44.892 | 47.892 | 2 | 3 |
| switch-b2 | inter-pair | 44.892 | 47.892 | 2 | 3 |
| switch-b2 | mgmt | 44.892 | 47.892 | 23 | 21 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 49 samples, 0 unreachable, longest interval 1.00062 s.
- host2 · 49 samples, 0 unreachable, longest interval 1.0012 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.113 | 2.887 | 61 | 60 |
| host1 | eth2 | -0.113 | 2.887 | 2 | 3 |
| host2 | eth1 | -0.113 | 2.888 | 61 | 60 |
| host2 | eth2 | -0.113 | 2.888 | 3 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.887 | 6.888 | 80 | 80 |
| host1 | eth2 | 2.887 | 6.888 | 4 | 3 |
| host2 | eth1 | 2.888 | 6.889 | 80 | 80 |
| host2 | eth2 | 2.888 | 6.889 | 4 | 3 |

**Reboot switch-a1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.888 | 44.892 | 652 | 528 |
| host1 | eth2 | 6.888 | 44.892 | 37 | 59 |
| host2 | eth1 | 6.889 | 44.897 | 509 | 537 |
| host2 | eth2 | 6.889 | 44.897 | 139 | 77 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 44.892 | 47.892 | 61 | 60 |
| host1 | eth2 | 44.892 | 47.892 | 3 | 3 |
| host2 | eth1 | 44.897 | 47.898 | 61 | 60 |
| host2 | eth2 | 44.897 | 47.898 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.990 | test | reboot-a-primary started in lab two-pair |
| -1.384 | state | lab state before the test, try 1: pass |
| -1.359 | switch-a1 log | script,info networka reboot-a-primary start |
| -1.332 | switch-a2 log | script,info networka reboot-a-primary start |
| -1.299 | switch-b1 log | script,info networka reboot-a-primary start |
| -1.271 | switch-b2 log | script,info networka reboot-a-primary start |
| -1.269 | switch log | marker 'networka reboot-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.116 | state | check before the steps: pass |
| -0.116 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.116 | state | All four switches run with spanning tree off. pass |
| -0.116 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.116 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.116 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.116 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.115 | state | watching host bonds on host1, host2 |
| -0.115 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.115 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.114 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.114 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.113 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c4:04:03 |
| -0.113 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c4:04:03 |
| -0.113 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:03:dd:03 |
| -0.113 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:03:dd:03 |
| -0.060 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.868 | quiet window | clean |
| 3.868 | step | Baseline |
| 7.868 | step | Reboot switch-a1 |
| 7.981 | reboot | dispatching the reboot to switch-a1 |
| 8.014 | switch-a2 log | bridge,warning "bridge" peer rebooted |
| 8.015 | reboot | switch-a1 command returned: accepted |
| 8.017 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.019 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 8.020 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.215 | host2-to-host1 | 73 pings lost at one ping every 100 ms, traffic stopped for 7.368 to 7.576 s, reply absent at source, request absent at destination |
| 8.216 | host1-to-host2 | 72 pings lost at one ping every 100 ms, traffic stopped for 7.383 to 7.592 s, request absent at destination |
| 8.886 | switch-a1 MLAG | unreachable: Device did not acknowledge the command |
| 8.887 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.890 | host2 eth2 | aggregator 2 → 1, eligible yes → no, partner system 52:54:00:03:dd:03 → 52:54:00:0a:7f:03; between 7.889 and 8.944 s |
| 11.891 | host2 eth1 | eligible yes → no; between 10.890 and 11.956 s |
| 14.893 | host2 eth1 | partner system 52:54:00:03:dd:03 → 00:00:00:00:00:00; between 13.891 and 14.948 s |
| 14.893 | host2 eth2 | eligible no → yes; between 13.891 and 14.948 s |
| 14.894 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.893 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:03:dd:03; between 14.892 and 15.948 s |
| 15.940 | switch-a1 log | interface,info lo link up |
| 15.940 | switch-a1 log | interface,info mgmt link up |
| 15.940 | switch-a1 log | interface,info inter-pair link up |
| 15.941 | switch-a1 log | interface,info host2 link up |
| 17.248 | host2-to-host1 | 58 pings lost at one ping every 100 ms, traffic stopped for 5.927 to 6.135 s, reply absent at source, request absent at destination |
| 17.263 | host1-to-host2 | 58 pings lost at one ping every 100 ms, traffic stopped for 5.929 to 6.137 s, request absent at destination |
| 17.396 | recovery | full lab state after reboot of switch-a1: fail |
| 20.622 | switch-a1 log | bridge,warning "bridge" peer link down |
| 23.021 | switch-a1 log | interface,info inter-pair link down |
| 23.022 | switch-a1 log | interface,info inter-pair link up |
| 23.027 | switch-a1 log | interface,info host2 link down |
| 23.029 | switch-a1 log | interface,info host2 link up |
| 23.127 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.549 | recovery | full lab state after reboot of switch-a1: fail |
| 23.890 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.895 | host2 eth1 | eligible no → yes; between 22.894 and 23.959 s |
| 23.895 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:0a:7f:03 → 52:54:00:03:dd:03; between 22.894 and 23.959 s |
| 29.713 | recovery | full lab state after reboot of switch-a1: pass |
| 45.713 | step | Reboot recovery |
| 48.714 | state | MLAG-state sampling stopped |
| 48.714 | state | host-bond sampling stopped |
| 48.714 | steps | last step ended |
| 50.462 | state | check after the steps: pass |
| 50.462 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 50.462 | state | All four switches run with spanning tree off. pass |
| 50.462 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 50.462 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 50.462 | state | Both cables of every host are eligible in its LACP bond. pass |
| 50.463 | streams | measurement ended; captures wait for final replies |
| 50.974 | stopped | captures and streams stopped |
| 50.995 | switch-a1 log | script,info networka reboot-a-primary end |
| 51.018 | switch-a2 log | script,info networka reboot-a-primary end |
| 51.042 | switch-b1 log | script,info networka reboot-a-primary end |
| 51.083 | switch-b2 log | script,info networka reboot-a-primary end |
| 51.085 | switch log | marker 'networka reboot-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
