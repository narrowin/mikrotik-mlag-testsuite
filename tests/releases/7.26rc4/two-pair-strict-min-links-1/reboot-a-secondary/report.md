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

- Uptime before dispatch was 234 s. The switch reported 11 s at +15.0948 s.
- Full lab state was pass at +16.5781 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 44 samples, 0 unreachable, longest interval 1.00026 s.
- switch-a2 · 38 samples, 2 unreachable, longest interval 5.00696 s.
- switch-b1 · 44 samples, 0 unreachable, longest interval 1.00048 s.
- switch-b2 · 44 samples, 0 unreachable, longest interval 1.00027 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2**: first state other than connected: switch-a2 connecting at 7.884 s; first unreachable sample: switch-a2 at 8.884 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b2 connected, switch-b1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.117 | 2.883 | 56 | 44 |
| switch-a1 | ether2 | -0.117 | 2.883 | 6 | 6 |
| switch-a1 | ether3 | -0.117 | 2.883 | 55 | 55 |
| switch-a1 | ether4 | -0.117 | 2.883 | 55 | 55 |
| switch-a1 | host2 | -0.117 | 2.883 | 55 | 55 |
| switch-a1 | inter-pair | -0.117 | 2.883 | 55 | 55 |
| switch-a1 | mgmt | -0.117 | 2.883 | 56 | 44 |
| switch-a2 | ether1 | -0.117 | 2.884 | 159 | 109 |
| switch-a2 | ether2 | -0.117 | 2.884 | 9 | 9 |
| switch-a2 | ether3 | -0.117 | 2.884 | 2 | 3 |
| switch-a2 | ether4 | -0.117 | 2.884 | 3 | 3 |
| switch-a2 | host2 | -0.117 | 2.884 | 3 | 3 |
| switch-a2 | inter-pair | -0.117 | 2.884 | 2 | 3 |
| switch-a2 | mgmt | -0.117 | 2.884 | 158 | 108 |
| switch-b1 | ether1 | -0.116 | 2.884 | 146 | 109 |
| switch-b1 | ether2 | -0.116 | 2.884 | 7 | 7 |
| switch-b1 | ether3 | -0.116 | 2.884 | 41 | 41 |
| switch-b1 | ether4 | -0.116 | 2.884 | 41 | 40 |
| switch-b1 | host1 | -0.116 | 2.884 | 41 | 40 |
| switch-b1 | inter-pair | -0.116 | 2.884 | 41 | 41 |
| switch-b1 | mgmt | -0.116 | 2.884 | 145 | 108 |
| switch-b2 | ether1 | -0.116 | 2.884 | 150 | 105 |
| switch-b2 | ether2 | -0.116 | 2.884 | 7 | 7 |
| switch-b2 | ether3 | -0.116 | 2.884 | 3 | 2 |
| switch-b2 | ether4 | -0.116 | 2.884 | 2 | 3 |
| switch-b2 | host1 | -0.116 | 2.884 | 2 | 3 |
| switch-b2 | inter-pair | -0.116 | 2.884 | 3 | 2 |
| switch-b2 | mgmt | -0.116 | 2.884 | 149 | 104 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.883 | 6.884 | 31 | 29 |
| switch-a1 | ether2 | 2.883 | 6.884 | 9 | 9 |
| switch-a1 | ether3 | 2.883 | 6.884 | 80 | 80 |
| switch-a1 | ether4 | 2.883 | 6.884 | 80 | 80 |
| switch-a1 | host2 | 2.883 | 6.884 | 80 | 80 |
| switch-a1 | inter-pair | 2.883 | 6.884 | 80 | 80 |
| switch-a1 | mgmt | 2.883 | 6.884 | 30 | 28 |
| switch-a2 | ether1 | 2.884 | 6.884 | 30 | 29 |
| switch-a2 | ether2 | 2.884 | 6.884 | 10 | 9 |
| switch-a2 | ether3 | 2.884 | 6.884 | 4 | 3 |
| switch-a2 | ether4 | 2.884 | 6.884 | 4 | 3 |
| switch-a2 | host2 | 2.884 | 6.884 | 4 | 3 |
| switch-a2 | inter-pair | 2.884 | 6.884 | 4 | 3 |
| switch-a2 | mgmt | 2.884 | 6.884 | 30 | 29 |
| switch-b1 | ether1 | 2.884 | 6.885 | 29 | 29 |
| switch-b1 | ether2 | 2.884 | 6.885 | 10 | 10 |
| switch-b1 | ether3 | 2.884 | 6.885 | 82 | 81 |
| switch-b1 | ether4 | 2.884 | 6.885 | 81 | 82 |
| switch-b1 | host1 | 2.884 | 6.885 | 81 | 82 |
| switch-b1 | inter-pair | 2.884 | 6.885 | 82 | 81 |
| switch-b1 | mgmt | 2.884 | 6.885 | 29 | 29 |
| switch-b2 | ether1 | 2.884 | 6.884 | 27 | 27 |
| switch-b2 | ether2 | 2.884 | 6.884 | 10 | 10 |
| switch-b2 | ether3 | 2.884 | 6.884 | 3 | 4 |
| switch-b2 | ether4 | 2.884 | 6.884 | 4 | 3 |
| switch-b2 | host1 | 2.884 | 6.884 | 4 | 3 |
| switch-b2 | inter-pair | 2.884 | 6.884 | 3 | 4 |
| switch-b2 | mgmt | 2.884 | 6.884 | 27 | 27 |

**Reboot switch-a2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.884 | 39.888 | 306 | 251 |
| switch-a1 | ether2 | 6.884 | 39.888 | 66 | 75 |
| switch-a1 | ether3 | 6.884 | 39.888 | 670 | 670 |
| switch-a1 | ether4 | 6.884 | 39.888 | 674 | 666 |
| switch-a1 | bridge | 6.884 | 39.888 | 4 | 0 |
| switch-a1 | host2 | 6.884 | 39.888 | 674 | 666 |
| switch-a1 | inter-pair | 6.884 | 39.888 | 670 | 670 |
| switch-a1 | lo | 6.884 | 39.888 | 1 | 1 |
| switch-a1 | mgmt | 6.884 | 39.888 | 308 | 251 |
| switch-a2 | ether1 | 6.884 | 40.148 | 331 | 279 |
| switch-a2 | ether2 | 6.884 | 40.148 | 76 | 68 |
| switch-a2 | ether3 | 6.884 | 40.148 | 25 | 27 |
| switch-a2 | ether4 | 6.884 | 40.148 | 33 | 24 |
| switch-a2 | bridge | 6.884 | 40.148 | 8 | 0 |
| switch-a2 | host2 | 6.884 | 40.148 | 39 | 25 |
| switch-a2 | inter-pair | 6.884 | 40.148 | 31 | 28 |
| switch-a2 | lo | 6.884 | 40.148 | 1 | 1 |
| switch-a2 | mgmt | 6.884 | 40.148 | 303 | 257 |
| switch-b1 | ether1 | 6.885 | 39.889 | 300 | 271 |
| switch-b1 | ether2 | 6.885 | 39.889 | 88 | 93 |
| switch-b1 | ether3 | 6.885 | 39.889 | 669 | 669 |
| switch-b1 | ether4 | 6.885 | 39.889 | 673 | 666 |
| switch-b1 | host1 | 6.885 | 39.889 | 673 | 666 |
| switch-b1 | inter-pair | 6.885 | 39.889 | 669 | 669 |
| switch-b1 | lo | 6.885 | 39.889 | 1 | 1 |
| switch-b1 | mgmt | 6.885 | 39.889 | 302 | 271 |
| switch-b2 | ether1 | 6.884 | 39.888 | 296 | 260 |
| switch-b2 | ether2 | 6.884 | 39.888 | 93 | 88 |
| switch-b2 | ether3 | 6.884 | 39.888 | 39 | 30 |
| switch-b2 | ether4 | 6.884 | 39.888 | 44 | 32 |
| switch-b2 | host1 | 6.884 | 39.888 | 44 | 32 |
| switch-b2 | inter-pair | 6.884 | 39.888 | 39 | 30 |
| switch-b2 | lo | 6.884 | 39.888 | 2 | 2 |
| switch-b2 | mgmt | 6.884 | 39.888 | 300 | 261 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 39.888 | 42.888 | 24 | 21 |
| switch-a1 | ether2 | 39.888 | 42.888 | 6 | 6 |
| switch-a1 | ether3 | 39.888 | 42.888 | 59 | 59 |
| switch-a1 | ether4 | 39.888 | 42.888 | 59 | 60 |
| switch-a1 | host2 | 39.888 | 42.888 | 59 | 60 |
| switch-a1 | inter-pair | 39.888 | 42.888 | 59 | 59 |
| switch-a1 | mgmt | 39.888 | 42.888 | 24 | 21 |
| switch-a2 | ether1 | 40.148 | 43.148 | 24 | 23 |
| switch-a2 | ether2 | 40.148 | 43.148 | 6 | 6 |
| switch-a2 | ether3 | 40.148 | 43.148 | 6 | 3 |
| switch-a2 | ether4 | 40.148 | 43.148 | 3 | 3 |
| switch-a2 | host2 | 40.148 | 43.148 | 3 | 3 |
| switch-a2 | inter-pair | 40.148 | 43.148 | 6 | 3 |
| switch-a2 | mgmt | 40.148 | 43.148 | 24 | 23 |
| switch-b1 | ether1 | 39.889 | 42.889 | 24 | 24 |
| switch-b1 | ether2 | 39.889 | 42.889 | 8 | 8 |
| switch-b1 | ether3 | 39.889 | 42.889 | 61 | 61 |
| switch-b1 | ether4 | 39.889 | 42.889 | 61 | 61 |
| switch-b1 | host1 | 39.889 | 42.889 | 61 | 61 |
| switch-b1 | inter-pair | 39.889 | 42.889 | 61 | 61 |
| switch-b1 | mgmt | 39.889 | 42.889 | 24 | 24 |
| switch-b2 | ether1 | 39.888 | 42.888 | 23 | 23 |
| switch-b2 | ether2 | 39.888 | 42.888 | 8 | 8 |
| switch-b2 | ether3 | 39.888 | 42.888 | 3 | 5 |
| switch-b2 | ether4 | 39.888 | 42.888 | 3 | 3 |
| switch-b2 | host1 | 39.888 | 42.888 | 3 | 3 |
| switch-b2 | inter-pair | 39.888 | 42.888 | 3 | 5 |
| switch-b2 | mgmt | 39.888 | 42.888 | 23 | 23 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 44 samples, 0 unreachable, longest interval 1.00114 s.
- host2 · 44 samples, 0 unreachable, longest interval 1.00221 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.116 | 2.885 | 60 | 60 |
| host1 | eth2 | -0.116 | 2.885 | 3 | 2 |
| host2 | eth1 | -0.115 | 2.888 | 61 | 60 |
| host2 | eth2 | -0.115 | 2.888 | 2 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.885 | 6.885 | 80 | 80 |
| host1 | eth2 | 2.885 | 6.885 | 3 | 4 |
| host2 | eth1 | 2.888 | 6.888 | 80 | 80 |
| host2 | eth2 | 2.888 | 6.888 | 4 | 4 |

**Reboot switch-a2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.885 | 39.891 | 667 | 674 |
| host1 | eth2 | 6.885 | 39.891 | 32 | 44 |
| host2 | eth1 | 6.888 | 39.895 | 668 | 675 |
| host2 | eth2 | 6.888 | 39.895 | 31 | 38 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 39.891 | 42.892 | 60 | 60 |
| host1 | eth2 | 39.891 | 42.892 | 3 | 3 |
| host2 | eth1 | 39.895 | 42.895 | 60 | 60 |
| host2 | eth2 | 39.895 | 42.895 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.076 | test | reboot-a-secondary started in lab two-pair-strict-min-links-1 |
| -0.528 | state | lab state before the test, try 1: pass |
| -0.495 | switch-a1 log | script,info networka reboot-a-secondary start |
| -0.464 | switch-a2 log | script,info networka reboot-a-secondary start |
| -0.423 | switch-b1 log | script,info networka reboot-a-secondary start |
| -0.388 | switch-b2 log | script,info networka reboot-a-secondary start |
| -0.386 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.118 | state | check before the steps: pass |
| -0.118 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.118 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.118 | state | All four switches run with spanning tree off. pass |
| -0.118 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.118 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.118 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.118 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.117 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.117 | state | watching host bonds on host1, host2 |
| -0.117 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.117 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.116 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.116 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.116 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:b4:37:03 |
| -0.116 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:b4:37:03 |
| -0.115 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:4a:a6:03 |
| -0.115 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:4a:a6:03 |
| -0.057 | capture | started at host1:bond0 |
| -0.057 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.821 | quiet window | clean |
| 3.821 | step | Baseline |
| 7.821 | step | Reboot switch-a2 |
| 7.883 | reboot | dispatching the reboot to switch-a2 |
| 7.884 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 7.923 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 7.923 | switch-a1 log | bridge,warning "bridge" peer link down |
| 7.925 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 7.925 | switch-a2 log | bridge,warning "bridge" peer link down |
| 7.926 | reboot | switch-a2 command returned: accepted |
| 8.884 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.884 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 10.890 | host2 eth2 | eligible yes → no; between 9.890 and 10.956 s |
| 11.083 | switch-b2 log | interface,info inter-pair link down |
| 14.891 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 14.892 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:4a:a6:03 → 00:00:00:00:00:00; between 13.891 and 14.956 s |
| 17.892 | host2 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:3a:0f:03; between 16.891 and 17.957 s |
| 19.443 | switch-b2 log | interface,info inter-pair link up |
| 21.840 | switch-a2 log | bridge,warning "bridge" peer link down |
| 22.935 | switch-a2 log | interface,info inter-pair link up |
| 22.941 | switch-a2 log | interface,info host2 link down |
| 22.944 | switch-a2 log | interface,info host2 link up |
| 23.146 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.886 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.893 | host2 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:3a:0f:03 → 52:54:00:4a:a6:03; between 22.892 and 23.957 s |
| 24.461 | recovery | full lab state after reboot of switch-a2: pass |
| 40.462 | step | Reboot recovery |
| 43.462 | state | MLAG-state sampling stopped |
| 43.462 | state | host-bond sampling stopped |
| 43.463 | steps | last step ended |
| 44.330 | state | check after the steps: pass |
| 44.330 | state | All four switches run RouterOS 7.26rc4. pass |
| 44.330 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 44.330 | state | All four switches run with spanning tree off. pass |
| 44.330 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 44.330 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 44.330 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 44.330 | state | Both cables of every host are eligible in its LACP bond. pass |
| 44.330 | streams | measurement ended; captures wait for final replies |
| 44.841 | stopped | captures and streams stopped |
| 44.876 | switch-a1 log | script,info networka reboot-a-secondary end |
| 44.907 | switch-a2 log | script,info networka reboot-a-secondary end |
| 44.944 | switch-b1 log | script,info networka reboot-a-secondary end |
| 44.982 | switch-b2 log | script,info networka reboot-a-secondary end |
| 44.984 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
