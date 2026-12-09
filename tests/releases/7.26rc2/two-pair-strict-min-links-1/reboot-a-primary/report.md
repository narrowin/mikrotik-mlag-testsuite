# FAIL — reboot-a-primary

Reboot switch-a1 in its checked MLAG primary role of pair A and measure both directions between the hosts.

- Step Reboot switch-a1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a1 | host1:bond0 → host2:bond0 | 5 s | 106 at one ping every 100 ms | 5.82402 to 6.03207 s | fail |
| Reboot switch-a1 | host2:bond0 → host1:bond0 | 5 s | 106 at one ping every 100 ms | 5.71999 to 5.93178 s | fail |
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

- Uptime before dispatch was 278 s. The switch reported 6 s at +9.20215 s.
- Full lab state was pass at +17.1787 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 40 samples, 2 unreachable, longest interval 5.00766 s.
- switch-a2 · 45 samples, 0 unreachable, longest interval 1.00012 s.
- switch-b1 · 45 samples, 0 unreachable, longest interval 1.00041 s.
- switch-b2 · 45 samples, 0 unreachable, longest interval 1.00677 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a1**: first state other than connected: switch-a2 connecting at 8.879 s; first unreachable sample: switch-a1 at 8.879 s; traffic back: host1-to-host2 at 23.553 s, host2-to-host1 at 23.537 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a2 connected, switch-a1 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.122 | 3.878 | 166 | 128 |
| switch-a1 | ether2 | -0.122 | 3.878 | 25 | 22 |
| switch-a1 | ether3 | -0.122 | 3.878 | 83 | 88 |
| switch-a1 | ether4 | -0.122 | 3.878 | 87 | 85 |
| switch-a1 | host2 | -0.122 | 3.878 | 87 | 85 |
| switch-a1 | inter-pair | -0.122 | 3.878 | 83 | 88 |
| switch-a1 | mgmt | -0.122 | 3.878 | 165 | 127 |
| switch-a2 | ether1 | -0.122 | 3.878 | 56 | 51 |
| switch-a2 | ether2 | -0.122 | 3.878 | 12 | 15 |
| switch-a2 | ether3 | -0.122 | 3.878 | 5 | 5 |
| switch-a2 | ether4 | -0.122 | 3.878 | 5 | 5 |
| switch-a2 | host2 | -0.122 | 3.878 | 5 | 5 |
| switch-a2 | inter-pair | -0.122 | 3.878 | 5 | 5 |
| switch-a2 | mgmt | -0.122 | 3.878 | 56 | 50 |
| switch-b1 | ether1 | -0.121 | 3.879 | 169 | 124 |
| switch-b1 | ether2 | -0.121 | 3.879 | 19 | 14 |
| switch-b1 | ether3 | -0.121 | 3.879 | 66 | 62 |
| switch-b1 | ether4 | -0.121 | 3.879 | 67 | 62 |
| switch-b1 | host1 | -0.121 | 3.879 | 67 | 62 |
| switch-b1 | inter-pair | -0.121 | 3.879 | 66 | 62 |
| switch-b1 | lo | -0.121 | 3.879 | 1 | 1 |
| switch-b1 | mgmt | -0.121 | 3.879 | 170 | 124 |
| switch-b2 | ether1 | -0.121 | 3.887 | 173 | 127 |
| switch-b2 | ether2 | -0.121 | 3.887 | 16 | 21 |
| switch-b2 | ether3 | -0.121 | 3.887 | 7 | 8 |
| switch-b2 | ether4 | -0.121 | 3.887 | 7 | 8 |
| switch-b2 | host1 | -0.121 | 3.887 | 7 | 8 |
| switch-b2 | inter-pair | -0.121 | 3.887 | 7 | 8 |
| switch-b2 | mgmt | -0.121 | 3.887 | 173 | 127 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.878 | 7.878 | 35 | 28 |
| switch-a1 | ether2 | 3.878 | 7.878 | 13 | 8 |
| switch-a1 | ether3 | 3.878 | 7.878 | 85 | 79 |
| switch-a1 | ether4 | 3.878 | 7.878 | 84 | 79 |
| switch-a1 | host2 | 3.878 | 7.878 | 84 | 79 |
| switch-a1 | inter-pair | 3.878 | 7.878 | 85 | 79 |
| switch-a1 | lo | 3.878 | 7.878 | 1 | 1 |
| switch-a1 | mgmt | 3.878 | 7.878 | 37 | 30 |
| switch-a2 | ether1 | 3.878 | 7.879 | 32 | 27 |
| switch-a2 | ether2 | 3.878 | 7.879 | 8 | 13 |
| switch-a2 | ether3 | 3.878 | 7.879 | 4 | 4 |
| switch-a2 | ether4 | 3.878 | 7.879 | 4 | 4 |
| switch-a2 | host2 | 3.878 | 7.879 | 4 | 4 |
| switch-a2 | inter-pair | 3.878 | 7.879 | 4 | 4 |
| switch-a2 | mgmt | 3.878 | 7.879 | 31 | 27 |
| switch-b1 | ether1 | 3.879 | 7.880 | 30 | 28 |
| switch-b1 | ether2 | 3.879 | 7.880 | 14 | 10 |
| switch-b1 | ether3 | 3.879 | 7.880 | 82 | 86 |
| switch-b1 | ether4 | 3.879 | 7.880 | 86 | 82 |
| switch-b1 | host1 | 3.879 | 7.880 | 104 | 101 |
| switch-b1 | inter-pair | 3.879 | 7.880 | 100 | 105 |
| switch-b1 | mgmt | 3.879 | 7.880 | 40 | 34 |
| switch-b2 | ether1 | 3.887 | 7.888 | 36 | 33 |
| switch-b2 | ether2 | 3.887 | 7.888 | 10 | 14 |
| switch-b2 | ether3 | 3.887 | 7.888 | 4 | 4 |
| switch-b2 | ether4 | 3.887 | 7.888 | 4 | 4 |
| switch-b2 | host1 | 3.887 | 7.888 | 4 | 4 |
| switch-b2 | inter-pair | 3.887 | 7.888 | 4 | 4 |
| switch-b2 | mgmt | 3.887 | 7.888 | 36 | 33 |

**Reboot switch-a1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.878 | 41.187 | 379 | 309 |
| switch-a1 | ether2 | 7.878 | 41.187 | 68 | 57 |
| switch-a1 | ether3 | 7.878 | 41.187 | 367 | 478 |
| switch-a1 | ether4 | 7.878 | 41.187 | 372 | 364 |
| switch-a1 | bridge | 7.878 | 41.187 | 11 | 0 |
| switch-a1 | host2 | 7.878 | 41.187 | 372 | 364 |
| switch-a1 | inter-pair | 7.878 | 41.187 | 367 | 478 |
| switch-a1 | lo | 7.878 | 41.187 | 1 | 1 |
| switch-a1 | mgmt | 7.878 | 41.187 | 350 | 289 |
| switch-a2 | ether1 | 7.879 | 40.882 | 336 | 298 |
| switch-a2 | ether2 | 7.879 | 40.882 | 62 | 73 |
| switch-a2 | ether3 | 7.879 | 40.882 | 177 | 149 |
| switch-a2 | ether4 | 7.879 | 40.882 | 129 | 177 |
| switch-a2 | bridge | 7.879 | 40.882 | 4 | 0 |
| switch-a2 | host2 | 7.879 | 40.882 | 129 | 177 |
| switch-a2 | inter-pair | 7.879 | 40.882 | 177 | 149 |
| switch-a2 | lo | 7.879 | 40.882 | 1 | 1 |
| switch-a2 | mgmt | 7.879 | 40.882 | 338 | 297 |
| switch-b1 | ether1 | 7.880 | 40.883 | 346 | 308 |
| switch-b1 | ether2 | 7.880 | 40.883 | 206 | 92 |
| switch-b1 | ether3 | 7.880 | 40.883 | 526 | 392 |
| switch-b1 | ether4 | 7.880 | 40.883 | 395 | 636 |
| switch-b1 | host1 | 7.880 | 40.883 | 377 | 617 |
| switch-b1 | inter-pair | 7.880 | 40.883 | 508 | 373 |
| switch-b1 | lo | 7.880 | 40.883 | 1 | 1 |
| switch-b1 | mgmt | 7.880 | 40.883 | 338 | 301 |
| switch-b2 | ether1 | 7.888 | 40.892 | 336 | 308 |
| switch-b2 | ether2 | 7.888 | 40.892 | 90 | 204 |
| switch-b2 | ether3 | 7.888 | 40.892 | 149 | 177 |
| switch-b2 | ether4 | 7.888 | 40.892 | 180 | 32 |
| switch-b2 | host1 | 7.888 | 40.892 | 180 | 32 |
| switch-b2 | inter-pair | 7.888 | 40.892 | 149 | 177 |
| switch-b2 | lo | 7.888 | 40.892 | 1 | 1 |
| switch-b2 | mgmt | 7.888 | 40.892 | 338 | 306 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 41.187 | 44.187 | 24 | 24 |
| switch-a1 | ether2 | 41.187 | 44.187 | 8 | 8 |
| switch-a1 | ether3 | 41.187 | 44.187 | 61 | 61 |
| switch-a1 | ether4 | 41.187 | 44.187 | 61 | 61 |
| switch-a1 | host2 | 41.187 | 44.187 | 61 | 61 |
| switch-a1 | inter-pair | 41.187 | 44.187 | 61 | 61 |
| switch-a1 | mgmt | 41.187 | 44.187 | 24 | 24 |
| switch-a2 | ether1 | 40.882 | 43.882 | 24 | 24 |
| switch-a2 | ether2 | 40.882 | 43.882 | 8 | 8 |
| switch-a2 | ether3 | 40.882 | 43.882 | 2 | 2 |
| switch-a2 | ether4 | 40.882 | 43.882 | 2 | 3 |
| switch-a2 | host2 | 40.882 | 43.882 | 2 | 3 |
| switch-a2 | inter-pair | 40.882 | 43.882 | 2 | 2 |
| switch-a2 | mgmt | 40.882 | 43.882 | 24 | 24 |
| switch-b1 | ether1 | 40.883 | 43.883 | 24 | 23 |
| switch-b1 | ether2 | 40.883 | 43.883 | 6 | 6 |
| switch-b1 | ether3 | 40.883 | 43.883 | 60 | 61 |
| switch-b1 | ether4 | 40.883 | 43.883 | 61 | 60 |
| switch-b1 | host1 | 40.883 | 43.883 | 61 | 60 |
| switch-b1 | inter-pair | 40.883 | 43.883 | 60 | 61 |
| switch-b1 | mgmt | 40.883 | 43.883 | 24 | 23 |
| switch-b2 | ether1 | 40.892 | 43.892 | 24 | 24 |
| switch-b2 | ether2 | 40.892 | 43.892 | 6 | 6 |
| switch-b2 | ether3 | 40.892 | 43.892 | 2 | 2 |
| switch-b2 | ether4 | 40.892 | 43.892 | 2 | 2 |
| switch-b2 | host1 | 40.892 | 43.892 | 2 | 2 |
| switch-b2 | inter-pair | 40.892 | 43.892 | 2 | 2 |
| switch-b2 | mgmt | 40.892 | 43.892 | 24 | 24 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 45 samples, 0 unreachable, longest interval 1.00646 s.
- host2 · 45 samples, 0 unreachable, longest interval 1.00495 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.120 | 3.887 | 80 | 85 |
| host1 | eth2 | -0.120 | 3.887 | 4 | 3 |
| host2 | eth1 | -0.120 | 3.886 | 80 | 83 |
| host2 | eth2 | -0.120 | 3.886 | 4 | 4 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.887 | 7.888 | 82 | 85 |
| host1 | eth2 | 3.887 | 7.888 | 4 | 4 |
| host2 | eth1 | 3.886 | 7.887 | 82 | 86 |
| host2 | eth2 | 3.886 | 7.887 | 4 | 4 |

**Reboot switch-a1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.888 | 40.891 | 617 | 377 |
| host1 | eth2 | 7.888 | 40.891 | 32 | 180 |
| host2 | eth1 | 7.887 | 40.891 | 388 | 378 |
| host2 | eth2 | 7.887 | 40.891 | 177 | 129 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 40.891 | 43.891 | 61 | 61 |
| host1 | eth2 | 40.891 | 43.891 | 3 | 3 |
| host2 | eth1 | 40.891 | 43.892 | 61 | 61 |
| host2 | eth2 | 40.891 | 43.892 | 3 | 2 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.316 | test | reboot-a-primary started in lab two-pair-strict-min-links-1 |
| -1.709 | state | lab state before the test, try 1: pass |
| -1.679 | switch-a1 log | script,info networka reboot-a-primary start |
| -1.653 | switch-a2 log | script,info networka reboot-a-primary start |
| -1.623 | switch-b1 log | script,info networka reboot-a-primary start |
| -1.590 | switch-b2 log | script,info networka reboot-a-primary start |
| -1.587 | switch log | marker 'networka reboot-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.123 | state | check before the steps: pass |
| -0.123 | state | All four switches run RouterOS 7.26rc2. pass |
| -0.123 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.123 | state | All four switches run with spanning tree off. pass |
| -0.123 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.123 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.123 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.123 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.123 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.123 | state | watching host bonds on host1, host2 |
| -0.122 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.122 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.121 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.121 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.120 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:4e:e0:03 |
| -0.120 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:4e:e0:03 |
| -0.120 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:df:3e:03 |
| -0.120 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:df:3e:03 |
| -0.061 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.931 | quiet window | clean |
| 3.931 | step | Baseline |
| 7.931 | step | Reboot switch-a1 |
| 8.026 | reboot | dispatching the reboot to switch-a1 |
| 8.063 | switch-a2 log | bridge,warning "bridge" peer rebooted |
| 8.064 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.066 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 8.067 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.069 | reboot | switch-a1 command returned: accepted |
| 8.209 | host1-to-host2 | 49 pings lost at one ping every 100 ms, traffic stopped for 4.993 to 5.201 s, request absent at destination |
| 8.217 | host2-to-host1 | 50 pings lost at one ping every 100 ms, traffic stopped for 4.977 to 5.185 s, request absent at destination |
| 8.879 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.879 | switch-a1 MLAG | unreachable: Device did not acknowledge the command |
| 8.887 | host2 eth2 | aggregator 2 → 1, eligible yes → no, partner system 52:54:00:df:3e:03 → 52:54:00:c8:5a:03; between 7.886 and 8.952 s |
| 10.455 | switch-b1 log | interface,info inter-pair link down |
| 10.887 | host2 eth1 | eligible yes → no; between 9.886 and 10.942 s |
| 13.889 | host2 eth1 | partner system 52:54:00:df:3e:03 → 00:00:00:00:00:00; between 12.887 and 13.954 s |
| 13.889 | host2 eth2 | eligible no → yes; between 12.887 and 13.954 s |
| 14.887 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.889 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:df:3e:03; between 14.888 and 15.954 s |
| 16.150 | switch-a1 log | interface,info lo link up |
| 16.150 | switch-a1 log | interface,info mgmt link up |
| 16.150 | switch-a1 log | interface,info host2 link up |
| 17.714 | switch-b1 log | interface,info inter-pair link up |
| 17.729 | host1-to-host2 | 57 pings lost at one ping every 100 ms, traffic stopped for 5.824 to 6.032 s, request absent at destination |
| 17.817 | host2-to-host1 | 56 pings lost at one ping every 100 ms, traffic stopped for 5.72 to 5.932 s, reply absent at source, request absent at destination |
| 18.736 | recovery | full lab state after reboot of switch-a1: fail |
| 20.830 | switch-a1 log | bridge,warning "bridge" peer link down |
| 23.072 | switch-a1 log | interface,info inter-pair link up |
| 23.080 | switch-a1 log | interface,info host2 link down |
| 23.082 | switch-a1 log | interface,info host2 link up |
| 23.185 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.880 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.890 | host2 eth1 | eligible no → yes; between 22.889 and 23.944 s |
| 23.890 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:c8:5a:03 → 52:54:00:df:3e:03; between 22.889 and 23.944 s |
| 25.204 | recovery | full lab state after reboot of switch-a1: pass |
| 41.205 | step | Reboot recovery |
| 44.205 | state | MLAG-state sampling stopped |
| 44.205 | state | host-bond sampling stopped |
| 44.206 | steps | last step ended |
| 46.228 | state | check after the steps: pass |
| 46.228 | state | All four switches run RouterOS 7.26rc2. pass |
| 46.228 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 46.228 | state | All four switches run with spanning tree off. pass |
| 46.228 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 46.228 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 46.228 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 46.228 | state | Both cables of every host are eligible in its LACP bond. pass |
| 46.228 | streams | measurement ended; captures wait for final replies |
| 46.743 | stopped | captures and streams stopped |
| 46.773 | switch-a1 log | script,info networka reboot-a-primary end |
| 46.815 | switch-a2 log | script,info networka reboot-a-primary end |
| 46.848 | switch-b1 log | script,info networka reboot-a-primary end |
| 46.876 | switch-b2 log | script,info networka reboot-a-primary end |
| 46.880 | switch log | marker 'networka reboot-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
