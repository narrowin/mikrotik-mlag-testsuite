# FAIL — reboot-a-primary

Reboot switch-a1 in its checked MLAG primary role of pair A and measure both directions between the hosts.

- Step Reboot switch-a1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a1 | host1:bond0 → host2:bond0 | 5 s | 79 at one ping every 100 ms | 8.11203 to 8.32002 s | fail |
| Reboot switch-a1 | host2:bond0 → host1:bond0 | 5 s | 79 at one ping every 100 ms | 8.11203 to 8.32002 s | fail |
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

- Uptime before dispatch was 60 s. The switch reported 4 s at +7.12781 s.
- Full lab state was pass at +14.5161 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 38 samples, 2 unreachable, longest interval 5.02012 s.
- switch-a2 · 42 samples, 0 unreachable, longest interval 1.00011 s.
- switch-b1 · 42 samples, 0 unreachable, longest interval 1.00021 s.
- switch-b2 · 42 samples, 0 unreachable, longest interval 1.0033 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a1**: first state other than connected: none; first unreachable sample: switch-a1 at 8.786 s; traffic back: host1-to-host2 at 16.328 s, host2-to-host1 at 16.328 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch-a2 connected, switch-b1 connected, switch-a1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.215 | 3.785 | 161 | 134 |
| switch-a1 | ether2 | -0.215 | 3.785 | 46 | 33 |
| switch-a1 | ether3 | -0.215 | 3.785 | 95 | 100 |
| switch-a1 | ether4 | -0.215 | 3.785 | 100 | 93 |
| switch-a1 | host2 | -0.215 | 3.785 | 100 | 93 |
| switch-a1 | inter-pair | -0.215 | 3.785 | 95 | 100 |
| switch-a1 | lo | -0.215 | 3.785 | 1 | 1 |
| switch-a1 | mgmt | -0.215 | 3.785 | 162 | 128 |
| switch-a2 | ether1 | -0.216 | 3.785 | 159 | 126 |
| switch-a2 | ether2 | -0.216 | 3.785 | 34 | 47 |
| switch-a2 | ether3 | -0.216 | 3.785 | 19 | 15 |
| switch-a2 | ether4 | -0.216 | 3.785 | 19 | 12 |
| switch-a2 | host2 | -0.216 | 3.785 | 20 | 13 |
| switch-a2 | inter-pair | -0.216 | 3.785 | 20 | 16 |
| switch-a2 | lo | -0.216 | 3.785 | 1 | 1 |
| switch-a2 | mgmt | -0.216 | 3.785 | 169 | 129 |
| switch-b1 | ether1 | -0.215 | 3.785 | 88 | 75 |
| switch-b1 | ether2 | -0.215 | 3.785 | 25 | 28 |
| switch-b1 | ether3 | -0.215 | 3.785 | 66 | 66 |
| switch-b1 | ether4 | -0.215 | 3.785 | 65 | 62 |
| switch-b1 | host1 | -0.215 | 3.785 | 65 | 62 |
| switch-b1 | inter-pair | -0.215 | 3.785 | 66 | 66 |
| switch-b1 | mgmt | -0.215 | 3.785 | 88 | 74 |
| switch-b2 | ether1 | -0.215 | 3.787 | 83 | 69 |
| switch-b2 | ether2 | -0.215 | 3.787 | 30 | 31 |
| switch-b2 | ether3 | -0.215 | 3.787 | 12 | 17 |
| switch-b2 | ether4 | -0.215 | 3.787 | 17 | 9 |
| switch-b2 | host1 | -0.215 | 3.787 | 17 | 9 |
| switch-b2 | inter-pair | -0.215 | 3.787 | 12 | 17 |
| switch-b2 | lo | -0.215 | 3.787 | 1 | 1 |
| switch-b2 | mgmt | -0.215 | 3.787 | 85 | 71 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.785 | 7.786 | 33 | 26 |
| switch-a1 | ether2 | 3.785 | 7.786 | 12 | 10 |
| switch-a1 | ether3 | 3.785 | 7.786 | 81 | 81 |
| switch-a1 | ether4 | 3.785 | 7.786 | 81 | 81 |
| switch-a1 | host2 | 3.785 | 7.786 | 81 | 81 |
| switch-a1 | inter-pair | 3.785 | 7.786 | 81 | 81 |
| switch-a1 | mgmt | 3.785 | 7.786 | 33 | 26 |
| switch-a2 | ether1 | 3.785 | 7.785 | 44 | 37 |
| switch-a2 | ether2 | 3.785 | 7.785 | 12 | 14 |
| switch-a2 | ether3 | 3.785 | 7.785 | 5 | 5 |
| switch-a2 | ether4 | 3.785 | 7.785 | 5 | 5 |
| switch-a2 | host2 | 3.785 | 7.785 | 4 | 4 |
| switch-a2 | inter-pair | 3.785 | 7.785 | 4 | 4 |
| switch-a2 | mgmt | 3.785 | 7.785 | 35 | 28 |
| switch-b1 | ether1 | 3.785 | 7.785 | 34 | 27 |
| switch-b1 | ether2 | 3.785 | 7.785 | 11 | 9 |
| switch-b1 | ether3 | 3.785 | 7.785 | 83 | 83 |
| switch-b1 | ether4 | 3.785 | 7.785 | 83 | 83 |
| switch-b1 | host1 | 3.785 | 7.785 | 83 | 83 |
| switch-b1 | inter-pair | 3.785 | 7.785 | 83 | 83 |
| switch-b1 | mgmt | 3.785 | 7.785 | 34 | 27 |
| switch-b2 | ether1 | 3.787 | 7.787 | 31 | 30 |
| switch-b2 | ether2 | 3.787 | 7.787 | 9 | 11 |
| switch-b2 | ether3 | 3.787 | 7.787 | 4 | 4 |
| switch-b2 | ether4 | 3.787 | 7.787 | 4 | 4 |
| switch-b2 | host1 | 3.787 | 7.787 | 5 | 5 |
| switch-b2 | inter-pair | 3.787 | 7.787 | 5 | 5 |
| switch-b2 | mgmt | 3.787 | 7.787 | 37 | 36 |

**Reboot switch-a1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.786 | 37.808 | 343 | 277 |
| switch-a1 | ether2 | 7.786 | 37.808 | 82 | 76 |
| switch-a1 | ether3 | 7.786 | 37.808 | 445 | 440 |
| switch-a1 | ether4 | 7.786 | 37.808 | 445 | 437 |
| switch-a1 | bridge | 7.786 | 37.808 | 8 | 0 |
| switch-a1 | host2 | 7.786 | 37.808 | 445 | 437 |
| switch-a1 | inter-pair | 7.786 | 37.808 | 445 | 440 |
| switch-a1 | lo | 7.786 | 37.808 | 1 | 1 |
| switch-a1 | mgmt | 7.786 | 37.808 | 315 | 259 |
| switch-a2 | ether1 | 7.785 | 37.788 | 281 | 254 |
| switch-a2 | ether2 | 7.785 | 37.788 | 88 | 88 |
| switch-a2 | ether3 | 7.785 | 37.788 | 89 | 31 |
| switch-a2 | ether4 | 7.785 | 37.788 | 36 | 85 |
| switch-a2 | bridge | 7.785 | 37.788 | 2 | 0 |
| switch-a2 | host2 | 7.785 | 37.788 | 36 | 85 |
| switch-a2 | inter-pair | 7.785 | 37.788 | 89 | 31 |
| switch-a2 | lo | 7.785 | 37.788 | 1 | 1 |
| switch-a2 | mgmt | 7.785 | 37.788 | 283 | 253 |
| switch-b1 | ether1 | 7.785 | 37.788 | 294 | 258 |
| switch-b1 | ether2 | 7.785 | 37.788 | 81 | 80 |
| switch-b1 | ether3 | 7.785 | 37.788 | 478 | 455 |
| switch-b1 | ether4 | 7.785 | 37.788 | 454 | 583 |
| switch-b1 | host1 | 7.785 | 37.788 | 454 | 583 |
| switch-b1 | inter-pair | 7.785 | 37.788 | 478 | 455 |
| switch-b1 | lo | 7.785 | 37.788 | 1 | 1 |
| switch-b1 | mgmt | 7.785 | 37.788 | 296 | 257 |
| switch-b2 | ether1 | 7.787 | 37.794 | 293 | 267 |
| switch-b2 | ether2 | 7.787 | 37.794 | 82 | 83 |
| switch-b2 | ether3 | 7.787 | 37.794 | 32 | 90 |
| switch-b2 | ether4 | 7.787 | 37.794 | 93 | 30 |
| switch-b2 | host1 | 7.787 | 37.794 | 92 | 29 |
| switch-b2 | inter-pair | 7.787 | 37.794 | 31 | 89 |
| switch-b2 | lo | 7.787 | 37.794 | 1 | 1 |
| switch-b2 | mgmt | 7.787 | 37.794 | 289 | 259 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 37.808 | 40.809 | 28 | 21 |
| switch-a1 | ether2 | 37.808 | 40.809 | 8 | 8 |
| switch-a1 | ether3 | 37.808 | 40.809 | 59 | 59 |
| switch-a1 | ether4 | 37.808 | 40.809 | 59 | 59 |
| switch-a1 | host2 | 37.808 | 40.809 | 59 | 59 |
| switch-a1 | inter-pair | 37.808 | 40.809 | 59 | 59 |
| switch-a1 | mgmt | 37.808 | 40.809 | 28 | 21 |
| switch-a2 | ether1 | 37.788 | 40.788 | 24 | 23 |
| switch-a2 | ether2 | 37.788 | 40.788 | 8 | 8 |
| switch-a2 | ether3 | 37.788 | 40.788 | 3 | 3 |
| switch-a2 | ether4 | 37.788 | 40.788 | 3 | 3 |
| switch-a2 | host2 | 37.788 | 40.788 | 3 | 3 |
| switch-a2 | inter-pair | 37.788 | 40.788 | 3 | 3 |
| switch-a2 | mgmt | 37.788 | 40.788 | 24 | 23 |
| switch-b1 | ether1 | 37.788 | 40.789 | 23 | 22 |
| switch-b1 | ether2 | 37.788 | 40.789 | 8 | 8 |
| switch-b1 | ether3 | 37.788 | 40.789 | 61 | 61 |
| switch-b1 | ether4 | 37.788 | 40.789 | 61 | 61 |
| switch-b1 | host1 | 37.788 | 40.789 | 61 | 61 |
| switch-b1 | inter-pair | 37.788 | 40.789 | 61 | 61 |
| switch-b1 | mgmt | 37.788 | 40.789 | 23 | 22 |
| switch-b2 | ether1 | 37.794 | 40.795 | 24 | 24 |
| switch-b2 | ether2 | 37.794 | 40.795 | 8 | 8 |
| switch-b2 | ether3 | 37.794 | 40.795 | 3 | 3 |
| switch-b2 | ether4 | 37.794 | 40.795 | 3 | 3 |
| switch-b2 | host1 | 37.794 | 40.795 | 3 | 3 |
| switch-b2 | inter-pair | 37.794 | 40.795 | 3 | 3 |
| switch-b2 | mgmt | 37.794 | 40.795 | 24 | 24 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 42 samples, 0 unreachable, longest interval 1.00336 s.
- host2 · 42 samples, 0 unreachable, longest interval 1.00342 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.215 | 3.786 | 78 | 77 |
| host1 | eth2 | -0.215 | 3.786 | 4 | 3 |
| host2 | eth1 | -0.213 | 3.787 | 78 | 77 |
| host2 | eth2 | -0.213 | 3.787 | 4 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.786 | 7.787 | 83 | 83 |
| host1 | eth2 | 3.786 | 7.787 | 4 | 4 |
| host2 | eth1 | 3.787 | 7.787 | 83 | 83 |
| host2 | eth2 | 3.787 | 7.787 | 4 | 4 |

**Reboot switch-a1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.787 | 37.794 | 583 | 454 |
| host1 | eth2 | 7.787 | 37.794 | 29 | 92 |
| host2 | eth1 | 7.787 | 37.794 | 474 | 456 |
| host2 | eth2 | 7.787 | 37.794 | 85 | 36 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 37.794 | 40.794 | 61 | 61 |
| host1 | eth2 | 37.794 | 40.794 | 3 | 3 |
| host2 | eth1 | 37.794 | 40.795 | 60 | 61 |
| host2 | eth2 | 37.794 | 40.795 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -7.371 | test | reboot-a-primary started in lab two-pair |
| -6.786 | state | lab state before the test, try 1: fail |
| -1.553 | state | lab state before the test, try 2: pass |
| -1.520 | switch-a1 log | script,info networka reboot-a-primary start |
| -1.474 | switch-a2 log | script,info networka reboot-a-primary start |
| -1.429 | switch-b1 log | script,info networka reboot-a-primary start |
| -1.390 | switch-b2 log | script,info networka reboot-a-primary start |
| -1.381 | switch log | marker 'networka reboot-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.216 | state | check before the steps: pass |
| -0.216 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.216 | state | All four switches run with spanning tree off. pass |
| -0.216 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.216 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.216 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.216 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.216 | state | watching host bonds on host1, host2 |
| -0.216 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.215 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.215 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.215 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.215 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:d1:47:03 |
| -0.215 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:d1:47:03 |
| -0.213 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:45:25:03 |
| -0.213 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:45:25:03 |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.895 | quiet window | clean |
| 3.895 | step | Baseline |
| 7.895 | step | Reboot switch-a1 |
| 7.976 | reboot | dispatching the reboot to switch-a1 |
| 8.019 | reboot | switch-a1 command returned: accepted |
| 8.216 | host1-to-host2 | 79 pings lost at one ping every 100 ms, traffic stopped for 8.112 to 8.32 s, request absent at destination |
| 8.216 | host2-to-host1 | 79 pings lost at one ping every 100 ms, traffic stopped for 8.112 to 8.32 s, reply absent at source, request absent at destination |
| 8.786 | switch-a1 MLAG | unreachable: Device did not acknowledge the command |
| 10.791 | host2 eth1 | eligible yes → no |
| 13.792 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:45:25:03 → 00:00:00:00:00:00 |
| 14.537 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 14.538 | switch-a2 log | bridge,warning "bridge" peer link down |
| 14.792 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:45:25:03 |
| 14.806 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 15.553 | switch-a1 log | interface,info lo link up |
| 15.553 | switch-a1 log | interface,info mgmt link up |
| 15.553 | switch-a1 log | interface,info inter-pair link up |
| 15.553 | switch-a1 log | interface,info host2 link up |
| 15.553 | switch-a1 log | interface,info inter-pair link down |
| 15.553 | switch-a1 log | interface,info inter-pair link up |
| 15.553 | switch-a1 log | interface,info host2 link down |
| 15.553 | switch-a1 log | interface,info host2 link up |
| 16.319 | recovery | full lab state after reboot of switch-a1: fail |
| 16.792 | host2 eth1 | eligible no → yes |
| 22.492 | recovery | full lab state after reboot of switch-a1: pass |
| 38.492 | step | Reboot recovery |
| 41.493 | state | MLAG-state sampling stopped |
| 41.493 | state | host-bond sampling stopped |
| 41.494 | steps | last step ended |
| 43.239 | state | check after the steps: pass |
| 43.239 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 43.239 | state | All four switches run with spanning tree off. pass |
| 43.239 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 43.239 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 43.239 | state | Both cables of every host are eligible in its LACP bond. pass |
| 43.240 | streams | measurement ended; captures wait for final replies |
| 43.750 | stopped | captures and streams stopped |
| 43.787 | switch-a1 log | script,info networka reboot-a-primary end |
| 43.828 | switch-a2 log | script,info networka reboot-a-primary end |
| 43.863 | switch-b1 log | script,info networka reboot-a-primary end |
| 43.895 | switch-b2 log | script,info networka reboot-a-primary end |
| 43.896 | switch log | marker 'networka reboot-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
