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

- Uptime before dispatch was 111 s. The switch reported 5 s at +8.34958 s.
- Full lab state was pass at +15.6851 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 43 samples, 0 unreachable, longest interval 1.00012 s.
- switch-a2 · 38 samples, 2 unreachable, longest interval 5.00662 s.
- switch-b1 · 43 samples, 0 unreachable, longest interval 1.00106 s.
- switch-b2 · 43 samples, 0 unreachable, longest interval 1.00189 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2**: first state other than connected: none; first unreachable sample: switch-a2 at 8.886 s; no stream had an outage; a state other than connected in the step: no; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.116 | 2.885 | 24 | 21 |
| switch-a1 | ether2 | -0.116 | 2.885 | 8 | 8 |
| switch-a1 | ether3 | -0.116 | 2.885 | 47 | 47 |
| switch-a1 | ether4 | -0.116 | 2.885 | 47 | 47 |
| switch-a1 | host2 | -0.116 | 2.885 | 47 | 47 |
| switch-a1 | inter-pair | -0.116 | 2.885 | 47 | 47 |
| switch-a1 | mgmt | -0.116 | 2.885 | 24 | 21 |
| switch-a2 | ether1 | -0.115 | 2.885 | 25 | 20 |
| switch-a2 | ether2 | -0.115 | 2.885 | 8 | 8 |
| switch-a2 | ether3 | -0.115 | 2.885 | 3 | 3 |
| switch-a2 | ether4 | -0.115 | 2.885 | 2 | 3 |
| switch-a2 | host2 | -0.115 | 2.885 | 2 | 3 |
| switch-a2 | inter-pair | -0.115 | 2.885 | 3 | 3 |
| switch-a2 | mgmt | -0.115 | 2.885 | 24 | 19 |
| switch-b1 | ether1 | -0.115 | 2.886 | 22 | 21 |
| switch-b1 | ether2 | -0.115 | 2.886 | 6 | 6 |
| switch-b1 | ether3 | -0.115 | 2.886 | 49 | 49 |
| switch-b1 | ether4 | -0.115 | 2.886 | 49 | 49 |
| switch-b1 | host1 | -0.115 | 2.886 | 49 | 49 |
| switch-b1 | inter-pair | -0.115 | 2.886 | 49 | 49 |
| switch-b1 | mgmt | -0.115 | 2.886 | 21 | 20 |
| switch-b2 | ether1 | -0.114 | 2.886 | 29 | 26 |
| switch-b2 | ether2 | -0.114 | 2.886 | 6 | 6 |
| switch-b2 | ether3 | -0.114 | 2.886 | 3 | 3 |
| switch-b2 | ether4 | -0.114 | 2.886 | 3 | 3 |
| switch-b2 | host1 | -0.114 | 2.886 | 3 | 3 |
| switch-b2 | inter-pair | -0.114 | 2.886 | 3 | 3 |
| switch-b2 | mgmt | -0.114 | 2.886 | 28 | 25 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.885 | 6.885 | 32 | 31 |
| switch-a1 | ether2 | 2.885 | 6.885 | 10 | 9 |
| switch-a1 | ether3 | 2.885 | 6.885 | 81 | 79 |
| switch-a1 | ether4 | 2.885 | 6.885 | 80 | 81 |
| switch-a1 | host2 | 2.885 | 6.885 | 80 | 81 |
| switch-a1 | inter-pair | 2.885 | 6.885 | 81 | 79 |
| switch-a1 | mgmt | 2.885 | 6.885 | 32 | 31 |
| switch-a2 | ether1 | 2.885 | 6.885 | 29 | 27 |
| switch-a2 | ether2 | 2.885 | 6.885 | 9 | 10 |
| switch-a2 | ether3 | 2.885 | 6.885 | 3 | 3 |
| switch-a2 | ether4 | 2.885 | 6.885 | 4 | 3 |
| switch-a2 | host2 | 2.885 | 6.885 | 4 | 3 |
| switch-a2 | inter-pair | 2.885 | 6.885 | 3 | 3 |
| switch-a2 | mgmt | 2.885 | 6.885 | 29 | 27 |
| switch-b1 | ether1 | 2.886 | 6.886 | 32 | 31 |
| switch-b1 | ether2 | 2.886 | 6.886 | 11 | 10 |
| switch-b1 | ether3 | 2.886 | 6.886 | 82 | 83 |
| switch-b1 | ether4 | 2.886 | 6.886 | 83 | 81 |
| switch-b1 | host1 | 2.886 | 6.886 | 83 | 81 |
| switch-b1 | inter-pair | 2.886 | 6.886 | 82 | 83 |
| switch-b1 | mgmt | 2.886 | 6.886 | 32 | 31 |
| switch-b2 | ether1 | 2.886 | 6.889 | 30 | 30 |
| switch-b2 | ether2 | 2.886 | 6.889 | 10 | 11 |
| switch-b2 | ether3 | 2.886 | 6.889 | 4 | 3 |
| switch-b2 | ether4 | 2.886 | 6.889 | 4 | 3 |
| switch-b2 | host1 | 2.886 | 6.889 | 4 | 3 |
| switch-b2 | inter-pair | 2.886 | 6.889 | 4 | 3 |
| switch-b2 | mgmt | 2.886 | 6.889 | 30 | 30 |

**Reboot switch-a2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.885 | 38.888 | 310 | 274 |
| switch-a1 | ether2 | 6.885 | 38.888 | 90 | 85 |
| switch-a1 | ether3 | 6.885 | 38.888 | 650 | 649 |
| switch-a1 | ether4 | 6.885 | 38.888 | 653 | 646 |
| switch-a1 | bridge | 6.885 | 38.888 | 2 | 0 |
| switch-a1 | host2 | 6.885 | 38.888 | 653 | 646 |
| switch-a1 | inter-pair | 6.885 | 38.888 | 650 | 649 |
| switch-a1 | lo | 6.885 | 38.888 | 1 | 1 |
| switch-a1 | mgmt | 6.885 | 38.888 | 311 | 271 |
| switch-a2 | ether1 | 6.885 | 38.945 | 352 | 288 |
| switch-a2 | ether2 | 6.885 | 38.945 | 79 | 73 |
| switch-a2 | ether3 | 6.885 | 38.945 | 32 | 22 |
| switch-a2 | ether4 | 6.885 | 38.945 | 33 | 25 |
| switch-a2 | bridge | 6.885 | 38.945 | 8 | 0 |
| switch-a2 | host2 | 6.885 | 38.945 | 33 | 25 |
| switch-a2 | inter-pair | 6.885 | 38.945 | 32 | 22 |
| switch-a2 | lo | 6.885 | 38.945 | 2 | 2 |
| switch-a2 | mgmt | 6.885 | 38.945 | 327 | 270 |
| switch-b1 | ether1 | 6.886 | 38.890 | 319 | 271 |
| switch-b1 | ether2 | 6.886 | 38.890 | 89 | 91 |
| switch-b1 | ether3 | 6.886 | 38.890 | 653 | 650 |
| switch-b1 | ether4 | 6.886 | 38.890 | 659 | 647 |
| switch-b1 | host1 | 6.886 | 38.890 | 659 | 647 |
| switch-b1 | inter-pair | 6.886 | 38.890 | 653 | 650 |
| switch-b1 | lo | 6.886 | 38.890 | 2 | 2 |
| switch-b1 | mgmt | 6.886 | 38.890 | 323 | 271 |
| switch-b2 | ether1 | 6.889 | 38.893 | 312 | 289 |
| switch-b2 | ether2 | 6.889 | 38.893 | 91 | 89 |
| switch-b2 | ether3 | 6.889 | 38.893 | 32 | 38 |
| switch-b2 | ether4 | 6.889 | 38.893 | 44 | 31 |
| switch-b2 | host1 | 6.889 | 38.893 | 44 | 31 |
| switch-b2 | inter-pair | 6.889 | 38.893 | 32 | 38 |
| switch-b2 | lo | 6.889 | 38.893 | 1 | 1 |
| switch-b2 | mgmt | 6.889 | 38.893 | 314 | 287 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 38.888 | 41.888 | 23 | 20 |
| switch-a1 | ether2 | 38.888 | 41.888 | 11 | 11 |
| switch-a1 | ether3 | 38.888 | 41.888 | 60 | 65 |
| switch-a1 | ether4 | 38.888 | 41.888 | 63 | 61 |
| switch-a1 | host2 | 38.888 | 41.888 | 63 | 61 |
| switch-a1 | inter-pair | 38.888 | 41.888 | 60 | 65 |
| switch-a1 | mgmt | 38.888 | 41.888 | 23 | 20 |
| switch-a2 | ether1 | 38.945 | 41.945 | 29 | 23 |
| switch-a2 | ether2 | 38.945 | 41.945 | 11 | 11 |
| switch-a2 | ether3 | 38.945 | 41.945 | 6 | 7 |
| switch-a2 | ether4 | 38.945 | 41.945 | 6 | 3 |
| switch-a2 | host2 | 38.945 | 41.945 | 6 | 3 |
| switch-a2 | inter-pair | 38.945 | 41.945 | 6 | 7 |
| switch-a2 | mgmt | 38.945 | 41.945 | 29 | 23 |
| switch-b1 | ether1 | 38.890 | 41.890 | 24 | 23 |
| switch-b1 | ether2 | 38.890 | 41.890 | 6 | 10 |
| switch-b1 | ether3 | 38.890 | 41.890 | 59 | 59 |
| switch-b1 | ether4 | 38.890 | 41.890 | 59 | 60 |
| switch-b1 | host1 | 38.890 | 41.890 | 59 | 60 |
| switch-b1 | inter-pair | 38.890 | 41.890 | 59 | 59 |
| switch-b1 | mgmt | 38.890 | 41.890 | 24 | 23 |
| switch-b2 | ether1 | 38.893 | 41.893 | 24 | 23 |
| switch-b2 | ether2 | 38.893 | 41.893 | 10 | 6 |
| switch-b2 | ether3 | 38.893 | 41.893 | 7 | 5 |
| switch-b2 | ether4 | 38.893 | 41.893 | 8 | 3 |
| switch-b2 | host1 | 38.893 | 41.893 | 8 | 3 |
| switch-b2 | inter-pair | 38.893 | 41.893 | 7 | 5 |
| switch-b2 | lo | 38.893 | 41.893 | 1 | 1 |
| switch-b2 | mgmt | 38.893 | 41.893 | 26 | 25 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 43 samples, 0 unreachable, longest interval 1.00105 s.
- host2 · 43 samples, 0 unreachable, longest interval 1.00074 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.114 | 2.887 | 61 | 60 |
| host1 | eth2 | -0.114 | 2.887 | 3 | 3 |
| host2 | eth1 | -0.113 | 2.888 | 60 | 61 |
| host2 | eth2 | -0.113 | 2.888 | 3 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.887 | 6.887 | 80 | 81 |
| host1 | eth2 | 2.887 | 6.887 | 4 | 3 |
| host2 | eth1 | 2.888 | 6.889 | 81 | 79 |
| host2 | eth2 | 2.888 | 6.889 | 4 | 3 |

**Reboot switch-a2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.887 | 38.892 | 647 | 659 |
| host1 | eth2 | 6.887 | 38.892 | 31 | 49 |
| host2 | eth1 | 6.889 | 38.894 | 647 | 656 |
| host2 | eth2 | 6.889 | 38.894 | 32 | 42 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 38.892 | 41.892 | 61 | 61 |
| host1 | eth2 | 38.892 | 41.892 | 3 | 3 |
| host2 | eth1 | 38.894 | 41.895 | 61 | 61 |
| host2 | eth2 | 38.894 | 41.895 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.006 | test | reboot-a-secondary started in lab two-pair |
| -1.411 | state | lab state before the test, try 1: pass |
| -1.371 | switch-a1 log | script,info networka reboot-a-secondary start |
| -1.338 | switch-a2 log | script,info networka reboot-a-secondary start |
| -1.303 | switch-b1 log | script,info networka reboot-a-secondary start |
| -1.272 | switch-b2 log | script,info networka reboot-a-secondary start |
| -1.270 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.116 | state | check before the steps: pass |
| -0.116 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.116 | state | All four switches run with spanning tree off. pass |
| -0.116 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.116 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.116 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.116 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.116 | state | watching host bonds on host1, host2 |
| -0.116 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.115 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.115 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.114 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.114 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:01:7f:03 |
| -0.114 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:01:7f:03 |
| -0.113 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e8:61:03 |
| -0.113 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e8:61:03 |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.868 | quiet window | clean |
| 3.868 | step | Baseline |
| 7.869 | step | Reboot switch-a2 |
| 7.992 | reboot | dispatching the reboot to switch-a2 |
| 8.035 | reboot | switch-a2 command returned: accepted |
| 8.886 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 10.890 | host2 eth2 | eligible yes → no |
| 13.890 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:e8:61:03 → 00:00:00:00:00:00 |
| 14.892 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 15.669 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 15.670 | switch-a1 log | bridge,warning "bridge" peer link down |
| 15.891 | host2 eth2 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:e8:61:03 |
| 16.683 | switch-a2 log | interface,info lo link up |
| 16.683 | switch-a2 log | interface,info mgmt link up |
| 16.683 | switch-a2 log | interface,info inter-pair link up |
| 16.683 | switch-a2 log | interface,info host2 link up |
| 16.683 | switch-a2 log | interface,info inter-pair link down |
| 16.683 | switch-a2 log | interface,info inter-pair link up |
| 16.683 | switch-a2 log | interface,info host2 link down |
| 16.683 | switch-a2 log | interface,info host2 link up |
| 17.502 | recovery | full lab state after reboot of switch-a2: fail |
| 17.891 | host2 eth2 | eligible no → yes |
| 23.677 | recovery | full lab state after reboot of switch-a2: pass |
| 39.677 | step | Reboot recovery |
| 42.678 | state | MLAG-state sampling stopped |
| 42.678 | state | host-bond sampling stopped |
| 42.679 | steps | last step ended |
| 44.383 | state | check after the steps: pass |
| 44.383 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 44.383 | state | All four switches run with spanning tree off. pass |
| 44.383 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 44.383 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 44.383 | state | Both cables of every host are eligible in its LACP bond. pass |
| 44.384 | streams | measurement ended; captures wait for final replies |
| 44.893 | stopped | captures and streams stopped |
| 44.929 | switch-a1 log | script,info networka reboot-a-secondary end |
| 44.968 | switch-a2 log | script,info networka reboot-a-secondary end |
| 45.011 | switch-b1 log | script,info networka reboot-a-secondary end |
| 45.033 | switch-b2 log | script,info networka reboot-a-secondary end |
| 45.037 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
