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

- Uptime before dispatch was 114 s. The switch reported 4 s at +7.20728 s.
- Full lab state was pass at +20.723 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 48 samples, 0 unreachable, longest interval 1.00011 s.
- switch-a2 · 44 samples, 2 unreachable, longest interval 5.00747 s.
- switch-b1 · 48 samples, 0 unreachable, longest interval 1.00112 s.
- switch-b2 · 48 samples, 0 unreachable, longest interval 1.00099 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2**: first state other than connected: switch-a1 connecting at 8.889 s; first unreachable sample: switch-a2 at 8.889 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b2 connected, switch-b1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.112 | 2.889 | 23 | 21 |
| switch-a1 | ether2 | -0.112 | 2.889 | 11 | 6 |
| switch-a1 | ether3 | -0.112 | 2.889 | 52 | 55 |
| switch-a1 | ether4 | -0.112 | 2.889 | 55 | 52 |
| switch-a1 | host2 | -0.112 | 2.889 | 55 | 52 |
| switch-a1 | inter-pair | -0.112 | 2.889 | 52 | 55 |
| switch-a1 | mgmt | -0.112 | 2.889 | 23 | 21 |
| switch-a2 | ether1 | -0.112 | 2.889 | 24 | 21 |
| switch-a2 | ether2 | -0.112 | 2.889 | 6 | 11 |
| switch-a2 | ether3 | -0.112 | 2.889 | 3 | 3 |
| switch-a2 | ether4 | -0.112 | 2.889 | 2 | 3 |
| switch-a2 | host2 | -0.112 | 2.889 | 2 | 3 |
| switch-a2 | inter-pair | -0.112 | 2.889 | 3 | 3 |
| switch-a2 | mgmt | -0.112 | 2.889 | 23 | 20 |
| switch-b1 | ether1 | -0.110 | 2.890 | 22 | 21 |
| switch-b1 | ether2 | -0.110 | 2.890 | 11 | 6 |
| switch-b1 | ether3 | -0.110 | 2.890 | 64 | 60 |
| switch-b1 | ether4 | -0.110 | 2.890 | 64 | 59 |
| switch-b1 | host1 | -0.110 | 2.890 | 64 | 59 |
| switch-b1 | inter-pair | -0.110 | 2.890 | 64 | 60 |
| switch-b1 | lo | -0.110 | 2.890 | 1 | 1 |
| switch-b1 | mgmt | -0.110 | 2.890 | 23 | 22 |
| switch-b2 | ether1 | -0.111 | 2.890 | 24 | 22 |
| switch-b2 | ether2 | -0.111 | 2.890 | 6 | 11 |
| switch-b2 | ether3 | -0.111 | 2.890 | 3 | 3 |
| switch-b2 | ether4 | -0.111 | 2.890 | 2 | 3 |
| switch-b2 | host1 | -0.111 | 2.890 | 2 | 3 |
| switch-b2 | inter-pair | -0.111 | 2.890 | 3 | 3 |
| switch-b2 | mgmt | -0.111 | 2.890 | 23 | 20 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.889 | 6.889 | 32 | 29 |
| switch-a1 | ether2 | 2.889 | 6.889 | 11 | 17 |
| switch-a1 | ether3 | 2.889 | 6.889 | 81 | 83 |
| switch-a1 | ether4 | 2.889 | 6.889 | 82 | 81 |
| switch-a1 | host2 | 2.889 | 6.889 | 82 | 81 |
| switch-a1 | inter-pair | 2.889 | 6.889 | 81 | 83 |
| switch-a1 | mgmt | 2.889 | 6.889 | 32 | 29 |
| switch-a2 | ether1 | 2.889 | 6.889 | 31 | 30 |
| switch-a2 | ether2 | 2.889 | 6.889 | 17 | 11 |
| switch-a2 | ether3 | 2.889 | 6.889 | 8 | 8 |
| switch-a2 | ether4 | 2.889 | 6.889 | 12 | 4 |
| switch-a2 | host2 | 2.889 | 6.889 | 12 | 4 |
| switch-a2 | inter-pair | 2.889 | 6.889 | 8 | 8 |
| switch-a2 | lo | 2.889 | 6.889 | 1 | 1 |
| switch-a2 | mgmt | 2.889 | 6.889 | 33 | 32 |
| switch-b1 | ether1 | 2.890 | 6.891 | 30 | 29 |
| switch-b1 | ether2 | 2.890 | 6.891 | 10 | 16 |
| switch-b1 | ether3 | 2.890 | 6.891 | 80 | 79 |
| switch-b1 | ether4 | 2.890 | 6.891 | 80 | 81 |
| switch-b1 | host1 | 2.890 | 6.891 | 80 | 81 |
| switch-b1 | inter-pair | 2.890 | 6.891 | 80 | 79 |
| switch-b1 | mgmt | 2.890 | 6.891 | 30 | 29 |
| switch-b2 | ether1 | 2.890 | 6.890 | 32 | 31 |
| switch-b2 | ether2 | 2.890 | 6.890 | 16 | 10 |
| switch-b2 | ether3 | 2.890 | 6.890 | 8 | 8 |
| switch-b2 | ether4 | 2.890 | 6.890 | 12 | 4 |
| switch-b2 | host1 | 2.890 | 6.890 | 12 | 4 |
| switch-b2 | inter-pair | 2.890 | 6.890 | 8 | 8 |
| switch-b2 | lo | 2.890 | 6.890 | 1 | 1 |
| switch-b2 | mgmt | 2.890 | 6.890 | 34 | 33 |

**Reboot switch-a2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.889 | 43.892 | 377 | 323 |
| switch-a1 | ether2 | 6.889 | 43.892 | 71 | 86 |
| switch-a1 | ether3 | 6.889 | 43.892 | 753 | 751 |
| switch-a1 | ether4 | 6.889 | 43.892 | 757 | 748 |
| switch-a1 | bridge | 6.889 | 43.892 | 4 | 0 |
| switch-a1 | host2 | 6.889 | 43.892 | 757 | 748 |
| switch-a1 | inter-pair | 6.889 | 43.892 | 753 | 751 |
| switch-a1 | lo | 6.889 | 43.892 | 1 | 1 |
| switch-a1 | mgmt | 6.889 | 43.892 | 378 | 320 |
| switch-a2 | ether1 | 6.889 | 43.900 | 430 | 350 |
| switch-a2 | ether2 | 6.889 | 43.900 | 78 | 66 |
| switch-a2 | ether3 | 6.889 | 43.900 | 45 | 33 |
| switch-a2 | ether4 | 6.889 | 43.900 | 44 | 31 |
| switch-a2 | bridge | 6.889 | 43.900 | 11 | 0 |
| switch-a2 | host2 | 6.889 | 43.900 | 44 | 31 |
| switch-a2 | inter-pair | 6.889 | 43.900 | 45 | 33 |
| switch-a2 | lo | 6.889 | 43.900 | 2 | 2 |
| switch-a2 | mgmt | 6.889 | 43.900 | 405 | 333 |
| switch-b1 | ether1 | 6.891 | 43.897 | 379 | 335 |
| switch-b1 | ether2 | 6.891 | 43.897 | 96 | 99 |
| switch-b1 | ether3 | 6.891 | 43.897 | 751 | 753 |
| switch-b1 | ether4 | 6.891 | 43.897 | 755 | 748 |
| switch-b1 | host1 | 6.891 | 43.897 | 755 | 748 |
| switch-b1 | inter-pair | 6.891 | 43.897 | 751 | 753 |
| switch-b1 | lo | 6.891 | 43.897 | 1 | 1 |
| switch-b1 | mgmt | 6.891 | 43.897 | 381 | 333 |
| switch-b2 | ether1 | 6.890 | 43.894 | 372 | 324 |
| switch-b2 | ether2 | 6.890 | 43.894 | 99 | 96 |
| switch-b2 | ether3 | 6.890 | 43.894 | 40 | 49 |
| switch-b2 | ether4 | 6.890 | 43.894 | 46 | 36 |
| switch-b2 | host1 | 6.890 | 43.894 | 46 | 36 |
| switch-b2 | inter-pair | 6.890 | 43.894 | 40 | 49 |
| switch-b2 | lo | 6.890 | 43.894 | 1 | 1 |
| switch-b2 | mgmt | 6.890 | 43.894 | 374 | 323 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 43.892 | 46.893 | 24 | 22 |
| switch-a1 | ether2 | 43.892 | 46.893 | 6 | 6 |
| switch-a1 | ether3 | 43.892 | 46.893 | 60 | 60 |
| switch-a1 | ether4 | 43.892 | 46.893 | 60 | 61 |
| switch-a1 | host2 | 43.892 | 46.893 | 60 | 61 |
| switch-a1 | inter-pair | 43.892 | 46.893 | 60 | 60 |
| switch-a1 | mgmt | 43.892 | 46.893 | 24 | 22 |
| switch-a2 | ether1 | 43.900 | 46.900 | 24 | 24 |
| switch-a2 | ether2 | 43.900 | 46.900 | 6 | 6 |
| switch-a2 | ether3 | 43.900 | 46.900 | 2 | 3 |
| switch-a2 | ether4 | 43.900 | 46.900 | 2 | 3 |
| switch-a2 | host2 | 43.900 | 46.900 | 2 | 3 |
| switch-a2 | inter-pair | 43.900 | 46.900 | 2 | 3 |
| switch-a2 | mgmt | 43.900 | 46.900 | 24 | 24 |
| switch-b1 | ether1 | 43.897 | 46.897 | 24 | 24 |
| switch-b1 | ether2 | 43.897 | 46.897 | 8 | 8 |
| switch-b1 | ether3 | 43.897 | 46.897 | 61 | 61 |
| switch-b1 | ether4 | 43.897 | 46.897 | 60 | 60 |
| switch-b1 | host1 | 43.897 | 46.897 | 60 | 60 |
| switch-b1 | inter-pair | 43.897 | 46.897 | 61 | 61 |
| switch-b1 | mgmt | 43.897 | 46.897 | 24 | 24 |
| switch-b2 | ether1 | 43.894 | 46.894 | 23 | 22 |
| switch-b2 | ether2 | 43.894 | 46.894 | 8 | 8 |
| switch-b2 | ether3 | 43.894 | 46.894 | 3 | 3 |
| switch-b2 | ether4 | 43.894 | 46.894 | 2 | 2 |
| switch-b2 | host1 | 43.894 | 46.894 | 2 | 2 |
| switch-b2 | inter-pair | 43.894 | 46.894 | 3 | 3 |
| switch-b2 | mgmt | 43.894 | 46.894 | 23 | 22 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 48 samples, 0 unreachable, longest interval 1.00078 s.
- host2 · 48 samples, 0 unreachable, longest interval 1.00145 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.111 | 2.889 | 61 | 66 |
| host1 | eth2 | -0.111 | 2.889 | 3 | 2 |
| host2 | eth1 | -0.110 | 2.890 | 62 | 65 |
| host2 | eth2 | -0.110 | 2.890 | 3 | 2 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.889 | 6.890 | 81 | 80 |
| host1 | eth2 | 2.889 | 6.890 | 4 | 12 |
| host2 | eth1 | 2.890 | 6.891 | 80 | 81 |
| host2 | eth2 | 2.890 | 6.891 | 4 | 12 |

**Reboot switch-a2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.890 | 43.895 | 748 | 755 |
| host1 | eth2 | 6.890 | 43.895 | 36 | 46 |
| host2 | eth1 | 6.891 | 43.898 | 747 | 756 |
| host2 | eth2 | 6.891 | 43.898 | 38 | 50 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 43.895 | 46.896 | 61 | 61 |
| host1 | eth2 | 43.895 | 46.896 | 3 | 3 |
| host2 | eth1 | 43.898 | 46.899 | 61 | 61 |
| host2 | eth2 | 43.898 | 46.899 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.951 | test | reboot-a-secondary started in lab two-pair |
| -1.392 | state | lab state before the test, try 1: pass |
| -1.365 | switch-a1 log | script,info networka reboot-a-secondary start |
| -1.322 | switch-a2 log | script,info networka reboot-a-secondary start |
| -1.293 | switch-b1 log | script,info networka reboot-a-secondary start |
| -1.267 | switch-b2 log | script,info networka reboot-a-secondary start |
| -1.252 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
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
| -0.111 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:cb:d8:03 |
| -0.111 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:cb:d8:03 |
| -0.111 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.110 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:5b:3c:03 |
| -0.110 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:5b:3c:03 |
| -0.110 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.827 | quiet window | clean |
| 3.827 | step | Baseline |
| 7.827 | step | Reboot switch-a2 |
| 7.918 | reboot | dispatching the reboot to switch-a2 |
| 7.958 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 7.958 | switch-a1 log | bridge,warning "bridge" peer link down |
| 7.959 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 7.960 | switch-a2 log | bridge,warning "bridge" peer link down |
| 7.964 | reboot | switch-a2 command returned: accepted |
| 8.889 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.889 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 8.891 | host2 eth2 | aggregator 2 → 1, eligible yes → no, partner system 52:54:00:5b:3c:03 → 52:54:00:f9:65:03 |
| 14.519 | switch-a2 log | interface,info lo link up |
| 14.519 | switch-a2 log | interface,info mgmt link up |
| 14.519 | switch-a2 log | interface,info inter-pair link up |
| 14.519 | switch-a2 log | interface,info host2 link up |
| 14.897 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.301 | recovery | full lab state after reboot of switch-a2: fail |
| 19.291 | switch-a2 log | bridge,warning "bridge" peer link down |
| 22.481 | recovery | full lab state after reboot of switch-a2: fail |
| 22.968 | switch-a2 log | interface,info inter-pair link down |
| 22.968 | switch-a2 log | interface,info inter-pair link up |
| 22.972 | switch-a2 log | interface,info host2 link down |
| 22.973 | switch-a2 log | interface,info host2 link up |
| 23.891 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.894 | host2 eth2 | aggregator 1 → 2, eligible no → yes, partner system 52:54:00:f9:65:03 → 52:54:00:5b:3c:03 |
| 23.898 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 28.641 | recovery | full lab state after reboot of switch-a2: pass |
| 44.641 | step | Reboot recovery |
| 47.641 | state | MLAG-state sampling stopped |
| 47.642 | state | host-bond sampling stopped |
| 47.642 | steps | last step ended |
| 49.376 | state | check after the steps: pass |
| 49.376 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 49.376 | state | All four switches run with spanning tree off. pass |
| 49.376 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 49.376 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 49.376 | state | Both cables of every host are eligible in its LACP bond. pass |
| 49.376 | streams | measurement ended; captures wait for final replies |
| 49.888 | stopped | captures and streams stopped |
| 49.909 | switch-a1 log | script,info networka reboot-a-secondary end |
| 49.941 | switch-a2 log | script,info networka reboot-a-secondary end |
| 49.964 | switch-b1 log | script,info networka reboot-a-secondary end |
| 50.002 | switch-b2 log | script,info networka reboot-a-secondary end |
| 50.009 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
