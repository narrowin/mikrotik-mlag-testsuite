# FAIL — reboot-a-primary

Reboot switch-a1 in its checked MLAG primary role of pair A and measure both directions between the hosts.

- Step Reboot switch-a1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a1 | host1:bond0 → host2:bond0 | 5 s | 77 at one ping every 100 ms | 7.905 to 8.11298 s | fail |
| Reboot switch-a1 | host2:bond0 → host1:bond0 | 5 s | 77 at one ping every 100 ms | 7.905 to 8.11202 s | fail |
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

- Uptime before dispatch was 60 s. The switch reported 4 s at +7.15592 s.
- Full lab state was pass at +14.5212 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 38 samples, 2 unreachable, longest interval 5.017 s.
- switch-a2 · 42 samples, 0 unreachable, longest interval 1.00012 s.
- switch-b1 · 42 samples, 0 unreachable, longest interval 1.00201 s.
- switch-b2 · 42 samples, 0 unreachable, longest interval 1.00297 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a1**: first state other than connected: none; first unreachable sample: switch-a1 at 8.801 s; traffic back: host1-to-host2 at 16.020 s, host2-to-host1 at 16.020 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b2 connected, switch-b1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.200 | 3.800 | 186 | 140 |
| switch-a1 | ether2 | -0.200 | 3.800 | 40 | 36 |
| switch-a1 | ether3 | -0.200 | 3.800 | 89 | 92 |
| switch-a1 | ether4 | -0.200 | 3.800 | 97 | 87 |
| switch-a1 | host2 | -0.200 | 3.800 | 97 | 87 |
| switch-a1 | inter-pair | -0.200 | 3.800 | 89 | 92 |
| switch-a1 | lo | -0.200 | 3.800 | 1 | 1 |
| switch-a1 | mgmt | -0.200 | 3.800 | 188 | 136 |
| switch-a2 | ether1 | -0.200 | 3.800 | 91 | 78 |
| switch-a2 | ether2 | -0.200 | 3.800 | 34 | 36 |
| switch-a2 | ether3 | -0.200 | 3.800 | 14 | 15 |
| switch-a2 | ether4 | -0.200 | 3.800 | 18 | 11 |
| switch-a2 | host2 | -0.200 | 3.800 | 18 | 11 |
| switch-a2 | inter-pair | -0.200 | 3.800 | 14 | 15 |
| switch-a2 | lo | -0.200 | 3.800 | 1 | 1 |
| switch-a2 | mgmt | -0.200 | 3.800 | 93 | 77 |
| switch-b1 | ether1 | -0.199 | 3.801 | 159 | 125 |
| switch-b1 | ether2 | -0.199 | 3.801 | 38 | 34 |
| switch-b1 | ether3 | -0.199 | 3.801 | 93 | 89 |
| switch-b1 | ether4 | -0.199 | 3.801 | 93 | 90 |
| switch-b1 | host1 | -0.199 | 3.801 | 93 | 90 |
| switch-b1 | inter-pair | -0.199 | 3.801 | 93 | 89 |
| switch-b1 | lo | -0.199 | 3.801 | 1 | 1 |
| switch-b1 | mgmt | -0.199 | 3.801 | 161 | 120 |
| switch-b2 | ether1 | -0.200 | 3.801 | 166 | 132 |
| switch-b2 | ether2 | -0.200 | 3.801 | 34 | 38 |
| switch-b2 | ether3 | -0.200 | 3.801 | 16 | 15 |
| switch-b2 | ether4 | -0.200 | 3.801 | 19 | 12 |
| switch-b2 | host1 | -0.200 | 3.801 | 19 | 12 |
| switch-b2 | inter-pair | -0.200 | 3.801 | 16 | 15 |
| switch-b2 | lo | -0.200 | 3.801 | 1 | 1 |
| switch-b2 | mgmt | -0.200 | 3.801 | 168 | 127 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.800 | 7.800 | 35 | 28 |
| switch-a1 | ether2 | 3.800 | 7.800 | 12 | 10 |
| switch-a1 | ether3 | 3.800 | 7.800 | 81 | 80 |
| switch-a1 | ether4 | 3.800 | 7.800 | 81 | 81 |
| switch-a1 | host2 | 3.800 | 7.800 | 81 | 81 |
| switch-a1 | inter-pair | 3.800 | 7.800 | 81 | 80 |
| switch-a1 | mgmt | 3.800 | 7.800 | 35 | 28 |
| switch-a2 | ether1 | 3.800 | 7.801 | 33 | 27 |
| switch-a2 | ether2 | 3.800 | 7.801 | 10 | 12 |
| switch-a2 | ether3 | 3.800 | 7.801 | 4 | 3 |
| switch-a2 | ether4 | 3.800 | 7.801 | 4 | 4 |
| switch-a2 | host2 | 3.800 | 7.801 | 4 | 4 |
| switch-a2 | inter-pair | 3.800 | 7.801 | 4 | 3 |
| switch-a2 | mgmt | 3.800 | 7.801 | 33 | 27 |
| switch-b1 | ether1 | 3.801 | 7.802 | 33 | 28 |
| switch-b1 | ether2 | 3.801 | 7.802 | 12 | 10 |
| switch-b1 | ether3 | 3.801 | 7.802 | 80 | 81 |
| switch-b1 | ether4 | 3.801 | 7.802 | 81 | 81 |
| switch-b1 | host1 | 3.801 | 7.802 | 81 | 81 |
| switch-b1 | inter-pair | 3.801 | 7.802 | 80 | 81 |
| switch-b1 | mgmt | 3.801 | 7.802 | 33 | 28 |
| switch-b2 | ether1 | 3.801 | 7.802 | 35 | 27 |
| switch-b2 | ether2 | 3.801 | 7.802 | 10 | 12 |
| switch-b2 | ether3 | 3.801 | 7.802 | 3 | 4 |
| switch-b2 | ether4 | 3.801 | 7.802 | 4 | 4 |
| switch-b2 | host1 | 3.801 | 7.802 | 4 | 4 |
| switch-b2 | inter-pair | 3.801 | 7.802 | 3 | 4 |
| switch-b2 | mgmt | 3.801 | 7.802 | 35 | 27 |

**Reboot switch-a1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.800 | 37.819 | 348 | 280 |
| switch-a1 | ether2 | 7.800 | 37.819 | 81 | 77 |
| switch-a1 | ether3 | 7.800 | 37.819 | 443 | 442 |
| switch-a1 | ether4 | 7.800 | 37.819 | 446 | 436 |
| switch-a1 | bridge | 7.800 | 37.819 | 8 | 0 |
| switch-a1 | host2 | 7.800 | 37.819 | 446 | 436 |
| switch-a1 | inter-pair | 7.800 | 37.819 | 443 | 442 |
| switch-a1 | lo | 7.800 | 37.819 | 1 | 1 |
| switch-a1 | mgmt | 7.800 | 37.819 | 321 | 262 |
| switch-a2 | ether1 | 7.801 | 37.803 | 290 | 257 |
| switch-a2 | ether2 | 7.801 | 37.803 | 87 | 85 |
| switch-a2 | ether3 | 7.801 | 37.803 | 84 | 33 |
| switch-a2 | ether4 | 7.801 | 37.803 | 37 | 80 |
| switch-a2 | bridge | 7.801 | 37.803 | 2 | 0 |
| switch-a2 | host2 | 7.801 | 37.803 | 37 | 80 |
| switch-a2 | inter-pair | 7.801 | 37.803 | 84 | 33 |
| switch-a2 | lo | 7.801 | 37.803 | 1 | 1 |
| switch-a2 | mgmt | 7.801 | 37.803 | 291 | 255 |
| switch-b1 | ether1 | 7.802 | 37.806 | 295 | 264 |
| switch-b1 | ether2 | 7.802 | 37.806 | 81 | 80 |
| switch-b1 | ether3 | 7.802 | 37.806 | 487 | 462 |
| switch-b1 | ether4 | 7.802 | 37.806 | 460 | 582 |
| switch-b1 | host1 | 7.802 | 37.806 | 460 | 582 |
| switch-b1 | inter-pair | 7.802 | 37.806 | 487 | 462 |
| switch-b1 | lo | 7.802 | 37.806 | 1 | 1 |
| switch-b1 | mgmt | 7.802 | 37.806 | 297 | 263 |
| switch-b2 | ether1 | 7.802 | 37.807 | 294 | 256 |
| switch-b2 | ether2 | 7.802 | 37.807 | 80 | 81 |
| switch-b2 | ether3 | 7.802 | 37.807 | 33 | 84 |
| switch-b2 | ether4 | 7.802 | 37.807 | 87 | 29 |
| switch-b2 | host1 | 7.802 | 37.807 | 87 | 29 |
| switch-b2 | inter-pair | 7.802 | 37.807 | 33 | 84 |
| switch-b2 | lo | 7.802 | 37.807 | 1 | 1 |
| switch-b2 | mgmt | 7.802 | 37.807 | 296 | 255 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 37.819 | 40.820 | 27 | 20 |
| switch-a1 | ether2 | 37.819 | 40.820 | 7 | 7 |
| switch-a1 | ether3 | 37.819 | 40.820 | 61 | 61 |
| switch-a1 | ether4 | 37.819 | 40.820 | 61 | 61 |
| switch-a1 | host2 | 37.819 | 40.820 | 61 | 61 |
| switch-a1 | inter-pair | 37.819 | 40.820 | 61 | 61 |
| switch-a1 | mgmt | 37.819 | 40.820 | 27 | 20 |
| switch-a2 | ether1 | 37.803 | 40.804 | 24 | 24 |
| switch-a2 | ether2 | 37.803 | 40.804 | 7 | 7 |
| switch-a2 | ether3 | 37.803 | 40.804 | 3 | 2 |
| switch-a2 | ether4 | 37.803 | 40.804 | 3 | 3 |
| switch-a2 | host2 | 37.803 | 40.804 | 3 | 3 |
| switch-a2 | inter-pair | 37.803 | 40.804 | 3 | 2 |
| switch-a2 | mgmt | 37.803 | 40.804 | 24 | 24 |
| switch-b1 | ether1 | 37.806 | 40.807 | 23 | 22 |
| switch-b1 | ether2 | 37.806 | 40.807 | 6 | 6 |
| switch-b1 | ether3 | 37.806 | 40.807 | 60 | 60 |
| switch-b1 | ether4 | 37.806 | 40.807 | 61 | 61 |
| switch-b1 | host1 | 37.806 | 40.807 | 61 | 61 |
| switch-b1 | inter-pair | 37.806 | 40.807 | 60 | 60 |
| switch-b1 | mgmt | 37.806 | 40.807 | 23 | 22 |
| switch-b2 | ether1 | 37.807 | 40.807 | 24 | 22 |
| switch-b2 | ether2 | 37.807 | 40.807 | 6 | 6 |
| switch-b2 | ether3 | 37.807 | 40.807 | 2 | 3 |
| switch-b2 | ether4 | 37.807 | 40.807 | 3 | 3 |
| switch-b2 | host1 | 37.807 | 40.807 | 3 | 3 |
| switch-b2 | inter-pair | 37.807 | 40.807 | 2 | 3 |
| switch-b2 | mgmt | 37.807 | 40.807 | 24 | 22 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 42 samples, 0 unreachable, longest interval 1.00933 s.
- host2 · 42 samples, 0 unreachable, longest interval 1.00724 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.199 | 3.802 | 78 | 77 |
| host1 | eth2 | -0.199 | 3.802 | 4 | 3 |
| host2 | eth1 | -0.198 | 3.804 | 80 | 79 |
| host2 | eth2 | -0.198 | 3.804 | 4 | 4 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.802 | 7.802 | 83 | 83 |
| host1 | eth2 | 3.802 | 7.802 | 4 | 4 |
| host2 | eth1 | 3.804 | 7.804 | 81 | 81 |
| host2 | eth2 | 3.804 | 7.804 | 4 | 4 |

**Reboot switch-a1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.802 | 37.814 | 582 | 460 |
| host1 | eth2 | 7.802 | 37.814 | 29 | 87 |
| host2 | eth1 | 7.804 | 37.813 | 483 | 466 |
| host2 | eth2 | 7.804 | 37.813 | 80 | 37 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 37.814 | 40.814 | 59 | 59 |
| host1 | eth2 | 37.814 | 40.814 | 3 | 3 |
| host2 | eth1 | 37.813 | 40.814 | 59 | 58 |
| host2 | eth2 | 37.813 | 40.814 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -7.296 | test | reboot-a-primary started in lab two-pair |
| -6.709 | state | lab state before the test, try 1: fail |
| -1.476 | state | lab state before the test, try 2: pass |
| -1.454 | switch-a1 log | script,info networka reboot-a-primary start |
| -1.419 | switch-a2 log | script,info networka reboot-a-primary start |
| -1.369 | switch-b1 log | script,info networka reboot-a-primary start |
| -1.340 | switch-b2 log | script,info networka reboot-a-primary start |
| -1.335 | switch log | marker 'networka reboot-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.201 | state | check before the steps: pass |
| -0.201 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.201 | state | All four switches run with spanning tree off. pass |
| -0.201 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.201 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.201 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.201 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.201 | state | watching host bonds on host1, host2 |
| -0.200 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.200 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.200 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.199 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.199 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c6:31:03 |
| -0.199 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c6:31:03 |
| -0.198 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:07:9a:03 |
| -0.198 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:07:9a:03 |
| -0.085 | capture | started at host1:bond0 |
| -0.085 | capture | started at host2:bond0 |
| -0.031 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.028 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.831 | quiet window | clean |
| 3.831 | step | Baseline |
| 7.831 | step | Reboot switch-a1 |
| 7.923 | reboot | dispatching the reboot to switch-a1 |
| 7.966 | reboot | switch-a1 command returned: accepted |
| 8.115 | host1-to-host2 | 77 pings lost at one ping every 100 ms, traffic stopped for 7.905 to 8.113 s, request absent at destination |
| 8.115 | host2-to-host1 | 77 pings lost at one ping every 100 ms, traffic stopped for 7.905 to 8.112 s, reply absent at source, request absent at destination |
| 8.801 | switch-a1 MLAG | unreachable: Device did not acknowledge the command |
| 10.811 | host2 eth1 | eligible yes → no |
| 14.123 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 14.123 | switch-a2 log | bridge,warning "bridge" peer link down |
| 14.818 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 15.138 | switch-a1 log | interface,info lo link up |
| 15.138 | switch-a1 log | interface,info mgmt link up |
| 15.138 | switch-a1 log | interface,info inter-pair link up |
| 15.138 | switch-a1 log | interface,info host2 link up |
| 15.138 | switch-a1 log | interface,info inter-pair link down |
| 15.138 | switch-a1 log | interface,info inter-pair link up |
| 15.138 | switch-a1 log | interface,info host2 link down |
| 15.138 | switch-a1 log | interface,info host2 link up |
| 16.292 | recovery | full lab state after reboot of switch-a1: fail |
| 16.812 | host2 eth1 | eligible no → yes |
| 22.444 | recovery | full lab state after reboot of switch-a1: pass |
| 38.444 | step | Reboot recovery |
| 41.445 | state | MLAG-state sampling stopped |
| 41.445 | state | host-bond sampling stopped |
| 41.445 | steps | last step ended |
| 43.186 | state | check after the steps: pass |
| 43.186 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 43.186 | state | All four switches run with spanning tree off. pass |
| 43.186 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 43.186 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 43.186 | state | Both cables of every host are eligible in its LACP bond. pass |
| 43.187 | streams | measurement ended; captures wait for final replies |
| 43.701 | stopped | captures and streams stopped |
| 43.725 | switch-a1 log | script,info networka reboot-a-primary end |
| 43.763 | switch-a2 log | script,info networka reboot-a-primary end |
| 43.797 | switch-b1 log | script,info networka reboot-a-primary end |
| 43.834 | switch-b2 log | script,info networka reboot-a-primary end |
| 43.841 | switch log | marker 'networka reboot-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
