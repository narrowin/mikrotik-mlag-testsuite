# FAIL — reboot-a-primary

Reboot switch-a1 in its checked MLAG primary role of pair A and measure both directions between the hosts.

- Step Reboot switch-a1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a1 | host1:bond0 → host2:bond0 | 5 s | 127 at one ping every 100 ms | 6.55201 to 6.76 s | fail |
| Reboot switch-a1 | host2:bond0 → host1:bond0 | 5 s | 128 at one ping every 100 ms | 6.55202 to 6.76003 s | fail |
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

- Uptime before dispatch was 60 s. The switch reported 4 s at +7.15719 s.
- Full lab state was pass at +20.6868 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 44 samples, 2 unreachable, longest interval 5.01539 s.
- switch-a2 · 48 samples, 0 unreachable, longest interval 1.00011 s.
- switch-b1 · 48 samples, 0 unreachable, longest interval 1.00289 s.
- switch-b2 · 48 samples, 0 unreachable, longest interval 1.00183 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a1**: first state other than connected: switch-a2 connecting at 8.798 s; first unreachable sample: switch-a1 at 8.798 s; traffic back: host1-to-host2 at 23.399 s, host2-to-host1 at 23.487 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.203 | 3.798 | 166 | 131 |
| switch-a1 | ether2 | -0.203 | 3.798 | 37 | 34 |
| switch-a1 | ether3 | -0.203 | 3.798 | 92 | 91 |
| switch-a1 | ether4 | -0.203 | 3.798 | 95 | 88 |
| switch-a1 | host2 | -0.203 | 3.798 | 95 | 88 |
| switch-a1 | inter-pair | -0.203 | 3.798 | 92 | 91 |
| switch-a1 | lo | -0.203 | 3.798 | 1 | 1 |
| switch-a1 | mgmt | -0.203 | 3.798 | 168 | 126 |
| switch-a2 | ether1 | -0.202 | 3.798 | 180 | 139 |
| switch-a2 | ether2 | -0.202 | 3.798 | 34 | 37 |
| switch-a2 | ether3 | -0.202 | 3.798 | 15 | 16 |
| switch-a2 | ether4 | -0.202 | 3.798 | 19 | 12 |
| switch-a2 | host2 | -0.202 | 3.798 | 19 | 12 |
| switch-a2 | inter-pair | -0.202 | 3.798 | 15 | 16 |
| switch-a2 | lo | -0.202 | 3.798 | 1 | 1 |
| switch-a2 | mgmt | -0.202 | 3.798 | 182 | 135 |
| switch-b1 | ether1 | -0.202 | 3.798 | 86 | 72 |
| switch-b1 | ether2 | -0.202 | 3.798 | 32 | 29 |
| switch-b1 | ether3 | -0.202 | 3.798 | 89 | 88 |
| switch-b1 | ether4 | -0.202 | 3.798 | 92 | 84 |
| switch-b1 | host1 | -0.202 | 3.798 | 92 | 84 |
| switch-b1 | inter-pair | -0.202 | 3.798 | 89 | 88 |
| switch-b1 | lo | -0.202 | 3.798 | 1 | 1 |
| switch-b1 | mgmt | -0.202 | 3.798 | 89 | 74 |
| switch-b2 | ether1 | -0.202 | 3.799 | 87 | 75 |
| switch-b2 | ether2 | -0.202 | 3.799 | 31 | 35 |
| switch-b2 | ether3 | -0.202 | 3.799 | 13 | 13 |
| switch-b2 | ether4 | -0.202 | 3.799 | 17 | 9 |
| switch-b2 | host1 | -0.202 | 3.799 | 17 | 9 |
| switch-b2 | inter-pair | -0.202 | 3.799 | 13 | 13 |
| switch-b2 | lo | -0.202 | 3.799 | 1 | 1 |
| switch-b2 | mgmt | -0.202 | 3.799 | 90 | 76 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.798 | 7.798 | 35 | 27 |
| switch-a1 | ether2 | 3.798 | 7.798 | 12 | 10 |
| switch-a1 | ether3 | 3.798 | 7.798 | 83 | 82 |
| switch-a1 | ether4 | 3.798 | 7.798 | 83 | 83 |
| switch-a1 | host2 | 3.798 | 7.798 | 83 | 83 |
| switch-a1 | inter-pair | 3.798 | 7.798 | 83 | 82 |
| switch-a1 | mgmt | 3.798 | 7.798 | 35 | 27 |
| switch-a2 | ether1 | 3.798 | 7.798 | 32 | 27 |
| switch-a2 | ether2 | 3.798 | 7.798 | 10 | 12 |
| switch-a2 | ether3 | 3.798 | 7.798 | 3 | 4 |
| switch-a2 | ether4 | 3.798 | 7.798 | 4 | 4 |
| switch-a2 | host2 | 3.798 | 7.798 | 4 | 4 |
| switch-a2 | inter-pair | 3.798 | 7.798 | 3 | 4 |
| switch-a2 | mgmt | 3.798 | 7.798 | 32 | 26 |
| switch-b1 | ether1 | 3.798 | 7.799 | 37 | 28 |
| switch-b1 | ether2 | 3.798 | 7.799 | 10 | 8 |
| switch-b1 | ether3 | 3.798 | 7.799 | 82 | 83 |
| switch-b1 | ether4 | 3.798 | 7.799 | 83 | 83 |
| switch-b1 | host1 | 3.798 | 7.799 | 83 | 83 |
| switch-b1 | inter-pair | 3.798 | 7.799 | 82 | 83 |
| switch-b1 | mgmt | 3.798 | 7.799 | 36 | 27 |
| switch-b2 | ether1 | 3.799 | 7.799 | 29 | 27 |
| switch-b2 | ether2 | 3.799 | 7.799 | 8 | 10 |
| switch-b2 | ether3 | 3.799 | 7.799 | 4 | 3 |
| switch-b2 | ether4 | 3.799 | 7.799 | 4 | 4 |
| switch-b2 | host1 | 3.799 | 7.799 | 4 | 4 |
| switch-b2 | inter-pair | 3.799 | 7.799 | 4 | 3 |
| switch-b2 | mgmt | 3.799 | 7.799 | 30 | 27 |

**Reboot switch-a1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.798 | 43.816 | 422 | 347 |
| switch-a1 | ether2 | 7.798 | 43.816 | 125 | 169 |
| switch-a1 | ether3 | 7.798 | 43.816 | 468 | 526 |
| switch-a1 | ether4 | 7.798 | 43.816 | 471 | 416 |
| switch-a1 | bridge | 7.798 | 43.816 | 9 | 0 |
| switch-a1 | host2 | 7.798 | 43.816 | 471 | 416 |
| switch-a1 | inter-pair | 7.798 | 43.816 | 468 | 526 |
| switch-a1 | lo | 7.798 | 43.816 | 2 | 2 |
| switch-a1 | mgmt | 7.798 | 43.816 | 395 | 329 |
| switch-a2 | ether1 | 7.798 | 43.802 | 362 | 325 |
| switch-a2 | ether2 | 7.798 | 43.802 | 172 | 131 |
| switch-a2 | ether3 | 7.798 | 43.802 | 51 | 36 |
| switch-a2 | ether4 | 7.798 | 43.802 | 85 | 151 |
| switch-a2 | bridge | 7.798 | 43.802 | 4 | 0 |
| switch-a2 | host2 | 7.798 | 43.802 | 85 | 151 |
| switch-a2 | inter-pair | 7.798 | 43.802 | 51 | 36 |
| switch-a2 | lo | 7.798 | 43.802 | 1 | 1 |
| switch-a2 | mgmt | 7.798 | 43.802 | 364 | 324 |
| switch-b1 | ether1 | 7.799 | 43.805 | 371 | 326 |
| switch-b1 | ether2 | 7.799 | 43.805 | 105 | 96 |
| switch-b1 | ether3 | 7.799 | 43.805 | 577 | 485 |
| switch-b1 | ether4 | 7.799 | 43.805 | 486 | 611 |
| switch-b1 | host1 | 7.799 | 43.805 | 486 | 611 |
| switch-b1 | inter-pair | 7.799 | 43.805 | 577 | 485 |
| switch-b1 | lo | 7.799 | 43.805 | 1 | 1 |
| switch-b1 | mgmt | 7.799 | 43.805 | 373 | 325 |
| switch-b2 | ether1 | 7.799 | 43.804 | 366 | 327 |
| switch-b2 | ether2 | 7.799 | 43.804 | 96 | 105 |
| switch-b2 | ether3 | 7.799 | 43.804 | 36 | 51 |
| switch-b2 | ether4 | 7.799 | 43.804 | 53 | 35 |
| switch-b2 | host1 | 7.799 | 43.804 | 53 | 35 |
| switch-b2 | inter-pair | 7.799 | 43.804 | 36 | 51 |
| switch-b2 | lo | 7.799 | 43.804 | 1 | 1 |
| switch-b2 | mgmt | 7.799 | 43.804 | 366 | 326 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 43.816 | 46.816 | 24 | 24 |
| switch-a1 | ether2 | 43.816 | 46.816 | 6 | 6 |
| switch-a1 | ether3 | 43.816 | 46.816 | 60 | 60 |
| switch-a1 | ether4 | 43.816 | 46.816 | 60 | 60 |
| switch-a1 | host2 | 43.816 | 46.816 | 60 | 60 |
| switch-a1 | inter-pair | 43.816 | 46.816 | 60 | 60 |
| switch-a1 | mgmt | 43.816 | 46.816 | 24 | 24 |
| switch-a2 | ether1 | 43.802 | 46.802 | 26 | 22 |
| switch-a2 | ether2 | 43.802 | 46.802 | 6 | 6 |
| switch-a2 | ether3 | 43.802 | 46.802 | 3 | 3 |
| switch-a2 | ether4 | 43.802 | 46.802 | 2 | 2 |
| switch-a2 | host2 | 43.802 | 46.802 | 2 | 2 |
| switch-a2 | inter-pair | 43.802 | 46.802 | 3 | 3 |
| switch-a2 | mgmt | 43.802 | 46.802 | 26 | 22 |
| switch-b1 | ether1 | 43.805 | 46.805 | 27 | 23 |
| switch-b1 | ether2 | 43.805 | 46.805 | 6 | 6 |
| switch-b1 | ether3 | 43.805 | 46.805 | 60 | 61 |
| switch-b1 | ether4 | 43.805 | 46.805 | 61 | 61 |
| switch-b1 | host1 | 43.805 | 46.805 | 61 | 61 |
| switch-b1 | inter-pair | 43.805 | 46.805 | 60 | 61 |
| switch-b1 | mgmt | 43.805 | 46.805 | 27 | 23 |
| switch-b2 | ether1 | 43.804 | 46.804 | 29 | 23 |
| switch-b2 | ether2 | 43.804 | 46.804 | 6 | 6 |
| switch-b2 | ether3 | 43.804 | 46.804 | 3 | 3 |
| switch-b2 | ether4 | 43.804 | 46.804 | 2 | 2 |
| switch-b2 | host1 | 43.804 | 46.804 | 2 | 2 |
| switch-b2 | inter-pair | 43.804 | 46.804 | 3 | 3 |
| switch-b2 | mgmt | 43.804 | 46.804 | 29 | 23 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 48 samples, 0 unreachable, longest interval 1.00603 s.
- host2 · 48 samples, 0 unreachable, longest interval 1.00103 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.202 | 3.800 | 78 | 77 |
| host1 | eth2 | -0.202 | 3.800 | 4 | 4 |
| host2 | eth1 | -0.201 | 3.800 | 78 | 77 |
| host2 | eth2 | -0.201 | 3.800 | 4 | 4 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.800 | 7.803 | 83 | 83 |
| host1 | eth2 | 3.800 | 7.803 | 4 | 4 |
| host2 | eth1 | 3.800 | 7.801 | 83 | 83 |
| host2 | eth2 | 3.800 | 7.801 | 4 | 4 |

**Reboot switch-a1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.803 | 43.811 | 611 | 487 |
| host1 | eth2 | 7.803 | 43.811 | 35 | 53 |
| host2 | eth1 | 7.801 | 43.804 | 458 | 487 |
| host2 | eth2 | 7.801 | 43.804 | 151 | 85 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 43.811 | 46.812 | 61 | 60 |
| host1 | eth2 | 43.811 | 46.812 | 3 | 2 |
| host2 | eth1 | 43.804 | 46.805 | 61 | 61 |
| host2 | eth2 | 43.804 | 46.805 | 3 | 2 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -7.325 | test | reboot-a-primary started in lab two-pair |
| -6.747 | state | lab state before the test, try 1: fail |
| -1.515 | state | lab state before the test, try 2: pass |
| -1.492 | switch-a1 log | script,info networka reboot-a-primary start |
| -1.451 | switch-a2 log | script,info networka reboot-a-primary start |
| -1.425 | switch-b1 log | script,info networka reboot-a-primary start |
| -1.392 | switch-b2 log | script,info networka reboot-a-primary start |
| -1.382 | switch log | marker 'networka reboot-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.203 | state | check before the steps: pass |
| -0.203 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.203 | state | All four switches run with spanning tree off. pass |
| -0.203 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.203 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.203 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.203 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.203 | state | watching host bonds on host1, host2 |
| -0.203 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.202 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.202 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.202 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.202 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:cb:d8:03 |
| -0.202 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:cb:d8:03 |
| -0.201 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:5b:3c:03 |
| -0.201 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:5b:3c:03 |
| -0.095 | capture | started at host1:bond0 |
| -0.095 | capture | started at host2:bond0 |
| -0.041 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.039 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.823 | quiet window | clean |
| 3.823 | step | Baseline |
| 7.823 | step | Reboot switch-a1 |
| 7.901 | reboot | dispatching the reboot to switch-a1 |
| 7.936 | switch-a2 log | bridge,warning "bridge" peer rebooted |
| 7.936 | switch-a2 log | bridge,warning "bridge" peer link down |
| 7.937 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 7.938 | switch-a1 log | bridge,warning "bridge" peer link down |
| 7.944 | reboot | switch-a1 command returned: accepted |
| 8.111 | host1-to-host2 | 63 pings lost at one ping every 100 ms, traffic stopped for 6.448 to 6.656 s, request absent at destination |
| 8.111 | host2-to-host1 | 64 pings lost at one ping every 100 ms, traffic stopped for 6.432 to 6.64 s, reply absent at source, request absent at destination |
| 8.798 | switch-a1 MLAG | unreachable: Device did not acknowledge the command |
| 8.798 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.801 | host2 eth2 | aggregator 2 → 1, eligible yes → no, partner system 52:54:00:5b:3c:03 → 52:54:00:f9:65:03 |
| 10.802 | host2 eth1 | eligible yes → no |
| 13.802 | host2 eth1 | partner system 52:54:00:5b:3c:03 → 00:00:00:00:00:00 |
| 14.802 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:5b:3c:03 |
| 14.802 | host2 eth2 | eligible no → yes |
| 14.814 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 16.261 | recovery | full lab state after reboot of switch-a1: fail |
| 16.847 | host1-to-host2 | 64 pings lost at one ping every 100 ms, traffic stopped for 6.552 to 6.76 s, request absent at destination |
| 16.935 | host2-to-host1 | 64 pings lost at one ping every 100 ms, traffic stopped for 6.552 to 6.76 s, reply absent at source, request absent at destination |
| 19.478 | switch-a1 log | bridge,warning "bridge" peer link down |
| 22.444 | recovery | full lab state after reboot of switch-a1: fail |
| 22.937 | switch-a1 log | interface,info inter-pair link down |
| 22.937 | switch-a1 log | interface,info inter-pair link up |
| 22.941 | switch-a1 log | interface,info host2 link down |
| 22.942 | switch-a1 log | interface,info host2 link up |
| 23.800 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.803 | host2 eth1 | eligible no → yes |
| 23.803 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:f9:65:03 → 52:54:00:5b:3c:03 |
| 23.814 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 28.588 | recovery | full lab state after reboot of switch-a1: pass |
| 44.588 | step | Reboot recovery |
| 47.589 | state | MLAG-state sampling stopped |
| 47.589 | state | host-bond sampling stopped |
| 47.589 | steps | last step ended |
| 49.328 | state | check after the steps: pass |
| 49.328 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 49.328 | state | All four switches run with spanning tree off. pass |
| 49.328 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 49.328 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 49.328 | state | Both cables of every host are eligible in its LACP bond. pass |
| 49.328 | streams | measurement ended; captures wait for final replies |
| 49.837 | stopped | captures and streams stopped |
| 49.858 | switch-a1 log | script,info networka reboot-a-primary end |
| 49.889 | switch-a2 log | script,info networka reboot-a-primary end |
| 49.933 | switch-b1 log | script,info networka reboot-a-primary end |
| 49.964 | switch-b2 log | script,info networka reboot-a-primary end |
| 49.968 | switch log | marker 'networka reboot-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
