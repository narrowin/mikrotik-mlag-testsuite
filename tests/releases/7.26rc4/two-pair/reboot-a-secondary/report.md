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

- Uptime before dispatch was 242 s. The switch reported 6 s at +9.20692 s.
- Full lab state was pass at +16.6182 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 44 samples, 0 unreachable, longest interval 1.00015 s.
- switch-a2 · 39 samples, 2 unreachable, longest interval 5.00856 s.
- switch-b1 · 44 samples, 0 unreachable, longest interval 1.00107 s.
- switch-b2 · 44 samples, 0 unreachable, longest interval 1.0012 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2**: first state other than connected: switch-a1 connecting at 8.882 s; first unreachable sample: switch-a2 at 8.882 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b2 connected, switch-b1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.119 | 3.881 | 56 | 47 |
| switch-a1 | ether2 | -0.119 | 3.881 | 10 | 14 |
| switch-a1 | ether3 | -0.119 | 3.881 | 73 | 74 |
| switch-a1 | ether4 | -0.119 | 3.881 | 73 | 74 |
| switch-a1 | host2 | -0.119 | 3.881 | 73 | 74 |
| switch-a1 | inter-pair | -0.119 | 3.881 | 73 | 74 |
| switch-a1 | mgmt | -0.119 | 3.881 | 55 | 46 |
| switch-a2 | ether1 | -0.119 | 3.881 | 61 | 51 |
| switch-a2 | ether2 | -0.119 | 3.881 | 12 | 8 |
| switch-a2 | ether3 | -0.119 | 3.881 | 4 | 9 |
| switch-a2 | ether4 | -0.119 | 3.881 | 7 | 3 |
| switch-a2 | host2 | -0.119 | 3.881 | 7 | 3 |
| switch-a2 | inter-pair | -0.119 | 3.881 | 4 | 9 |
| switch-a2 | mgmt | -0.119 | 3.881 | 60 | 50 |
| switch-b1 | ether1 | -0.117 | 3.885 | 61 | 57 |
| switch-b1 | ether2 | -0.117 | 3.885 | 9 | 14 |
| switch-b1 | ether3 | -0.117 | 3.885 | 72 | 71 |
| switch-b1 | ether4 | -0.117 | 3.885 | 72 | 72 |
| switch-b1 | host1 | -0.117 | 3.885 | 72 | 72 |
| switch-b1 | inter-pair | -0.117 | 3.885 | 72 | 71 |
| switch-b1 | mgmt | -0.117 | 3.885 | 60 | 56 |
| switch-b2 | ether1 | -0.119 | 3.882 | 56 | 51 |
| switch-b2 | ether2 | -0.119 | 3.882 | 15 | 10 |
| switch-b2 | ether3 | -0.119 | 3.882 | 9 | 4 |
| switch-b2 | ether4 | -0.119 | 3.882 | 9 | 4 |
| switch-b2 | host1 | -0.119 | 3.882 | 9 | 4 |
| switch-b2 | inter-pair | -0.119 | 3.882 | 9 | 4 |
| switch-b2 | lo | -0.119 | 3.882 | 1 | 1 |
| switch-b2 | mgmt | -0.119 | 3.882 | 57 | 52 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.881 | 7.881 | 31 | 26 |
| switch-a1 | ether2 | 3.881 | 7.881 | 8 | 8 |
| switch-a1 | ether3 | 3.881 | 7.881 | 82 | 82 |
| switch-a1 | ether4 | 3.881 | 7.881 | 82 | 81 |
| switch-a1 | host2 | 3.881 | 7.881 | 82 | 81 |
| switch-a1 | inter-pair | 3.881 | 7.881 | 82 | 82 |
| switch-a1 | mgmt | 3.881 | 7.881 | 31 | 26 |
| switch-a2 | ether1 | 3.881 | 7.882 | 28 | 26 |
| switch-a2 | ether2 | 3.881 | 7.882 | 10 | 10 |
| switch-a2 | ether3 | 3.881 | 7.882 | 3 | 3 |
| switch-a2 | ether4 | 3.881 | 7.882 | 4 | 4 |
| switch-a2 | host2 | 3.881 | 7.882 | 4 | 4 |
| switch-a2 | inter-pair | 3.881 | 7.882 | 3 | 3 |
| switch-a2 | mgmt | 3.881 | 7.882 | 28 | 26 |
| switch-b1 | ether1 | 3.885 | 7.886 | 32 | 32 |
| switch-b1 | ether2 | 3.885 | 7.886 | 10 | 10 |
| switch-b1 | ether3 | 3.885 | 7.886 | 80 | 80 |
| switch-b1 | ether4 | 3.885 | 7.886 | 80 | 80 |
| switch-b1 | host1 | 3.885 | 7.886 | 80 | 80 |
| switch-b1 | inter-pair | 3.885 | 7.886 | 80 | 80 |
| switch-b1 | mgmt | 3.885 | 7.886 | 32 | 32 |
| switch-b2 | ether1 | 3.882 | 7.882 | 27 | 27 |
| switch-b2 | ether2 | 3.882 | 7.882 | 10 | 10 |
| switch-b2 | ether3 | 3.882 | 7.882 | 3 | 3 |
| switch-b2 | ether4 | 3.882 | 7.882 | 3 | 4 |
| switch-b2 | host1 | 3.882 | 7.882 | 3 | 4 |
| switch-b2 | inter-pair | 3.882 | 7.882 | 3 | 3 |
| switch-b2 | mgmt | 3.882 | 7.882 | 27 | 27 |

**Reboot switch-a2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.881 | 39.885 | 308 | 272 |
| switch-a1 | ether2 | 7.881 | 39.885 | 59 | 69 |
| switch-a1 | ether3 | 7.881 | 39.885 | 650 | 649 |
| switch-a1 | ether4 | 7.881 | 39.885 | 654 | 646 |
| switch-a1 | bridge | 7.881 | 39.885 | 4 | 0 |
| switch-a1 | host2 | 7.881 | 39.885 | 654 | 646 |
| switch-a1 | inter-pair | 7.881 | 39.885 | 650 | 649 |
| switch-a1 | lo | 7.881 | 39.885 | 1 | 1 |
| switch-a1 | mgmt | 7.881 | 39.885 | 310 | 272 |
| switch-a2 | ether1 | 7.882 | 40.135 | 365 | 303 |
| switch-a2 | ether2 | 7.882 | 40.135 | 62 | 56 |
| switch-a2 | ether3 | 7.882 | 40.135 | 32 | 27 |
| switch-a2 | ether4 | 7.882 | 40.135 | 33 | 24 |
| switch-a2 | bridge | 7.882 | 40.135 | 10 | 0 |
| switch-a2 | host2 | 7.882 | 40.135 | 33 | 24 |
| switch-a2 | inter-pair | 7.882 | 40.135 | 32 | 27 |
| switch-a2 | lo | 7.882 | 40.135 | 1 | 1 |
| switch-a2 | mgmt | 7.882 | 40.135 | 338 | 281 |
| switch-b1 | ether1 | 7.886 | 39.890 | 315 | 281 |
| switch-b1 | ether2 | 7.886 | 39.890 | 83 | 87 |
| switch-b1 | ether3 | 7.886 | 39.890 | 650 | 651 |
| switch-b1 | ether4 | 7.886 | 39.890 | 654 | 647 |
| switch-b1 | host1 | 7.886 | 39.890 | 654 | 647 |
| switch-b1 | inter-pair | 7.886 | 39.890 | 650 | 651 |
| switch-b1 | lo | 7.886 | 39.890 | 1 | 1 |
| switch-b1 | mgmt | 7.886 | 39.890 | 317 | 281 |
| switch-b2 | ether1 | 7.882 | 39.886 | 320 | 291 |
| switch-b2 | ether2 | 7.882 | 39.886 | 87 | 83 |
| switch-b2 | ether3 | 7.882 | 39.886 | 35 | 39 |
| switch-b2 | ether4 | 7.882 | 39.886 | 42 | 31 |
| switch-b2 | host1 | 7.882 | 39.886 | 42 | 31 |
| switch-b2 | inter-pair | 7.882 | 39.886 | 35 | 39 |
| switch-b2 | lo | 7.882 | 39.886 | 1 | 1 |
| switch-b2 | mgmt | 7.882 | 39.886 | 322 | 290 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 39.885 | 42.885 | 24 | 24 |
| switch-a1 | ether2 | 39.885 | 42.885 | 6 | 6 |
| switch-a1 | ether3 | 39.885 | 42.885 | 60 | 60 |
| switch-a1 | ether4 | 39.885 | 42.885 | 60 | 60 |
| switch-a1 | host2 | 39.885 | 42.885 | 60 | 60 |
| switch-a1 | inter-pair | 39.885 | 42.885 | 60 | 60 |
| switch-a1 | mgmt | 39.885 | 42.885 | 24 | 24 |
| switch-a2 | ether1 | 40.135 | 43.135 | 30 | 22 |
| switch-a2 | ether2 | 40.135 | 43.135 | 6 | 6 |
| switch-a2 | ether3 | 40.135 | 43.135 | 3 | 3 |
| switch-a2 | ether4 | 40.135 | 43.135 | 3 | 3 |
| switch-a2 | host2 | 40.135 | 43.135 | 3 | 3 |
| switch-a2 | inter-pair | 40.135 | 43.135 | 3 | 3 |
| switch-a2 | mgmt | 40.135 | 43.135 | 30 | 21 |
| switch-b1 | ether1 | 39.890 | 42.891 | 24 | 23 |
| switch-b1 | ether2 | 39.890 | 42.891 | 8 | 8 |
| switch-b1 | ether3 | 39.890 | 42.891 | 60 | 61 |
| switch-b1 | ether4 | 39.890 | 42.891 | 60 | 61 |
| switch-b1 | host1 | 39.890 | 42.891 | 60 | 61 |
| switch-b1 | inter-pair | 39.890 | 42.891 | 60 | 61 |
| switch-b1 | mgmt | 39.890 | 42.891 | 24 | 23 |
| switch-b2 | ether1 | 39.886 | 42.887 | 23 | 22 |
| switch-b2 | ether2 | 39.886 | 42.887 | 7 | 7 |
| switch-b2 | ether3 | 39.886 | 42.887 | 3 | 2 |
| switch-b2 | ether4 | 39.886 | 42.887 | 3 | 3 |
| switch-b2 | host1 | 39.886 | 42.887 | 3 | 3 |
| switch-b2 | inter-pair | 39.886 | 42.887 | 3 | 2 |
| switch-b2 | mgmt | 39.886 | 42.887 | 23 | 22 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 44 samples, 0 unreachable, longest interval 1.00236 s.
- host2 · 44 samples, 0 unreachable, longest interval 1.00112 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.117 | 3.886 | 80 | 79 |
| host1 | eth2 | -0.117 | 3.886 | 4 | 9 |
| host2 | eth1 | -0.116 | 3.884 | 80 | 80 |
| host2 | eth2 | -0.116 | 3.884 | 4 | 8 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.886 | 7.887 | 82 | 82 |
| host1 | eth2 | 3.886 | 7.887 | 4 | 4 |
| host2 | eth1 | 3.884 | 7.884 | 82 | 81 |
| host2 | eth2 | 3.884 | 7.884 | 4 | 3 |

**Reboot switch-a2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.887 | 39.891 | 646 | 654 |
| host1 | eth2 | 7.887 | 39.891 | 30 | 42 |
| host2 | eth1 | 7.884 | 39.889 | 646 | 655 |
| host2 | eth2 | 7.884 | 39.889 | 32 | 40 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 39.891 | 42.891 | 59 | 59 |
| host1 | eth2 | 39.891 | 42.891 | 3 | 2 |
| host2 | eth1 | 39.889 | 42.890 | 59 | 59 |
| host2 | eth2 | 39.889 | 42.890 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.148 | test | reboot-a-secondary started in lab two-pair |
| -0.513 | state | lab state before the test, try 1: pass |
| -0.482 | switch-a1 log | script,info networka reboot-a-secondary start |
| -0.460 | switch-a2 log | script,info networka reboot-a-secondary start |
| -0.424 | switch-b1 log | script,info networka reboot-a-secondary start |
| -0.381 | switch-b2 log | script,info networka reboot-a-secondary start |
| -0.371 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.120 | state | check before the steps: pass |
| -0.120 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.120 | state | All four switches run with spanning tree off. pass |
| -0.120 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.120 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.120 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.120 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.120 | state | watching host bonds on host1, host2 |
| -0.119 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.119 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.119 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.117 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f9:b3:03 |
| -0.117 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f9:b3:03 |
| -0.117 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.116 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:50:06:03 |
| -0.116 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:50:06:03 |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.902 | quiet window | clean |
| 3.902 | step | Baseline |
| 7.902 | step | Reboot switch-a2 |
| 8.010 | reboot | dispatching the reboot to switch-a2 |
| 8.051 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.051 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.053 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.053 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.054 | reboot | switch-a2 command returned: accepted |
| 8.882 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.882 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 11.885 | host2 eth2 | eligible yes → no; between 10.884 and 11.935 s |
| 14.885 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:50:06:03 → 00:00:00:00:00:00; between 13.885 and 14.934 s |
| 14.891 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 15.885 | host2 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:4b:88:03; between 14.885 and 15.941 s |
| 16.209 | switch-a2 log | interface,info lo link up |
| 16.209 | switch-a2 log | interface,info mgmt link up |
| 16.209 | switch-a2 log | interface,info inter-pair link up |
| 16.209 | switch-a2 log | interface,info host2 link up |
| 18.449 | recovery | full lab state after reboot of switch-a2: fail |
| 20.968 | switch-a2 log | bridge,warning "bridge" peer link down |
| 23.053 | switch-a2 log | interface,info inter-pair link down |
| 23.053 | switch-a2 log | interface,info inter-pair link up |
| 23.060 | switch-a2 log | interface,info host2 link down |
| 23.062 | switch-a2 log | interface,info host2 link up |
| 23.133 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.883 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.887 | host2 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:4b:88:03 → 52:54:00:50:06:03; between 22.886 and 23.934 s |
| 24.628 | recovery | full lab state after reboot of switch-a2: pass |
| 40.629 | step | Reboot recovery |
| 43.630 | state | MLAG-state sampling stopped |
| 43.630 | state | host-bond sampling stopped |
| 43.630 | steps | last step ended |
| 44.479 | state | check after the steps: pass |
| 44.479 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 44.479 | state | All four switches run with spanning tree off. pass |
| 44.479 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 44.479 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 44.479 | state | Both cables of every host are eligible in its LACP bond. pass |
| 44.479 | streams | measurement ended; captures wait for final replies |
| 44.989 | stopped | captures and streams stopped |
| 45.020 | switch-a1 log | script,info networka reboot-a-secondary end |
| 45.059 | switch-a2 log | script,info networka reboot-a-secondary end |
| 45.098 | switch-b1 log | script,info networka reboot-a-secondary end |
| 45.128 | switch-b2 log | script,info networka reboot-a-secondary end |
| 45.131 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
