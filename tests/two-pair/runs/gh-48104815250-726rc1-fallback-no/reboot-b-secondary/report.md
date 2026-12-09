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

- Uptime before dispatch was 232 s. The switch reported 5 s at +8.38767 s.
- Full lab state was pass at +21.8851 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 50 samples, 0 unreachable, longest interval 1.00011 s.
- switch-a2 · 50 samples, 0 unreachable, longest interval 1.00016 s.
- switch-b1 · 50 samples, 0 unreachable, longest interval 1.00062 s.
- switch-b2 · 44 samples, 2 unreachable, longest interval 5.00925 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b2**: first state other than connected: switch-b1 connecting at 8.882 s; first unreachable sample: switch-b2 at 8.882 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.121 | 3.880 | 32 | 29 |
| switch-a1 | ether2 | -0.121 | 3.880 | 10 | 10 |
| switch-a1 | ether3 | -0.121 | 3.880 | 68 | 68 |
| switch-a1 | ether4 | -0.121 | 3.880 | 68 | 68 |
| switch-a1 | host2 | -0.121 | 3.880 | 68 | 68 |
| switch-a1 | inter-pair | -0.121 | 3.880 | 68 | 68 |
| switch-a1 | mgmt | -0.121 | 3.880 | 31 | 28 |
| switch-a2 | ether1 | -0.120 | 3.880 | 33 | 32 |
| switch-a2 | ether2 | -0.120 | 3.880 | 10 | 10 |
| switch-a2 | ether3 | -0.120 | 3.880 | 3 | 4 |
| switch-a2 | ether4 | -0.120 | 3.880 | 3 | 3 |
| switch-a2 | host2 | -0.120 | 3.880 | 3 | 3 |
| switch-a2 | inter-pair | -0.120 | 3.880 | 3 | 4 |
| switch-a2 | mgmt | -0.120 | 3.880 | 32 | 31 |
| switch-b1 | ether1 | -0.120 | 3.881 | 30 | 26 |
| switch-b1 | ether2 | -0.120 | 3.881 | 10 | 10 |
| switch-b1 | ether3 | -0.120 | 3.881 | 79 | 80 |
| switch-b1 | ether4 | -0.120 | 3.881 | 79 | 79 |
| switch-b1 | host1 | -0.120 | 3.881 | 79 | 79 |
| switch-b1 | inter-pair | -0.120 | 3.881 | 79 | 80 |
| switch-b1 | mgmt | -0.120 | 3.881 | 28 | 26 |
| switch-b2 | ether1 | -0.119 | 3.882 | 37 | 36 |
| switch-b2 | ether2 | -0.119 | 3.882 | 10 | 10 |
| switch-b2 | ether3 | -0.119 | 3.882 | 3 | 4 |
| switch-b2 | ether4 | -0.119 | 3.882 | 3 | 4 |
| switch-b2 | host1 | -0.119 | 3.882 | 3 | 4 |
| switch-b2 | inter-pair | -0.119 | 3.882 | 3 | 4 |
| switch-b2 | mgmt | -0.119 | 3.882 | 36 | 35 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.880 | 7.880 | 30 | 28 |
| switch-a1 | ether2 | 3.880 | 7.880 | 10 | 14 |
| switch-a1 | ether3 | 3.880 | 7.880 | 81 | 82 |
| switch-a1 | ether4 | 3.880 | 7.880 | 81 | 81 |
| switch-a1 | host2 | 3.880 | 7.880 | 81 | 81 |
| switch-a1 | inter-pair | 3.880 | 7.880 | 81 | 82 |
| switch-a1 | mgmt | 3.880 | 7.880 | 30 | 28 |
| switch-a2 | ether1 | 3.880 | 7.881 | 28 | 28 |
| switch-a2 | ether2 | 3.880 | 7.881 | 14 | 10 |
| switch-a2 | ether3 | 3.880 | 7.881 | 4 | 9 |
| switch-a2 | ether4 | 3.880 | 7.881 | 8 | 4 |
| switch-a2 | host2 | 3.880 | 7.881 | 8 | 4 |
| switch-a2 | inter-pair | 3.880 | 7.881 | 4 | 9 |
| switch-a2 | mgmt | 3.880 | 7.881 | 28 | 28 |
| switch-b1 | ether1 | 3.881 | 7.881 | 25 | 20 |
| switch-b1 | ether2 | 3.881 | 7.881 | 6 | 11 |
| switch-b1 | ether3 | 3.881 | 7.881 | 61 | 61 |
| switch-b1 | ether4 | 3.881 | 7.881 | 61 | 61 |
| switch-b1 | host1 | 3.881 | 7.881 | 80 | 80 |
| switch-b1 | inter-pair | 3.881 | 7.881 | 80 | 80 |
| switch-b1 | mgmt | 3.881 | 7.881 | 34 | 28 |
| switch-b2 | ether1 | 3.882 | 7.882 | 30 | 28 |
| switch-b2 | ether2 | 3.882 | 7.882 | 15 | 10 |
| switch-b2 | ether3 | 3.882 | 7.882 | 9 | 3 |
| switch-b2 | ether4 | 3.882 | 7.882 | 9 | 4 |
| switch-b2 | host1 | 3.882 | 7.882 | 9 | 4 |
| switch-b2 | inter-pair | 3.882 | 7.882 | 9 | 3 |
| switch-b2 | lo | 3.882 | 7.882 | 1 | 1 |
| switch-b2 | mgmt | 3.882 | 7.882 | 32 | 30 |

**Reboot switch-b2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.880 | 45.884 | 385 | 325 |
| switch-a1 | ether2 | 7.880 | 45.884 | 98 | 106 |
| switch-a1 | ether3 | 7.880 | 45.884 | 770 | 770 |
| switch-a1 | ether4 | 7.880 | 45.884 | 774 | 767 |
| switch-a1 | host2 | 7.880 | 45.884 | 774 | 767 |
| switch-a1 | inter-pair | 7.880 | 45.884 | 770 | 770 |
| switch-a1 | lo | 7.880 | 45.884 | 1 | 1 |
| switch-a1 | mgmt | 7.880 | 45.884 | 387 | 323 |
| switch-a2 | ether1 | 7.881 | 45.884 | 386 | 339 |
| switch-a2 | ether2 | 7.881 | 45.884 | 106 | 98 |
| switch-a2 | ether3 | 7.881 | 45.884 | 40 | 48 |
| switch-a2 | ether4 | 7.881 | 45.884 | 51 | 37 |
| switch-a2 | host2 | 7.881 | 45.884 | 51 | 37 |
| switch-a2 | inter-pair | 7.881 | 45.884 | 40 | 48 |
| switch-a2 | lo | 7.881 | 45.884 | 1 | 1 |
| switch-a2 | mgmt | 7.881 | 45.884 | 388 | 337 |
| switch-b1 | ether1 | 7.881 | 45.885 | 399 | 344 |
| switch-b1 | ether2 | 7.881 | 45.885 | 75 | 87 |
| switch-b1 | ether3 | 7.881 | 45.885 | 792 | 790 |
| switch-b1 | ether4 | 7.881 | 45.885 | 796 | 788 |
| switch-b1 | bridge | 7.881 | 45.885 | 4 | 0 |
| switch-b1 | host1 | 7.881 | 45.885 | 777 | 769 |
| switch-b1 | inter-pair | 7.881 | 45.885 | 773 | 771 |
| switch-b1 | lo | 7.881 | 45.885 | 1 | 1 |
| switch-b1 | mgmt | 7.881 | 45.885 | 391 | 333 |
| switch-b2 | ether1 | 7.882 | 44.972 | 418 | 341 |
| switch-b2 | ether2 | 7.882 | 44.972 | 74 | 66 |
| switch-b2 | ether3 | 7.882 | 44.972 | 42 | 31 |
| switch-b2 | ether4 | 7.882 | 44.972 | 38 | 28 |
| switch-b2 | bridge | 7.882 | 44.972 | 9 | 0 |
| switch-b2 | host1 | 7.882 | 44.972 | 38 | 28 |
| switch-b2 | inter-pair | 7.882 | 44.972 | 42 | 31 |
| switch-b2 | lo | 7.882 | 44.972 | 2 | 2 |
| switch-b2 | mgmt | 7.882 | 44.972 | 391 | 323 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 45.884 | 48.884 | 26 | 19 |
| switch-a1 | ether2 | 45.884 | 48.884 | 8 | 8 |
| switch-a1 | ether3 | 45.884 | 48.884 | 60 | 61 |
| switch-a1 | ether4 | 45.884 | 48.884 | 61 | 61 |
| switch-a1 | host2 | 45.884 | 48.884 | 61 | 61 |
| switch-a1 | inter-pair | 45.884 | 48.884 | 60 | 61 |
| switch-a1 | mgmt | 45.884 | 48.884 | 26 | 19 |
| switch-a2 | ether1 | 45.884 | 48.884 | 26 | 19 |
| switch-a2 | ether2 | 45.884 | 48.884 | 8 | 8 |
| switch-a2 | ether3 | 45.884 | 48.884 | 2 | 3 |
| switch-a2 | ether4 | 45.884 | 48.884 | 3 | 3 |
| switch-a2 | host2 | 45.884 | 48.884 | 3 | 3 |
| switch-a2 | inter-pair | 45.884 | 48.884 | 2 | 3 |
| switch-a2 | mgmt | 45.884 | 48.884 | 26 | 19 |
| switch-b1 | ether1 | 45.885 | 48.885 | 26 | 18 |
| switch-b1 | ether2 | 45.885 | 48.885 | 13 | 8 |
| switch-b1 | ether3 | 45.885 | 48.885 | 65 | 61 |
| switch-b1 | ether4 | 45.885 | 48.885 | 65 | 61 |
| switch-b1 | host1 | 45.885 | 48.885 | 65 | 61 |
| switch-b1 | inter-pair | 45.885 | 48.885 | 65 | 61 |
| switch-b1 | lo | 45.885 | 48.885 | 1 | 1 |
| switch-b1 | mgmt | 45.885 | 48.885 | 29 | 20 |
| switch-b2 | ether1 | 44.972 | 47.972 | 24 | 24 |
| switch-b2 | ether2 | 44.972 | 47.972 | 6 | 6 |
| switch-b2 | ether3 | 44.972 | 47.972 | 3 | 3 |
| switch-b2 | ether4 | 44.972 | 47.972 | 3 | 3 |
| switch-b2 | host1 | 44.972 | 47.972 | 3 | 3 |
| switch-b2 | inter-pair | 44.972 | 47.972 | 3 | 3 |
| switch-b2 | mgmt | 44.972 | 47.972 | 24 | 24 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 49 samples, 0 unreachable, longest interval 1.00255 s.
- host2 · 49 samples, 0 unreachable, longest interval 1.00274 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.117 | 3.883 | 80 | 79 |
| host1 | eth2 | -0.117 | 3.883 | 4 | 3 |
| host2 | eth1 | -0.118 | 3.883 | 80 | 79 |
| host2 | eth2 | -0.118 | 3.883 | 4 | 4 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.883 | 7.885 | 81 | 82 |
| host1 | eth2 | 3.883 | 7.885 | 3 | 9 |
| host2 | eth1 | 3.883 | 7.886 | 82 | 82 |
| host2 | eth2 | 3.883 | 7.886 | 4 | 8 |

**Reboot switch-b2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.885 | 44.893 | 748 | 756 |
| host1 | eth2 | 7.885 | 44.893 | 35 | 43 |
| host2 | eth1 | 7.886 | 44.894 | 748 | 755 |
| host2 | eth2 | 7.886 | 44.894 | 36 | 50 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 44.893 | 47.894 | 59 | 58 |
| host1 | eth2 | 44.893 | 47.894 | 3 | 3 |
| host2 | eth1 | 44.894 | 47.894 | 58 | 59 |
| host2 | eth2 | 44.894 | 47.894 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.046 | test | reboot-b-secondary started in lab two-pair |
| -1.441 | state | lab state before the test, try 1: pass |
| -1.406 | switch-a1 log | script,info networka reboot-b-secondary start |
| -1.370 | switch-a2 log | script,info networka reboot-b-secondary start |
| -1.327 | switch-b1 log | script,info networka reboot-b-secondary start |
| -1.291 | switch-b2 log | script,info networka reboot-b-secondary start |
| -1.290 | switch log | marker 'networka reboot-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.121 | state | check before the steps: pass |
| -0.121 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.121 | state | All four switches run with spanning tree off. pass |
| -0.121 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.121 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.121 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.121 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.121 | state | watching host bonds on host1, host2 |
| -0.121 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.120 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.120 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.119 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.118 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:90:50:03 |
| -0.118 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:90:50:03 |
| -0.117 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:f3:c2:03 |
| -0.117 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:f3:c2:03 |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.894 | quiet window | clean |
| 3.895 | step | Baseline |
| 7.895 | step | Reboot switch-b2 |
| 8.008 | reboot | dispatching the reboot to switch-b2 |
| 8.047 | switch-b1 log | bridge,warning "bridge" peer rebooted |
| 8.047 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.049 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 8.049 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.052 | reboot | switch-b2 command returned: accepted |
| 8.882 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.882 | switch-b2 MLAG | unreachable: Device did not acknowledge the command |
| 10.888 | host1 eth2 | eligible yes → no |
| 13.889 | host1 eth2 | aggregator 2 → 1, partner system 52:54:00:f3:c2:03 → 00:00:00:00:00:00 |
| 14.892 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.889 | host1 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:cd:68:03 |
| 17.578 | recovery | full lab state after reboot of switch-b2: fail |
| 20.765 | switch-b2 log | bridge,warning "bridge" peer link down |
| 23.061 | switch-b2 log | interface,info inter-pair link down |
| 23.061 | switch-b2 log | interface,info inter-pair link up |
| 23.066 | switch-b2 log | interface,info host1 link down |
| 23.066 | switch-b2 log | interface,info host1 link up |
| 23.714 | recovery | full lab state after reboot of switch-b2: fail |
| 23.883 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.890 | host1 eth2 | aggregator 1 → 2, eligible no → yes, partner system 52:54:00:cd:68:03 → 52:54:00:f3:c2:03 |
| 23.970 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 29.893 | recovery | full lab state after reboot of switch-b2: pass |
| 45.893 | step | Reboot recovery |
| 48.895 | state | MLAG-state sampling stopped |
| 48.895 | state | host-bond sampling stopped |
| 48.895 | steps | last step ended |
| 50.667 | state | check after the steps: pass |
| 50.667 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 50.667 | state | All four switches run with spanning tree off. pass |
| 50.667 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 50.667 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 50.667 | state | Both cables of every host are eligible in its LACP bond. pass |
| 50.667 | streams | measurement ended; captures wait for final replies |
| 51.180 | stopped | captures and streams stopped |
| 51.202 | switch-a1 log | script,info networka reboot-b-secondary end |
| 51.223 | switch-a2 log | script,info networka reboot-b-secondary end |
| 51.263 | switch-b1 log | script,info networka reboot-b-secondary end |
| 51.289 | switch-b2 log | script,info networka reboot-b-secondary end |
| 51.291 | switch log | marker 'networka reboot-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
