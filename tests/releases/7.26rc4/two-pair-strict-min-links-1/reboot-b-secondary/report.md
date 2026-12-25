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

- Uptime before dispatch was 191 s. The switch reported 6 s at +9.30618 s.
- Full lab state was pass at +17.3022 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 45 samples, 0 unreachable, longest interval 1.00015 s.
- switch-a2 · 45 samples, 0 unreachable, longest interval 1.00027 s.
- switch-b1 · 45 samples, 0 unreachable, longest interval 1.00048 s.
- switch-b2 · 40 samples, 2 unreachable, longest interval 5.00733 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b2**: first state other than connected: switch-b1 connecting at 8.890 s; first unreachable sample: switch-b2 at 8.890 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.112 | 2.888 | 64 | 53 |
| switch-a1 | ether2 | -0.112 | 2.888 | 7 | 11 |
| switch-a1 | ether3 | -0.112 | 2.888 | 53 | 53 |
| switch-a1 | ether4 | -0.112 | 2.888 | 52 | 53 |
| switch-a1 | host2 | -0.112 | 2.888 | 52 | 53 |
| switch-a1 | inter-pair | -0.112 | 2.888 | 53 | 53 |
| switch-a1 | mgmt | -0.112 | 2.888 | 63 | 52 |
| switch-a2 | ether1 | -0.112 | 2.889 | 44 | 37 |
| switch-a2 | ether2 | -0.112 | 2.889 | 11 | 7 |
| switch-a2 | ether3 | -0.112 | 2.889 | 3 | 8 |
| switch-a2 | ether4 | -0.112 | 2.889 | 7 | 3 |
| switch-a2 | host2 | -0.112 | 2.889 | 7 | 3 |
| switch-a2 | inter-pair | -0.112 | 2.889 | 3 | 8 |
| switch-a2 | mgmt | -0.112 | 2.889 | 43 | 36 |
| switch-b1 | ether1 | -0.112 | 2.889 | 32 | 25 |
| switch-b1 | ether2 | -0.112 | 2.889 | 8 | 11 |
| switch-b1 | ether3 | -0.112 | 2.889 | 59 | 59 |
| switch-b1 | ether4 | -0.112 | 2.889 | 59 | 59 |
| switch-b1 | host1 | -0.112 | 2.889 | 59 | 59 |
| switch-b1 | inter-pair | -0.112 | 2.889 | 59 | 59 |
| switch-b1 | mgmt | -0.112 | 2.889 | 32 | 25 |
| switch-b2 | ether1 | -0.111 | 2.889 | 26 | 21 |
| switch-b2 | ether2 | -0.111 | 2.889 | 11 | 8 |
| switch-b2 | ether3 | -0.111 | 2.889 | 8 | 3 |
| switch-b2 | ether4 | -0.111 | 2.889 | 7 | 3 |
| switch-b2 | host1 | -0.111 | 2.889 | 7 | 3 |
| switch-b2 | inter-pair | -0.111 | 2.889 | 8 | 3 |
| switch-b2 | lo | -0.111 | 2.889 | 1 | 1 |
| switch-b2 | mgmt | -0.111 | 2.889 | 27 | 22 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.888 | 6.889 | 30 | 30 |
| switch-a1 | ether2 | 2.888 | 6.889 | 10 | 10 |
| switch-a1 | ether3 | 2.888 | 6.889 | 79 | 79 |
| switch-a1 | ether4 | 2.888 | 6.889 | 80 | 80 |
| switch-a1 | host2 | 2.888 | 6.889 | 80 | 80 |
| switch-a1 | inter-pair | 2.888 | 6.889 | 79 | 79 |
| switch-a1 | mgmt | 2.888 | 6.889 | 30 | 30 |
| switch-a2 | ether1 | 2.889 | 6.889 | 30 | 30 |
| switch-a2 | ether2 | 2.889 | 6.889 | 10 | 10 |
| switch-a2 | ether3 | 2.889 | 6.889 | 4 | 3 |
| switch-a2 | ether4 | 2.889 | 6.889 | 4 | 4 |
| switch-a2 | host2 | 2.889 | 6.889 | 4 | 4 |
| switch-a2 | inter-pair | 2.889 | 6.889 | 4 | 3 |
| switch-a2 | mgmt | 2.889 | 6.889 | 30 | 30 |
| switch-b1 | ether1 | 2.889 | 6.889 | 31 | 31 |
| switch-b1 | ether2 | 2.889 | 6.889 | 12 | 10 |
| switch-b1 | ether3 | 2.889 | 6.889 | 80 | 80 |
| switch-b1 | ether4 | 2.889 | 6.889 | 80 | 80 |
| switch-b1 | host1 | 2.889 | 6.889 | 80 | 80 |
| switch-b1 | inter-pair | 2.889 | 6.889 | 80 | 80 |
| switch-b1 | mgmt | 2.889 | 6.889 | 31 | 31 |
| switch-b2 | ether1 | 2.889 | 6.890 | 29 | 28 |
| switch-b2 | ether2 | 2.889 | 6.890 | 10 | 12 |
| switch-b2 | ether3 | 2.889 | 6.890 | 3 | 4 |
| switch-b2 | ether4 | 2.889 | 6.890 | 4 | 4 |
| switch-b2 | host1 | 2.889 | 6.890 | 4 | 4 |
| switch-b2 | inter-pair | 2.889 | 6.890 | 3 | 4 |
| switch-b2 | mgmt | 2.889 | 6.890 | 29 | 28 |

**Reboot switch-b2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.889 | 40.892 | 351 | 303 |
| switch-a1 | ether2 | 6.889 | 40.892 | 91 | 96 |
| switch-a1 | ether3 | 6.889 | 40.892 | 690 | 690 |
| switch-a1 | ether4 | 6.889 | 40.892 | 694 | 687 |
| switch-a1 | host2 | 6.889 | 40.892 | 694 | 687 |
| switch-a1 | inter-pair | 6.889 | 40.892 | 690 | 690 |
| switch-a1 | lo | 6.889 | 40.892 | 1 | 1 |
| switch-a1 | mgmt | 6.889 | 40.892 | 353 | 303 |
| switch-a2 | ether1 | 6.889 | 40.892 | 341 | 301 |
| switch-a2 | ether2 | 6.889 | 40.892 | 96 | 91 |
| switch-a2 | ether3 | 6.889 | 40.892 | 40 | 31 |
| switch-a2 | ether4 | 6.889 | 40.892 | 45 | 33 |
| switch-a2 | host2 | 6.889 | 40.892 | 45 | 33 |
| switch-a2 | inter-pair | 6.889 | 40.892 | 40 | 31 |
| switch-a2 | lo | 6.889 | 40.892 | 2 | 2 |
| switch-a2 | mgmt | 6.889 | 40.892 | 345 | 303 |
| switch-b1 | ether1 | 6.889 | 40.894 | 346 | 303 |
| switch-b1 | ether2 | 6.889 | 40.894 | 69 | 78 |
| switch-b1 | ether3 | 6.889 | 40.894 | 690 | 689 |
| switch-b1 | ether4 | 6.889 | 40.894 | 694 | 686 |
| switch-b1 | bridge | 6.889 | 40.894 | 4 | 0 |
| switch-b1 | host1 | 6.889 | 40.894 | 694 | 686 |
| switch-b1 | inter-pair | 6.889 | 40.894 | 690 | 689 |
| switch-b1 | lo | 6.889 | 40.894 | 1 | 1 |
| switch-b1 | mgmt | 6.889 | 40.894 | 348 | 303 |
| switch-b2 | ether1 | 6.890 | 41.172 | 357 | 304 |
| switch-b2 | ether2 | 6.890 | 41.172 | 71 | 66 |
| switch-b2 | ether3 | 6.890 | 41.172 | 26 | 29 |
| switch-b2 | ether4 | 6.890 | 41.172 | 33 | 25 |
| switch-b2 | bridge | 6.890 | 41.172 | 8 | 0 |
| switch-b2 | host1 | 6.890 | 41.172 | 33 | 25 |
| switch-b2 | inter-pair | 6.890 | 41.172 | 26 | 29 |
| switch-b2 | lo | 6.890 | 41.172 | 1 | 1 |
| switch-b2 | mgmt | 6.890 | 41.172 | 330 | 282 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 40.892 | 43.892 | 24 | 24 |
| switch-a1 | ether2 | 40.892 | 43.892 | 8 | 8 |
| switch-a1 | ether3 | 40.892 | 43.892 | 61 | 61 |
| switch-a1 | ether4 | 40.892 | 43.892 | 61 | 61 |
| switch-a1 | host2 | 40.892 | 43.892 | 61 | 61 |
| switch-a1 | inter-pair | 40.892 | 43.892 | 61 | 61 |
| switch-a1 | mgmt | 40.892 | 43.892 | 24 | 24 |
| switch-a2 | ether1 | 40.892 | 43.893 | 24 | 21 |
| switch-a2 | ether2 | 40.892 | 43.893 | 8 | 8 |
| switch-a2 | ether3 | 40.892 | 43.893 | 3 | 6 |
| switch-a2 | ether4 | 40.892 | 43.893 | 2 | 2 |
| switch-a2 | host2 | 40.892 | 43.893 | 2 | 2 |
| switch-a2 | inter-pair | 40.892 | 43.893 | 3 | 6 |
| switch-a2 | mgmt | 40.892 | 43.893 | 24 | 21 |
| switch-b1 | ether1 | 40.894 | 43.894 | 22 | 22 |
| switch-b1 | ether2 | 40.894 | 43.894 | 8 | 8 |
| switch-b1 | ether3 | 40.894 | 43.894 | 60 | 61 |
| switch-b1 | ether4 | 40.894 | 43.894 | 60 | 61 |
| switch-b1 | host1 | 40.894 | 43.894 | 60 | 61 |
| switch-b1 | inter-pair | 40.894 | 43.894 | 60 | 61 |
| switch-b1 | mgmt | 40.894 | 43.894 | 22 | 22 |
| switch-b2 | ether1 | 41.172 | 44.173 | 25 | 22 |
| switch-b2 | ether2 | 41.172 | 44.173 | 8 | 8 |
| switch-b2 | ether3 | 41.172 | 44.173 | 6 | 2 |
| switch-b2 | ether4 | 41.172 | 44.173 | 3 | 3 |
| switch-b2 | host1 | 41.172 | 44.173 | 3 | 3 |
| switch-b2 | inter-pair | 41.172 | 44.173 | 6 | 2 |
| switch-b2 | mgmt | 41.172 | 44.173 | 25 | 22 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 45 samples, 0 unreachable, longest interval 1.00121 s.
- host2 · 45 samples, 0 unreachable, longest interval 1.00227 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.111 | 2.890 | 61 | 61 |
| host1 | eth2 | -0.111 | 2.890 | 3 | 7 |
| host2 | eth1 | -0.110 | 2.893 | 61 | 61 |
| host2 | eth2 | -0.110 | 2.893 | 3 | 7 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.890 | 6.890 | 80 | 80 |
| host1 | eth2 | 2.890 | 6.890 | 4 | 4 |
| host2 | eth1 | 2.893 | 6.893 | 79 | 79 |
| host2 | eth2 | 2.893 | 6.893 | 4 | 4 |

**Reboot switch-b2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.890 | 40.898 | 686 | 694 |
| host1 | eth2 | 6.890 | 40.898 | 32 | 39 |
| host2 | eth1 | 6.893 | 40.899 | 687 | 694 |
| host2 | eth2 | 6.893 | 40.899 | 33 | 45 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 40.898 | 43.899 | 61 | 61 |
| host1 | eth2 | 40.898 | 43.899 | 2 | 2 |
| host2 | eth1 | 40.899 | 43.899 | 61 | 61 |
| host2 | eth2 | 40.899 | 43.899 | 3 | 2 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.040 | test | reboot-b-secondary started in lab two-pair-strict-min-links-1 |
| -0.490 | state | lab state before the test, try 1: pass |
| -0.456 | switch-a1 log | script,info networka reboot-b-secondary start |
| -0.421 | switch-a2 log | script,info networka reboot-b-secondary start |
| -0.393 | switch-b1 log | script,info networka reboot-b-secondary start |
| -0.372 | switch-b2 log | script,info networka reboot-b-secondary start |
| -0.369 | switch log | marker 'networka reboot-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.113 | state | check before the steps: pass |
| -0.113 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.113 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.113 | state | All four switches run with spanning tree off. pass |
| -0.113 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.113 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.113 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.113 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.113 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.112 | state | watching host bonds on host1, host2 |
| -0.112 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.112 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.112 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.111 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.111 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:b4:37:03 |
| -0.111 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:b4:37:03 |
| -0.110 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:4a:a6:03 |
| -0.110 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:4a:a6:03 |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.824 | quiet window | clean |
| 3.824 | step | Baseline |
| 7.824 | step | Reboot switch-b2 |
| 7.907 | reboot | dispatching the reboot to switch-b2 |
| 7.950 | switch-b1 log | bridge,warning "bridge" peer rebooted |
| 7.950 | switch-b1 log | bridge,warning "bridge" peer link down |
| 7.952 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 7.952 | switch-b2 log | bridge,warning "bridge" peer link down |
| 7.954 | reboot | switch-b2 command returned: accepted |
| 8.890 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.890 | switch-b2 MLAG | unreachable: Device did not acknowledge the command |
| 10.410 | switch-a2 log | interface,info inter-pair link down |
| 10.892 | host1 eth2 | eligible yes → no; between 9.892 and 10.939 s |
| 13.893 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:b4:37:03 → 00:00:00:00:00:00; between 12.892 and 13.958 s |
| 14.898 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.893 | host1 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:99:a4:03; between 15.892 and 16.942 s |
| 18.694 | recovery | full lab state after reboot of switch-b2: fail |
| 19.320 | switch-a2 log | interface,info inter-pair link up |
| 21.645 | switch-b2 log | bridge,warning "bridge" peer link down |
| 22.960 | switch-b2 log | interface,info inter-pair link up |
| 22.965 | switch-b2 log | interface,info host1 link down |
| 22.967 | switch-b2 log | interface,info host1 link up |
| 23.170 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.891 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.895 | host1 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:99:a4:03 → 52:54:00:b4:37:03; between 22.895 and 23.940 s |
| 25.209 | recovery | full lab state after reboot of switch-b2: pass |
| 41.209 | step | Reboot recovery |
| 44.210 | state | MLAG-state sampling stopped |
| 44.210 | state | host-bond sampling stopped |
| 44.211 | steps | last step ended |
| 45.069 | state | check after the steps: pass |
| 45.069 | state | All four switches run RouterOS 7.26rc4. pass |
| 45.069 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 45.069 | state | All four switches run with spanning tree off. pass |
| 45.069 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 45.069 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 45.069 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 45.069 | state | Both cables of every host are eligible in its LACP bond. pass |
| 45.069 | streams | measurement ended; captures wait for final replies |
| 45.584 | stopped | captures and streams stopped |
| 45.605 | switch-a1 log | script,info networka reboot-b-secondary end |
| 45.639 | switch-a2 log | script,info networka reboot-b-secondary end |
| 45.677 | switch-b1 log | script,info networka reboot-b-secondary end |
| 45.723 | switch-b2 log | script,info networka reboot-b-secondary end |
| 45.726 | switch log | marker 'networka reboot-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
