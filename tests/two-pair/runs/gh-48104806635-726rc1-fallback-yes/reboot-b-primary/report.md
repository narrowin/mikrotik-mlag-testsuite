# FAIL — reboot-b-primary

Reboot switch-b1 in its checked MLAG primary role of pair B and measure both directions between the hosts.

- Step Reboot switch-b1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b1 | host1:bond0 → host2:bond0 | 5 s | 136 at one ping every 100 ms | 13.864 to 14.072 s | fail |
| Reboot switch-b1 | host2:bond0 → host1:bond0 | 5 s | 135 at one ping every 100 ms | 13.831 to 14.0401 s | fail |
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

- Uptime before dispatch was 169 s. The switch reported 4 s at +7.18558 s.
- Full lab state was pass at +20.7413 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 48 samples, 0 unreachable, longest interval 1.00011 s.
- switch-a2 · 48 samples, 0 unreachable, longest interval 1.00044 s.
- switch-b1 · 44 samples, 2 unreachable, longest interval 5.00736 s.
- switch-b2 · 48 samples, 0 unreachable, longest interval 1.00072 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b1**: first state other than connected: switch-b2 connecting at 8.891 s; first unreachable sample: switch-b1 at 8.889 s; traffic back: host1-to-host2 at 21.971 s, host2-to-host1 at 21.947 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.112 | 2.888 | 23 | 19 |
| switch-a1 | ether2 | -0.112 | 2.888 | 6 | 6 |
| switch-a1 | ether3 | -0.112 | 2.888 | 51 | 50 |
| switch-a1 | ether4 | -0.112 | 2.888 | 51 | 51 |
| switch-a1 | host2 | -0.112 | 2.888 | 51 | 51 |
| switch-a1 | inter-pair | -0.112 | 2.888 | 51 | 50 |
| switch-a1 | mgmt | -0.112 | 2.888 | 23 | 19 |
| switch-a2 | ether1 | -0.112 | 2.889 | 21 | 20 |
| switch-a2 | ether2 | -0.112 | 2.889 | 6 | 6 |
| switch-a2 | ether3 | -0.112 | 2.889 | 2 | 3 |
| switch-a2 | ether4 | -0.112 | 2.889 | 2 | 3 |
| switch-a2 | host2 | -0.112 | 2.889 | 2 | 3 |
| switch-a2 | inter-pair | -0.112 | 2.889 | 2 | 3 |
| switch-a2 | mgmt | -0.112 | 2.889 | 21 | 20 |
| switch-b1 | ether1 | -0.111 | 2.889 | 24 | 20 |
| switch-b1 | ether2 | -0.111 | 2.889 | 8 | 8 |
| switch-b1 | ether3 | -0.111 | 2.889 | 57 | 57 |
| switch-b1 | ether4 | -0.111 | 2.889 | 56 | 57 |
| switch-b1 | host1 | -0.111 | 2.889 | 56 | 57 |
| switch-b1 | inter-pair | -0.111 | 2.889 | 57 | 57 |
| switch-b1 | mgmt | -0.111 | 2.889 | 23 | 19 |
| switch-b2 | ether1 | -0.110 | 2.890 | 24 | 24 |
| switch-b2 | ether2 | -0.110 | 2.890 | 8 | 8 |
| switch-b2 | ether3 | -0.110 | 2.890 | 3 | 3 |
| switch-b2 | ether4 | -0.110 | 2.890 | 3 | 3 |
| switch-b2 | host1 | -0.110 | 2.890 | 3 | 3 |
| switch-b2 | inter-pair | -0.110 | 2.890 | 3 | 3 |
| switch-b2 | mgmt | -0.110 | 2.890 | 23 | 23 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.888 | 6.889 | 31 | 28 |
| switch-a1 | ether2 | 2.888 | 6.889 | 10 | 10 |
| switch-a1 | ether3 | 2.888 | 6.889 | 79 | 80 |
| switch-a1 | ether4 | 2.888 | 6.889 | 79 | 79 |
| switch-a1 | host2 | 2.888 | 6.889 | 79 | 79 |
| switch-a1 | inter-pair | 2.888 | 6.889 | 79 | 80 |
| switch-a1 | mgmt | 2.888 | 6.889 | 31 | 28 |
| switch-a2 | ether1 | 2.889 | 6.889 | 27 | 26 |
| switch-a2 | ether2 | 2.889 | 6.889 | 10 | 10 |
| switch-a2 | ether3 | 2.889 | 6.889 | 4 | 3 |
| switch-a2 | ether4 | 2.889 | 6.889 | 4 | 4 |
| switch-a2 | host2 | 2.889 | 6.889 | 4 | 4 |
| switch-a2 | inter-pair | 2.889 | 6.889 | 4 | 3 |
| switch-a2 | mgmt | 2.889 | 6.889 | 26 | 25 |
| switch-b1 | ether1 | 2.889 | 6.889 | 30 | 29 |
| switch-b1 | ether2 | 2.889 | 6.889 | 9 | 9 |
| switch-b1 | ether3 | 2.889 | 6.889 | 81 | 82 |
| switch-b1 | ether4 | 2.889 | 6.889 | 82 | 82 |
| switch-b1 | host1 | 2.889 | 6.889 | 82 | 82 |
| switch-b1 | inter-pair | 2.889 | 6.889 | 81 | 82 |
| switch-b1 | mgmt | 2.889 | 6.889 | 30 | 29 |
| switch-b2 | ether1 | 2.890 | 6.891 | 32 | 32 |
| switch-b2 | ether2 | 2.890 | 6.891 | 9 | 9 |
| switch-b2 | ether3 | 2.890 | 6.891 | 4 | 3 |
| switch-b2 | ether4 | 2.890 | 6.891 | 3 | 4 |
| switch-b2 | host1 | 2.890 | 6.891 | 3 | 4 |
| switch-b2 | inter-pair | 2.890 | 6.891 | 4 | 3 |
| switch-b2 | mgmt | 2.890 | 6.891 | 32 | 32 |

**Reboot switch-b1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.889 | 43.892 | 382 | 325 |
| switch-a1 | ether2 | 6.889 | 43.892 | 107 | 102 |
| switch-a1 | ether3 | 6.889 | 43.892 | 578 | 499 |
| switch-a1 | ether4 | 6.889 | 43.892 | 495 | 615 |
| switch-a1 | host2 | 6.889 | 43.892 | 495 | 615 |
| switch-a1 | inter-pair | 6.889 | 43.892 | 578 | 499 |
| switch-a1 | lo | 6.889 | 43.892 | 1 | 1 |
| switch-a1 | mgmt | 6.889 | 43.892 | 384 | 324 |
| switch-a2 | ether1 | 6.889 | 43.892 | 375 | 339 |
| switch-a2 | ether2 | 6.889 | 43.892 | 102 | 107 |
| switch-a2 | ether3 | 6.889 | 43.892 | 39 | 46 |
| switch-a2 | ether4 | 6.889 | 43.892 | 48 | 35 |
| switch-a2 | host2 | 6.889 | 43.892 | 48 | 35 |
| switch-a2 | inter-pair | 6.889 | 43.892 | 39 | 46 |
| switch-a2 | lo | 6.889 | 43.892 | 1 | 1 |
| switch-a2 | mgmt | 6.889 | 43.892 | 377 | 338 |
| switch-b1 | ether1 | 6.889 | 43.899 | 425 | 349 |
| switch-b1 | ether2 | 6.889 | 43.899 | 82 | 72 |
| switch-b1 | ether3 | 6.889 | 43.899 | 470 | 520 |
| switch-b1 | ether4 | 6.889 | 43.899 | 469 | 518 |
| switch-b1 | bridge | 6.889 | 43.899 | 11 | 0 |
| switch-b1 | host1 | 6.889 | 43.899 | 469 | 518 |
| switch-b1 | inter-pair | 6.889 | 43.899 | 470 | 520 |
| switch-b1 | lo | 6.889 | 43.899 | 2 | 2 |
| switch-b1 | mgmt | 6.889 | 43.899 | 399 | 333 |
| switch-b2 | ether1 | 6.891 | 43.896 | 373 | 326 |
| switch-b2 | ether2 | 6.891 | 43.896 | 75 | 94 |
| switch-b2 | ether3 | 6.891 | 43.896 | 45 | 39 |
| switch-b2 | ether4 | 6.891 | 43.896 | 42 | 37 |
| switch-b2 | bridge | 6.891 | 43.896 | 4 | 0 |
| switch-b2 | host1 | 6.891 | 43.896 | 42 | 37 |
| switch-b2 | inter-pair | 6.891 | 43.896 | 45 | 39 |
| switch-b2 | lo | 6.891 | 43.896 | 2 | 2 |
| switch-b2 | mgmt | 6.891 | 43.896 | 377 | 327 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 43.892 | 46.892 | 24 | 22 |
| switch-a1 | ether2 | 43.892 | 46.892 | 8 | 8 |
| switch-a1 | ether3 | 43.892 | 46.892 | 61 | 61 |
| switch-a1 | ether4 | 43.892 | 46.892 | 61 | 61 |
| switch-a1 | host2 | 43.892 | 46.892 | 61 | 61 |
| switch-a1 | inter-pair | 43.892 | 46.892 | 61 | 61 |
| switch-a1 | mgmt | 43.892 | 46.892 | 24 | 22 |
| switch-a2 | ether1 | 43.892 | 46.893 | 24 | 23 |
| switch-a2 | ether2 | 43.892 | 46.893 | 8 | 8 |
| switch-a2 | ether3 | 43.892 | 46.893 | 2 | 3 |
| switch-a2 | ether4 | 43.892 | 46.893 | 2 | 3 |
| switch-a2 | host2 | 43.892 | 46.893 | 2 | 3 |
| switch-a2 | inter-pair | 43.892 | 46.893 | 2 | 3 |
| switch-a2 | mgmt | 43.892 | 46.893 | 24 | 23 |
| switch-b1 | ether1 | 43.899 | 46.900 | 23 | 23 |
| switch-b1 | ether2 | 43.899 | 46.900 | 7 | 6 |
| switch-b1 | ether3 | 43.899 | 46.900 | 60 | 60 |
| switch-b1 | ether4 | 43.899 | 46.900 | 60 | 61 |
| switch-b1 | host1 | 43.899 | 46.900 | 60 | 61 |
| switch-b1 | inter-pair | 43.899 | 46.900 | 60 | 60 |
| switch-b1 | mgmt | 43.899 | 46.900 | 23 | 23 |
| switch-b2 | ether1 | 43.896 | 46.896 | 24 | 24 |
| switch-b2 | ether2 | 43.896 | 46.896 | 6 | 7 |
| switch-b2 | ether3 | 43.896 | 46.896 | 3 | 3 |
| switch-b2 | ether4 | 43.896 | 46.896 | 2 | 3 |
| switch-b2 | host1 | 43.896 | 46.896 | 2 | 3 |
| switch-b2 | inter-pair | 43.896 | 46.896 | 3 | 3 |
| switch-b2 | mgmt | 43.896 | 46.896 | 24 | 24 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 48 samples, 0 unreachable, longest interval 1.00116 s.
- host2 · 48 samples, 0 unreachable, longest interval 1.00102 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.111 | 2.890 | 61 | 61 |
| host1 | eth2 | -0.111 | 2.890 | 3 | 3 |
| host2 | eth1 | -0.110 | 2.890 | 61 | 61 |
| host2 | eth2 | -0.110 | 2.890 | 3 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.890 | 6.890 | 80 | 79 |
| host1 | eth2 | 2.890 | 6.890 | 4 | 3 |
| host2 | eth1 | 2.890 | 6.890 | 80 | 80 |
| host2 | eth2 | 2.890 | 6.890 | 4 | 4 |

**Reboot switch-b1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.890 | 43.895 | 573 | 498 |
| host1 | eth2 | 6.890 | 43.895 | 38 | 42 |
| host2 | eth1 | 6.890 | 43.895 | 614 | 495 |
| host2 | eth2 | 6.890 | 43.895 | 36 | 47 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 43.895 | 46.896 | 61 | 61 |
| host1 | eth2 | 43.895 | 46.896 | 3 | 3 |
| host2 | eth1 | 43.895 | 46.896 | 61 | 60 |
| host2 | eth2 | 43.895 | 46.896 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.959 | test | reboot-b-primary started in lab two-pair |
| -1.406 | state | lab state before the test, try 1: pass |
| -1.366 | switch-a1 log | script,info networka reboot-b-primary start |
| -1.332 | switch-a2 log | script,info networka reboot-b-primary start |
| -1.307 | switch-b1 log | script,info networka reboot-b-primary start |
| -1.270 | switch-b2 log | script,info networka reboot-b-primary start |
| -1.261 | switch log | marker 'networka reboot-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.113 | state | check before the steps: pass |
| -0.113 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.113 | state | All four switches run with spanning tree off. pass |
| -0.113 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.113 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.113 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.112 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.112 | state | watching host bonds on host1, host2 |
| -0.112 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.112 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.111 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.111 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:cb:d8:03 |
| -0.111 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:cb:d8:03 |
| -0.110 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:5b:3c:03 |
| -0.110 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:5b:3c:03 |
| -0.110 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.845 | quiet window | clean |
| 3.845 | step | Baseline |
| 7.845 | step | Reboot switch-b1 |
| 7.939 | reboot | dispatching the reboot to switch-b1 |
| 7.974 | switch-b2 log | bridge,warning "bridge" peer rebooted |
| 7.974 | switch-b2 log | bridge,warning "bridge" peer link down |
| 7.975 | switch-b1 log | bridge,warning "bridge" peer disconnected |
| 7.976 | switch-b1 log | bridge,warning "bridge" peer link down |
| 7.983 | reboot | switch-b1 command returned: accepted |
| 8.107 | host1-to-host2 | 136 pings lost at one ping every 100 ms, traffic stopped for 13.864 to 14.072 s, request absent at destination |
| 8.116 | host2-to-host1 | 134 pings lost at one ping every 100 ms, traffic stopped for 13.831 to 14.04 s, request absent at destination |
| 8.889 | switch-b1 MLAG | unreachable: Device did not acknowledge the command |
| 8.890 | host1 eth2 | aggregator 2 → 1, eligible yes → no, partner system 52:54:00:cb:d8:03 → 52:54:00:82:8a:03 |
| 8.891 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 11.892 | host1 eth1 | eligible yes → no |
| 14.292 | switch-b1 log | interface,info lo link up |
| 14.292 | switch-b1 log | interface,info mgmt link up |
| 14.292 | switch-b1 log | interface,info inter-pair link up |
| 14.292 | switch-b1 log | interface,info host1 link up |
| 14.897 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 16.339 | recovery | full lab state after reboot of switch-b1: fail |
| 19.030 | switch-b1 log | bridge,warning "bridge" peer link down |
| 22.501 | recovery | full lab state after reboot of switch-b1: fail |
| 22.892 | host1 eth1 | eligible no → yes |
| 22.976 | switch-b1 log | interface,info inter-pair link down |
| 22.976 | switch-b1 log | interface,info inter-pair link up |
| 22.980 | switch-b1 log | interface,info host1 link down |
| 22.980 | switch-b1 log | interface,info host1 link up |
| 22.983 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination |
| 23.892 | host1 eth2 | aggregator 1 → 2, eligible no → yes, partner system 52:54:00:82:8a:03 → 52:54:00:cb:d8:03 |
| 23.893 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.898 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 28.680 | recovery | full lab state after reboot of switch-b1: pass |
| 44.681 | step | Reboot recovery |
| 47.681 | state | MLAG-state sampling stopped |
| 47.681 | state | host-bond sampling stopped |
| 47.682 | steps | last step ended |
| 49.414 | state | check after the steps: pass |
| 49.414 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 49.414 | state | All four switches run with spanning tree off. pass |
| 49.414 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 49.414 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 49.414 | state | Both cables of every host are eligible in its LACP bond. pass |
| 49.414 | streams | measurement ended; captures wait for final replies |
| 49.925 | stopped | captures and streams stopped |
| 49.952 | switch-a1 log | script,info networka reboot-b-primary end |
| 49.982 | switch-a2 log | script,info networka reboot-b-primary end |
| 50.013 | switch-b1 log | script,info networka reboot-b-primary end |
| 50.041 | switch-b2 log | script,info networka reboot-b-primary end |
| 50.045 | switch log | marker 'networka reboot-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
