# FAIL — reboot-a-primary

Reboot switch-a1 in its checked MLAG primary role of pair A and measure both directions between the hosts.

- Step Reboot switch-a1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a1 | host1:bond0 → host2:bond0 | 5 s | 184 at one ping every 100 ms | 19.033 to 19.24 s | fail |
| Reboot switch-a1 | host2:bond0 → host1:bond0 | 5 s | 184 at one ping every 100 ms | 19.033 to 19.24 s | fail |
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

- Uptime before dispatch was 61 s. The switch reported 14 s at +17.3183 s.
- Full lab state was pass at +24.6033 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 40 samples, 4 unreachable, longest interval 5.02138 s.
- switch-a2 · 52 samples, 0 unreachable, longest interval 1.00025 s.
- switch-b1 · 52 samples, 0 unreachable, longest interval 1.00391 s.
- switch-b2 · 52 samples, 0 unreachable, longest interval 1.00346 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a1**: first state other than connected: switch-a2 connecting at 8.824 s; first unreachable sample: switch-a1 at 8.823 s; traffic back: host1-to-host2 at 27.252 s, host2-to-host1 at 27.252 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.178 | 3.823 | 87 | 73 |
| switch-a1 | ether2 | -0.178 | 3.823 | 34 | 31 |
| switch-a1 | ether3 | -0.178 | 3.823 | 89 | 89 |
| switch-a1 | ether4 | -0.178 | 3.823 | 93 | 84 |
| switch-a1 | host2 | -0.178 | 3.823 | 93 | 84 |
| switch-a1 | inter-pair | -0.178 | 3.823 | 89 | 89 |
| switch-a1 | lo | -0.178 | 3.823 | 1 | 1 |
| switch-a1 | mgmt | -0.178 | 3.823 | 89 | 75 |
| switch-a2 | ether1 | -0.177 | 3.823 | 107 | 91 |
| switch-a2 | ether2 | -0.177 | 3.823 | 33 | 37 |
| switch-a2 | ether3 | -0.177 | 3.823 | 19 | 14 |
| switch-a2 | ether4 | -0.177 | 3.823 | 18 | 11 |
| switch-a2 | host2 | -0.177 | 3.823 | 18 | 11 |
| switch-a2 | inter-pair | -0.177 | 3.823 | 19 | 14 |
| switch-a2 | lo | -0.177 | 3.823 | 1 | 1 |
| switch-a2 | mgmt | -0.177 | 3.823 | 109 | 90 |
| switch-b1 | ether1 | -0.176 | 3.824 | 161 | 130 |
| switch-b1 | ether2 | -0.176 | 3.824 | 44 | 38 |
| switch-b1 | ether3 | -0.176 | 3.824 | 92 | 96 |
| switch-b1 | ether4 | -0.176 | 3.824 | 100 | 87 |
| switch-b1 | host1 | -0.176 | 3.824 | 100 | 87 |
| switch-b1 | inter-pair | -0.176 | 3.824 | 92 | 96 |
| switch-b1 | lo | -0.176 | 3.824 | 1 | 1 |
| switch-b1 | mgmt | -0.176 | 3.824 | 163 | 125 |
| switch-b2 | ether1 | -0.176 | 3.824 | 157 | 129 |
| switch-b2 | ether2 | -0.176 | 3.824 | 52 | 60 |
| switch-b2 | ether3 | -0.176 | 3.824 | 18 | 23 |
| switch-b2 | ether4 | -0.176 | 3.824 | 23 | 15 |
| switch-b2 | host1 | -0.176 | 3.824 | 23 | 15 |
| switch-b2 | inter-pair | -0.176 | 3.824 | 18 | 23 |
| switch-b2 | lo | -0.176 | 3.824 | 1 | 1 |
| switch-b2 | mgmt | -0.176 | 3.824 | 160 | 123 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.823 | 7.823 | 31 | 27 |
| switch-a1 | ether2 | 3.823 | 7.823 | 12 | 10 |
| switch-a1 | ether3 | 3.823 | 7.823 | 82 | 82 |
| switch-a1 | ether4 | 3.823 | 7.823 | 82 | 83 |
| switch-a1 | host2 | 3.823 | 7.823 | 82 | 83 |
| switch-a1 | inter-pair | 3.823 | 7.823 | 82 | 82 |
| switch-a1 | mgmt | 3.823 | 7.823 | 31 | 27 |
| switch-a2 | ether1 | 3.823 | 7.824 | 36 | 28 |
| switch-a2 | ether2 | 3.823 | 7.824 | 10 | 12 |
| switch-a2 | ether3 | 3.823 | 7.824 | 3 | 3 |
| switch-a2 | ether4 | 3.823 | 7.824 | 4 | 4 |
| switch-a2 | host2 | 3.823 | 7.824 | 4 | 4 |
| switch-a2 | inter-pair | 3.823 | 7.824 | 3 | 3 |
| switch-a2 | mgmt | 3.823 | 7.824 | 36 | 28 |
| switch-b1 | ether1 | 3.824 | 7.824 | 36 | 27 |
| switch-b1 | ether2 | 3.824 | 7.824 | 12 | 10 |
| switch-b1 | ether3 | 3.824 | 7.824 | 82 | 82 |
| switch-b1 | ether4 | 3.824 | 7.824 | 82 | 83 |
| switch-b1 | host1 | 3.824 | 7.824 | 82 | 83 |
| switch-b1 | inter-pair | 3.824 | 7.824 | 82 | 82 |
| switch-b1 | mgmt | 3.824 | 7.824 | 36 | 27 |
| switch-b2 | ether1 | 3.824 | 7.825 | 32 | 25 |
| switch-b2 | ether2 | 3.824 | 7.825 | 10 | 12 |
| switch-b2 | ether3 | 3.824 | 7.825 | 3 | 3 |
| switch-b2 | ether4 | 3.824 | 7.825 | 3 | 4 |
| switch-b2 | host1 | 3.824 | 7.825 | 3 | 4 |
| switch-b2 | inter-pair | 3.824 | 7.825 | 3 | 3 |
| switch-b2 | mgmt | 3.824 | 7.825 | 31 | 25 |

**Reboot switch-a1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.823 | 47.883 | 342 | 281 |
| switch-a1 | ether2 | 7.823 | 47.883 | 80 | 70 |
| switch-a1 | ether3 | 7.823 | 47.883 | 428 | 469 |
| switch-a1 | ether4 | 7.823 | 47.883 | 473 | 417 |
| switch-a1 | bridge | 7.823 | 47.883 | 2 | 0 |
| switch-a1 | host2 | 7.823 | 47.883 | 473 | 417 |
| switch-a1 | inter-pair | 7.823 | 47.883 | 428 | 469 |
| switch-a1 | lo | 7.823 | 47.883 | 2 | 2 |
| switch-a1 | mgmt | 7.823 | 47.883 | 318 | 265 |
| switch-a2 | ether1 | 7.824 | 47.828 | 363 | 330 |
| switch-a2 | ether2 | 7.824 | 47.828 | 78 | 88 |
| switch-a2 | ether3 | 7.824 | 47.828 | 209 | 41 |
| switch-a2 | ether4 | 7.824 | 47.828 | 45 | 206 |
| switch-a2 | bridge | 7.824 | 47.828 | 4 | 0 |
| switch-a2 | host2 | 7.824 | 47.828 | 45 | 206 |
| switch-a2 | inter-pair | 7.824 | 47.828 | 209 | 41 |
| switch-a2 | lo | 7.824 | 47.828 | 1 | 1 |
| switch-a2 | mgmt | 7.824 | 47.828 | 365 | 330 |
| switch-b1 | ether1 | 7.824 | 47.832 | 372 | 330 |
| switch-b1 | ether2 | 7.824 | 47.832 | 111 | 103 |
| switch-b1 | ether3 | 7.824 | 47.832 | 719 | 439 |
| switch-b1 | ether4 | 7.824 | 47.832 | 453 | 790 |
| switch-b1 | host1 | 7.824 | 47.832 | 453 | 790 |
| switch-b1 | inter-pair | 7.824 | 47.832 | 719 | 439 |
| switch-b1 | lo | 7.824 | 47.832 | 1 | 1 |
| switch-b1 | mgmt | 7.824 | 47.832 | 374 | 330 |
| switch-b2 | ether1 | 7.825 | 47.834 | 372 | 341 |
| switch-b2 | ether2 | 7.825 | 47.834 | 103 | 111 |
| switch-b2 | ether3 | 7.825 | 47.834 | 41 | 209 |
| switch-b2 | ether4 | 7.825 | 47.834 | 213 | 39 |
| switch-b2 | host1 | 7.825 | 47.834 | 213 | 39 |
| switch-b2 | inter-pair | 7.825 | 47.834 | 41 | 209 |
| switch-b2 | lo | 7.825 | 47.834 | 1 | 1 |
| switch-b2 | mgmt | 7.825 | 47.834 | 374 | 341 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 47.883 | 50.883 | 29 | 23 |
| switch-a1 | ether2 | 47.883 | 50.883 | 8 | 8 |
| switch-a1 | ether3 | 47.883 | 50.883 | 61 | 61 |
| switch-a1 | ether4 | 47.883 | 50.883 | 61 | 61 |
| switch-a1 | host2 | 47.883 | 50.883 | 61 | 61 |
| switch-a1 | inter-pair | 47.883 | 50.883 | 61 | 61 |
| switch-a1 | mgmt | 47.883 | 50.883 | 29 | 23 |
| switch-a2 | ether1 | 47.828 | 50.828 | 30 | 22 |
| switch-a2 | ether2 | 47.828 | 50.828 | 8 | 8 |
| switch-a2 | ether3 | 47.828 | 50.828 | 3 | 2 |
| switch-a2 | ether4 | 47.828 | 50.828 | 3 | 3 |
| switch-a2 | host2 | 47.828 | 50.828 | 3 | 3 |
| switch-a2 | inter-pair | 47.828 | 50.828 | 3 | 2 |
| switch-a2 | mgmt | 47.828 | 50.828 | 30 | 22 |
| switch-b1 | ether1 | 47.832 | 50.832 | 29 | 21 |
| switch-b1 | ether2 | 47.832 | 50.832 | 8 | 8 |
| switch-b1 | ether3 | 47.832 | 50.832 | 61 | 61 |
| switch-b1 | ether4 | 47.832 | 50.832 | 61 | 61 |
| switch-b1 | host1 | 47.832 | 50.832 | 61 | 61 |
| switch-b1 | inter-pair | 47.832 | 50.832 | 61 | 61 |
| switch-b1 | mgmt | 47.832 | 50.832 | 29 | 21 |
| switch-b2 | ether1 | 47.834 | 50.834 | 27 | 21 |
| switch-b2 | ether2 | 47.834 | 50.834 | 8 | 8 |
| switch-b2 | ether3 | 47.834 | 50.834 | 2 | 3 |
| switch-b2 | ether4 | 47.834 | 50.834 | 2 | 3 |
| switch-b2 | host1 | 47.834 | 50.834 | 2 | 3 |
| switch-b2 | inter-pair | 47.834 | 50.834 | 2 | 3 |
| switch-b2 | mgmt | 47.834 | 50.834 | 27 | 21 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 52 samples, 0 unreachable, longest interval 1.0085 s.
- host2 · 52 samples, 0 unreachable, longest interval 1.00826 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.175 | 3.828 | 80 | 80 |
| host1 | eth2 | -0.175 | 3.828 | 4 | 4 |
| host2 | eth1 | -0.175 | 3.828 | 80 | 80 |
| host2 | eth2 | -0.175 | 3.828 | 4 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.828 | 7.829 | 80 | 80 |
| host1 | eth2 | 3.828 | 7.829 | 3 | 3 |
| host2 | eth1 | 3.828 | 7.829 | 80 | 80 |
| host2 | eth2 | 3.828 | 7.829 | 3 | 4 |

**Reboot switch-a1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.829 | 47.841 | 792 | 455 |
| host1 | eth2 | 7.829 | 47.841 | 39 | 213 |
| host2 | eth1 | 7.829 | 47.841 | 449 | 486 |
| host2 | eth2 | 7.829 | 47.841 | 206 | 45 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 47.841 | 50.841 | 61 | 61 |
| host1 | eth2 | 47.841 | 50.841 | 3 | 2 |
| host2 | eth1 | 47.841 | 50.841 | 61 | 61 |
| host2 | eth2 | 47.841 | 50.841 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -7.350 | test | reboot-a-primary started in lab two-pair |
| -6.725 | state | lab state before the test, try 1: fail |
| -1.490 | state | lab state before the test, try 2: pass |
| -1.467 | switch-a1 log | script,info networka reboot-a-primary start |
| -1.433 | switch-a2 log | script,info networka reboot-a-primary start |
| -1.394 | switch-b1 log | script,info networka reboot-a-primary start |
| -1.351 | switch-b2 log | script,info networka reboot-a-primary start |
| -1.346 | switch log | marker 'networka reboot-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.179 | state | check before the steps: pass |
| -0.179 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.179 | state | All four switches run with spanning tree off. pass |
| -0.179 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.179 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.179 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.178 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.178 | state | watching host bonds on host1, host2 |
| -0.178 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.177 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.176 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.176 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.175 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:f3:c2:03 |
| -0.175 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:f3:c2:03 |
| -0.175 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:90:50:03 |
| -0.175 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:90:50:03 |
| -0.068 | capture | started at host1:bond0 |
| -0.068 | capture | started at host2:bond0 |
| -0.013 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.009 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.922 | quiet window | clean |
| 3.922 | step | Baseline |
| 7.922 | step | Reboot switch-a1 |
| 8.024 | reboot | dispatching the reboot to switch-a1 |
| 8.058 | reboot | switch-a1 command returned: accepted |
| 8.058 | switch-a2 log | bridge,warning "bridge" peer rebooted |
| 8.058 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.060 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 8.060 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.219 | host2-to-host1 | 184 pings lost at one ping every 100 ms, traffic stopped for 19.033 to 19.24 s, reply absent at source, request absent at destination |
| 8.219 | host1-to-host2 | 184 pings lost at one ping every 100 ms, traffic stopped for 19.033 to 19.24 s, request absent at destination |
| 8.823 | switch-a1 MLAG | unreachable: Device did not acknowledge the command |
| 8.824 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 10.838 | host2 eth1 | eligible yes → no |
| 13.838 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:90:50:03 → 00:00:00:00:00:00 |
| 24.825 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.853 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.839 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:90:50:03 |
| 26.474 | recovery | full lab state after reboot of switch-a1: fail |
| 27.839 | host2 eth1 | eligible no → yes |
| 32.627 | recovery | full lab state after reboot of switch-a1: pass |
| 48.627 | step | Reboot recovery |
| 51.628 | state | MLAG-state sampling stopped |
| 51.628 | state | host-bond sampling stopped |
| 51.629 | steps | last step ended |
| 53.372 | state | check after the steps: pass |
| 53.372 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 53.372 | state | All four switches run with spanning tree off. pass |
| 53.372 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 53.372 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 53.372 | state | Both cables of every host are eligible in its LACP bond. pass |
| 53.372 | streams | measurement ended; captures wait for final replies |
| 53.881 | stopped | captures and streams stopped |
| 53.902 | switch-a1 log | script,info networka reboot-a-primary end |
| 53.938 | switch-a2 log | script,info networka reboot-a-primary end |
| 53.971 | switch-b1 log | script,info networka reboot-a-primary end |
| 54.000 | switch-b2 log | script,info networka reboot-a-primary end |
| 54.007 | switch log | marker 'networka reboot-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
