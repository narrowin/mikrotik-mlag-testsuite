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

- Uptime before dispatch was 219 s. The switch reported 5 s at +7.23451 s.
- Full lab state was pass at +20.7244 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 48 samples, 0 unreachable, longest interval 1.00011 s.
- switch-a2 · 48 samples, 0 unreachable, longest interval 1.00022 s.
- switch-b1 · 48 samples, 0 unreachable, longest interval 1.00077 s.
- switch-b2 · 44 samples, 2 unreachable, longest interval 5.00715 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b2**: first state other than connected: switch-b2 connecting at 7.889 s; first unreachable sample: switch-b2 at 8.889 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b2 connected, switch-b1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.112 | 2.888 | 24 | 23 |
| switch-a1 | ether2 | -0.112 | 2.888 | 13 | 8 |
| switch-a1 | ether3 | -0.112 | 2.888 | 59 | 55 |
| switch-a1 | ether4 | -0.112 | 2.888 | 59 | 55 |
| switch-a1 | host2 | -0.112 | 2.888 | 59 | 55 |
| switch-a1 | inter-pair | -0.112 | 2.888 | 59 | 55 |
| switch-a1 | lo | -0.112 | 2.888 | 1 | 1 |
| switch-a1 | mgmt | -0.112 | 2.888 | 25 | 24 |
| switch-a2 | ether1 | -0.112 | 2.889 | 25 | 20 |
| switch-a2 | ether2 | -0.112 | 2.889 | 8 | 13 |
| switch-a2 | ether3 | -0.112 | 2.889 | 3 | 2 |
| switch-a2 | ether4 | -0.112 | 2.889 | 3 | 2 |
| switch-a2 | host2 | -0.112 | 2.889 | 3 | 2 |
| switch-a2 | inter-pair | -0.112 | 2.889 | 3 | 2 |
| switch-a2 | mgmt | -0.112 | 2.889 | 24 | 19 |
| switch-b1 | ether1 | -0.111 | 2.889 | 39 | 32 |
| switch-b1 | ether2 | -0.111 | 2.889 | 12 | 8 |
| switch-b1 | ether3 | -0.111 | 2.889 | 44 | 50 |
| switch-b1 | ether4 | -0.111 | 2.889 | 48 | 45 |
| switch-b1 | host1 | -0.111 | 2.889 | 48 | 45 |
| switch-b1 | inter-pair | -0.111 | 2.889 | 44 | 50 |
| switch-b1 | mgmt | -0.111 | 2.889 | 39 | 32 |
| switch-b2 | ether1 | -0.111 | 2.889 | 24 | 22 |
| switch-b2 | ether2 | -0.111 | 2.889 | 6 | 10 |
| switch-b2 | ether3 | -0.111 | 2.889 | 3 | 3 |
| switch-b2 | ether4 | -0.111 | 2.889 | 2 | 3 |
| switch-b2 | host1 | -0.111 | 2.889 | 2 | 3 |
| switch-b2 | inter-pair | -0.111 | 2.889 | 3 | 3 |
| switch-b2 | mgmt | -0.111 | 2.889 | 23 | 21 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.888 | 6.889 | 31 | 29 |
| switch-a1 | ether2 | 2.888 | 6.889 | 10 | 10 |
| switch-a1 | ether3 | 2.888 | 6.889 | 82 | 82 |
| switch-a1 | ether4 | 2.888 | 6.889 | 82 | 81 |
| switch-a1 | host2 | 2.888 | 6.889 | 82 | 81 |
| switch-a1 | inter-pair | 2.888 | 6.889 | 82 | 82 |
| switch-a1 | mgmt | 2.888 | 6.889 | 31 | 29 |
| switch-a2 | ether1 | 2.889 | 6.889 | 29 | 27 |
| switch-a2 | ether2 | 2.889 | 6.889 | 10 | 10 |
| switch-a2 | ether3 | 2.889 | 6.889 | 3 | 4 |
| switch-a2 | ether4 | 2.889 | 6.889 | 3 | 4 |
| switch-a2 | host2 | 2.889 | 6.889 | 3 | 4 |
| switch-a2 | inter-pair | 2.889 | 6.889 | 3 | 4 |
| switch-a2 | mgmt | 2.889 | 6.889 | 29 | 27 |
| switch-b1 | ether1 | 2.889 | 6.889 | 32 | 29 |
| switch-b1 | ether2 | 2.889 | 6.889 | 10 | 10 |
| switch-b1 | ether3 | 2.889 | 6.889 | 80 | 79 |
| switch-b1 | ether4 | 2.889 | 6.889 | 80 | 80 |
| switch-b1 | host1 | 2.889 | 6.889 | 80 | 80 |
| switch-b1 | inter-pair | 2.889 | 6.889 | 80 | 79 |
| switch-b1 | mgmt | 2.889 | 6.889 | 32 | 29 |
| switch-b2 | ether1 | 2.889 | 6.889 | 29 | 29 |
| switch-b2 | ether2 | 2.889 | 6.889 | 10 | 10 |
| switch-b2 | ether3 | 2.889 | 6.889 | 3 | 3 |
| switch-b2 | ether4 | 2.889 | 6.889 | 4 | 4 |
| switch-b2 | host1 | 2.889 | 6.889 | 4 | 4 |
| switch-b2 | inter-pair | 2.889 | 6.889 | 3 | 3 |
| switch-b2 | mgmt | 2.889 | 6.889 | 29 | 29 |

**Reboot switch-b2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.889 | 43.892 | 370 | 319 |
| switch-a1 | ether2 | 6.889 | 43.892 | 97 | 101 |
| switch-a1 | ether3 | 6.889 | 43.892 | 749 | 749 |
| switch-a1 | ether4 | 6.889 | 43.892 | 753 | 746 |
| switch-a1 | host2 | 6.889 | 43.892 | 753 | 746 |
| switch-a1 | inter-pair | 6.889 | 43.892 | 749 | 749 |
| switch-a1 | lo | 6.889 | 43.892 | 1 | 1 |
| switch-a1 | mgmt | 6.889 | 43.892 | 372 | 317 |
| switch-a2 | ether1 | 6.889 | 43.892 | 369 | 323 |
| switch-a2 | ether2 | 6.889 | 43.892 | 101 | 97 |
| switch-a2 | ether3 | 6.889 | 43.892 | 40 | 49 |
| switch-a2 | ether4 | 6.889 | 43.892 | 47 | 36 |
| switch-a2 | host2 | 6.889 | 43.892 | 47 | 36 |
| switch-a2 | inter-pair | 6.889 | 43.892 | 40 | 49 |
| switch-a2 | lo | 6.889 | 43.892 | 1 | 1 |
| switch-a2 | mgmt | 6.889 | 43.892 | 371 | 321 |
| switch-b1 | ether1 | 6.889 | 43.893 | 370 | 318 |
| switch-b1 | ether2 | 6.889 | 43.893 | 72 | 89 |
| switch-b1 | ether3 | 6.889 | 43.893 | 752 | 751 |
| switch-b1 | ether4 | 6.889 | 43.893 | 756 | 748 |
| switch-b1 | bridge | 6.889 | 43.893 | 4 | 0 |
| switch-b1 | host1 | 6.889 | 43.893 | 756 | 748 |
| switch-b1 | inter-pair | 6.889 | 43.893 | 752 | 751 |
| switch-b1 | lo | 6.889 | 43.893 | 1 | 1 |
| switch-b1 | mgmt | 6.889 | 43.893 | 371 | 315 |
| switch-b2 | ether1 | 6.889 | 43.899 | 431 | 354 |
| switch-b2 | ether2 | 6.889 | 43.899 | 87 | 70 |
| switch-b2 | ether3 | 6.889 | 43.899 | 43 | 33 |
| switch-b2 | ether4 | 6.889 | 43.899 | 44 | 29 |
| switch-b2 | bridge | 6.889 | 43.899 | 9 | 0 |
| switch-b2 | host1 | 6.889 | 43.899 | 49 | 30 |
| switch-b2 | inter-pair | 6.889 | 43.899 | 49 | 33 |
| switch-b2 | lo | 6.889 | 43.899 | 2 | 2 |
| switch-b2 | mgmt | 6.889 | 43.899 | 404 | 335 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 43.892 | 46.892 | 24 | 21 |
| switch-a1 | ether2 | 43.892 | 46.892 | 8 | 8 |
| switch-a1 | ether3 | 43.892 | 46.892 | 60 | 61 |
| switch-a1 | ether4 | 43.892 | 46.892 | 60 | 61 |
| switch-a1 | host2 | 43.892 | 46.892 | 60 | 61 |
| switch-a1 | inter-pair | 43.892 | 46.892 | 60 | 61 |
| switch-a1 | mgmt | 43.892 | 46.892 | 24 | 21 |
| switch-a2 | ether1 | 43.892 | 46.893 | 23 | 23 |
| switch-a2 | ether2 | 43.892 | 46.893 | 8 | 8 |
| switch-a2 | ether3 | 43.892 | 46.893 | 3 | 3 |
| switch-a2 | ether4 | 43.892 | 46.893 | 3 | 3 |
| switch-a2 | host2 | 43.892 | 46.893 | 3 | 3 |
| switch-a2 | inter-pair | 43.892 | 46.893 | 3 | 3 |
| switch-a2 | mgmt | 43.892 | 46.893 | 23 | 23 |
| switch-b1 | ether1 | 43.893 | 46.894 | 23 | 23 |
| switch-b1 | ether2 | 43.893 | 46.894 | 6 | 6 |
| switch-b1 | ether3 | 43.893 | 46.894 | 60 | 61 |
| switch-b1 | ether4 | 43.893 | 46.894 | 60 | 60 |
| switch-b1 | host1 | 43.893 | 46.894 | 60 | 60 |
| switch-b1 | inter-pair | 43.893 | 46.894 | 60 | 61 |
| switch-b1 | mgmt | 43.893 | 46.894 | 23 | 23 |
| switch-b2 | ether1 | 43.899 | 46.899 | 23 | 23 |
| switch-b2 | ether2 | 43.899 | 46.899 | 6 | 6 |
| switch-b2 | ether3 | 43.899 | 46.899 | 3 | 3 |
| switch-b2 | ether4 | 43.899 | 46.899 | 3 | 3 |
| switch-b2 | host1 | 43.899 | 46.899 | 3 | 3 |
| switch-b2 | inter-pair | 43.899 | 46.899 | 3 | 3 |
| switch-b2 | mgmt | 43.899 | 46.899 | 23 | 23 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 48 samples, 0 unreachable, longest interval 1.00145 s.
- host2 · 48 samples, 0 unreachable, longest interval 1.00081 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.111 | 2.890 | 61 | 60 |
| host1 | eth2 | -0.111 | 2.890 | 3 | 3 |
| host2 | eth1 | -0.111 | 2.890 | 61 | 61 |
| host2 | eth2 | -0.111 | 2.890 | 3 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.890 | 6.891 | 80 | 80 |
| host1 | eth2 | 2.890 | 6.891 | 4 | 3 |
| host2 | eth1 | 2.890 | 6.890 | 80 | 79 |
| host2 | eth2 | 2.890 | 6.890 | 4 | 4 |

**Reboot switch-b2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.891 | 43.897 | 747 | 756 |
| host1 | eth2 | 6.891 | 43.897 | 37 | 50 |
| host2 | eth1 | 6.890 | 43.895 | 747 | 755 |
| host2 | eth2 | 6.890 | 43.895 | 35 | 46 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 43.897 | 46.898 | 61 | 60 |
| host1 | eth2 | 43.897 | 46.898 | 3 | 2 |
| host2 | eth1 | 43.895 | 46.895 | 61 | 61 |
| host2 | eth2 | 43.895 | 46.895 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.978 | test | reboot-b-secondary started in lab two-pair |
| -1.427 | state | lab state before the test, try 1: pass |
| -1.398 | switch-a1 log | script,info networka reboot-b-secondary start |
| -1.356 | switch-a2 log | script,info networka reboot-b-secondary start |
| -1.316 | switch-b1 log | script,info networka reboot-b-secondary start |
| -1.288 | switch-b2 log | script,info networka reboot-b-secondary start |
| -1.287 | switch log | marker 'networka reboot-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.112 | state | check before the steps: pass |
| -0.112 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.112 | state | All four switches run with spanning tree off. pass |
| -0.112 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.112 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.112 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.112 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.112 | state | watching host bonds on host1, host2 |
| -0.112 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.112 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.111 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.111 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.111 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:84:4e:03 |
| -0.111 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:84:4e:03 |
| -0.111 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:df:97:03 |
| -0.111 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:df:97:03 |
| -0.057 | capture | started at host1:bond0 |
| -0.057 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.797 | quiet window | clean |
| 3.797 | step | Baseline |
| 7.797 | step | Reboot switch-b2 |
| 7.885 | reboot | dispatching the reboot to switch-b2 |
| 7.889 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 7.916 | switch-b1 log | bridge,warning "bridge" peer rebooted |
| 7.916 | switch-b1 log | bridge,warning "bridge" peer link down |
| 7.917 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 7.917 | reboot | switch-b2 command returned: accepted |
| 7.919 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.889 | switch-b2 MLAG | unreachable: Device did not acknowledge the command |
| 8.890 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 10.891 | host1 eth2 | eligible yes → no |
| 13.892 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:df:97:03 → 00:00:00:00:00:00 |
| 14.892 | host1 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:e3:57:03 |
| 14.897 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.316 | recovery | full lab state after reboot of switch-b2: fail |
| 19.030 | switch-b2 log | bridge,warning "bridge" peer link down |
| 22.473 | recovery | full lab state after reboot of switch-b2: fail |
| 22.928 | switch-b2 log | interface,info inter-pair link down |
| 22.928 | switch-b2 log | interface,info inter-pair link up |
| 22.932 | switch-b2 log | interface,info host1 link down |
| 22.932 | switch-b2 log | interface,info host1 link up |
| 23.891 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.893 | host1 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:e3:57:03 → 52:54:00:df:97:03 |
| 23.897 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 28.609 | recovery | full lab state after reboot of switch-b2: pass |
| 44.609 | step | Reboot recovery |
| 47.610 | state | MLAG-state sampling stopped |
| 47.610 | state | host-bond sampling stopped |
| 47.610 | steps | last step ended |
| 49.357 | state | check after the steps: pass |
| 49.357 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 49.357 | state | All four switches run with spanning tree off. pass |
| 49.357 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 49.357 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 49.357 | state | Both cables of every host are eligible in its LACP bond. pass |
| 49.357 | streams | measurement ended; captures wait for final replies |
| 49.866 | stopped | captures and streams stopped |
| 49.897 | switch-a1 log | script,info networka reboot-b-secondary end |
| 49.932 | switch-a2 log | script,info networka reboot-b-secondary end |
| 49.962 | switch-b1 log | script,info networka reboot-b-secondary end |
| 49.994 | switch-b2 log | script,info networka reboot-b-secondary end |
| 49.996 | switch log | marker 'networka reboot-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
