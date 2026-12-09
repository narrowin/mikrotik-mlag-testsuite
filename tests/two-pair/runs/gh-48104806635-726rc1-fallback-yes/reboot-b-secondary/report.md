# PASS — reboot-b-secondary

Reboot switch-b2 in its checked MLAG secondary role of pair B and measure both directions between the hosts.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b2 | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b2 | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch-b2

Reboot switch-b2 · pass

- Uptime before dispatch was 222 s. The switch reported 14 s at +16.3522 s.
- Full lab state was pass at +23.7209 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 51 samples, 0 unreachable, longest interval 1.00011 s.
- switch-a2 · 51 samples, 0 unreachable, longest interval 1.00016 s.
- switch-b1 · 51 samples, 0 unreachable, longest interval 1.00051 s.
- switch-b2 · 40 samples, 3 unreachable, longest interval 5.00684 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b2**: first state other than connected: switch-b1 connecting at 8.888 s; first unreachable sample: switch-b2 at 8.890 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.114 | 2.887 | 24 | 22 |
| switch-a1 | ether2 | -0.114 | 2.887 | 13 | 8 |
| switch-a1 | ether3 | -0.114 | 2.887 | 55 | 50 |
| switch-a1 | ether4 | -0.114 | 2.887 | 55 | 49 |
| switch-a1 | host2 | -0.114 | 2.887 | 55 | 49 |
| switch-a1 | inter-pair | -0.114 | 2.887 | 55 | 50 |
| switch-a1 | lo | -0.114 | 2.887 | 1 | 1 |
| switch-a1 | mgmt | -0.114 | 2.887 | 25 | 23 |
| switch-a2 | ether1 | -0.113 | 2.887 | 23 | 17 |
| switch-a2 | ether2 | -0.113 | 2.887 | 8 | 13 |
| switch-a2 | ether3 | -0.113 | 2.887 | 3 | 3 |
| switch-a2 | ether4 | -0.113 | 2.887 | 3 | 3 |
| switch-a2 | host2 | -0.113 | 2.887 | 3 | 3 |
| switch-a2 | inter-pair | -0.113 | 2.887 | 3 | 3 |
| switch-a2 | mgmt | -0.113 | 2.887 | 22 | 16 |
| switch-b1 | ether1 | -0.113 | 2.887 | 27 | 25 |
| switch-b1 | ether2 | -0.113 | 2.887 | 10 | 6 |
| switch-b1 | ether3 | -0.113 | 2.887 | 46 | 52 |
| switch-b1 | ether4 | -0.113 | 2.887 | 50 | 46 |
| switch-b1 | host1 | -0.113 | 2.887 | 50 | 46 |
| switch-b1 | inter-pair | -0.113 | 2.887 | 46 | 52 |
| switch-b1 | mgmt | -0.113 | 2.887 | 27 | 25 |
| switch-b2 | ether1 | -0.112 | 2.889 | 24 | 22 |
| switch-b2 | ether2 | -0.112 | 2.889 | 6 | 10 |
| switch-b2 | ether3 | -0.112 | 2.889 | 3 | 3 |
| switch-b2 | ether4 | -0.112 | 2.889 | 2 | 3 |
| switch-b2 | host1 | -0.112 | 2.889 | 2 | 3 |
| switch-b2 | inter-pair | -0.112 | 2.889 | 3 | 3 |
| switch-b2 | mgmt | -0.112 | 2.889 | 23 | 21 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.887 | 6.887 | 31 | 29 |
| switch-a1 | ether2 | 2.887 | 6.887 | 10 | 10 |
| switch-a1 | ether3 | 2.887 | 6.887 | 81 | 80 |
| switch-a1 | ether4 | 2.887 | 6.887 | 80 | 81 |
| switch-a1 | host2 | 2.887 | 6.887 | 80 | 81 |
| switch-a1 | inter-pair | 2.887 | 6.887 | 81 | 80 |
| switch-a1 | mgmt | 2.887 | 6.887 | 31 | 29 |
| switch-a2 | ether1 | 2.887 | 6.887 | 29 | 29 |
| switch-a2 | ether2 | 2.887 | 6.887 | 10 | 10 |
| switch-a2 | ether3 | 2.887 | 6.887 | 3 | 3 |
| switch-a2 | ether4 | 2.887 | 6.887 | 3 | 3 |
| switch-a2 | host2 | 2.887 | 6.887 | 3 | 3 |
| switch-a2 | inter-pair | 2.887 | 6.887 | 3 | 3 |
| switch-a2 | mgmt | 2.887 | 6.887 | 29 | 29 |
| switch-b1 | ether1 | 2.887 | 6.887 | 31 | 29 |
| switch-b1 | ether2 | 2.887 | 6.887 | 8 | 8 |
| switch-b1 | ether3 | 2.887 | 6.887 | 80 | 79 |
| switch-b1 | ether4 | 2.887 | 6.887 | 80 | 80 |
| switch-b1 | host1 | 2.887 | 6.887 | 80 | 80 |
| switch-b1 | inter-pair | 2.887 | 6.887 | 80 | 79 |
| switch-b1 | mgmt | 2.887 | 6.887 | 31 | 29 |
| switch-b2 | ether1 | 2.889 | 6.889 | 31 | 31 |
| switch-b2 | ether2 | 2.889 | 6.889 | 8 | 8 |
| switch-b2 | ether3 | 2.889 | 6.889 | 4 | 4 |
| switch-b2 | ether4 | 2.889 | 6.889 | 4 | 4 |
| switch-b2 | host1 | 2.889 | 6.889 | 4 | 4 |
| switch-b2 | inter-pair | 2.889 | 6.889 | 4 | 4 |
| switch-b2 | mgmt | 2.889 | 6.889 | 31 | 31 |

**Reboot switch-b2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.887 | 46.891 | 379 | 330 |
| switch-a1 | ether2 | 6.887 | 46.891 | 105 | 113 |
| switch-a1 | ether3 | 6.887 | 46.891 | 811 | 814 |
| switch-a1 | ether4 | 6.887 | 46.891 | 816 | 809 |
| switch-a1 | host2 | 6.887 | 46.891 | 816 | 809 |
| switch-a1 | inter-pair | 6.887 | 46.891 | 811 | 814 |
| switch-a1 | lo | 6.887 | 46.891 | 1 | 1 |
| switch-a1 | mgmt | 6.887 | 46.891 | 381 | 328 |
| switch-a2 | ether1 | 6.887 | 46.891 | 377 | 338 |
| switch-a2 | ether2 | 6.887 | 46.891 | 113 | 105 |
| switch-a2 | ether3 | 6.887 | 46.891 | 34 | 42 |
| switch-a2 | ether4 | 6.887 | 46.891 | 54 | 39 |
| switch-a2 | host2 | 6.887 | 46.891 | 54 | 39 |
| switch-a2 | inter-pair | 6.887 | 46.891 | 34 | 42 |
| switch-a2 | lo | 6.887 | 46.891 | 1 | 1 |
| switch-a2 | mgmt | 6.887 | 46.891 | 379 | 337 |
| switch-b1 | ether1 | 6.887 | 46.892 | 376 | 327 |
| switch-b1 | ether2 | 6.887 | 46.892 | 77 | 90 |
| switch-b1 | ether3 | 6.887 | 46.892 | 814 | 812 |
| switch-b1 | ether4 | 6.887 | 46.892 | 818 | 809 |
| switch-b1 | bridge | 6.887 | 46.892 | 4 | 0 |
| switch-b1 | host1 | 6.887 | 46.892 | 818 | 809 |
| switch-b1 | inter-pair | 6.887 | 46.892 | 814 | 812 |
| switch-b1 | lo | 6.887 | 46.892 | 1 | 1 |
| switch-b1 | mgmt | 6.887 | 46.892 | 377 | 325 |
| switch-b2 | ether1 | 6.889 | 47.213 | 363 | 299 |
| switch-b2 | ether2 | 6.889 | 47.213 | 83 | 73 |
| switch-b2 | ether3 | 6.889 | 47.213 | 37 | 27 |
| switch-b2 | ether4 | 6.889 | 47.213 | 37 | 25 |
| switch-b2 | bridge | 6.889 | 47.213 | 2 | 0 |
| switch-b2 | host1 | 6.889 | 47.213 | 37 | 25 |
| switch-b2 | inter-pair | 6.889 | 47.213 | 37 | 27 |
| switch-b2 | lo | 6.889 | 47.213 | 2 | 2 |
| switch-b2 | mgmt | 6.889 | 47.213 | 339 | 282 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 46.891 | 49.891 | 24 | 19 |
| switch-a1 | ether2 | 46.891 | 49.891 | 10 | 6 |
| switch-a1 | ether3 | 46.891 | 49.891 | 59 | 63 |
| switch-a1 | ether4 | 46.891 | 49.891 | 63 | 59 |
| switch-a1 | host2 | 46.891 | 49.891 | 63 | 59 |
| switch-a1 | inter-pair | 46.891 | 49.891 | 59 | 63 |
| switch-a1 | mgmt | 46.891 | 49.891 | 24 | 19 |
| switch-a2 | ether1 | 46.891 | 49.891 | 23 | 22 |
| switch-a2 | ether2 | 46.891 | 49.891 | 6 | 10 |
| switch-a2 | ether3 | 46.891 | 49.891 | 3 | 3 |
| switch-a2 | ether4 | 46.891 | 49.891 | 2 | 3 |
| switch-a2 | host2 | 46.891 | 49.891 | 2 | 3 |
| switch-a2 | inter-pair | 46.891 | 49.891 | 3 | 3 |
| switch-a2 | mgmt | 46.891 | 49.891 | 23 | 22 |
| switch-b1 | ether1 | 46.892 | 49.892 | 22 | 20 |
| switch-b1 | ether2 | 46.892 | 49.892 | 13 | 8 |
| switch-b1 | ether3 | 46.892 | 49.892 | 65 | 60 |
| switch-b1 | ether4 | 46.892 | 49.892 | 65 | 61 |
| switch-b1 | host1 | 46.892 | 49.892 | 65 | 61 |
| switch-b1 | inter-pair | 46.892 | 49.892 | 65 | 60 |
| switch-b1 | lo | 46.892 | 49.892 | 1 | 1 |
| switch-b1 | mgmt | 46.892 | 49.892 | 24 | 22 |
| switch-b2 | ether1 | 47.213 | 50.213 | 29 | 21 |
| switch-b2 | ether2 | 47.213 | 50.213 | 8 | 13 |
| switch-b2 | ether3 | 47.213 | 50.213 | 3 | 3 |
| switch-b2 | ether4 | 47.213 | 50.213 | 3 | 3 |
| switch-b2 | host1 | 47.213 | 50.213 | 3 | 3 |
| switch-b2 | inter-pair | 47.213 | 50.213 | 3 | 3 |
| switch-b2 | mgmt | 47.213 | 50.213 | 29 | 21 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 51 samples, 0 unreachable, longest interval 1.00106 s.
- host2 · 51 samples, 0 unreachable, longest interval 1.00041 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.112 | 2.888 | 61 | 65 |
| host1 | eth2 | -0.112 | 2.888 | 3 | 3 |
| host2 | eth1 | -0.112 | 2.888 | 61 | 65 |
| host2 | eth2 | -0.112 | 2.888 | 3 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.888 | 6.889 | 80 | 80 |
| host1 | eth2 | 2.888 | 6.889 | 4 | 3 |
| host2 | eth1 | 2.888 | 6.889 | 80 | 80 |
| host2 | eth2 | 2.888 | 6.889 | 4 | 4 |

**Reboot switch-b2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.889 | 46.895 | 808 | 817 |
| host1 | eth2 | 6.889 | 46.895 | 31 | 42 |
| host2 | eth1 | 6.889 | 46.893 | 808 | 815 |
| host2 | eth2 | 6.889 | 46.893 | 38 | 53 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 46.895 | 49.895 | 61 | 66 |
| host1 | eth2 | 46.895 | 49.895 | 3 | 3 |
| host2 | eth1 | 46.893 | 49.894 | 61 | 65 |
| host2 | eth2 | 46.893 | 49.894 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.968 | test | reboot-b-secondary started in lab two-pair |
| -1.390 | state | lab state before the test, try 1: pass |
| -1.360 | switch-a1 log | script,info networka reboot-b-secondary start |
| -1.328 | switch-a2 log | script,info networka reboot-b-secondary start |
| -1.287 | switch-b1 log | script,info networka reboot-b-secondary start |
| -1.263 | switch-b2 log | script,info networka reboot-b-secondary start |
| -1.260 | switch log | marker 'networka reboot-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.114 | state | check before the steps: pass |
| -0.114 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.114 | state | All four switches run with spanning tree off. pass |
| -0.114 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.114 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.114 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.114 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.114 | state | watching host bonds on host1, host2 |
| -0.114 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.113 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.113 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.112 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:cb:d8:03 |
| -0.112 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:cb:d8:03 |
| -0.112 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:5b:3c:03 |
| -0.112 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:5b:3c:03 |
| -0.112 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.830 | quiet window | clean |
| 3.830 | step | Baseline |
| 7.830 | step | Reboot switch-b2 |
| 7.901 | reboot | dispatching the reboot to switch-b2 |
| 7.945 | switch-b1 log | bridge,warning "bridge" peer rebooted |
| 7.946 | switch-b1 log | bridge,warning "bridge" peer link down |
| 7.946 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 7.947 | switch-b2 log | bridge,warning "bridge" peer link down |
| 7.948 | reboot | switch-b2 command returned: accepted |
| 8.888 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.890 | switch-b2 MLAG | unreachable: Device did not acknowledge the command |
| 10.890 | host1 eth2 | eligible yes → no |
| 13.890 | host1 eth2 | aggregator 2 → 1, partner system 52:54:00:cb:d8:03 → 00:00:00:00:00:00 |
| 19.902 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.890 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.891 | host1 eth2 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:cb:d8:03 |
| 24.144 | switch-b2 log | interface,info lo link up |
| 24.144 | switch-b2 log | interface,info mgmt link up |
| 24.144 | switch-b2 log | interface,info inter-pair link up |
| 24.144 | switch-b2 log | interface,info host1 link up |
| 24.190 | switch-b2 log | script,error collector logging could not find the active management route |
| 25.448 | recovery | full lab state after reboot of switch-b2: fail |
| 25.892 | host1 eth2 | eligible no → yes |
| 31.622 | recovery | full lab state after reboot of switch-b2: pass |
| 47.623 | step | Reboot recovery |
| 50.623 | state | MLAG-state sampling stopped |
| 50.623 | state | host-bond sampling stopped |
| 50.624 | steps | last step ended |
| 52.373 | state | check after the steps: pass |
| 52.373 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 52.373 | state | All four switches run with spanning tree off. pass |
| 52.373 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 52.373 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 52.373 | state | Both cables of every host are eligible in its LACP bond. pass |
| 52.373 | streams | measurement ended; captures wait for final replies |
| 52.884 | stopped | captures and streams stopped |
| 52.905 | switch-a1 log | script,info networka reboot-b-secondary end |
| 52.928 | switch-a2 log | script,info networka reboot-b-secondary end |
| 52.952 | switch-b1 log | script,info networka reboot-b-secondary end |
| 52.994 | switch-b2 log | script,info networka reboot-b-secondary end |
| 52.997 | switch log | marker 'networka reboot-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
