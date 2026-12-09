# PASS — reboot-a-secondary

Reboot switch-a2 in its checked MLAG secondary role of pair A and measure both directions between the hosts.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a2 | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a2 | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch-a2

Reboot switch-a2 · pass

- Uptime before dispatch was 115 s. The switch reported 4 s at +7.1826 s.
- Full lab state was pass at +20.7216 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 48 samples, 0 unreachable, longest interval 1.00012 s.
- switch-a2 · 44 samples, 2 unreachable, longest interval 5.00753 s.
- switch-b1 · 48 samples, 0 unreachable, longest interval 1.00013 s.
- switch-b2 · 48 samples, 0 unreachable, longest interval 1.00278 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2**: first state other than connected: switch-a1 connecting at 8.888 s; first unreachable sample: switch-a2 at 8.889 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-b1 connected, switch-a2 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.113 | 2.887 | 23 | 19 |
| switch-a1 | ether2 | -0.113 | 2.887 | 11 | 10 |
| switch-a1 | ether3 | -0.113 | 2.887 | 51 | 56 |
| switch-a1 | ether4 | -0.113 | 2.887 | 54 | 52 |
| switch-a1 | host2 | -0.113 | 2.887 | 54 | 52 |
| switch-a1 | inter-pair | -0.113 | 2.887 | 51 | 56 |
| switch-a1 | mgmt | -0.113 | 2.887 | 23 | 19 |
| switch-a2 | ether1 | -0.113 | 2.887 | 22 | 19 |
| switch-a2 | ether2 | -0.113 | 2.887 | 10 | 11 |
| switch-a2 | ether3 | -0.113 | 2.887 | 8 | 2 |
| switch-a2 | ether4 | -0.113 | 2.887 | 8 | 3 |
| switch-a2 | host2 | -0.113 | 2.887 | 8 | 3 |
| switch-a2 | inter-pair | -0.113 | 2.887 | 8 | 2 |
| switch-a2 | lo | -0.113 | 2.887 | 1 | 1 |
| switch-a2 | mgmt | -0.113 | 2.887 | 23 | 20 |
| switch-b1 | ether1 | -0.113 | 2.888 | 25 | 22 |
| switch-b1 | ether2 | -0.113 | 2.888 | 11 | 10 |
| switch-b1 | ether3 | -0.113 | 2.888 | 63 | 60 |
| switch-b1 | ether4 | -0.113 | 2.888 | 64 | 59 |
| switch-b1 | host1 | -0.113 | 2.888 | 64 | 59 |
| switch-b1 | inter-pair | -0.113 | 2.888 | 63 | 60 |
| switch-b1 | lo | -0.113 | 2.888 | 1 | 1 |
| switch-b1 | mgmt | -0.113 | 2.888 | 26 | 23 |
| switch-b2 | ether1 | -0.111 | 2.892 | 24 | 19 |
| switch-b2 | ether2 | -0.111 | 2.892 | 10 | 11 |
| switch-b2 | ether3 | -0.111 | 2.892 | 2 | 8 |
| switch-b2 | ether4 | -0.111 | 2.892 | 6 | 3 |
| switch-b2 | host1 | -0.111 | 2.892 | 6 | 3 |
| switch-b2 | inter-pair | -0.111 | 2.892 | 2 | 8 |
| switch-b2 | mgmt | -0.111 | 2.892 | 23 | 18 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.887 | 6.887 | 30 | 27 |
| switch-a1 | ether2 | 2.887 | 6.887 | 11 | 13 |
| switch-a1 | ether3 | 2.887 | 6.887 | 80 | 81 |
| switch-a1 | ether4 | 2.887 | 6.887 | 81 | 80 |
| switch-a1 | host2 | 2.887 | 6.887 | 81 | 80 |
| switch-a1 | inter-pair | 2.887 | 6.887 | 80 | 81 |
| switch-a1 | mgmt | 2.887 | 6.887 | 30 | 27 |
| switch-a2 | ether1 | 2.887 | 6.888 | 30 | 29 |
| switch-a2 | ether2 | 2.887 | 6.888 | 13 | 11 |
| switch-a2 | ether3 | 2.887 | 6.888 | 3 | 8 |
| switch-a2 | ether4 | 2.887 | 6.888 | 6 | 4 |
| switch-a2 | host2 | 2.887 | 6.888 | 6 | 4 |
| switch-a2 | inter-pair | 2.887 | 6.888 | 3 | 8 |
| switch-a2 | mgmt | 2.887 | 6.888 | 30 | 29 |
| switch-b1 | ether1 | 2.888 | 6.888 | 31 | 29 |
| switch-b1 | ether2 | 2.888 | 6.888 | 11 | 14 |
| switch-b1 | ether3 | 2.888 | 6.888 | 81 | 79 |
| switch-b1 | ether4 | 2.888 | 6.888 | 80 | 81 |
| switch-b1 | host1 | 2.888 | 6.888 | 80 | 81 |
| switch-b1 | inter-pair | 2.888 | 6.888 | 81 | 79 |
| switch-b1 | mgmt | 2.888 | 6.888 | 31 | 29 |
| switch-b2 | ether1 | 2.892 | 6.893 | 32 | 32 |
| switch-b2 | ether2 | 2.892 | 6.893 | 14 | 11 |
| switch-b2 | ether3 | 2.892 | 6.893 | 8 | 3 |
| switch-b2 | ether4 | 2.892 | 6.893 | 9 | 4 |
| switch-b2 | host1 | 2.892 | 6.893 | 9 | 4 |
| switch-b2 | inter-pair | 2.892 | 6.893 | 8 | 3 |
| switch-b2 | lo | 2.892 | 6.893 | 1 | 1 |
| switch-b2 | mgmt | 2.892 | 6.893 | 34 | 34 |

**Reboot switch-a2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.887 | 43.891 | 381 | 332 |
| switch-a1 | ether2 | 6.887 | 43.891 | 70 | 80 |
| switch-a1 | ether3 | 6.887 | 43.891 | 753 | 750 |
| switch-a1 | ether4 | 6.887 | 43.891 | 757 | 747 |
| switch-a1 | bridge | 6.887 | 43.891 | 4 | 0 |
| switch-a1 | host2 | 6.887 | 43.891 | 757 | 747 |
| switch-a1 | inter-pair | 6.887 | 43.891 | 753 | 750 |
| switch-a1 | lo | 6.887 | 43.891 | 1 | 1 |
| switch-a1 | mgmt | 6.887 | 43.891 | 382 | 329 |
| switch-a2 | ether1 | 6.888 | 43.899 | 428 | 349 |
| switch-a2 | ether2 | 6.888 | 43.899 | 77 | 65 |
| switch-a2 | ether3 | 6.888 | 43.899 | 44 | 32 |
| switch-a2 | ether4 | 6.888 | 43.899 | 44 | 31 |
| switch-a2 | bridge | 6.888 | 43.899 | 11 | 0 |
| switch-a2 | host2 | 6.888 | 43.899 | 44 | 31 |
| switch-a2 | inter-pair | 6.888 | 43.899 | 44 | 32 |
| switch-a2 | lo | 6.888 | 43.899 | 2 | 2 |
| switch-a2 | mgmt | 6.888 | 43.899 | 403 | 333 |
| switch-b1 | ether1 | 6.888 | 43.891 | 381 | 333 |
| switch-b1 | ether2 | 6.888 | 43.891 | 98 | 106 |
| switch-b1 | ether3 | 6.888 | 43.891 | 751 | 753 |
| switch-b1 | ether4 | 6.888 | 43.891 | 754 | 748 |
| switch-b1 | host1 | 6.888 | 43.891 | 754 | 748 |
| switch-b1 | inter-pair | 6.888 | 43.891 | 751 | 753 |
| switch-b1 | lo | 6.888 | 43.891 | 1 | 1 |
| switch-b1 | mgmt | 6.888 | 43.891 | 383 | 331 |
| switch-b2 | ether1 | 6.893 | 43.898 | 379 | 326 |
| switch-b2 | ether2 | 6.893 | 43.898 | 106 | 98 |
| switch-b2 | ether3 | 6.893 | 43.898 | 38 | 49 |
| switch-b2 | ether4 | 6.893 | 43.898 | 51 | 36 |
| switch-b2 | host1 | 6.893 | 43.898 | 51 | 36 |
| switch-b2 | inter-pair | 6.893 | 43.898 | 38 | 49 |
| switch-b2 | lo | 6.893 | 43.898 | 1 | 1 |
| switch-b2 | mgmt | 6.893 | 43.898 | 381 | 324 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 43.891 | 46.891 | 24 | 21 |
| switch-a1 | ether2 | 43.891 | 46.891 | 6 | 11 |
| switch-a1 | ether3 | 43.891 | 46.891 | 60 | 61 |
| switch-a1 | ether4 | 43.891 | 46.891 | 60 | 61 |
| switch-a1 | host2 | 43.891 | 46.891 | 60 | 61 |
| switch-a1 | inter-pair | 43.891 | 46.891 | 60 | 61 |
| switch-a1 | mgmt | 43.891 | 46.891 | 24 | 21 |
| switch-a2 | ether1 | 43.899 | 46.899 | 23 | 23 |
| switch-a2 | ether2 | 43.899 | 46.899 | 6 | 6 |
| switch-a2 | ether3 | 43.899 | 46.899 | 2 | 3 |
| switch-a2 | ether4 | 43.899 | 46.899 | 2 | 3 |
| switch-a2 | host2 | 43.899 | 46.899 | 2 | 3 |
| switch-a2 | inter-pair | 43.899 | 46.899 | 2 | 3 |
| switch-a2 | mgmt | 43.899 | 46.899 | 23 | 23 |
| switch-b1 | ether1 | 43.891 | 46.891 | 24 | 21 |
| switch-b1 | ether2 | 43.891 | 46.891 | 6 | 6 |
| switch-b1 | ether3 | 43.891 | 46.891 | 61 | 61 |
| switch-b1 | ether4 | 43.891 | 46.891 | 61 | 60 |
| switch-b1 | host1 | 43.891 | 46.891 | 61 | 60 |
| switch-b1 | inter-pair | 43.891 | 46.891 | 61 | 61 |
| switch-b1 | mgmt | 43.891 | 46.891 | 24 | 21 |
| switch-b2 | ether1 | 43.898 | 46.898 | 24 | 23 |
| switch-b2 | ether2 | 43.898 | 46.898 | 6 | 6 |
| switch-b2 | ether3 | 43.898 | 46.898 | 2 | 3 |
| switch-b2 | ether4 | 43.898 | 46.898 | 2 | 2 |
| switch-b2 | host1 | 43.898 | 46.898 | 2 | 2 |
| switch-b2 | inter-pair | 43.898 | 46.898 | 2 | 3 |
| switch-b2 | mgmt | 43.898 | 46.898 | 24 | 23 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 48 samples, 0 unreachable, longest interval 1.00034 s.
- host2 · 48 samples, 0 unreachable, longest interval 1.00089 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.112 | 2.889 | 61 | 67 |
| host1 | eth2 | -0.112 | 2.889 | 3 | 6 |
| host2 | eth1 | -0.109 | 2.892 | 62 | 65 |
| host2 | eth2 | -0.109 | 2.892 | 3 | 8 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.889 | 6.889 | 81 | 79 |
| host1 | eth2 | 2.889 | 6.889 | 4 | 9 |
| host2 | eth1 | 2.892 | 6.892 | 80 | 81 |
| host2 | eth2 | 2.892 | 6.892 | 4 | 6 |

**Reboot switch-a2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.889 | 43.893 | 748 | 755 |
| host1 | eth2 | 6.889 | 43.893 | 36 | 51 |
| host2 | eth1 | 6.892 | 43.896 | 748 | 756 |
| host2 | eth2 | 6.892 | 43.896 | 37 | 49 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 43.893 | 46.893 | 61 | 60 |
| host1 | eth2 | 43.893 | 46.893 | 3 | 3 |
| host2 | eth1 | 43.896 | 46.897 | 61 | 61 |
| host2 | eth2 | 43.896 | 46.897 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.970 | test | reboot-a-secondary started in lab two-pair |
| -1.414 | state | lab state before the test, try 1: pass |
| -1.382 | switch-a1 log | script,info networka reboot-a-secondary start |
| -1.348 | switch-a2 log | script,info networka reboot-a-secondary start |
| -1.300 | switch-b1 log | script,info networka reboot-a-secondary start |
| -1.262 | switch-b2 log | script,info networka reboot-a-secondary start |
| -1.253 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.114 | state | check before the steps: pass |
| -0.114 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.114 | state | All four switches run with spanning tree off. pass |
| -0.114 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.114 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.114 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.114 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.114 | state | watching host bonds on host1, host2 |
| -0.113 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.113 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.113 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.112 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:41:a4:03 |
| -0.112 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:41:a4:03 |
| -0.111 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.109 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:00:61:03 |
| -0.109 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:00:61:03 |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.851 | quiet window | clean |
| 3.851 | step | Baseline |
| 7.852 | step | Reboot switch-a2 |
| 7.938 | reboot | dispatching the reboot to switch-a2 |
| 7.974 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 7.974 | switch-a1 log | bridge,warning "bridge" peer link down |
| 7.975 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 7.976 | switch-a2 log | bridge,warning "bridge" peer link down |
| 7.981 | reboot | switch-a2 command returned: accepted |
| 8.888 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.889 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 10.893 | host2 eth2 | eligible yes → no |
| 13.894 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:00:61:03 → 52:54:00:dc:f0:03 |
| 14.636 | switch-a2 log | interface,info lo link up |
| 14.636 | switch-a2 log | interface,info mgmt link up |
| 14.636 | switch-a2 log | interface,info inter-pair link up |
| 14.636 | switch-a2 log | interface,info host2 link up |
| 14.896 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.335 | recovery | full lab state after reboot of switch-a2: fail |
| 19.351 | switch-a2 log | bridge,warning "bridge" peer link down |
| 22.498 | recovery | full lab state after reboot of switch-a2: fail |
| 22.978 | switch-a2 log | interface,info inter-pair link down |
| 22.978 | switch-a2 log | interface,info inter-pair link up |
| 22.981 | switch-a2 log | interface,info host2 link down |
| 22.981 | switch-a2 log | interface,info host2 link up |
| 23.889 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.894 | host2 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:dc:f0:03 → 52:54:00:00:61:03 |
| 23.897 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 28.660 | recovery | full lab state after reboot of switch-a2: pass |
| 44.660 | step | Reboot recovery |
| 47.661 | state | MLAG-state sampling stopped |
| 47.661 | state | host-bond sampling stopped |
| 47.661 | steps | last step ended |
| 49.368 | state | check after the steps: pass |
| 49.368 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 49.368 | state | All four switches run with spanning tree off. pass |
| 49.368 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 49.368 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 49.368 | state | Both cables of every host are eligible in its LACP bond. pass |
| 49.368 | streams | measurement ended; captures wait for final replies |
| 49.878 | stopped | captures and streams stopped |
| 49.906 | switch-a1 log | script,info networka reboot-a-secondary end |
| 49.932 | switch-a2 log | script,info networka reboot-a-secondary end |
| 49.964 | switch-b1 log | script,info networka reboot-a-secondary end |
| 49.995 | switch-b2 log | script,info networka reboot-a-secondary end |
| 49.998 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
