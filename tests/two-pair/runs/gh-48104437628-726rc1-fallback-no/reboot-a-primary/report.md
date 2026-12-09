# FAIL — reboot-a-primary

Reboot switch-a1 in its checked MLAG primary role of pair A and measure both directions between the hosts.

- Step Reboot switch-a1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a1 | host1:bond0 → host2:bond0 | 5 s | 128 at one ping every 100 ms | 7.38401 to 7.59202 s | fail |
| Reboot switch-a1 | host2:bond0 → host1:bond0 | 5 s | 127 at one ping every 100 ms | 7.38403 to 7.59201 s | fail |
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

- Uptime before dispatch was 62 s. The switch reported 5 s at +8.36427 s.
- Full lab state was pass at +21.8208 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 44 samples, 2 unreachable, longest interval 5.02355 s.
- switch-a2 · 50 samples, 0 unreachable, longest interval 1.00017 s.
- switch-b1 · 50 samples, 0 unreachable, longest interval 1.00021 s.
- switch-b2 · 50 samples, 0 unreachable, longest interval 1.00334 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a1**: first state other than connected: switch-a2 connecting at 8.814 s; first unreachable sample: switch-a1 at 8.813 s; traffic back: host1-to-host2 at 15.594 s, host2-to-host1 at 15.602 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.188 | 3.813 | 158 | 125 |
| switch-a1 | ether2 | -0.188 | 3.813 | 40 | 36 |
| switch-a1 | ether3 | -0.188 | 3.813 | 98 | 90 |
| switch-a1 | ether4 | -0.188 | 3.813 | 94 | 91 |
| switch-a1 | host2 | -0.188 | 3.813 | 94 | 91 |
| switch-a1 | inter-pair | -0.188 | 3.813 | 98 | 90 |
| switch-a1 | lo | -0.188 | 3.813 | 1 | 1 |
| switch-a1 | mgmt | -0.188 | 3.813 | 159 | 119 |
| switch-a2 | ether1 | -0.187 | 3.813 | 169 | 131 |
| switch-a2 | ether2 | -0.187 | 3.813 | 36 | 40 |
| switch-a2 | ether3 | -0.187 | 3.813 | 15 | 20 |
| switch-a2 | ether4 | -0.187 | 3.813 | 20 | 13 |
| switch-a2 | host2 | -0.187 | 3.813 | 20 | 13 |
| switch-a2 | inter-pair | -0.187 | 3.813 | 15 | 20 |
| switch-a2 | lo | -0.187 | 3.813 | 1 | 1 |
| switch-a2 | mgmt | -0.187 | 3.813 | 170 | 126 |
| switch-b1 | ether1 | -0.187 | 3.813 | 84 | 73 |
| switch-b1 | ether2 | -0.187 | 3.813 | 34 | 31 |
| switch-b1 | ether3 | -0.187 | 3.813 | 88 | 93 |
| switch-b1 | ether4 | -0.187 | 3.813 | 93 | 85 |
| switch-b1 | host1 | -0.187 | 3.813 | 93 | 85 |
| switch-b1 | inter-pair | -0.187 | 3.813 | 88 | 93 |
| switch-b1 | lo | -0.187 | 3.813 | 1 | 1 |
| switch-b1 | mgmt | -0.187 | 3.813 | 86 | 74 |
| switch-b2 | ether1 | -0.186 | 3.815 | 90 | 78 |
| switch-b2 | ether2 | -0.186 | 3.815 | 31 | 34 |
| switch-b2 | ether3 | -0.186 | 3.815 | 18 | 13 |
| switch-b2 | ether4 | -0.186 | 3.815 | 17 | 9 |
| switch-b2 | host1 | -0.186 | 3.815 | 17 | 9 |
| switch-b2 | inter-pair | -0.186 | 3.815 | 18 | 13 |
| switch-b2 | lo | -0.186 | 3.815 | 1 | 1 |
| switch-b2 | mgmt | -0.186 | 3.815 | 91 | 78 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.813 | 7.813 | 30 | 24 |
| switch-a1 | ether2 | 3.813 | 7.813 | 12 | 10 |
| switch-a1 | ether3 | 3.813 | 7.813 | 82 | 82 |
| switch-a1 | ether4 | 3.813 | 7.813 | 82 | 82 |
| switch-a1 | host2 | 3.813 | 7.813 | 82 | 82 |
| switch-a1 | inter-pair | 3.813 | 7.813 | 82 | 82 |
| switch-a1 | mgmt | 3.813 | 7.813 | 30 | 24 |
| switch-a2 | ether1 | 3.813 | 7.813 | 33 | 28 |
| switch-a2 | ether2 | 3.813 | 7.813 | 10 | 12 |
| switch-a2 | ether3 | 3.813 | 7.813 | 3 | 3 |
| switch-a2 | ether4 | 3.813 | 7.813 | 3 | 3 |
| switch-a2 | host2 | 3.813 | 7.813 | 3 | 3 |
| switch-a2 | inter-pair | 3.813 | 7.813 | 3 | 3 |
| switch-a2 | mgmt | 3.813 | 7.813 | 33 | 27 |
| switch-b1 | ether1 | 3.813 | 7.814 | 31 | 28 |
| switch-b1 | ether2 | 3.813 | 7.814 | 10 | 8 |
| switch-b1 | ether3 | 3.813 | 7.814 | 82 | 82 |
| switch-b1 | ether4 | 3.813 | 7.814 | 82 | 82 |
| switch-b1 | host1 | 3.813 | 7.814 | 82 | 82 |
| switch-b1 | inter-pair | 3.813 | 7.814 | 82 | 82 |
| switch-b1 | mgmt | 3.813 | 7.814 | 31 | 28 |
| switch-b2 | ether1 | 3.815 | 7.815 | 28 | 23 |
| switch-b2 | ether2 | 3.815 | 7.815 | 6 | 8 |
| switch-b2 | ether3 | 3.815 | 7.815 | 3 | 2 |
| switch-b2 | ether4 | 3.815 | 7.815 | 2 | 2 |
| switch-b2 | host1 | 3.815 | 7.815 | 2 | 2 |
| switch-b2 | inter-pair | 3.815 | 7.815 | 3 | 2 |
| switch-b2 | mgmt | 3.815 | 7.815 | 28 | 23 |

**Reboot switch-a1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.813 | 44.906 | 424 | 354 |
| switch-a1 | ether2 | 7.813 | 44.906 | 108 | 105 |
| switch-a1 | ether3 | 7.813 | 44.906 | 470 | 536 |
| switch-a1 | ether4 | 7.813 | 44.906 | 481 | 484 |
| switch-a1 | bridge | 7.813 | 44.906 | 11 | 0 |
| switch-a1 | host2 | 7.813 | 44.906 | 481 | 484 |
| switch-a1 | inter-pair | 7.813 | 44.906 | 470 | 536 |
| switch-a1 | lo | 7.813 | 44.906 | 1 | 1 |
| switch-a1 | mgmt | 7.813 | 44.906 | 397 | 332 |
| switch-a2 | ether1 | 7.813 | 45.817 | 376 | 339 |
| switch-a2 | ether2 | 7.813 | 45.817 | 112 | 123 |
| switch-a2 | ether3 | 7.813 | 45.817 | 84 | 40 |
| switch-a2 | ether4 | 7.813 | 45.817 | 77 | 115 |
| switch-a2 | bridge | 7.813 | 45.817 | 4 | 0 |
| switch-a2 | host2 | 7.813 | 45.817 | 77 | 115 |
| switch-a2 | inter-pair | 7.813 | 45.817 | 84 | 40 |
| switch-a2 | lo | 7.813 | 45.817 | 1 | 1 |
| switch-a2 | mgmt | 7.813 | 45.817 | 378 | 338 |
| switch-b1 | ether1 | 7.814 | 45.817 | 376 | 342 |
| switch-b1 | ether2 | 7.814 | 45.817 | 107 | 97 |
| switch-b1 | ether3 | 7.814 | 45.817 | 624 | 524 |
| switch-b1 | ether4 | 7.814 | 45.817 | 527 | 685 |
| switch-b1 | host1 | 7.814 | 45.817 | 527 | 685 |
| switch-b1 | inter-pair | 7.814 | 45.817 | 624 | 524 |
| switch-b1 | lo | 7.814 | 45.817 | 1 | 1 |
| switch-b1 | mgmt | 7.814 | 45.817 | 378 | 341 |
| switch-b2 | ether1 | 7.815 | 45.822 | 387 | 366 |
| switch-b2 | ether2 | 7.815 | 45.822 | 99 | 109 |
| switch-b2 | ether3 | 7.815 | 45.822 | 40 | 85 |
| switch-b2 | ether4 | 7.815 | 45.822 | 88 | 38 |
| switch-b2 | host1 | 7.815 | 45.822 | 88 | 38 |
| switch-b2 | inter-pair | 7.815 | 45.822 | 40 | 85 |
| switch-b2 | lo | 7.815 | 45.822 | 1 | 1 |
| switch-b2 | mgmt | 7.815 | 45.822 | 389 | 365 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 44.906 | 47.906 | 23 | 23 |
| switch-a1 | ether2 | 44.906 | 47.906 | 11 | 6 |
| switch-a1 | ether3 | 44.906 | 47.906 | 66 | 60 |
| switch-a1 | ether4 | 44.906 | 47.906 | 66 | 61 |
| switch-a1 | host2 | 44.906 | 47.906 | 66 | 61 |
| switch-a1 | inter-pair | 44.906 | 47.906 | 66 | 60 |
| switch-a1 | lo | 44.906 | 47.906 | 1 | 1 |
| switch-a1 | mgmt | 44.906 | 47.906 | 25 | 25 |
| switch-a2 | ether1 | 45.817 | 48.817 | 29 | 21 |
| switch-a2 | ether2 | 45.817 | 48.817 | 8 | 8 |
| switch-a2 | ether3 | 45.817 | 48.817 | 3 | 3 |
| switch-a2 | ether4 | 45.817 | 48.817 | 3 | 3 |
| switch-a2 | host2 | 45.817 | 48.817 | 3 | 3 |
| switch-a2 | inter-pair | 45.817 | 48.817 | 3 | 3 |
| switch-a2 | mgmt | 45.817 | 48.817 | 29 | 21 |
| switch-b1 | ether1 | 45.817 | 48.818 | 26 | 20 |
| switch-b1 | ether2 | 45.817 | 48.818 | 8 | 8 |
| switch-b1 | ether3 | 45.817 | 48.818 | 61 | 61 |
| switch-b1 | ether4 | 45.817 | 48.818 | 61 | 61 |
| switch-b1 | host1 | 45.817 | 48.818 | 61 | 61 |
| switch-b1 | inter-pair | 45.817 | 48.818 | 61 | 61 |
| switch-b1 | mgmt | 45.817 | 48.818 | 26 | 20 |
| switch-b2 | ether1 | 45.822 | 48.822 | 26 | 20 |
| switch-b2 | ether2 | 45.822 | 48.822 | 8 | 8 |
| switch-b2 | ether3 | 45.822 | 48.822 | 3 | 3 |
| switch-b2 | ether4 | 45.822 | 48.822 | 2 | 3 |
| switch-b2 | host1 | 45.822 | 48.822 | 2 | 3 |
| switch-b2 | inter-pair | 45.822 | 48.822 | 3 | 3 |
| switch-b2 | mgmt | 45.822 | 48.822 | 26 | 20 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 49 samples, 0 unreachable, longest interval 1.00246 s.
- host2 · 49 samples, 0 unreachable, longest interval 1.00973 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.186 | 3.815 | 80 | 80 |
| host1 | eth2 | -0.186 | 3.815 | 4 | 4 |
| host2 | eth1 | -0.184 | 3.818 | 80 | 80 |
| host2 | eth2 | -0.184 | 3.818 | 4 | 4 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.815 | 7.816 | 80 | 80 |
| host1 | eth2 | 3.815 | 7.816 | 3 | 3 |
| host2 | eth1 | 3.818 | 7.819 | 80 | 80 |
| host2 | eth2 | 3.818 | 7.819 | 3 | 3 |

**Reboot switch-a1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.816 | 44.826 | 666 | 504 |
| host1 | eth2 | 7.816 | 44.826 | 36 | 86 |
| host2 | eth1 | 7.819 | 44.833 | 544 | 512 |
| host2 | eth2 | 7.819 | 44.833 | 114 | 76 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 44.826 | 47.826 | 61 | 65 |
| host1 | eth2 | 44.826 | 47.826 | 3 | 3 |
| host2 | eth1 | 44.833 | 47.833 | 61 | 65 |
| host2 | eth2 | 44.833 | 47.833 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -7.371 | test | reboot-a-primary started in lab two-pair |
| -6.731 | state | lab state before the test, try 1: fail |
| -1.491 | state | lab state before the test, try 2: pass |
| -1.462 | switch-a1 log | script,info networka reboot-a-primary start |
| -1.428 | switch-a2 log | script,info networka reboot-a-primary start |
| -1.390 | switch-b1 log | script,info networka reboot-a-primary start |
| -1.353 | switch-b2 log | script,info networka reboot-a-primary start |
| -1.350 | switch log | marker 'networka reboot-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.189 | state | check before the steps: pass |
| -0.189 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.189 | state | All four switches run with spanning tree off. pass |
| -0.189 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.189 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.189 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.188 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.188 | state | watching host bonds on host1, host2 |
| -0.188 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.187 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.187 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.186 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.186 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:04:45:03 |
| -0.186 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:04:45:03 |
| -0.184 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3b:89:03 |
| -0.184 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3b:89:03 |
| -0.070 | capture | started at host1:bond0 |
| -0.070 | capture | started at host2:bond0 |
| -0.014 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.009 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.899 | quiet window | clean |
| 3.899 | step | Baseline |
| 7.899 | step | Reboot switch-a1 |
| 8.004 | reboot | dispatching the reboot to switch-a1 |
| 8.041 | switch-a2 log | bridge,warning "bridge" peer rebooted |
| 8.041 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.043 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 8.043 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.047 | reboot | switch-a1 command returned: accepted |
| 8.210 | host1-to-host2 | 72 pings lost at one ping every 100 ms, traffic stopped for 7.384 to 7.592 s, request absent at destination |
| 8.218 | host2-to-host1 | 72 pings lost at one ping every 100 ms, traffic stopped for 7.384 to 7.592 s, reply absent at source, request absent at destination |
| 8.813 | switch-a1 MLAG | unreachable: Device did not acknowledge the command |
| 8.814 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 11.830 | host2 eth1 | eligible yes → no |
| 14.830 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:3b:89:03 → 00:00:00:00:00:00 |
| 14.837 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.830 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:3b:89:03 |
| 15.976 | switch-a1 log | interface,info lo link up |
| 15.976 | switch-a1 log | interface,info mgmt link up |
| 15.976 | switch-a1 log | interface,info inter-pair link up |
| 15.976 | switch-a1 log | interface,info host2 link up |
| 17.330 | host1-to-host2 | 56 pings lost at one ping every 100 ms, traffic stopped for 5.721 to 5.928 s, request absent at destination |
| 17.370 | host2-to-host1 | 55 pings lost at one ping every 100 ms, traffic stopped for 5.616 to 5.828 s, request absent at destination |
| 17.518 | recovery | full lab state after reboot of switch-a1: fail |
| 20.609 | switch-a1 log | bridge,warning "bridge" peer link down |
| 23.053 | switch-a1 log | interface,info inter-pair link down |
| 23.055 | switch-a1 log | interface,info inter-pair link up |
| 23.063 | switch-a1 log | interface,info host2 link down |
| 23.065 | switch-a1 log | interface,info host2 link up |
| 23.670 | recovery | full lab state after reboot of switch-a1: fail |
| 23.815 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.831 | host2 eth1 | eligible no → yes |
| 23.904 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 29.825 | recovery | full lab state after reboot of switch-a1: pass |
| 45.825 | step | Reboot recovery |
| 48.829 | state | MLAG-state sampling stopped |
| 48.829 | state | host-bond sampling stopped |
| 48.830 | steps | last step ended |
| 50.570 | state | check after the steps: pass |
| 50.570 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 50.570 | state | All four switches run with spanning tree off. pass |
| 50.570 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 50.570 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 50.570 | state | Both cables of every host are eligible in its LACP bond. pass |
| 50.570 | streams | measurement ended; captures wait for final replies |
| 51.078 | stopped | captures and streams stopped |
| 51.107 | switch-a1 log | script,info networka reboot-a-primary end |
| 51.134 | switch-a2 log | script,info networka reboot-a-primary end |
| 51.187 | switch-b1 log | script,info networka reboot-a-primary end |
| 51.222 | switch-b2 log | script,info networka reboot-a-primary end |
| 51.225 | switch log | marker 'networka reboot-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
