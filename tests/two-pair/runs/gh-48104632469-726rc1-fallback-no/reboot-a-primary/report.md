# FAIL — reboot-a-primary

Reboot switch-a1 in its checked MLAG primary role of pair A and measure both directions between the hosts.

- Step Reboot switch-a1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a1 | host1:bond0 → host2:bond0 | 5 s | 137 at one ping every 100 ms | 14.144 to 14.352 s | fail |
| Reboot switch-a1 | host2:bond0 → host1:bond0 | 5 s | 137 at one ping every 100 ms | 14.144 to 14.353 s | fail |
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

- Uptime before dispatch was 56 s. The switch reported 4 s at +7.19836 s.
- Full lab state was pass at +20.6944 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 44 samples, 2 unreachable, longest interval 5.01738 s.
- switch-a2 · 48 samples, 0 unreachable, longest interval 1.00014 s.
- switch-b1 · 48 samples, 0 unreachable, longest interval 1.00228 s.
- switch-b2 · 48 samples, 0 unreachable, longest interval 1.00235 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a1**: first state other than connected: switch-a2 connecting at 8.728 s; first unreachable sample: switch-a1 at 8.728 s; traffic back: host1-to-host2 at 22.253 s, host2-to-host1 at 22.253 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.273 | 3.727 | 88 | 76 |
| switch-a1 | ether2 | -0.273 | 3.727 | 25 | 26 |
| switch-a1 | ether3 | -0.273 | 3.727 | 85 | 82 |
| switch-a1 | ether4 | -0.273 | 3.727 | 86 | 78 |
| switch-a1 | host2 | -0.273 | 3.727 | 86 | 78 |
| switch-a1 | inter-pair | -0.273 | 3.727 | 85 | 82 |
| switch-a1 | lo | -0.273 | 3.727 | 1 | 1 |
| switch-a1 | mgmt | -0.273 | 3.727 | 90 | 78 |
| switch-a2 | ether1 | -0.273 | 3.727 | 88 | 76 |
| switch-a2 | ether2 | -0.273 | 3.727 | 28 | 29 |
| switch-a2 | ether3 | -0.273 | 3.727 | 11 | 14 |
| switch-a2 | ether4 | -0.273 | 3.727 | 15 | 7 |
| switch-a2 | host2 | -0.273 | 3.727 | 15 | 7 |
| switch-a2 | inter-pair | -0.273 | 3.727 | 11 | 14 |
| switch-a2 | lo | -0.273 | 3.727 | 1 | 1 |
| switch-a2 | mgmt | -0.273 | 3.727 | 90 | 77 |
| switch-b1 | ether1 | -0.273 | 3.728 | 91 | 78 |
| switch-b1 | ether2 | -0.273 | 3.728 | 33 | 30 |
| switch-b1 | ether3 | -0.273 | 3.728 | 86 | 89 |
| switch-b1 | ether4 | -0.273 | 3.728 | 91 | 82 |
| switch-b1 | host1 | -0.273 | 3.728 | 91 | 82 |
| switch-b1 | inter-pair | -0.273 | 3.728 | 86 | 89 |
| switch-b1 | lo | -0.273 | 3.728 | 1 | 1 |
| switch-b1 | mgmt | -0.273 | 3.728 | 93 | 80 |
| switch-b2 | ether1 | -0.272 | 3.728 | 87 | 72 |
| switch-b2 | ether2 | -0.272 | 3.728 | 28 | 31 |
| switch-b2 | ether3 | -0.272 | 3.728 | 16 | 12 |
| switch-b2 | ether4 | -0.272 | 3.728 | 16 | 8 |
| switch-b2 | host1 | -0.272 | 3.728 | 16 | 8 |
| switch-b2 | inter-pair | -0.272 | 3.728 | 16 | 12 |
| switch-b2 | lo | -0.272 | 3.728 | 1 | 1 |
| switch-b2 | mgmt | -0.272 | 3.728 | 89 | 74 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.727 | 7.727 | 36 | 28 |
| switch-a1 | ether2 | 3.727 | 7.727 | 12 | 10 |
| switch-a1 | ether3 | 3.727 | 7.727 | 83 | 82 |
| switch-a1 | ether4 | 3.727 | 7.727 | 83 | 83 |
| switch-a1 | host2 | 3.727 | 7.727 | 83 | 83 |
| switch-a1 | inter-pair | 3.727 | 7.727 | 83 | 82 |
| switch-a1 | mgmt | 3.727 | 7.727 | 36 | 28 |
| switch-a2 | ether1 | 3.727 | 7.728 | 35 | 29 |
| switch-a2 | ether2 | 3.727 | 7.728 | 10 | 12 |
| switch-a2 | ether3 | 3.727 | 7.728 | 3 | 5 |
| switch-a2 | ether4 | 3.727 | 7.728 | 4 | 4 |
| switch-a2 | host2 | 3.727 | 7.728 | 4 | 4 |
| switch-a2 | inter-pair | 3.727 | 7.728 | 3 | 5 |
| switch-a2 | mgmt | 3.727 | 7.728 | 35 | 29 |
| switch-b1 | ether1 | 3.728 | 7.729 | 35 | 28 |
| switch-b1 | ether2 | 3.728 | 7.729 | 10 | 8 |
| switch-b1 | ether3 | 3.728 | 7.729 | 82 | 83 |
| switch-b1 | ether4 | 3.728 | 7.729 | 83 | 83 |
| switch-b1 | host1 | 3.728 | 7.729 | 83 | 83 |
| switch-b1 | inter-pair | 3.728 | 7.729 | 82 | 83 |
| switch-b1 | mgmt | 3.728 | 7.729 | 35 | 28 |
| switch-b2 | ether1 | 3.728 | 7.729 | 38 | 31 |
| switch-b2 | ether2 | 3.728 | 7.729 | 8 | 10 |
| switch-b2 | ether3 | 3.728 | 7.729 | 5 | 3 |
| switch-b2 | ether4 | 3.728 | 7.729 | 4 | 4 |
| switch-b2 | host1 | 3.728 | 7.729 | 4 | 4 |
| switch-b2 | inter-pair | 3.728 | 7.729 | 5 | 3 |
| switch-b2 | mgmt | 3.728 | 7.729 | 38 | 30 |

**Reboot switch-a1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.727 | 43.747 | 427 | 344 |
| switch-a1 | ether2 | 7.727 | 43.747 | 81 | 69 |
| switch-a1 | ether3 | 7.727 | 43.747 | 452 | 503 |
| switch-a1 | ether4 | 7.727 | 43.747 | 450 | 499 |
| switch-a1 | bridge | 7.727 | 43.747 | 11 | 0 |
| switch-a1 | host2 | 7.727 | 43.747 | 450 | 499 |
| switch-a1 | inter-pair | 7.727 | 43.747 | 452 | 503 |
| switch-a1 | lo | 7.727 | 43.747 | 2 | 2 |
| switch-a1 | mgmt | 7.727 | 43.747 | 402 | 327 |
| switch-a2 | ether1 | 7.728 | 43.731 | 365 | 334 |
| switch-a2 | ether2 | 7.728 | 43.731 | 72 | 87 |
| switch-a2 | ether3 | 7.728 | 43.731 | 93 | 38 |
| switch-a2 | ether4 | 7.728 | 43.731 | 44 | 91 |
| switch-a2 | bridge | 7.728 | 43.731 | 4 | 0 |
| switch-a2 | host2 | 7.728 | 43.731 | 44 | 91 |
| switch-a2 | inter-pair | 7.728 | 43.731 | 93 | 38 |
| switch-a2 | lo | 7.728 | 43.731 | 1 | 1 |
| switch-a2 | mgmt | 7.728 | 43.731 | 367 | 333 |
| switch-b1 | ether1 | 7.729 | 43.734 | 369 | 328 |
| switch-b1 | ether2 | 7.729 | 43.734 | 99 | 93 |
| switch-b1 | ether3 | 7.729 | 43.734 | 557 | 468 |
| switch-b1 | ether4 | 7.729 | 43.734 | 465 | 647 |
| switch-b1 | host1 | 7.729 | 43.734 | 465 | 647 |
| switch-b1 | inter-pair | 7.729 | 43.734 | 557 | 468 |
| switch-b1 | lo | 7.729 | 43.734 | 1 | 1 |
| switch-b1 | mgmt | 7.729 | 43.734 | 371 | 326 |
| switch-b2 | ether1 | 7.729 | 43.737 | 358 | 331 |
| switch-b2 | ether2 | 7.729 | 43.737 | 93 | 99 |
| switch-b2 | ether3 | 7.729 | 43.737 | 38 | 93 |
| switch-b2 | ether4 | 7.729 | 43.737 | 97 | 35 |
| switch-b2 | host1 | 7.729 | 43.737 | 97 | 35 |
| switch-b2 | inter-pair | 7.729 | 43.737 | 38 | 93 |
| switch-b2 | lo | 7.729 | 43.737 | 1 | 1 |
| switch-b2 | mgmt | 7.729 | 43.737 | 360 | 330 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 43.747 | 46.747 | 24 | 23 |
| switch-a1 | ether2 | 43.747 | 46.747 | 6 | 6 |
| switch-a1 | ether3 | 43.747 | 46.747 | 60 | 61 |
| switch-a1 | ether4 | 43.747 | 46.747 | 60 | 61 |
| switch-a1 | host2 | 43.747 | 46.747 | 60 | 61 |
| switch-a1 | inter-pair | 43.747 | 46.747 | 60 | 61 |
| switch-a1 | mgmt | 43.747 | 46.747 | 24 | 23 |
| switch-a2 | ether1 | 43.731 | 46.731 | 27 | 23 |
| switch-a2 | ether2 | 43.731 | 46.731 | 6 | 6 |
| switch-a2 | ether3 | 43.731 | 46.731 | 3 | 3 |
| switch-a2 | ether4 | 43.731 | 46.731 | 2 | 3 |
| switch-a2 | host2 | 43.731 | 46.731 | 2 | 3 |
| switch-a2 | inter-pair | 43.731 | 46.731 | 3 | 3 |
| switch-a2 | mgmt | 43.731 | 46.731 | 27 | 23 |
| switch-b1 | ether1 | 43.734 | 46.734 | 26 | 21 |
| switch-b1 | ether2 | 43.734 | 46.734 | 6 | 6 |
| switch-b1 | ether3 | 43.734 | 46.734 | 61 | 61 |
| switch-b1 | ether4 | 43.734 | 46.734 | 60 | 61 |
| switch-b1 | host1 | 43.734 | 46.734 | 60 | 61 |
| switch-b1 | inter-pair | 43.734 | 46.734 | 61 | 61 |
| switch-b1 | mgmt | 43.734 | 46.734 | 26 | 21 |
| switch-b2 | ether1 | 43.737 | 46.737 | 26 | 22 |
| switch-b2 | ether2 | 43.737 | 46.737 | 6 | 6 |
| switch-b2 | ether3 | 43.737 | 46.737 | 3 | 3 |
| switch-b2 | ether4 | 43.737 | 46.737 | 2 | 3 |
| switch-b2 | host1 | 43.737 | 46.737 | 2 | 3 |
| switch-b2 | inter-pair | 43.737 | 46.737 | 3 | 3 |
| switch-b2 | mgmt | 43.737 | 46.737 | 26 | 22 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 48 samples, 0 unreachable, longest interval 1.00611 s.
- host2 · 48 samples, 0 unreachable, longest interval 1.00122 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.272 | 3.731 | 78 | 81 |
| host1 | eth2 | -0.272 | 3.731 | 4 | 6 |
| host2 | eth1 | -0.271 | 3.729 | 78 | 82 |
| host2 | eth2 | -0.271 | 3.729 | 4 | 8 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.731 | 7.732 | 81 | 81 |
| host1 | eth2 | 3.731 | 7.732 | 4 | 4 |
| host2 | eth1 | 3.729 | 7.731 | 81 | 81 |
| host2 | eth2 | 3.729 | 7.731 | 4 | 4 |

**Reboot switch-a1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.732 | 43.741 | 649 | 467 |
| host1 | eth2 | 7.732 | 43.741 | 35 | 97 |
| host2 | eth1 | 7.731 | 43.737 | 540 | 467 |
| host2 | eth2 | 7.731 | 43.737 | 91 | 44 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 43.741 | 46.742 | 61 | 60 |
| host1 | eth2 | 43.741 | 46.742 | 3 | 2 |
| host2 | eth1 | 43.737 | 46.737 | 59 | 59 |
| host2 | eth2 | 43.737 | 46.737 | 3 | 2 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -7.376 | test | reboot-a-primary started in lab two-pair |
| -6.795 | state | lab state before the test, try 1: fail |
| -1.554 | state | lab state before the test, try 2: pass |
| -1.520 | switch-a1 log | script,info networka reboot-a-primary start |
| -1.488 | switch-a2 log | script,info networka reboot-a-primary start |
| -1.463 | switch-b1 log | script,info networka reboot-a-primary start |
| -1.422 | switch-b2 log | script,info networka reboot-a-primary start |
| -1.419 | switch log | marker 'networka reboot-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.274 | state | check before the steps: pass |
| -0.274 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.274 | state | All four switches run with spanning tree off. pass |
| -0.274 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.274 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.274 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.274 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.274 | state | watching host bonds on host1, host2 |
| -0.273 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.273 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.273 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.272 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.272 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:e1:66:03 |
| -0.272 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:e1:66:03 |
| -0.271 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c1:05:03 |
| -0.271 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c1:05:03 |
| -0.067 | capture | started at host1:bond0 |
| -0.067 | capture | started at host2:bond0 |
| -0.013 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.010 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.831 | quiet window | clean |
| 3.831 | step | Baseline |
| 7.832 | step | Reboot switch-a1 |
| 7.915 | reboot | dispatching the reboot to switch-a1 |
| 7.957 | switch-a2 log | bridge,warning "bridge" peer rebooted |
| 7.957 | switch-a2 log | bridge,warning "bridge" peer link down |
| 7.958 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 7.958 | switch-a1 log | bridge,warning "bridge" peer link down |
| 7.959 | reboot | switch-a1 command returned: accepted |
| 8.109 | host2-to-host1 | 137 pings lost at one ping every 100 ms, traffic stopped for 14.144 to 14.353 s, reply absent at source, request absent at destination |
| 8.109 | host1-to-host2 | 137 pings lost at one ping every 100 ms, traffic stopped for 14.144 to 14.352 s, request absent at destination |
| 8.728 | switch-a1 MLAG | unreachable: Device did not acknowledge the command |
| 8.728 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 10.732 | host2 eth1 | eligible yes → no |
| 13.732 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:c1:05:03 → 00:00:00:00:00:00 |
| 14.581 | switch-a1 log | interface,info lo link up |
| 14.581 | switch-a1 log | interface,info mgmt link up |
| 14.581 | switch-a1 log | interface,info inter-pair link up |
| 14.581 | switch-a1 log | interface,info host2 link up |
| 14.732 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:c1:05:03 |
| 14.745 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 16.286 | recovery | full lab state after reboot of switch-a1: fail |
| 19.369 | switch-a1 log | bridge,warning "bridge" peer link down |
| 22.445 | recovery | full lab state after reboot of switch-a1: fail |
| 22.734 | host2 eth1 | eligible no → yes |
| 22.957 | switch-a1 log | interface,info inter-pair link down |
| 22.957 | switch-a1 log | interface,info inter-pair link up |
| 22.961 | switch-a1 log | interface,info host2 link down |
| 22.961 | switch-a1 log | interface,info host2 link up |
| 23.729 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.746 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 28.610 | recovery | full lab state after reboot of switch-a1: pass |
| 44.610 | step | Reboot recovery |
| 47.611 | state | MLAG-state sampling stopped |
| 47.611 | state | host-bond sampling stopped |
| 47.611 | steps | last step ended |
| 49.371 | state | check after the steps: pass |
| 49.371 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 49.371 | state | All four switches run with spanning tree off. pass |
| 49.371 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 49.371 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 49.371 | state | Both cables of every host are eligible in its LACP bond. pass |
| 49.371 | streams | measurement ended; captures wait for final replies |
| 49.882 | stopped | captures and streams stopped |
| 49.920 | switch-a1 log | script,info networka reboot-a-primary end |
| 49.948 | switch-a2 log | script,info networka reboot-a-primary end |
| 49.982 | switch-b1 log | script,info networka reboot-a-primary end |
| 50.021 | switch-b2 log | script,info networka reboot-a-primary end |
| 50.024 | switch log | marker 'networka reboot-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
