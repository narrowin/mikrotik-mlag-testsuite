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

- Uptime before dispatch was 224 s. The switch reported 5 s at +8.36497 s.
- Full lab state was pass at +21.9317 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 50 samples, 0 unreachable, longest interval 1.00013 s.
- switch-a2 · 50 samples, 0 unreachable, longest interval 1.00347 s.
- switch-b1 · 50 samples, 0 unreachable, longest interval 1.00075 s.
- switch-b2 · 44 samples, 2 unreachable, longest interval 5.0106 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b2**: first state other than connected: switch-b1 connecting at 8.880 s; first unreachable sample: switch-b2 at 8.881 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-b1 connected, switch-b2 connected, switch-a2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.122 | 3.879 | 28 | 25 |
| switch-a1 | ether2 | -0.122 | 3.879 | 13 | 8 |
| switch-a1 | ether3 | -0.122 | 3.879 | 83 | 78 |
| switch-a1 | ether4 | -0.122 | 3.879 | 83 | 78 |
| switch-a1 | host2 | -0.122 | 3.879 | 83 | 78 |
| switch-a1 | inter-pair | -0.122 | 3.879 | 83 | 78 |
| switch-a1 | lo | -0.122 | 3.879 | 1 | 1 |
| switch-a1 | mgmt | -0.122 | 3.879 | 29 | 26 |
| switch-a2 | ether1 | -0.120 | 3.881 | 30 | 26 |
| switch-a2 | ether2 | -0.120 | 3.881 | 8 | 13 |
| switch-a2 | ether3 | -0.120 | 3.881 | 4 | 4 |
| switch-a2 | ether4 | -0.120 | 3.881 | 4 | 4 |
| switch-a2 | host2 | -0.120 | 3.881 | 4 | 4 |
| switch-a2 | inter-pair | -0.120 | 3.881 | 4 | 4 |
| switch-a2 | mgmt | -0.120 | 3.881 | 29 | 25 |
| switch-b1 | ether1 | -0.121 | 3.879 | 30 | 26 |
| switch-b1 | ether2 | -0.121 | 3.879 | 14 | 10 |
| switch-b1 | ether3 | -0.121 | 3.879 | 75 | 81 |
| switch-b1 | ether4 | -0.121 | 3.879 | 79 | 75 |
| switch-b1 | host1 | -0.121 | 3.879 | 79 | 75 |
| switch-b1 | inter-pair | -0.121 | 3.879 | 75 | 81 |
| switch-b1 | mgmt | -0.121 | 3.879 | 29 | 25 |
| switch-b2 | ether1 | -0.120 | 3.881 | 27 | 25 |
| switch-b2 | ether2 | -0.120 | 3.881 | 10 | 14 |
| switch-b2 | ether3 | -0.120 | 3.881 | 4 | 3 |
| switch-b2 | ether4 | -0.120 | 3.881 | 4 | 4 |
| switch-b2 | host1 | -0.120 | 3.881 | 4 | 4 |
| switch-b2 | inter-pair | -0.120 | 3.881 | 4 | 3 |
| switch-b2 | mgmt | -0.120 | 3.881 | 26 | 24 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.879 | 7.879 | 31 | 29 |
| switch-a1 | ether2 | 3.879 | 7.879 | 10 | 10 |
| switch-a1 | ether3 | 3.879 | 7.879 | 82 | 81 |
| switch-a1 | ether4 | 3.879 | 7.879 | 81 | 82 |
| switch-a1 | host2 | 3.879 | 7.879 | 81 | 82 |
| switch-a1 | inter-pair | 3.879 | 7.879 | 82 | 81 |
| switch-a1 | mgmt | 3.879 | 7.879 | 31 | 29 |
| switch-a2 | ether1 | 3.881 | 7.883 | 27 | 27 |
| switch-a2 | ether2 | 3.881 | 7.883 | 10 | 10 |
| switch-a2 | ether3 | 3.881 | 7.883 | 3 | 3 |
| switch-a2 | ether4 | 3.881 | 7.883 | 3 | 3 |
| switch-a2 | host2 | 3.881 | 7.883 | 3 | 3 |
| switch-a2 | inter-pair | 3.881 | 7.883 | 3 | 3 |
| switch-a2 | mgmt | 3.881 | 7.883 | 27 | 27 |
| switch-b1 | ether1 | 3.879 | 7.880 | 31 | 30 |
| switch-b1 | ether2 | 3.879 | 7.880 | 9 | 9 |
| switch-b1 | ether3 | 3.879 | 7.880 | 82 | 82 |
| switch-b1 | ether4 | 3.879 | 7.880 | 82 | 82 |
| switch-b1 | host1 | 3.879 | 7.880 | 82 | 82 |
| switch-b1 | inter-pair | 3.879 | 7.880 | 82 | 82 |
| switch-b1 | mgmt | 3.879 | 7.880 | 31 | 29 |
| switch-b2 | ether1 | 3.881 | 7.881 | 29 | 29 |
| switch-b2 | ether2 | 3.881 | 7.881 | 9 | 9 |
| switch-b2 | ether3 | 3.881 | 7.881 | 4 | 4 |
| switch-b2 | ether4 | 3.881 | 7.881 | 3 | 4 |
| switch-b2 | host1 | 3.881 | 7.881 | 3 | 4 |
| switch-b2 | inter-pair | 3.881 | 7.881 | 4 | 4 |
| switch-b2 | mgmt | 3.881 | 7.881 | 29 | 29 |

**Reboot switch-b2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.879 | 45.883 | 388 | 346 |
| switch-a1 | ether2 | 7.879 | 45.883 | 99 | 107 |
| switch-a1 | ether3 | 7.879 | 45.883 | 769 | 771 |
| switch-a1 | ether4 | 7.879 | 45.883 | 774 | 767 |
| switch-a1 | host2 | 7.879 | 45.883 | 774 | 767 |
| switch-a1 | inter-pair | 7.879 | 45.883 | 769 | 771 |
| switch-a1 | lo | 7.879 | 45.883 | 1 | 1 |
| switch-a1 | mgmt | 7.879 | 45.883 | 390 | 344 |
| switch-a2 | ether1 | 7.883 | 45.892 | 388 | 356 |
| switch-a2 | ether2 | 7.883 | 45.892 | 107 | 99 |
| switch-a2 | ether3 | 7.883 | 45.892 | 41 | 49 |
| switch-a2 | ether4 | 7.883 | 45.892 | 52 | 37 |
| switch-a2 | host2 | 7.883 | 45.892 | 52 | 37 |
| switch-a2 | inter-pair | 7.883 | 45.892 | 41 | 49 |
| switch-a2 | lo | 7.883 | 45.892 | 1 | 1 |
| switch-a2 | mgmt | 7.883 | 45.892 | 390 | 354 |
| switch-b1 | ether1 | 7.880 | 45.884 | 392 | 348 |
| switch-b1 | ether2 | 7.880 | 45.884 | 73 | 89 |
| switch-b1 | ether3 | 7.880 | 45.884 | 771 | 769 |
| switch-b1 | ether4 | 7.880 | 45.884 | 775 | 767 |
| switch-b1 | bridge | 7.880 | 45.884 | 4 | 0 |
| switch-b1 | host1 | 7.880 | 45.884 | 775 | 767 |
| switch-b1 | inter-pair | 7.880 | 45.884 | 771 | 769 |
| switch-b1 | lo | 7.880 | 45.884 | 1 | 1 |
| switch-b1 | mgmt | 7.880 | 45.884 | 394 | 347 |
| switch-b2 | ether1 | 7.881 | 45.009 | 424 | 351 |
| switch-b2 | ether2 | 7.881 | 45.009 | 73 | 66 |
| switch-b2 | ether3 | 7.881 | 45.009 | 37 | 33 |
| switch-b2 | ether4 | 7.881 | 45.009 | 38 | 29 |
| switch-b2 | bridge | 7.881 | 45.009 | 11 | 0 |
| switch-b2 | host1 | 7.881 | 45.009 | 38 | 29 |
| switch-b2 | inter-pair | 7.881 | 45.009 | 37 | 33 |
| switch-b2 | lo | 7.881 | 45.009 | 1 | 1 |
| switch-b2 | mgmt | 7.881 | 45.009 | 395 | 328 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 45.883 | 48.883 | 27 | 21 |
| switch-a1 | ether2 | 45.883 | 48.883 | 12 | 8 |
| switch-a1 | ether3 | 45.883 | 48.883 | 61 | 65 |
| switch-a1 | ether4 | 45.883 | 48.883 | 65 | 61 |
| switch-a1 | host2 | 45.883 | 48.883 | 65 | 61 |
| switch-a1 | inter-pair | 45.883 | 48.883 | 61 | 65 |
| switch-a1 | mgmt | 45.883 | 48.883 | 27 | 21 |
| switch-a2 | ether1 | 45.892 | 48.892 | 25 | 21 |
| switch-a2 | ether2 | 45.892 | 48.892 | 8 | 8 |
| switch-a2 | ether3 | 45.892 | 48.892 | 3 | 2 |
| switch-a2 | ether4 | 45.892 | 48.892 | 3 | 3 |
| switch-a2 | host2 | 45.892 | 48.892 | 3 | 3 |
| switch-a2 | inter-pair | 45.892 | 48.892 | 3 | 2 |
| switch-a2 | mgmt | 45.892 | 48.892 | 25 | 21 |
| switch-b1 | ether1 | 45.884 | 48.884 | 26 | 21 |
| switch-b1 | ether2 | 45.884 | 48.884 | 13 | 8 |
| switch-b1 | ether3 | 45.884 | 48.884 | 65 | 61 |
| switch-b1 | ether4 | 45.884 | 48.884 | 65 | 61 |
| switch-b1 | host1 | 45.884 | 48.884 | 65 | 61 |
| switch-b1 | inter-pair | 45.884 | 48.884 | 65 | 61 |
| switch-b1 | lo | 45.884 | 48.884 | 1 | 1 |
| switch-b1 | mgmt | 45.884 | 48.884 | 28 | 23 |
| switch-b2 | ether1 | 45.009 | 48.009 | 24 | 24 |
| switch-b2 | ether2 | 45.009 | 48.009 | 11 | 6 |
| switch-b2 | ether3 | 45.009 | 48.009 | 8 | 2 |
| switch-b2 | ether4 | 45.009 | 48.009 | 8 | 3 |
| switch-b2 | host1 | 45.009 | 48.009 | 8 | 3 |
| switch-b2 | inter-pair | 45.009 | 48.009 | 8 | 2 |
| switch-b2 | lo | 45.009 | 48.009 | 1 | 1 |
| switch-b2 | mgmt | 45.009 | 48.009 | 26 | 26 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 50 samples, 0 unreachable, longest interval 1.00142 s.
- host2 · 50 samples, 0 unreachable, longest interval 1.00229 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.120 | 3.881 | 80 | 84 |
| host1 | eth2 | -0.120 | 3.881 | 4 | 4 |
| host2 | eth1 | -0.119 | 3.887 | 79 | 85 |
| host2 | eth2 | -0.119 | 3.887 | 4 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.881 | 7.881 | 81 | 81 |
| host1 | eth2 | 3.881 | 7.881 | 3 | 3 |
| host2 | eth1 | 3.887 | 7.887 | 82 | 81 |
| host2 | eth2 | 3.887 | 7.887 | 4 | 4 |

**Reboot switch-b2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.881 | 45.887 | 767 | 775 |
| host1 | eth2 | 7.881 | 45.887 | 38 | 51 |
| host2 | eth1 | 7.887 | 45.892 | 767 | 774 |
| host2 | eth2 | 7.887 | 45.892 | 37 | 52 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 45.887 | 48.887 | 61 | 65 |
| host1 | eth2 | 45.887 | 48.887 | 3 | 2 |
| host2 | eth1 | 45.892 | 48.893 | 61 | 65 |
| host2 | eth2 | 45.892 | 48.893 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.111 | test | reboot-b-secondary started in lab two-pair |
| -1.499 | state | lab state before the test, try 1: pass |
| -1.465 | switch-a1 log | script,info networka reboot-b-secondary start |
| -1.421 | switch-a2 log | script,info networka reboot-b-secondary start |
| -1.385 | switch-b1 log | script,info networka reboot-b-secondary start |
| -1.344 | switch-b2 log | script,info networka reboot-b-secondary start |
| -1.337 | switch log | marker 'networka reboot-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.122 | state | check before the steps: pass |
| -0.122 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.122 | state | All four switches run with spanning tree off. pass |
| -0.122 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.122 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.122 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.122 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.122 | state | watching host bonds on host1, host2 |
| -0.122 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.121 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.120 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.120 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:04:45:03 |
| -0.120 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:04:45:03 |
| -0.120 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.119 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3b:89:03 |
| -0.119 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3b:89:03 |
| -0.061 | capture | started at host1:bond0 |
| -0.061 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.897 | quiet window | clean |
| 3.897 | step | Baseline |
| 7.897 | step | Reboot switch-b2 |
| 8.012 | reboot | dispatching the reboot to switch-b2 |
| 8.049 | switch-b1 log | bridge,warning "bridge" peer rebooted |
| 8.049 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.051 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 8.051 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.056 | reboot | switch-b2 command returned: accepted |
| 8.880 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.881 | switch-b2 MLAG | unreachable: Device did not acknowledge the command |
| 11.883 | host1 eth2 | eligible yes → no |
| 14.884 | host1 eth2 | aggregator 2 → 1, partner system 52:54:00:04:45:03 → 00:00:00:00:00:00 |
| 14.892 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 15.884 | host1 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:b4:6d:03 |
| 16.119 | switch-b2 log | interface,info lo link up |
| 16.119 | switch-b2 log | interface,info mgmt link up |
| 16.119 | switch-b2 log | interface,info inter-pair link up |
| 16.119 | switch-b2 log | interface,info host1 link up |
| 17.567 | recovery | full lab state after reboot of switch-b2: fail |
| 20.812 | switch-b2 log | bridge,warning "bridge" peer link down |
| 23.063 | switch-b2 log | interface,info inter-pair link down |
| 23.063 | switch-b2 log | interface,info inter-pair link up |
| 23.069 | switch-b2 log | interface,info host1 link down |
| 23.070 | switch-b2 log | interface,info host1 link up |
| 23.750 | recovery | full lab state after reboot of switch-b2: fail |
| 23.882 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.885 | host1 eth2 | aggregator 1 → 2, eligible no → yes, partner system 52:54:00:b4:6d:03 → 52:54:00:04:45:03 |
| 24.007 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 29.944 | recovery | full lab state after reboot of switch-b2: pass |
| 45.944 | step | Reboot recovery |
| 48.945 | state | MLAG-state sampling stopped |
| 48.951 | state | host-bond sampling stopped |
| 48.952 | steps | last step ended |
| 50.709 | state | check after the steps: pass |
| 50.709 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 50.709 | state | All four switches run with spanning tree off. pass |
| 50.709 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 50.709 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 50.709 | state | Both cables of every host are eligible in its LACP bond. pass |
| 50.709 | streams | measurement ended; captures wait for final replies |
| 51.219 | stopped | captures and streams stopped |
| 51.241 | switch-a1 log | script,info networka reboot-b-secondary end |
| 51.266 | switch-a2 log | script,info networka reboot-b-secondary end |
| 51.297 | switch-b1 log | script,info networka reboot-b-secondary end |
| 51.334 | switch-b2 log | script,info networka reboot-b-secondary end |
| 51.343 | switch log | marker 'networka reboot-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
