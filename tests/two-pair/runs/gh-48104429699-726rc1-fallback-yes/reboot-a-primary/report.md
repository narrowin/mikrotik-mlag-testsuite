# FAIL — reboot-a-primary

Reboot switch-a1 in its checked MLAG primary role of pair A and measure both directions between the hosts.

- Step Reboot switch-a1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a1 | host1:bond0 → host2:bond0 | 5 s | 164 at one ping every 100 ms | 14.56 to 14.767 s | fail |
| Reboot switch-a1 | host2:bond0 → host1:bond0 | 5 s | 165 at one ping every 100 ms | 14.544 to 14.751 s | fail |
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

- Uptime before dispatch was 56 s. The switch reported 13 s at +15.2638 s.
- Full lab state was pass at +22.5747 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 39 samples, 3 unreachable, longest interval 5.01577 s.
- switch-a2 · 50 samples, 0 unreachable, longest interval 1.00015 s.
- switch-b1 · 50 samples, 0 unreachable, longest interval 1.00031 s.
- switch-b2 · 50 samples, 0 unreachable, longest interval 1.00226 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a1**: first state other than connected: switch-a2 connecting at 8.684 s; first unreachable sample: switch-a1 at 8.684 s; traffic back: host1-to-host2 at 22.671 s, host2-to-host1 at 22.655 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.317 | 3.684 | 87 | 78 |
| switch-a1 | ether2 | -0.317 | 3.684 | 28 | 25 |
| switch-a1 | ether3 | -0.317 | 3.684 | 84 | 86 |
| switch-a1 | ether4 | -0.317 | 3.684 | 89 | 80 |
| switch-a1 | host2 | -0.317 | 3.684 | 89 | 80 |
| switch-a1 | inter-pair | -0.317 | 3.684 | 84 | 86 |
| switch-a1 | lo | -0.317 | 3.684 | 1 | 1 |
| switch-a1 | mgmt | -0.317 | 3.684 | 88 | 78 |
| switch-a2 | ether1 | -0.317 | 3.684 | 89 | 80 |
| switch-a2 | ether2 | -0.317 | 3.684 | 23 | 26 |
| switch-a2 | ether3 | -0.317 | 3.684 | 14 | 10 |
| switch-a2 | ether4 | -0.317 | 3.684 | 14 | 7 |
| switch-a2 | host2 | -0.317 | 3.684 | 14 | 7 |
| switch-a2 | inter-pair | -0.317 | 3.684 | 14 | 10 |
| switch-a2 | lo | -0.317 | 3.684 | 1 | 1 |
| switch-a2 | mgmt | -0.317 | 3.684 | 90 | 80 |
| switch-b1 | ether1 | -0.316 | 3.684 | 95 | 76 |
| switch-b1 | ether2 | -0.316 | 3.684 | 25 | 24 |
| switch-b1 | ether3 | -0.316 | 3.684 | 86 | 84 |
| switch-b1 | ether4 | -0.316 | 3.684 | 88 | 80 |
| switch-b1 | host1 | -0.316 | 3.684 | 88 | 80 |
| switch-b1 | inter-pair | -0.316 | 3.684 | 86 | 84 |
| switch-b1 | lo | -0.316 | 3.684 | 1 | 1 |
| switch-b1 | mgmt | -0.316 | 3.684 | 96 | 77 |
| switch-b2 | ether1 | -0.316 | 3.685 | 91 | 79 |
| switch-b2 | ether2 | -0.316 | 3.685 | 24 | 25 |
| switch-b2 | ether3 | -0.316 | 3.685 | 10 | 15 |
| switch-b2 | ether4 | -0.316 | 3.685 | 16 | 8 |
| switch-b2 | host1 | -0.316 | 3.685 | 16 | 8 |
| switch-b2 | inter-pair | -0.316 | 3.685 | 10 | 15 |
| switch-b2 | lo | -0.316 | 3.685 | 1 | 1 |
| switch-b2 | mgmt | -0.316 | 3.685 | 92 | 80 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.684 | 7.684 | 37 | 26 |
| switch-a1 | ether2 | 3.684 | 7.684 | 12 | 10 |
| switch-a1 | ether3 | 3.684 | 7.684 | 81 | 83 |
| switch-a1 | ether4 | 3.684 | 7.684 | 81 | 81 |
| switch-a1 | host2 | 3.684 | 7.684 | 81 | 81 |
| switch-a1 | inter-pair | 3.684 | 7.684 | 81 | 83 |
| switch-a1 | mgmt | 3.684 | 7.684 | 37 | 26 |
| switch-a2 | ether1 | 3.684 | 7.684 | 34 | 26 |
| switch-a2 | ether2 | 3.684 | 7.684 | 10 | 12 |
| switch-a2 | ether3 | 3.684 | 7.684 | 5 | 4 |
| switch-a2 | ether4 | 3.684 | 7.684 | 4 | 4 |
| switch-a2 | host2 | 3.684 | 7.684 | 4 | 4 |
| switch-a2 | inter-pair | 3.684 | 7.684 | 5 | 4 |
| switch-a2 | mgmt | 3.684 | 7.684 | 34 | 26 |
| switch-b1 | ether1 | 3.684 | 7.684 | 33 | 28 |
| switch-b1 | ether2 | 3.684 | 7.684 | 11 | 9 |
| switch-b1 | ether3 | 3.684 | 7.684 | 83 | 81 |
| switch-b1 | ether4 | 3.684 | 7.684 | 81 | 81 |
| switch-b1 | host1 | 3.684 | 7.684 | 81 | 81 |
| switch-b1 | inter-pair | 3.684 | 7.684 | 83 | 81 |
| switch-b1 | mgmt | 3.684 | 7.684 | 33 | 27 |
| switch-b2 | ether1 | 3.685 | 7.685 | 31 | 26 |
| switch-b2 | ether2 | 3.685 | 7.685 | 9 | 11 |
| switch-b2 | ether3 | 3.685 | 7.685 | 4 | 5 |
| switch-b2 | ether4 | 3.685 | 7.685 | 4 | 4 |
| switch-b2 | host1 | 3.685 | 7.685 | 4 | 4 |
| switch-b2 | inter-pair | 3.685 | 7.685 | 4 | 5 |
| switch-b2 | mgmt | 3.685 | 7.685 | 31 | 26 |

**Reboot switch-a1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.684 | 45.837 | 345 | 281 |
| switch-a1 | ether2 | 7.684 | 45.837 | 86 | 77 |
| switch-a1 | ether3 | 7.684 | 45.837 | 429 | 470 |
| switch-a1 | ether4 | 7.684 | 45.837 | 475 | 415 |
| switch-a1 | bridge | 7.684 | 45.837 | 2 | 0 |
| switch-a1 | host2 | 7.684 | 45.837 | 475 | 415 |
| switch-a1 | inter-pair | 7.684 | 45.837 | 429 | 470 |
| switch-a1 | lo | 7.684 | 45.837 | 2 | 2 |
| switch-a1 | mgmt | 7.684 | 45.837 | 321 | 265 |
| switch-a2 | ether1 | 7.684 | 45.688 | 351 | 316 |
| switch-a2 | ether2 | 7.684 | 45.688 | 81 | 92 |
| switch-a2 | ether3 | 7.684 | 45.688 | 147 | 39 |
| switch-a2 | ether4 | 7.684 | 45.688 | 49 | 148 |
| switch-a2 | bridge | 7.684 | 45.688 | 4 | 0 |
| switch-a2 | host2 | 7.684 | 45.688 | 49 | 148 |
| switch-a2 | inter-pair | 7.684 | 45.688 | 147 | 39 |
| switch-a2 | lo | 7.684 | 45.688 | 1 | 1 |
| switch-a2 | mgmt | 7.684 | 45.688 | 353 | 315 |
| switch-b1 | ether1 | 7.684 | 45.688 | 362 | 322 |
| switch-b1 | ether2 | 7.684 | 45.688 | 108 | 101 |
| switch-b1 | ether3 | 7.684 | 45.688 | 671 | 443 |
| switch-b1 | ether4 | 7.684 | 45.688 | 453 | 709 |
| switch-b1 | host1 | 7.684 | 45.688 | 453 | 709 |
| switch-b1 | inter-pair | 7.684 | 45.688 | 671 | 443 |
| switch-b1 | lo | 7.684 | 45.688 | 1 | 1 |
| switch-b1 | mgmt | 7.684 | 45.688 | 364 | 321 |
| switch-b2 | ether1 | 7.685 | 45.692 | 349 | 322 |
| switch-b2 | ether2 | 7.685 | 45.692 | 101 | 108 |
| switch-b2 | ether3 | 7.685 | 45.692 | 39 | 147 |
| switch-b2 | ether4 | 7.685 | 45.692 | 149 | 36 |
| switch-b2 | host1 | 7.685 | 45.692 | 149 | 36 |
| switch-b2 | inter-pair | 7.685 | 45.692 | 39 | 147 |
| switch-b2 | lo | 7.685 | 45.692 | 1 | 1 |
| switch-b2 | mgmt | 7.685 | 45.692 | 351 | 320 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 45.837 | 48.837 | 29 | 23 |
| switch-a1 | ether2 | 45.837 | 48.837 | 8 | 8 |
| switch-a1 | ether3 | 45.837 | 48.837 | 60 | 60 |
| switch-a1 | ether4 | 45.837 | 48.837 | 60 | 60 |
| switch-a1 | host2 | 45.837 | 48.837 | 60 | 60 |
| switch-a1 | inter-pair | 45.837 | 48.837 | 60 | 60 |
| switch-a1 | mgmt | 45.837 | 48.837 | 29 | 23 |
| switch-a2 | ether1 | 45.688 | 48.688 | 24 | 20 |
| switch-a2 | ether2 | 45.688 | 48.688 | 8 | 8 |
| switch-a2 | ether3 | 45.688 | 48.688 | 3 | 2 |
| switch-a2 | ether4 | 45.688 | 48.688 | 3 | 3 |
| switch-a2 | host2 | 45.688 | 48.688 | 3 | 3 |
| switch-a2 | inter-pair | 45.688 | 48.688 | 3 | 2 |
| switch-a2 | mgmt | 45.688 | 48.688 | 24 | 20 |
| switch-b1 | ether1 | 45.688 | 48.688 | 26 | 20 |
| switch-b1 | ether2 | 45.688 | 48.688 | 6 | 6 |
| switch-b1 | ether3 | 45.688 | 48.688 | 61 | 61 |
| switch-b1 | ether4 | 45.688 | 48.688 | 61 | 61 |
| switch-b1 | host1 | 45.688 | 48.688 | 61 | 61 |
| switch-b1 | inter-pair | 45.688 | 48.688 | 61 | 61 |
| switch-b1 | mgmt | 45.688 | 48.688 | 26 | 20 |
| switch-b2 | ether1 | 45.692 | 48.692 | 23 | 22 |
| switch-b2 | ether2 | 45.692 | 48.692 | 6 | 6 |
| switch-b2 | ether3 | 45.692 | 48.692 | 2 | 3 |
| switch-b2 | ether4 | 45.692 | 48.692 | 3 | 3 |
| switch-b2 | host1 | 45.692 | 48.692 | 3 | 3 |
| switch-b2 | inter-pair | 45.692 | 48.692 | 2 | 3 |
| switch-b2 | mgmt | 45.692 | 48.692 | 23 | 22 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 50 samples, 0 unreachable, longest interval 1.0054 s.
- host2 · 50 samples, 0 unreachable, longest interval 1.00466 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.316 | 3.685 | 78 | 86 |
| host1 | eth2 | -0.316 | 3.685 | 4 | 13 |
| host2 | eth1 | -0.315 | 3.688 | 78 | 87 |
| host2 | eth2 | -0.315 | 3.688 | 4 | 12 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.685 | 7.688 | 81 | 81 |
| host1 | eth2 | 3.685 | 7.688 | 4 | 4 |
| host2 | eth1 | 3.688 | 7.689 | 81 | 81 |
| host2 | eth2 | 3.688 | 7.689 | 4 | 4 |

**Reboot switch-a1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.688 | 45.696 | 708 | 452 |
| host1 | eth2 | 7.688 | 45.696 | 36 | 149 |
| host2 | eth1 | 7.689 | 45.696 | 459 | 489 |
| host2 | eth2 | 7.689 | 45.696 | 148 | 49 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 45.696 | 48.696 | 61 | 61 |
| host1 | eth2 | 45.696 | 48.696 | 3 | 3 |
| host2 | eth1 | 45.696 | 48.697 | 60 | 60 |
| host2 | eth2 | 45.696 | 48.697 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -7.376 | test | reboot-a-primary started in lab two-pair |
| -6.828 | state | lab state before the test, try 1: fail |
| -1.588 | state | lab state before the test, try 2: pass |
| -1.562 | switch-a1 log | script,info networka reboot-a-primary start |
| -1.531 | switch-a2 log | script,info networka reboot-a-primary start |
| -1.507 | switch-b1 log | script,info networka reboot-a-primary start |
| -1.466 | switch-b2 log | script,info networka reboot-a-primary start |
| -1.463 | switch log | marker 'networka reboot-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.317 | state | check before the steps: pass |
| -0.317 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.317 | state | All four switches run with spanning tree off. pass |
| -0.317 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.317 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.317 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.317 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.317 | state | watching host bonds on host1, host2 |
| -0.317 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.317 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.316 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.316 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.316 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:df:97:03 |
| -0.316 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:df:97:03 |
| -0.315 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:84:4e:03 |
| -0.315 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:84:4e:03 |
| -0.102 | capture | started at host1:bond0 |
| -0.102 | capture | started at host2:bond0 |
| -0.049 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.046 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.805 | quiet window | clean |
| 3.805 | step | Baseline |
| 7.805 | step | Reboot switch-a1 |
| 7.865 | reboot | dispatching the reboot to switch-a1 |
| 7.902 | switch-a2 log | bridge,warning "bridge" peer rebooted |
| 7.903 | switch-a2 log | bridge,warning "bridge" peer link down |
| 7.904 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 7.905 | switch-a1 log | bridge,warning "bridge" peer link down |
| 7.908 | reboot | switch-a1 command returned: accepted |
| 8.111 | host2-to-host1 | 142 pings lost at one ping every 100 ms, traffic stopped for 14.544 to 14.751 s, reply absent at source, request absent at destination |
| 8.111 | host1-to-host2 | 141 pings lost at one ping every 100 ms, traffic stopped for 14.56 to 14.767 s, request absent at destination |
| 8.684 | switch-a1 MLAG | unreachable: Device did not acknowledge the command |
| 8.684 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.689 | host2 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:84:4e:03 → 52:54:00:74:4b:03 |
| 11.693 | host2 eth1 | eligible yes → no |
| 14.694 | host2 eth1 | partner system 52:54:00:84:4e:03 → 00:00:00:00:00:00 |
| 14.694 | host2 eth2 | eligible no → yes |
| 19.705 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 22.903 | switch-a1 log | interface,info lo link up |
| 22.903 | switch-a1 log | interface,info mgmt link up |
| 22.903 | switch-a1 log | interface,info host2 link up |
| 22.903 | switch-a1 log | interface,info inter-pair link up |
| 22.903 | switch-a1 log | interface,info inter-pair link down |
| 22.903 | switch-a1 log | interface,info inter-pair link up |
| 22.908 | switch-a1 log | interface,info host2 link down |
| 22.909 | switch-a1 log | interface,info host2 link up |
| 22.967 | host2-to-host1 | 23 pings lost at one ping every 100 ms, traffic stopped for 2.288 to 2.496 s, reply absent at source |
| 22.983 | host1-to-host2 | 23 pings lost at one ping every 100 ms, traffic stopped for 2.289 to 2.496 s, request absent at destination |
| 23.686 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.695 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:84:4e:03 |
| 23.695 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:74:4b:03 → 52:54:00:84:4e:03 |
| 23.748 | switch-a1 log | script,error collector logging could not find the active management route |
| 24.262 | recovery | full lab state after reboot of switch-a1: fail |
| 25.695 | host2 eth1 | eligible no → yes |
| 30.440 | recovery | full lab state after reboot of switch-a1: pass |
| 46.440 | step | Reboot recovery |
| 49.441 | state | MLAG-state sampling stopped |
| 49.441 | state | host-bond sampling stopped |
| 49.441 | steps | last step ended |
| 51.185 | state | check after the steps: pass |
| 51.185 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 51.185 | state | All four switches run with spanning tree off. pass |
| 51.185 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 51.185 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 51.185 | state | Both cables of every host are eligible in its LACP bond. pass |
| 51.185 | streams | measurement ended; captures wait for final replies |
| 51.695 | stopped | captures and streams stopped |
| 51.724 | switch-a1 log | script,info networka reboot-a-primary end |
| 51.752 | switch-a2 log | script,info networka reboot-a-primary end |
| 51.791 | switch-b1 log | script,info networka reboot-a-primary end |
| 51.818 | switch-b2 log | script,info networka reboot-a-primary end |
| 51.823 | switch log | marker 'networka reboot-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
