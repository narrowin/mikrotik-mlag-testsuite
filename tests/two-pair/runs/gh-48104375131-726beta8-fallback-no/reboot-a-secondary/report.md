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

- Uptime before dispatch was 109 s. The switch reported 4 s at +7.166 s.
- Full lab state was pass at +14.5308 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 42 samples, 0 unreachable, longest interval 1.00011 s.
- switch-a2 · 38 samples, 2 unreachable, longest interval 5.0074 s.
- switch-b1 · 42 samples, 0 unreachable, longest interval 1.00106 s.
- switch-b2 · 42 samples, 0 unreachable, longest interval 1.00093 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2**: first state other than connected: none; first unreachable sample: switch-a2 at 8.886 s; no stream had an outage; a state other than connected in the step: no; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.115 | 2.885 | 18 | 16 |
| switch-a1 | ether2 | -0.115 | 2.885 | 8 | 8 |
| switch-a1 | ether3 | -0.115 | 2.885 | 53 | 52 |
| switch-a1 | ether4 | -0.115 | 2.885 | 53 | 53 |
| switch-a1 | host2 | -0.115 | 2.885 | 53 | 53 |
| switch-a1 | inter-pair | -0.115 | 2.885 | 53 | 52 |
| switch-a1 | mgmt | -0.115 | 2.885 | 18 | 16 |
| switch-a2 | ether1 | -0.115 | 2.885 | 23 | 22 |
| switch-a2 | ether2 | -0.115 | 2.885 | 8 | 8 |
| switch-a2 | ether3 | -0.115 | 2.885 | 3 | 3 |
| switch-a2 | ether4 | -0.115 | 2.885 | 3 | 2 |
| switch-a2 | host2 | -0.115 | 2.885 | 3 | 2 |
| switch-a2 | inter-pair | -0.115 | 2.885 | 3 | 3 |
| switch-a2 | mgmt | -0.115 | 2.885 | 23 | 22 |
| switch-b1 | ether1 | -0.115 | 2.886 | 23 | 21 |
| switch-b1 | ether2 | -0.115 | 2.886 | 6 | 6 |
| switch-b1 | ether3 | -0.115 | 2.886 | 57 | 57 |
| switch-b1 | ether4 | -0.115 | 2.886 | 57 | 56 |
| switch-b1 | host1 | -0.115 | 2.886 | 57 | 56 |
| switch-b1 | inter-pair | -0.115 | 2.886 | 57 | 57 |
| switch-b1 | mgmt | -0.115 | 2.886 | 22 | 20 |
| switch-b2 | ether1 | -0.114 | 2.886 | 24 | 24 |
| switch-b2 | ether2 | -0.114 | 2.886 | 6 | 6 |
| switch-b2 | ether3 | -0.114 | 2.886 | 3 | 3 |
| switch-b2 | ether4 | -0.114 | 2.886 | 3 | 2 |
| switch-b2 | host1 | -0.114 | 2.886 | 3 | 2 |
| switch-b2 | inter-pair | -0.114 | 2.886 | 3 | 3 |
| switch-b2 | mgmt | -0.114 | 2.886 | 23 | 23 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.885 | 6.885 | 31 | 32 |
| switch-a1 | ether2 | 2.885 | 6.885 | 10 | 10 |
| switch-a1 | ether3 | 2.885 | 6.885 | 82 | 82 |
| switch-a1 | ether4 | 2.885 | 6.885 | 82 | 82 |
| switch-a1 | host2 | 2.885 | 6.885 | 82 | 82 |
| switch-a1 | inter-pair | 2.885 | 6.885 | 82 | 82 |
| switch-a1 | mgmt | 2.885 | 6.885 | 30 | 30 |
| switch-a2 | ether1 | 2.885 | 6.886 | 33 | 32 |
| switch-a2 | ether2 | 2.885 | 6.886 | 10 | 10 |
| switch-a2 | ether3 | 2.885 | 6.886 | 3 | 3 |
| switch-a2 | ether4 | 2.885 | 6.886 | 4 | 4 |
| switch-a2 | host2 | 2.885 | 6.886 | 4 | 4 |
| switch-a2 | inter-pair | 2.885 | 6.886 | 3 | 3 |
| switch-a2 | mgmt | 2.885 | 6.886 | 32 | 31 |
| switch-b1 | ether1 | 2.886 | 6.887 | 32 | 31 |
| switch-b1 | ether2 | 2.886 | 6.887 | 10 | 10 |
| switch-b1 | ether3 | 2.886 | 6.887 | 79 | 80 |
| switch-b1 | ether4 | 2.886 | 6.887 | 80 | 80 |
| switch-b1 | host1 | 2.886 | 6.887 | 80 | 80 |
| switch-b1 | inter-pair | 2.886 | 6.887 | 79 | 80 |
| switch-b1 | mgmt | 2.886 | 6.887 | 32 | 31 |
| switch-b2 | ether1 | 2.886 | 6.887 | 30 | 29 |
| switch-b2 | ether2 | 2.886 | 6.887 | 10 | 10 |
| switch-b2 | ether3 | 2.886 | 6.887 | 3 | 3 |
| switch-b2 | ether4 | 2.886 | 6.887 | 4 | 4 |
| switch-b2 | host1 | 2.886 | 6.887 | 4 | 4 |
| switch-b2 | inter-pair | 2.886 | 6.887 | 3 | 3 |
| switch-b2 | mgmt | 2.886 | 6.887 | 30 | 29 |

**Reboot switch-a2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.885 | 37.888 | 302 | 257 |
| switch-a1 | ether2 | 6.885 | 37.888 | 92 | 81 |
| switch-a1 | ether3 | 6.885 | 37.888 | 631 | 630 |
| switch-a1 | ether4 | 6.885 | 37.888 | 635 | 626 |
| switch-a1 | bridge | 6.885 | 37.888 | 2 | 0 |
| switch-a1 | host2 | 6.885 | 37.888 | 635 | 626 |
| switch-a1 | inter-pair | 6.885 | 37.888 | 631 | 630 |
| switch-a1 | lo | 6.885 | 37.888 | 1 | 1 |
| switch-a1 | mgmt | 6.885 | 37.888 | 304 | 257 |
| switch-a2 | ether1 | 6.886 | 37.896 | 340 | 284 |
| switch-a2 | ether2 | 6.886 | 37.896 | 77 | 76 |
| switch-a2 | ether3 | 6.886 | 37.896 | 29 | 24 |
| switch-a2 | ether4 | 6.886 | 37.896 | 28 | 27 |
| switch-a2 | bridge | 6.886 | 37.896 | 8 | 0 |
| switch-a2 | host2 | 6.886 | 37.896 | 28 | 27 |
| switch-a2 | inter-pair | 6.886 | 37.896 | 29 | 24 |
| switch-a2 | lo | 6.886 | 37.896 | 1 | 1 |
| switch-a2 | mgmt | 6.886 | 37.896 | 314 | 268 |
| switch-b1 | ether1 | 6.887 | 37.890 | 306 | 263 |
| switch-b1 | ether2 | 6.887 | 37.890 | 84 | 81 |
| switch-b1 | ether3 | 6.887 | 37.890 | 632 | 633 |
| switch-b1 | ether4 | 6.887 | 37.890 | 636 | 629 |
| switch-b1 | host1 | 6.887 | 37.890 | 636 | 629 |
| switch-b1 | inter-pair | 6.887 | 37.890 | 632 | 633 |
| switch-b1 | lo | 6.887 | 37.890 | 1 | 1 |
| switch-b1 | mgmt | 6.887 | 37.890 | 308 | 262 |
| switch-b2 | ether1 | 6.887 | 37.891 | 296 | 264 |
| switch-b2 | ether2 | 6.887 | 37.891 | 81 | 84 |
| switch-b2 | ether3 | 6.887 | 37.891 | 35 | 34 |
| switch-b2 | ether4 | 6.887 | 37.891 | 36 | 30 |
| switch-b2 | host1 | 6.887 | 37.891 | 36 | 30 |
| switch-b2 | inter-pair | 6.887 | 37.891 | 35 | 34 |
| switch-b2 | lo | 6.887 | 37.891 | 1 | 1 |
| switch-b2 | mgmt | 6.887 | 37.891 | 298 | 263 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 37.888 | 40.888 | 24 | 23 |
| switch-a1 | ether2 | 37.888 | 40.888 | 12 | 11 |
| switch-a1 | ether3 | 37.888 | 40.888 | 61 | 66 |
| switch-a1 | ether4 | 37.888 | 40.888 | 65 | 61 |
| switch-a1 | host2 | 37.888 | 40.888 | 65 | 61 |
| switch-a1 | inter-pair | 37.888 | 40.888 | 61 | 66 |
| switch-a1 | mgmt | 37.888 | 40.888 | 24 | 23 |
| switch-a2 | ether1 | 37.896 | 40.896 | 29 | 22 |
| switch-a2 | ether2 | 37.896 | 40.896 | 11 | 12 |
| switch-a2 | ether3 | 37.896 | 40.896 | 5 | 7 |
| switch-a2 | ether4 | 37.896 | 40.896 | 6 | 3 |
| switch-a2 | host2 | 37.896 | 40.896 | 6 | 3 |
| switch-a2 | inter-pair | 37.896 | 40.896 | 5 | 7 |
| switch-a2 | mgmt | 37.896 | 40.896 | 29 | 22 |
| switch-b1 | ether1 | 37.890 | 40.890 | 24 | 23 |
| switch-b1 | ether2 | 37.890 | 40.890 | 12 | 12 |
| switch-b1 | ether3 | 37.890 | 40.890 | 64 | 59 |
| switch-b1 | ether4 | 37.890 | 40.890 | 63 | 59 |
| switch-b1 | host1 | 37.890 | 40.890 | 63 | 59 |
| switch-b1 | inter-pair | 37.890 | 40.890 | 64 | 59 |
| switch-b1 | lo | 37.890 | 40.890 | 1 | 1 |
| switch-b1 | mgmt | 37.890 | 40.890 | 26 | 25 |
| switch-b2 | ether1 | 37.891 | 40.891 | 24 | 23 |
| switch-b2 | ether2 | 37.891 | 40.891 | 12 | 12 |
| switch-b2 | ether3 | 37.891 | 40.891 | 7 | 5 |
| switch-b2 | ether4 | 37.891 | 40.891 | 7 | 3 |
| switch-b2 | host1 | 37.891 | 40.891 | 7 | 3 |
| switch-b2 | inter-pair | 37.891 | 40.891 | 7 | 5 |
| switch-b2 | lo | 37.891 | 40.891 | 1 | 1 |
| switch-b2 | mgmt | 37.891 | 40.891 | 26 | 25 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 42 samples, 0 unreachable, longest interval 1.00111 s.
- host2 · 42 samples, 0 unreachable, longest interval 1.00072 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.114 | 2.887 | 61 | 61 |
| host1 | eth2 | -0.114 | 2.887 | 3 | 3 |
| host2 | eth1 | -0.113 | 2.888 | 61 | 60 |
| host2 | eth2 | -0.113 | 2.888 | 3 | 2 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.887 | 6.888 | 79 | 80 |
| host1 | eth2 | 2.887 | 6.888 | 3 | 4 |
| host2 | eth1 | 2.888 | 6.889 | 80 | 80 |
| host2 | eth2 | 2.888 | 6.889 | 3 | 4 |

**Reboot switch-a2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.888 | 37.892 | 627 | 634 |
| host1 | eth2 | 6.888 | 37.892 | 30 | 36 |
| host2 | eth1 | 6.889 | 37.893 | 627 | 635 |
| host2 | eth2 | 6.889 | 37.893 | 34 | 35 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 37.892 | 40.893 | 61 | 66 |
| host1 | eth2 | 37.892 | 40.893 | 3 | 8 |
| host2 | eth1 | 37.893 | 40.893 | 61 | 65 |
| host2 | eth2 | 37.893 | 40.893 | 3 | 5 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.942 | test | reboot-a-secondary started in lab two-pair |
| -1.386 | state | lab state before the test, try 1: pass |
| -1.351 | switch-a1 log | script,info networka reboot-a-secondary start |
| -1.319 | switch-a2 log | script,info networka reboot-a-secondary start |
| -1.283 | switch-b1 log | script,info networka reboot-a-secondary start |
| -1.251 | switch-b2 log | script,info networka reboot-a-secondary start |
| -1.248 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.116 | state | check before the steps: pass |
| -0.116 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.116 | state | All four switches run with spanning tree off. pass |
| -0.116 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.116 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.116 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.116 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.116 | state | watching host bonds on host1, host2 |
| -0.115 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.115 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.115 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.114 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.114 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c0:52:03 |
| -0.114 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c0:52:03 |
| -0.113 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:0f:3b:03 |
| -0.113 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:0f:3b:03 |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.853 | quiet window | clean |
| 3.853 | step | Baseline |
| 7.854 | step | Reboot switch-a2 |
| 7.957 | reboot | dispatching the reboot to switch-a2 |
| 8.000 | reboot | switch-a2 command returned: accepted |
| 8.886 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 11.890 | host2 eth2 | eligible yes → no |
| 13.890 | host2 eth2 | partner system 52:54:00:0f:3b:03 → 52:54:00:ac:e5:03 |
| 14.493 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 14.493 | switch-a1 log | bridge,warning "bridge" peer link down |
| 14.890 | host2 eth2 | partner system 52:54:00:ac:e5:03 → 52:54:00:0f:3b:03 |
| 14.893 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 16.326 | recovery | full lab state after reboot of switch-a2: fail |
| 16.891 | host2 eth2 | eligible no → yes |
| 22.488 | recovery | full lab state after reboot of switch-a2: pass |
| 38.488 | step | Reboot recovery |
| 41.489 | state | MLAG-state sampling stopped |
| 41.489 | state | host-bond sampling stopped |
| 41.490 | steps | last step ended |
| 43.227 | state | check after the steps: pass |
| 43.227 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 43.227 | state | All four switches run with spanning tree off. pass |
| 43.227 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 43.227 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 43.227 | state | Both cables of every host are eligible in its LACP bond. pass |
| 43.227 | streams | measurement ended; captures wait for final replies |
| 43.738 | stopped | captures and streams stopped |
| 43.764 | switch-a1 log | script,info networka reboot-a-secondary end |
| 43.797 | switch-a2 log | script,info networka reboot-a-secondary end |
| 43.837 | switch-b1 log | script,info networka reboot-a-secondary end |
| 43.869 | switch-b2 log | script,info networka reboot-a-secondary end |
| 43.874 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
