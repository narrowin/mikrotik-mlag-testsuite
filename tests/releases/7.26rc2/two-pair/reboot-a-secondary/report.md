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

- Uptime before dispatch was 256 s. The switch reported 6 s at +9.24069 s.
- Full lab state was pass at +16.6459 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 44 samples, 0 unreachable, longest interval 1.00011 s.
- switch-a2 · 39 samples, 2 unreachable, longest interval 5.00793 s.
- switch-b1 · 44 samples, 0 unreachable, longest interval 1.00087 s.
- switch-b2 · 44 samples, 0 unreachable, longest interval 1.00086 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2**: first state other than connected: switch-a1 connecting at 8.884 s; first unreachable sample: switch-a2 at 8.884 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.117 | 2.883 | 23 | 20 |
| switch-a1 | ether2 | -0.117 | 2.883 | 6 | 6 |
| switch-a1 | ether3 | -0.117 | 2.883 | 46 | 46 |
| switch-a1 | ether4 | -0.117 | 2.883 | 46 | 47 |
| switch-a1 | host2 | -0.117 | 2.883 | 46 | 47 |
| switch-a1 | inter-pair | -0.117 | 2.883 | 46 | 46 |
| switch-a1 | mgmt | -0.117 | 2.883 | 22 | 19 |
| switch-a2 | ether1 | -0.117 | 2.884 | 22 | 22 |
| switch-a2 | ether2 | -0.117 | 2.884 | 6 | 6 |
| switch-a2 | ether3 | -0.117 | 2.884 | 3 | 3 |
| switch-a2 | ether4 | -0.117 | 2.884 | 3 | 3 |
| switch-a2 | host2 | -0.117 | 2.884 | 3 | 3 |
| switch-a2 | inter-pair | -0.117 | 2.884 | 3 | 3 |
| switch-a2 | mgmt | -0.117 | 2.884 | 21 | 21 |
| switch-b1 | ether1 | -0.116 | 2.884 | 29 | 25 |
| switch-b1 | ether2 | -0.116 | 2.884 | 8 | 8 |
| switch-b1 | ether3 | -0.116 | 2.884 | 44 | 44 |
| switch-b1 | ether4 | -0.116 | 2.884 | 44 | 45 |
| switch-b1 | host1 | -0.116 | 2.884 | 44 | 45 |
| switch-b1 | inter-pair | -0.116 | 2.884 | 44 | 44 |
| switch-b1 | mgmt | -0.116 | 2.884 | 28 | 24 |
| switch-b2 | ether1 | -0.116 | 2.885 | 50 | 44 |
| switch-b2 | ether2 | -0.116 | 2.885 | 8 | 8 |
| switch-b2 | ether3 | -0.116 | 2.885 | 3 | 3 |
| switch-b2 | ether4 | -0.116 | 2.885 | 3 | 3 |
| switch-b2 | host1 | -0.116 | 2.885 | 3 | 3 |
| switch-b2 | inter-pair | -0.116 | 2.885 | 3 | 3 |
| switch-b2 | mgmt | -0.116 | 2.885 | 49 | 43 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.883 | 6.884 | 31 | 29 |
| switch-a1 | ether2 | 2.883 | 6.884 | 10 | 10 |
| switch-a1 | ether3 | 2.883 | 6.884 | 80 | 80 |
| switch-a1 | ether4 | 2.883 | 6.884 | 80 | 79 |
| switch-a1 | host2 | 2.883 | 6.884 | 80 | 79 |
| switch-a1 | inter-pair | 2.883 | 6.884 | 80 | 80 |
| switch-a1 | mgmt | 2.883 | 6.884 | 31 | 29 |
| switch-a2 | ether1 | 2.884 | 6.884 | 29 | 29 |
| switch-a2 | ether2 | 2.884 | 6.884 | 10 | 10 |
| switch-a2 | ether3 | 2.884 | 6.884 | 4 | 3 |
| switch-a2 | ether4 | 2.884 | 6.884 | 3 | 4 |
| switch-a2 | host2 | 2.884 | 6.884 | 3 | 4 |
| switch-a2 | inter-pair | 2.884 | 6.884 | 4 | 3 |
| switch-a2 | mgmt | 2.884 | 6.884 | 29 | 29 |
| switch-b1 | ether1 | 2.884 | 6.885 | 31 | 30 |
| switch-b1 | ether2 | 2.884 | 6.885 | 10 | 10 |
| switch-b1 | ether3 | 2.884 | 6.885 | 82 | 82 |
| switch-b1 | ether4 | 2.884 | 6.885 | 82 | 82 |
| switch-b1 | host1 | 2.884 | 6.885 | 82 | 82 |
| switch-b1 | inter-pair | 2.884 | 6.885 | 82 | 82 |
| switch-b1 | mgmt | 2.884 | 6.885 | 31 | 30 |
| switch-b2 | ether1 | 2.885 | 6.885 | 32 | 31 |
| switch-b2 | ether2 | 2.885 | 6.885 | 10 | 10 |
| switch-b2 | ether3 | 2.885 | 6.885 | 3 | 4 |
| switch-b2 | ether4 | 2.885 | 6.885 | 3 | 4 |
| switch-b2 | host1 | 2.885 | 6.885 | 3 | 4 |
| switch-b2 | inter-pair | 2.885 | 6.885 | 3 | 4 |
| switch-b2 | mgmt | 2.885 | 6.885 | 32 | 31 |

**Reboot switch-a2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.884 | 39.887 | 317 | 275 |
| switch-a1 | ether2 | 6.884 | 39.887 | 63 | 75 |
| switch-a1 | ether3 | 6.884 | 39.887 | 670 | 669 |
| switch-a1 | ether4 | 6.884 | 39.887 | 674 | 666 |
| switch-a1 | bridge | 6.884 | 39.887 | 4 | 0 |
| switch-a1 | host2 | 6.884 | 39.887 | 674 | 666 |
| switch-a1 | inter-pair | 6.884 | 39.887 | 670 | 669 |
| switch-a1 | lo | 6.884 | 39.887 | 1 | 1 |
| switch-a1 | mgmt | 6.884 | 39.887 | 319 | 274 |
| switch-a2 | ether1 | 6.884 | 40.170 | 330 | 288 |
| switch-a2 | ether2 | 6.884 | 40.170 | 64 | 56 |
| switch-a2 | ether3 | 6.884 | 40.170 | 38 | 28 |
| switch-a2 | ether4 | 6.884 | 40.170 | 38 | 25 |
| switch-a2 | bridge | 6.884 | 40.170 | 9 | 0 |
| switch-a2 | host2 | 6.884 | 40.170 | 38 | 25 |
| switch-a2 | inter-pair | 6.884 | 40.170 | 38 | 28 |
| switch-a2 | lo | 6.884 | 40.170 | 1 | 1 |
| switch-a2 | mgmt | 6.884 | 40.170 | 299 | 267 |
| switch-b1 | ether1 | 6.885 | 39.891 | 319 | 277 |
| switch-b1 | ether2 | 6.885 | 39.891 | 87 | 95 |
| switch-b1 | ether3 | 6.885 | 39.891 | 669 | 670 |
| switch-b1 | ether4 | 6.885 | 39.891 | 673 | 665 |
| switch-b1 | host1 | 6.885 | 39.891 | 673 | 665 |
| switch-b1 | inter-pair | 6.885 | 39.891 | 669 | 670 |
| switch-b1 | lo | 6.885 | 39.891 | 1 | 1 |
| switch-b1 | mgmt | 6.885 | 39.891 | 321 | 276 |
| switch-b2 | ether1 | 6.885 | 39.889 | 318 | 283 |
| switch-b2 | ether2 | 6.885 | 39.889 | 95 | 87 |
| switch-b2 | ether3 | 6.885 | 39.889 | 35 | 44 |
| switch-b2 | ether4 | 6.885 | 39.889 | 47 | 32 |
| switch-b2 | host1 | 6.885 | 39.889 | 47 | 32 |
| switch-b2 | inter-pair | 6.885 | 39.889 | 35 | 44 |
| switch-b2 | lo | 6.885 | 39.889 | 1 | 1 |
| switch-b2 | mgmt | 6.885 | 39.889 | 320 | 281 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 39.887 | 42.887 | 23 | 22 |
| switch-a1 | ether2 | 39.887 | 42.887 | 6 | 6 |
| switch-a1 | ether3 | 39.887 | 42.887 | 61 | 61 |
| switch-a1 | ether4 | 39.887 | 42.887 | 61 | 61 |
| switch-a1 | host2 | 39.887 | 42.887 | 61 | 61 |
| switch-a1 | inter-pair | 39.887 | 42.887 | 61 | 61 |
| switch-a1 | mgmt | 39.887 | 42.887 | 23 | 22 |
| switch-a2 | ether1 | 40.170 | 43.170 | 29 | 22 |
| switch-a2 | ether2 | 40.170 | 43.170 | 6 | 6 |
| switch-a2 | ether3 | 40.170 | 43.170 | 3 | 3 |
| switch-a2 | ether4 | 40.170 | 43.170 | 3 | 3 |
| switch-a2 | host2 | 40.170 | 43.170 | 3 | 3 |
| switch-a2 | inter-pair | 40.170 | 43.170 | 3 | 3 |
| switch-a2 | mgmt | 40.170 | 43.170 | 29 | 22 |
| switch-b1 | ether1 | 39.891 | 42.891 | 24 | 24 |
| switch-b1 | ether2 | 39.891 | 42.891 | 8 | 8 |
| switch-b1 | ether3 | 39.891 | 42.891 | 61 | 61 |
| switch-b1 | ether4 | 39.891 | 42.891 | 61 | 61 |
| switch-b1 | host1 | 39.891 | 42.891 | 61 | 61 |
| switch-b1 | inter-pair | 39.891 | 42.891 | 61 | 61 |
| switch-b1 | mgmt | 39.891 | 42.891 | 24 | 24 |
| switch-b2 | ether1 | 39.889 | 42.889 | 24 | 22 |
| switch-b2 | ether2 | 39.889 | 42.889 | 8 | 8 |
| switch-b2 | ether3 | 39.889 | 42.889 | 3 | 2 |
| switch-b2 | ether4 | 39.889 | 42.889 | 3 | 3 |
| switch-b2 | host1 | 39.889 | 42.889 | 3 | 3 |
| switch-b2 | inter-pair | 39.889 | 42.889 | 3 | 2 |
| switch-b2 | mgmt | 39.889 | 42.889 | 24 | 22 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 44 samples, 0 unreachable, longest interval 1.00122 s.
- host2 · 44 samples, 0 unreachable, longest interval 1.00043 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.115 | 2.885 | 60 | 61 |
| host1 | eth2 | -0.115 | 2.885 | 3 | 2 |
| host2 | eth1 | -0.115 | 2.886 | 61 | 61 |
| host2 | eth2 | -0.115 | 2.886 | 3 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.885 | 6.885 | 80 | 80 |
| host1 | eth2 | 2.885 | 6.885 | 4 | 4 |
| host2 | eth1 | 2.886 | 6.886 | 80 | 80 |
| host2 | eth2 | 2.886 | 6.886 | 3 | 4 |

**Reboot switch-a2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.885 | 39.892 | 668 | 675 |
| host1 | eth2 | 6.885 | 39.892 | 32 | 47 |
| host2 | eth1 | 6.886 | 39.890 | 668 | 676 |
| host2 | eth2 | 6.886 | 39.890 | 32 | 43 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 39.892 | 42.894 | 59 | 58 |
| host1 | eth2 | 39.892 | 42.894 | 2 | 3 |
| host2 | eth1 | 39.890 | 42.891 | 61 | 61 |
| host2 | eth2 | 39.890 | 42.891 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.034 | test | reboot-a-secondary started in lab two-pair |
| -1.423 | state | lab state before the test, try 1: pass |
| -1.386 | switch-a1 log | script,info networka reboot-a-secondary start |
| -1.355 | switch-a2 log | script,info networka reboot-a-secondary start |
| -1.330 | switch-b1 log | script,info networka reboot-a-secondary start |
| -1.277 | switch-b2 log | script,info networka reboot-a-secondary start |
| -1.272 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.118 | state | check before the steps: pass |
| -0.118 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.118 | state | All four switches run with spanning tree off. pass |
| -0.118 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.118 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.118 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.117 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.117 | state | watching host bonds on host1, host2 |
| -0.117 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.117 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.116 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.116 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.115 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c4:04:03 |
| -0.115 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c4:04:03 |
| -0.115 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:03:dd:03 |
| -0.115 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:03:dd:03 |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.870 | quiet window | clean |
| 3.870 | step | Baseline |
| 7.870 | step | Reboot switch-a2 |
| 7.970 | reboot | dispatching the reboot to switch-a2 |
| 8.007 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.008 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.009 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.011 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.013 | reboot | switch-a2 command returned: accepted |
| 8.884 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.884 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 10.887 | host2 eth2 | eligible yes → no; between 9.886 and 10.941 s |
| 13.887 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:03:dd:03 → 00:00:00:00:00:00; between 12.887 and 13.953 s |
| 14.892 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.888 | host2 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:0a:7f:03; between 15.887 and 16.953 s |
| 18.431 | recovery | full lab state after reboot of switch-a2: fail |
| 20.903 | switch-a2 log | bridge,warning "bridge" peer link down |
| 23.015 | switch-a2 log | interface,info inter-pair link down |
| 23.015 | switch-a2 log | interface,info inter-pair link up |
| 23.021 | switch-a2 log | interface,info host2 link down |
| 23.022 | switch-a2 log | interface,info host2 link up |
| 23.168 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.885 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.889 | host2 eth2 | aggregator 1 → 2, eligible no → yes, partner system 52:54:00:0a:7f:03 → 52:54:00:03:dd:03; between 22.888 and 23.938 s |
| 24.616 | recovery | full lab state after reboot of switch-a2: pass |
| 40.616 | step | Reboot recovery |
| 43.617 | state | MLAG-state sampling stopped |
| 43.617 | state | host-bond sampling stopped |
| 43.617 | steps | last step ended |
| 45.340 | state | check after the steps: pass |
| 45.340 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 45.340 | state | All four switches run with spanning tree off. pass |
| 45.340 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 45.340 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 45.340 | state | Both cables of every host are eligible in its LACP bond. pass |
| 45.340 | streams | measurement ended; captures wait for final replies |
| 45.850 | stopped | captures and streams stopped |
| 45.890 | switch-a1 log | script,info networka reboot-a-secondary end |
| 45.926 | switch-a2 log | script,info networka reboot-a-secondary end |
| 45.973 | switch-b1 log | script,info networka reboot-a-secondary end |
| 46.000 | switch-b2 log | script,info networka reboot-a-secondary end |
| 46.001 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
