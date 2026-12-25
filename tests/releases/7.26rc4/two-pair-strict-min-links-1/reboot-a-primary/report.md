# PASS — reboot-a-primary

Reboot switch-a1 in its checked MLAG primary role of pair A and measure both directions between the hosts.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a1 | host1:bond0 → host2:bond0 | 5 s | 74 at one ping every 100 ms | 4.57601 to 4.78402 s | pass |
| Reboot switch-a1 | host2:bond0 → host1:bond0 | 5 s | 74 at one ping every 100 ms | 4.57606 to 4.78401 s | pass |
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

- Uptime before dispatch was 255 s. The switch reported 6 s at +9.25443 s.
- Full lab state was pass at +17.2762 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 40 samples, 2 unreachable, longest interval 5.00811 s.
- switch-a2 · 45 samples, 0 unreachable, longest interval 1.00018 s.
- switch-b1 · 45 samples, 0 unreachable, longest interval 1.00047 s.
- switch-b2 · 45 samples, 0 unreachable, longest interval 1.00026 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a1**: first state other than connected: switch-a2 connecting at 8.885 s; first unreachable sample: switch-a1 at 8.884 s; traffic back: host1-to-host2 at 22.878 s, host2-to-host1 at 22.878 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.117 | 2.884 | 203 | 152 |
| switch-a1 | ether2 | -0.117 | 2.884 | 31 | 30 |
| switch-a1 | ether3 | -0.117 | 2.884 | 173 | 168 |
| switch-a1 | ether4 | -0.117 | 2.884 | 173 | 169 |
| switch-a1 | host2 | -0.117 | 2.884 | 173 | 169 |
| switch-a1 | inter-pair | -0.117 | 2.884 | 173 | 168 |
| switch-a1 | lo | -0.117 | 2.884 | 1 | 1 |
| switch-a1 | mgmt | -0.117 | 2.884 | 204 | 151 |
| switch-a2 | ether1 | -0.116 | 2.884 | 199 | 146 |
| switch-a2 | ether2 | -0.116 | 2.884 | 30 | 31 |
| switch-a2 | ether3 | -0.116 | 2.884 | 11 | 16 |
| switch-a2 | ether4 | -0.116 | 2.884 | 14 | 11 |
| switch-a2 | host2 | -0.116 | 2.884 | 14 | 11 |
| switch-a2 | inter-pair | -0.116 | 2.884 | 11 | 16 |
| switch-a2 | mgmt | -0.116 | 2.884 | 199 | 145 |
| switch-b1 | ether1 | -0.116 | 2.884 | 142 | 102 |
| switch-b1 | ether2 | -0.116 | 2.884 | 8 | 8 |
| switch-b1 | ether3 | -0.116 | 2.884 | 60 | 60 |
| switch-b1 | ether4 | -0.116 | 2.884 | 60 | 60 |
| switch-b1 | host1 | -0.116 | 2.884 | 60 | 60 |
| switch-b1 | inter-pair | -0.116 | 2.884 | 60 | 60 |
| switch-b1 | mgmt | -0.116 | 2.884 | 141 | 100 |
| switch-b2 | ether1 | -0.116 | 2.885 | 137 | 101 |
| switch-b2 | ether2 | -0.116 | 2.885 | 6 | 6 |
| switch-b2 | ether3 | -0.116 | 2.885 | 3 | 4 |
| switch-b2 | ether4 | -0.116 | 2.885 | 4 | 3 |
| switch-b2 | host1 | -0.116 | 2.885 | 4 | 3 |
| switch-b2 | inter-pair | -0.116 | 2.885 | 3 | 4 |
| switch-b2 | mgmt | -0.116 | 2.885 | 137 | 101 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.884 | 6.884 | 31 | 30 |
| switch-a1 | ether2 | 2.884 | 6.884 | 9 | 9 |
| switch-a1 | ether3 | 2.884 | 6.884 | 81 | 82 |
| switch-a1 | ether4 | 2.884 | 6.884 | 82 | 82 |
| switch-a1 | host2 | 2.884 | 6.884 | 82 | 82 |
| switch-a1 | inter-pair | 2.884 | 6.884 | 81 | 82 |
| switch-a1 | mgmt | 2.884 | 6.884 | 31 | 30 |
| switch-a2 | ether1 | 2.884 | 6.884 | 27 | 27 |
| switch-a2 | ether2 | 2.884 | 6.884 | 9 | 9 |
| switch-a2 | ether3 | 2.884 | 6.884 | 3 | 4 |
| switch-a2 | ether4 | 2.884 | 6.884 | 4 | 4 |
| switch-a2 | host2 | 2.884 | 6.884 | 4 | 4 |
| switch-a2 | inter-pair | 2.884 | 6.884 | 3 | 4 |
| switch-a2 | mgmt | 2.884 | 6.884 | 27 | 27 |
| switch-b1 | ether1 | 2.884 | 6.885 | 30 | 29 |
| switch-b1 | ether2 | 2.884 | 6.885 | 10 | 10 |
| switch-b1 | ether3 | 2.884 | 6.885 | 82 | 81 |
| switch-b1 | ether4 | 2.884 | 6.885 | 82 | 82 |
| switch-b1 | host1 | 2.884 | 6.885 | 82 | 82 |
| switch-b1 | inter-pair | 2.884 | 6.885 | 82 | 81 |
| switch-b1 | mgmt | 2.884 | 6.885 | 30 | 29 |
| switch-b2 | ether1 | 2.885 | 6.885 | 28 | 28 |
| switch-b2 | ether2 | 2.885 | 6.885 | 10 | 10 |
| switch-b2 | ether3 | 2.885 | 6.885 | 3 | 3 |
| switch-b2 | ether4 | 2.885 | 6.885 | 3 | 4 |
| switch-b2 | host1 | 2.885 | 6.885 | 3 | 4 |
| switch-b2 | inter-pair | 2.885 | 6.885 | 3 | 3 |
| switch-b2 | mgmt | 2.885 | 6.885 | 28 | 28 |

**Reboot switch-a1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.884 | 41.112 | 372 | 298 |
| switch-a1 | ether2 | 6.884 | 41.112 | 67 | 72 |
| switch-a1 | ether3 | 6.884 | 41.112 | 384 | 432 |
| switch-a1 | ether4 | 6.884 | 41.112 | 388 | 429 |
| switch-a1 | bridge | 6.884 | 41.112 | 9 | 0 |
| switch-a1 | host2 | 6.884 | 41.112 | 388 | 429 |
| switch-a1 | inter-pair | 6.884 | 41.112 | 384 | 432 |
| switch-a1 | lo | 6.884 | 41.112 | 1 | 1 |
| switch-a1 | mgmt | 6.884 | 41.112 | 346 | 281 |
| switch-a2 | ether1 | 6.884 | 40.888 | 342 | 302 |
| switch-a2 | ether2 | 6.884 | 40.888 | 76 | 75 |
| switch-a2 | ether3 | 6.884 | 40.888 | 180 | 181 |
| switch-a2 | ether4 | 6.884 | 40.888 | 192 | 171 |
| switch-a2 | bridge | 6.884 | 40.888 | 4 | 0 |
| switch-a2 | host2 | 6.884 | 40.888 | 192 | 171 |
| switch-a2 | inter-pair | 6.884 | 40.888 | 180 | 181 |
| switch-a2 | lo | 6.884 | 40.888 | 2 | 2 |
| switch-a2 | mgmt | 6.884 | 40.888 | 346 | 304 |
| switch-b1 | ether1 | 6.885 | 40.889 | 340 | 298 |
| switch-b1 | ether2 | 6.885 | 40.889 | 239 | 97 |
| switch-b1 | ether3 | 6.885 | 40.889 | 469 | 400 |
| switch-b1 | ether4 | 6.885 | 40.889 | 408 | 613 |
| switch-b1 | host1 | 6.885 | 40.889 | 408 | 613 |
| switch-b1 | inter-pair | 6.885 | 40.889 | 469 | 400 |
| switch-b1 | lo | 6.885 | 40.889 | 1 | 1 |
| switch-b1 | mgmt | 6.885 | 40.889 | 342 | 298 |
| switch-b2 | ether1 | 6.885 | 40.889 | 346 | 307 |
| switch-b2 | ether2 | 6.885 | 40.889 | 97 | 239 |
| switch-b2 | ether3 | 6.885 | 40.889 | 182 | 180 |
| switch-b2 | ether4 | 6.885 | 40.889 | 182 | 33 |
| switch-b2 | host1 | 6.885 | 40.889 | 182 | 33 |
| switch-b2 | inter-pair | 6.885 | 40.889 | 182 | 180 |
| switch-b2 | lo | 6.885 | 40.889 | 1 | 1 |
| switch-b2 | mgmt | 6.885 | 40.889 | 348 | 306 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 41.112 | 44.113 | 23 | 22 |
| switch-a1 | ether2 | 41.112 | 44.113 | 9 | 8 |
| switch-a1 | ether3 | 41.112 | 44.113 | 59 | 58 |
| switch-a1 | ether4 | 41.112 | 44.113 | 59 | 59 |
| switch-a1 | host2 | 41.112 | 44.113 | 59 | 59 |
| switch-a1 | inter-pair | 41.112 | 44.113 | 59 | 58 |
| switch-a1 | mgmt | 41.112 | 44.113 | 23 | 22 |
| switch-a2 | ether1 | 40.888 | 43.889 | 23 | 23 |
| switch-a2 | ether2 | 40.888 | 43.889 | 8 | 7 |
| switch-a2 | ether3 | 40.888 | 43.889 | 3 | 3 |
| switch-a2 | ether4 | 40.888 | 43.889 | 3 | 3 |
| switch-a2 | host2 | 40.888 | 43.889 | 3 | 3 |
| switch-a2 | inter-pair | 40.888 | 43.889 | 3 | 3 |
| switch-a2 | mgmt | 40.888 | 43.889 | 23 | 23 |
| switch-b1 | ether1 | 40.889 | 43.889 | 24 | 21 |
| switch-b1 | ether2 | 40.889 | 43.889 | 8 | 8 |
| switch-b1 | ether3 | 40.889 | 43.889 | 59 | 58 |
| switch-b1 | ether4 | 40.889 | 43.889 | 58 | 59 |
| switch-b1 | host1 | 40.889 | 43.889 | 58 | 59 |
| switch-b1 | inter-pair | 40.889 | 43.889 | 59 | 58 |
| switch-b1 | mgmt | 40.889 | 43.889 | 24 | 21 |
| switch-b2 | ether1 | 40.889 | 43.890 | 23 | 23 |
| switch-b2 | ether2 | 40.889 | 43.890 | 8 | 8 |
| switch-b2 | ether3 | 40.889 | 43.890 | 3 | 3 |
| switch-b2 | ether4 | 40.889 | 43.890 | 3 | 3 |
| switch-b2 | host1 | 40.889 | 43.890 | 3 | 3 |
| switch-b2 | inter-pair | 40.889 | 43.890 | 3 | 3 |
| switch-b2 | mgmt | 40.889 | 43.890 | 23 | 23 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 45 samples, 0 unreachable, longest interval 1.00043 s.
- host2 · 45 samples, 0 unreachable, longest interval 1.00177 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.115 | 2.885 | 60 | 61 |
| host1 | eth2 | -0.115 | 2.885 | 2 | 3 |
| host2 | eth1 | -0.114 | 2.887 | 61 | 61 |
| host2 | eth2 | -0.114 | 2.887 | 2 | 2 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.885 | 6.886 | 80 | 80 |
| host1 | eth2 | 2.885 | 6.886 | 4 | 7 |
| host2 | eth1 | 2.887 | 6.887 | 80 | 80 |
| host2 | eth2 | 2.887 | 6.887 | 4 | 9 |

**Reboot switch-a1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.886 | 40.890 | 613 | 408 |
| host1 | eth2 | 6.886 | 40.890 | 33 | 178 |
| host2 | eth1 | 6.887 | 40.893 | 483 | 404 |
| host2 | eth2 | 6.887 | 40.893 | 171 | 187 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 40.890 | 43.890 | 61 | 60 |
| host1 | eth2 | 40.890 | 43.890 | 3 | 3 |
| host2 | eth1 | 40.893 | 43.893 | 61 | 60 |
| host2 | eth2 | 40.893 | 43.893 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.076 | test | reboot-a-primary started in lab two-pair-strict-min-links-1 |
| -0.517 | state | lab state before the test, try 1: pass |
| -0.477 | switch-a1 log | script,info networka reboot-a-primary start |
| -0.449 | switch-a2 log | script,info networka reboot-a-primary start |
| -0.414 | switch-b1 log | script,info networka reboot-a-primary start |
| -0.382 | switch-b2 log | script,info networka reboot-a-primary start |
| -0.380 | switch log | marker 'networka reboot-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.117 | state | check before the steps: pass |
| -0.117 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.117 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.117 | state | All four switches run with spanning tree off. pass |
| -0.117 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.117 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.117 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.117 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.117 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.117 | state | watching host bonds on host1, host2 |
| -0.117 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.116 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.116 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.116 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.115 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:b4:37:03 |
| -0.115 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:b4:37:03 |
| -0.114 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:4a:a6:03 |
| -0.114 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:4a:a6:03 |
| -0.057 | capture | started at host1:bond0 |
| -0.057 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.826 | quiet window | clean |
| 3.826 | step | Baseline |
| 7.826 | step | Reboot switch-a1 |
| 7.898 | reboot | dispatching the reboot to switch-a1 |
| 7.942 | switch-a2 log | bridge,warning "bridge" peer rebooted |
| 7.942 | switch-a2 log | bridge,warning "bridge" peer link down |
| 7.943 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 7.943 | switch-a1 log | bridge,warning "bridge" peer link down |
| 7.945 | reboot | switch-a1 command returned: accepted |
| 8.109 | host1-to-host2 | 29 pings lost at one ping every 100 ms, traffic stopped for 2.912 to 3.12 s, reply absent at source, request absent at destination |
| 8.109 | host2-to-host1 | 29 pings lost at one ping every 100 ms, traffic stopped for 2.912 to 3.12 s, request absent at destination |
| 8.884 | switch-a1 MLAG | unreachable: Device did not acknowledge the command |
| 8.885 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 10.193 | switch-b1 log | interface,info inter-pair link down |
| 11.888 | host2 eth1 | eligible yes → no; between 10.887 and 11.954 s |
| 14.889 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:4a:a6:03 → 00:00:00:00:00:00; between 13.887 and 14.944 s |
| 14.893 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.889 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:4a:a6:03; between 14.888 and 15.953 s |
| 18.223 | switch-b1 log | interface,info inter-pair link up |
| 18.302 | host2-to-host1 | 45 pings lost at one ping every 100 ms, traffic stopped for 4.576 to 4.784 s, request absent at destination |
| 18.302 | host1-to-host2 | 45 pings lost at one ping every 100 ms, traffic stopped for 4.576 to 4.784 s, request absent at destination |
| 18.632 | recovery | full lab state after reboot of switch-a1: fail |
| 21.395 | switch-a1 log | bridge,warning "bridge" peer link down |
| 22.956 | switch-a1 log | interface,info inter-pair link up |
| 22.961 | switch-a1 log | interface,info host2 link down |
| 22.963 | switch-a1 log | interface,info host2 link up |
| 23.111 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.886 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.889 | host2 eth1 | eligible no → yes; between 22.889 and 23.935 s |
| 25.175 | recovery | full lab state after reboot of switch-a1: pass |
| 41.175 | step | Reboot recovery |
| 44.176 | state | MLAG-state sampling stopped |
| 44.176 | state | host-bond sampling stopped |
| 44.176 | steps | last step ended |
| 45.034 | state | check after the steps: pass |
| 45.034 | state | All four switches run RouterOS 7.26rc4. pass |
| 45.034 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 45.034 | state | All four switches run with spanning tree off. pass |
| 45.034 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 45.034 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 45.034 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 45.034 | state | Both cables of every host are eligible in its LACP bond. pass |
| 45.034 | streams | measurement ended; captures wait for final replies |
| 45.554 | stopped | captures and streams stopped |
| 45.593 | switch-a1 log | script,info networka reboot-a-primary end |
| 45.627 | switch-a2 log | script,info networka reboot-a-primary end |
| 45.673 | switch-b1 log | script,info networka reboot-a-primary end |
| 45.718 | switch-b2 log | script,info networka reboot-a-primary end |
| 45.721 | switch log | marker 'networka reboot-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
