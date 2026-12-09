# FAIL — reboot-b-primary

Reboot switch-b1 in its checked MLAG primary role of pair B and measure both directions between the hosts.

- Step Reboot switch-b1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b1 | host1:bond0 → host2:bond0 | 5 s | 83 at one ping every 100 ms | 8.52803 to 8.73604 s | fail |
| Reboot switch-b1 | host2:bond0 → host1:bond0 | 5 s | 83 at one ping every 100 ms | 8.52704 to 8.73604 s | fail |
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

- Uptime before dispatch was 151 s. The switch reported 5 s at +7.18352 s.
- Full lab state was pass at +14.5897 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 42 samples, 0 unreachable, longest interval 1.00012 s.
- switch-a2 · 42 samples, 0 unreachable, longest interval 1.00051 s.
- switch-b1 · 38 samples, 2 unreachable, longest interval 5.00627 s.
- switch-b2 · 42 samples, 0 unreachable, longest interval 1.00126 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b1**: first state other than connected: none; first unreachable sample: switch-b1 at 8.887 s; traffic back: host1-to-host2 at 16.639 s, host2-to-host1 at 16.639 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.116 | 2.884 | 25 | 21 |
| switch-a1 | ether2 | -0.116 | 2.884 | 8 | 8 |
| switch-a1 | ether3 | -0.116 | 2.884 | 43 | 42 |
| switch-a1 | ether4 | -0.116 | 2.884 | 43 | 43 |
| switch-a1 | host2 | -0.116 | 2.884 | 43 | 43 |
| switch-a1 | inter-pair | -0.116 | 2.884 | 43 | 42 |
| switch-a1 | mgmt | -0.116 | 2.884 | 24 | 20 |
| switch-a2 | ether1 | -0.116 | 2.884 | 21 | 20 |
| switch-a2 | ether2 | -0.116 | 2.884 | 8 | 8 |
| switch-a2 | ether3 | -0.116 | 2.884 | 4 | 2 |
| switch-a2 | ether4 | -0.116 | 2.884 | 3 | 3 |
| switch-a2 | host2 | -0.116 | 2.884 | 3 | 3 |
| switch-a2 | inter-pair | -0.116 | 2.884 | 4 | 2 |
| switch-a2 | mgmt | -0.116 | 2.884 | 21 | 20 |
| switch-b1 | ether1 | -0.115 | 2.885 | 22 | 18 |
| switch-b1 | ether2 | -0.115 | 2.885 | 7 | 7 |
| switch-b1 | ether3 | -0.115 | 2.885 | 59 | 59 |
| switch-b1 | ether4 | -0.115 | 2.885 | 58 | 59 |
| switch-b1 | host1 | -0.115 | 2.885 | 58 | 59 |
| switch-b1 | inter-pair | -0.115 | 2.885 | 59 | 59 |
| switch-b1 | mgmt | -0.115 | 2.885 | 21 | 17 |
| switch-b2 | ether1 | -0.115 | 2.886 | 19 | 15 |
| switch-b2 | ether2 | -0.115 | 2.886 | 7 | 7 |
| switch-b2 | ether3 | -0.115 | 2.886 | 3 | 3 |
| switch-b2 | ether4 | -0.115 | 2.886 | 3 | 2 |
| switch-b2 | host1 | -0.115 | 2.886 | 3 | 2 |
| switch-b2 | inter-pair | -0.115 | 2.886 | 3 | 3 |
| switch-b2 | mgmt | -0.115 | 2.886 | 19 | 15 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.884 | 6.884 | 29 | 29 |
| switch-a1 | ether2 | 2.884 | 6.884 | 8 | 8 |
| switch-a1 | ether3 | 2.884 | 6.884 | 80 | 80 |
| switch-a1 | ether4 | 2.884 | 6.884 | 79 | 79 |
| switch-a1 | host2 | 2.884 | 6.884 | 79 | 79 |
| switch-a1 | inter-pair | 2.884 | 6.884 | 80 | 80 |
| switch-a1 | mgmt | 2.884 | 6.884 | 29 | 29 |
| switch-a2 | ether1 | 2.884 | 6.885 | 30 | 29 |
| switch-a2 | ether2 | 2.884 | 6.885 | 10 | 10 |
| switch-a2 | ether3 | 2.884 | 6.885 | 4 | 4 |
| switch-a2 | ether4 | 2.884 | 6.885 | 4 | 4 |
| switch-a2 | host2 | 2.884 | 6.885 | 4 | 4 |
| switch-a2 | inter-pair | 2.884 | 6.885 | 4 | 4 |
| switch-a2 | mgmt | 2.884 | 6.885 | 30 | 29 |
| switch-b1 | ether1 | 2.885 | 6.886 | 30 | 30 |
| switch-b1 | ether2 | 2.885 | 6.886 | 10 | 10 |
| switch-b1 | ether3 | 2.885 | 6.886 | 79 | 79 |
| switch-b1 | ether4 | 2.885 | 6.886 | 80 | 80 |
| switch-b1 | host1 | 2.885 | 6.886 | 80 | 80 |
| switch-b1 | inter-pair | 2.885 | 6.886 | 79 | 79 |
| switch-b1 | mgmt | 2.885 | 6.886 | 30 | 30 |
| switch-b2 | ether1 | 2.886 | 6.887 | 29 | 29 |
| switch-b2 | ether2 | 2.886 | 6.887 | 10 | 10 |
| switch-b2 | ether3 | 2.886 | 6.887 | 4 | 3 |
| switch-b2 | ether4 | 2.886 | 6.887 | 3 | 4 |
| switch-b2 | host1 | 2.886 | 6.887 | 3 | 4 |
| switch-b2 | inter-pair | 2.886 | 6.887 | 4 | 3 |
| switch-b2 | mgmt | 2.886 | 6.887 | 28 | 28 |

**Reboot switch-b1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.884 | 37.887 | 299 | 250 |
| switch-a1 | ether2 | 6.884 | 37.887 | 86 | 85 |
| switch-a1 | ether3 | 6.884 | 37.887 | 505 | 463 |
| switch-a1 | ether4 | 6.884 | 37.887 | 467 | 605 |
| switch-a1 | host2 | 6.884 | 37.887 | 467 | 605 |
| switch-a1 | inter-pair | 6.884 | 37.887 | 505 | 463 |
| switch-a1 | lo | 6.884 | 37.887 | 1 | 1 |
| switch-a1 | mgmt | 6.884 | 37.887 | 301 | 250 |
| switch-a2 | ether1 | 6.885 | 37.888 | 301 | 260 |
| switch-a2 | ether2 | 6.885 | 37.888 | 83 | 84 |
| switch-a2 | ether3 | 6.885 | 37.888 | 33 | 95 |
| switch-a2 | ether4 | 6.885 | 37.888 | 98 | 29 |
| switch-a2 | host2 | 6.885 | 37.888 | 98 | 29 |
| switch-a2 | inter-pair | 6.885 | 37.888 | 33 | 95 |
| switch-a2 | lo | 6.885 | 37.888 | 1 | 1 |
| switch-a2 | mgmt | 6.885 | 37.888 | 303 | 260 |
| switch-b1 | ether1 | 6.886 | 37.895 | 336 | 284 |
| switch-b1 | ether2 | 6.886 | 37.895 | 77 | 76 |
| switch-b1 | ether3 | 6.886 | 37.895 | 440 | 437 |
| switch-b1 | ether4 | 6.886 | 37.895 | 440 | 437 |
| switch-b1 | bridge | 6.886 | 37.895 | 8 | 0 |
| switch-b1 | host1 | 6.886 | 37.895 | 440 | 437 |
| switch-b1 | inter-pair | 6.886 | 37.895 | 440 | 437 |
| switch-b1 | lo | 6.886 | 37.895 | 1 | 1 |
| switch-b1 | mgmt | 6.886 | 37.895 | 308 | 265 |
| switch-b2 | ether1 | 6.887 | 37.891 | 298 | 258 |
| switch-b2 | ether2 | 6.887 | 37.891 | 88 | 87 |
| switch-b2 | ether3 | 6.887 | 37.891 | 95 | 33 |
| switch-b2 | ether4 | 6.887 | 37.891 | 38 | 91 |
| switch-b2 | bridge | 6.887 | 37.891 | 2 | 0 |
| switch-b2 | host1 | 6.887 | 37.891 | 38 | 91 |
| switch-b2 | inter-pair | 6.887 | 37.891 | 95 | 33 |
| switch-b2 | lo | 6.887 | 37.891 | 1 | 1 |
| switch-b2 | mgmt | 6.887 | 37.891 | 300 | 258 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 37.887 | 40.888 | 24 | 23 |
| switch-a1 | ether2 | 37.887 | 40.888 | 11 | 6 |
| switch-a1 | ether3 | 37.887 | 40.888 | 65 | 62 |
| switch-a1 | ether4 | 37.887 | 40.888 | 66 | 61 |
| switch-a1 | host2 | 37.887 | 40.888 | 66 | 61 |
| switch-a1 | inter-pair | 37.887 | 40.888 | 65 | 62 |
| switch-a1 | lo | 37.887 | 40.888 | 1 | 1 |
| switch-a1 | mgmt | 37.887 | 40.888 | 26 | 25 |
| switch-a2 | ether1 | 37.888 | 40.888 | 25 | 22 |
| switch-a2 | ether2 | 37.888 | 40.888 | 6 | 11 |
| switch-a2 | ether3 | 37.888 | 40.888 | 3 | 3 |
| switch-a2 | ether4 | 37.888 | 40.888 | 3 | 3 |
| switch-a2 | host2 | 37.888 | 40.888 | 3 | 3 |
| switch-a2 | inter-pair | 37.888 | 40.888 | 3 | 3 |
| switch-a2 | mgmt | 37.888 | 40.888 | 25 | 22 |
| switch-b1 | ether1 | 37.895 | 40.895 | 27 | 21 |
| switch-b1 | ether2 | 37.895 | 40.895 | 12 | 8 |
| switch-b1 | ether3 | 37.895 | 40.895 | 63 | 65 |
| switch-b1 | ether4 | 37.895 | 40.895 | 65 | 61 |
| switch-b1 | host1 | 37.895 | 40.895 | 65 | 61 |
| switch-b1 | inter-pair | 37.895 | 40.895 | 63 | 65 |
| switch-b1 | mgmt | 37.895 | 40.895 | 27 | 21 |
| switch-b2 | ether1 | 37.891 | 40.891 | 22 | 22 |
| switch-b2 | ether2 | 37.891 | 40.891 | 8 | 12 |
| switch-b2 | ether3 | 37.891 | 40.891 | 2 | 3 |
| switch-b2 | ether4 | 37.891 | 40.891 | 3 | 3 |
| switch-b2 | host1 | 37.891 | 40.891 | 3 | 3 |
| switch-b2 | inter-pair | 37.891 | 40.891 | 2 | 3 |
| switch-b2 | mgmt | 37.891 | 40.891 | 22 | 22 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 42 samples, 0 unreachable, longest interval 1.00027 s.
- host2 · 42 samples, 0 unreachable, longest interval 1.00156 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.115 | 2.885 | 60 | 60 |
| host1 | eth2 | -0.115 | 2.885 | 2 | 3 |
| host2 | eth1 | -0.114 | 2.886 | 60 | 61 |
| host2 | eth2 | -0.114 | 2.886 | 2 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.885 | 6.886 | 80 | 80 |
| host1 | eth2 | 2.885 | 6.886 | 4 | 3 |
| host2 | eth1 | 2.886 | 6.887 | 80 | 79 |
| host2 | eth2 | 2.886 | 6.887 | 4 | 3 |

**Reboot switch-b1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.886 | 37.889 | 485 | 468 |
| host1 | eth2 | 6.886 | 37.889 | 91 | 38 |
| host2 | eth1 | 6.887 | 37.894 | 605 | 467 |
| host2 | eth2 | 6.887 | 37.894 | 30 | 98 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 37.889 | 40.890 | 61 | 65 |
| host1 | eth2 | 37.889 | 40.890 | 3 | 3 |
| host2 | eth1 | 37.894 | 40.894 | 61 | 66 |
| host2 | eth2 | 37.894 | 40.894 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.989 | test | reboot-b-primary started in lab two-pair |
| -1.435 | state | lab state before the test, try 1: pass |
| -1.409 | switch-a1 log | script,info networka reboot-b-primary start |
| -1.376 | switch-a2 log | script,info networka reboot-b-primary start |
| -1.329 | switch-b1 log | script,info networka reboot-b-primary start |
| -1.302 | switch-b2 log | script,info networka reboot-b-primary start |
| -1.300 | switch log | marker 'networka reboot-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.117 | state | check before the steps: pass |
| -0.117 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.117 | state | All four switches run with spanning tree off. pass |
| -0.117 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.117 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.117 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.117 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.117 | state | watching host bonds on host1, host2 |
| -0.116 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.116 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.115 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.115 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.115 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:8f:85:03 |
| -0.115 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:8f:85:03 |
| -0.114 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:96:3e:03 |
| -0.114 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:96:3e:03 |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.856 | quiet window | clean |
| 3.856 | step | Baseline |
| 7.856 | step | Reboot switch-b1 |
| 7.931 | reboot | dispatching the reboot to switch-b1 |
| 7.975 | reboot | switch-b1 command returned: accepted |
| 8.111 | host1-to-host2 | 83 pings lost at one ping every 100 ms, traffic stopped for 8.528 to 8.736 s, reply absent at source, request absent at destination |
| 8.112 | host2-to-host1 | 83 pings lost at one ping every 100 ms, traffic stopped for 8.527 to 8.736 s, request absent at destination |
| 8.887 | switch-b1 MLAG | unreachable: Device did not acknowledge the command |
| 10.886 | host1 eth1 | eligible yes → no |
| 13.887 | host1 eth1 | aggregator 2 → 1, partner system 52:54:00:8f:85:03 → 00:00:00:00:00:00 |
| 14.083 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 14.083 | switch-b2 log | bridge,warning "bridge" peer link down |
| 14.887 | host1 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:8f:85:03 |
| 14.893 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 16.341 | recovery | full lab state after reboot of switch-b1: fail |
| 16.887 | host1 eth1 | eligible no → yes |
| 22.521 | recovery | full lab state after reboot of switch-b1: pass |
| 38.521 | step | Reboot recovery |
| 41.522 | state | MLAG-state sampling stopped |
| 41.522 | state | host-bond sampling stopped |
| 41.523 | steps | last step ended |
| 43.271 | state | check after the steps: pass |
| 43.271 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 43.271 | state | All four switches run with spanning tree off. pass |
| 43.271 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 43.271 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 43.271 | state | Both cables of every host are eligible in its LACP bond. pass |
| 43.271 | streams | measurement ended; captures wait for final replies |
| 43.782 | stopped | captures and streams stopped |
| 43.818 | switch-a1 log | script,info networka reboot-b-primary end |
| 43.859 | switch-a2 log | script,info networka reboot-b-primary end |
| 43.899 | switch-b1 log | script,info networka reboot-b-primary end |
| 43.933 | switch-b2 log | script,info networka reboot-b-primary end |
| 43.944 | switch log | marker 'networka reboot-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
