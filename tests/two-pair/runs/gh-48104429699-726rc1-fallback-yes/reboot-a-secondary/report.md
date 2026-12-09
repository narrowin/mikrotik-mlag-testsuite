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

- Uptime before dispatch was 112 s. The switch reported 4 s at +7.18584 s.
- Full lab state was pass at +20.7595 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 48 samples, 0 unreachable, longest interval 1.00029 s.
- switch-a2 · 44 samples, 2 unreachable, longest interval 5.00613 s.
- switch-b1 · 48 samples, 0 unreachable, longest interval 1.00073 s.
- switch-b2 · 48 samples, 0 unreachable, longest interval 1.00073 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2**: first state other than connected: switch-a1 connecting at 8.887 s; first unreachable sample: switch-a2 at 8.889 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-b1 connected, switch-a2 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.114 | 2.886 | 25 | 23 |
| switch-a1 | ether2 | -0.114 | 2.886 | 7 | 6 |
| switch-a1 | ether3 | -0.114 | 2.886 | 44 | 46 |
| switch-a1 | ether4 | -0.114 | 2.886 | 45 | 45 |
| switch-a1 | host2 | -0.114 | 2.886 | 45 | 45 |
| switch-a1 | inter-pair | -0.114 | 2.886 | 44 | 46 |
| switch-a1 | mgmt | -0.114 | 2.886 | 24 | 22 |
| switch-a2 | ether1 | -0.113 | 2.887 | 21 | 20 |
| switch-a2 | ether2 | -0.113 | 2.887 | 6 | 7 |
| switch-a2 | ether3 | -0.113 | 2.887 | 3 | 3 |
| switch-a2 | ether4 | -0.113 | 2.887 | 3 | 3 |
| switch-a2 | host2 | -0.113 | 2.887 | 3 | 3 |
| switch-a2 | inter-pair | -0.113 | 2.887 | 3 | 3 |
| switch-a2 | mgmt | -0.113 | 2.887 | 20 | 19 |
| switch-b1 | ether1 | -0.114 | 2.887 | 39 | 33 |
| switch-b1 | ether2 | -0.114 | 2.887 | 9 | 8 |
| switch-b1 | ether3 | -0.114 | 2.887 | 46 | 44 |
| switch-b1 | ether4 | -0.114 | 2.887 | 45 | 46 |
| switch-b1 | host1 | -0.114 | 2.887 | 45 | 46 |
| switch-b1 | inter-pair | -0.114 | 2.887 | 46 | 44 |
| switch-b1 | mgmt | -0.114 | 2.887 | 38 | 32 |
| switch-b2 | ether1 | -0.113 | 2.887 | 50 | 42 |
| switch-b2 | ether2 | -0.113 | 2.887 | 8 | 9 |
| switch-b2 | ether3 | -0.113 | 2.887 | 3 | 3 |
| switch-b2 | ether4 | -0.113 | 2.887 | 3 | 3 |
| switch-b2 | host1 | -0.113 | 2.887 | 3 | 3 |
| switch-b2 | inter-pair | -0.113 | 2.887 | 3 | 3 |
| switch-b2 | mgmt | -0.113 | 2.887 | 49 | 41 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.886 | 6.887 | 30 | 28 |
| switch-a1 | ether2 | 2.886 | 6.887 | 14 | 17 |
| switch-a1 | ether3 | 2.886 | 6.887 | 80 | 85 |
| switch-a1 | ether4 | 2.886 | 6.887 | 84 | 80 |
| switch-a1 | host2 | 2.886 | 6.887 | 84 | 80 |
| switch-a1 | inter-pair | 2.886 | 6.887 | 80 | 85 |
| switch-a1 | mgmt | 2.886 | 6.887 | 30 | 27 |
| switch-a2 | ether1 | 2.887 | 6.887 | 29 | 29 |
| switch-a2 | ether2 | 2.887 | 6.887 | 17 | 14 |
| switch-a2 | ether3 | 2.887 | 6.887 | 9 | 7 |
| switch-a2 | ether4 | 2.887 | 6.887 | 12 | 4 |
| switch-a2 | host2 | 2.887 | 6.887 | 12 | 4 |
| switch-a2 | inter-pair | 2.887 | 6.887 | 9 | 7 |
| switch-a2 | lo | 2.887 | 6.887 | 1 | 1 |
| switch-a2 | mgmt | 2.887 | 6.887 | 31 | 30 |
| switch-b1 | ether1 | 2.887 | 6.887 | 29 | 26 |
| switch-b1 | ether2 | 2.887 | 6.887 | 14 | 18 |
| switch-b1 | ether3 | 2.887 | 6.887 | 87 | 82 |
| switch-b1 | ether4 | 2.887 | 6.887 | 87 | 82 |
| switch-b1 | host1 | 2.887 | 6.887 | 87 | 82 |
| switch-b1 | inter-pair | 2.887 | 6.887 | 87 | 82 |
| switch-b1 | lo | 2.887 | 6.887 | 1 | 1 |
| switch-b1 | mgmt | 2.887 | 6.887 | 31 | 28 |
| switch-b2 | ether1 | 2.887 | 6.888 | 29 | 29 |
| switch-b2 | ether2 | 2.887 | 6.888 | 18 | 14 |
| switch-b2 | ether3 | 2.887 | 6.888 | 7 | 9 |
| switch-b2 | ether4 | 2.887 | 6.888 | 13 | 4 |
| switch-b2 | host1 | 2.887 | 6.888 | 13 | 4 |
| switch-b2 | inter-pair | 2.887 | 6.888 | 7 | 9 |
| switch-b2 | lo | 2.887 | 6.888 | 1 | 1 |
| switch-b2 | mgmt | 2.887 | 6.888 | 31 | 31 |

**Reboot switch-a2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.887 | 43.890 | 376 | 317 |
| switch-a1 | ether2 | 6.887 | 43.890 | 73 | 88 |
| switch-a1 | ether3 | 6.887 | 43.890 | 752 | 750 |
| switch-a1 | ether4 | 6.887 | 43.890 | 756 | 747 |
| switch-a1 | bridge | 6.887 | 43.890 | 4 | 0 |
| switch-a1 | host2 | 6.887 | 43.890 | 756 | 747 |
| switch-a1 | inter-pair | 6.887 | 43.890 | 752 | 750 |
| switch-a1 | lo | 6.887 | 43.890 | 1 | 1 |
| switch-a1 | mgmt | 6.887 | 43.890 | 378 | 316 |
| switch-a2 | ether1 | 6.887 | 43.898 | 429 | 358 |
| switch-a2 | ether2 | 6.887 | 43.898 | 74 | 62 |
| switch-a2 | ether3 | 6.887 | 43.898 | 43 | 34 |
| switch-a2 | ether4 | 6.887 | 43.898 | 43 | 31 |
| switch-a2 | bridge | 6.887 | 43.898 | 11 | 0 |
| switch-a2 | host2 | 6.887 | 43.898 | 43 | 31 |
| switch-a2 | inter-pair | 6.887 | 43.898 | 43 | 34 |
| switch-a2 | lo | 6.887 | 43.898 | 2 | 2 |
| switch-a2 | mgmt | 6.887 | 43.898 | 404 | 341 |
| switch-b1 | ether1 | 6.887 | 43.891 | 376 | 320 |
| switch-b1 | ether2 | 6.887 | 43.891 | 95 | 99 |
| switch-b1 | ether3 | 6.887 | 43.891 | 748 | 750 |
| switch-b1 | ether4 | 6.887 | 43.891 | 752 | 745 |
| switch-b1 | host1 | 6.887 | 43.891 | 752 | 745 |
| switch-b1 | inter-pair | 6.887 | 43.891 | 748 | 750 |
| switch-b1 | lo | 6.887 | 43.891 | 1 | 1 |
| switch-b1 | mgmt | 6.887 | 43.891 | 378 | 318 |
| switch-b2 | ether1 | 6.888 | 43.892 | 370 | 332 |
| switch-b2 | ether2 | 6.888 | 43.892 | 99 | 95 |
| switch-b2 | ether3 | 6.888 | 43.892 | 41 | 48 |
| switch-b2 | ether4 | 6.888 | 43.892 | 46 | 35 |
| switch-b2 | host1 | 6.888 | 43.892 | 46 | 35 |
| switch-b2 | inter-pair | 6.888 | 43.892 | 41 | 48 |
| switch-b2 | lo | 6.888 | 43.892 | 1 | 1 |
| switch-b2 | mgmt | 6.888 | 43.892 | 372 | 330 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 43.890 | 46.891 | 24 | 21 |
| switch-a1 | ether2 | 43.890 | 46.891 | 6 | 6 |
| switch-a1 | ether3 | 43.890 | 46.891 | 61 | 61 |
| switch-a1 | ether4 | 43.890 | 46.891 | 61 | 61 |
| switch-a1 | host2 | 43.890 | 46.891 | 61 | 61 |
| switch-a1 | inter-pair | 43.890 | 46.891 | 61 | 61 |
| switch-a1 | mgmt | 43.890 | 46.891 | 24 | 21 |
| switch-a2 | ether1 | 43.898 | 46.898 | 23 | 23 |
| switch-a2 | ether2 | 43.898 | 46.898 | 8 | 8 |
| switch-a2 | ether3 | 43.898 | 46.898 | 2 | 2 |
| switch-a2 | ether4 | 43.898 | 46.898 | 2 | 3 |
| switch-a2 | host2 | 43.898 | 46.898 | 2 | 3 |
| switch-a2 | inter-pair | 43.898 | 46.898 | 2 | 2 |
| switch-a2 | mgmt | 43.898 | 46.898 | 23 | 23 |
| switch-b1 | ether1 | 43.891 | 46.892 | 23 | 20 |
| switch-b1 | ether2 | 43.891 | 46.892 | 8 | 8 |
| switch-b1 | ether3 | 43.891 | 46.892 | 61 | 61 |
| switch-b1 | ether4 | 43.891 | 46.892 | 61 | 61 |
| switch-b1 | host1 | 43.891 | 46.892 | 61 | 61 |
| switch-b1 | inter-pair | 43.891 | 46.892 | 61 | 61 |
| switch-b1 | mgmt | 43.891 | 46.892 | 23 | 20 |
| switch-b2 | ether1 | 43.892 | 46.892 | 22 | 20 |
| switch-b2 | ether2 | 43.892 | 46.892 | 8 | 8 |
| switch-b2 | ether3 | 43.892 | 46.892 | 3 | 2 |
| switch-b2 | ether4 | 43.892 | 46.892 | 3 | 3 |
| switch-b2 | host1 | 43.892 | 46.892 | 3 | 3 |
| switch-b2 | inter-pair | 43.892 | 46.892 | 3 | 2 |
| switch-b2 | mgmt | 43.892 | 46.892 | 22 | 20 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 48 samples, 0 unreachable, longest interval 1.00227 s.
- host2 · 48 samples, 0 unreachable, longest interval 1.00102 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.112 | 2.888 | 62 | 61 |
| host1 | eth2 | -0.112 | 2.888 | 3 | 3 |
| host2 | eth1 | -0.112 | 2.890 | 61 | 62 |
| host2 | eth2 | -0.112 | 2.890 | 3 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.888 | 6.888 | 79 | 84 |
| host1 | eth2 | 2.888 | 6.888 | 3 | 12 |
| host2 | eth1 | 2.890 | 6.891 | 79 | 83 |
| host2 | eth2 | 2.890 | 6.891 | 3 | 11 |

**Reboot switch-a2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.888 | 43.895 | 748 | 755 |
| host1 | eth2 | 6.888 | 43.895 | 36 | 47 |
| host2 | eth1 | 6.891 | 43.896 | 748 | 757 |
| host2 | eth2 | 6.891 | 43.896 | 37 | 50 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 43.895 | 46.895 | 61 | 61 |
| host1 | eth2 | 43.895 | 46.895 | 3 | 3 |
| host2 | eth1 | 43.896 | 46.897 | 61 | 61 |
| host2 | eth2 | 43.896 | 46.897 | 3 | 2 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.943 | test | reboot-a-secondary started in lab two-pair |
| -1.413 | state | lab state before the test, try 1: pass |
| -1.383 | switch-a1 log | script,info networka reboot-a-secondary start |
| -1.350 | switch-a2 log | script,info networka reboot-a-secondary start |
| -1.316 | switch-b1 log | script,info networka reboot-a-secondary start |
| -1.279 | switch-b2 log | script,info networka reboot-a-secondary start |
| -1.278 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.114 | state | check before the steps: pass |
| -0.114 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.114 | state | All four switches run with spanning tree off. pass |
| -0.114 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.114 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.114 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.114 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.114 | state | watching host bonds on host1, host2 |
| -0.114 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.114 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.113 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.113 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.112 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:df:97:03 |
| -0.112 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:df:97:03 |
| -0.112 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:84:4e:03 |
| -0.112 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:84:4e:03 |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.834 | quiet window | clean |
| 3.834 | step | Baseline |
| 7.834 | step | Reboot switch-a2 |
| 7.921 | reboot | dispatching the reboot to switch-a2 |
| 7.963 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 7.964 | switch-a1 log | bridge,warning "bridge" peer link down |
| 7.965 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 7.966 | switch-a2 log | bridge,warning "bridge" peer link down |
| 7.967 | reboot | switch-a2 command returned: accepted |
| 8.887 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.889 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 8.891 | host2 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:84:4e:03 → 52:54:00:74:4b:03 |
| 14.038 | switch-a2 log | interface,info lo link up |
| 14.038 | switch-a2 log | interface,info mgmt link up |
| 14.038 | switch-a2 log | interface,info inter-pair link up |
| 14.038 | switch-a2 log | interface,info host2 link up |
| 14.895 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.329 | recovery | full lab state after reboot of switch-a2: fail |
| 18.789 | switch-a2 log | bridge,warning "bridge" peer link down |
| 22.496 | recovery | full lab state after reboot of switch-a2: fail |
| 22.976 | switch-a2 log | interface,info inter-pair link down |
| 22.976 | switch-a2 log | interface,info inter-pair link up |
| 22.979 | switch-a2 log | interface,info host2 link down |
| 22.980 | switch-a2 log | interface,info host2 link up |
| 23.889 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.894 | host2 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:74:4b:03 → 52:54:00:84:4e:03 |
| 23.896 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 28.680 | recovery | full lab state after reboot of switch-a2: pass |
| 44.681 | step | Reboot recovery |
| 47.681 | state | MLAG-state sampling stopped |
| 47.681 | state | host-bond sampling stopped |
| 47.682 | steps | last step ended |
| 49.392 | state | check after the steps: pass |
| 49.392 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 49.392 | state | All four switches run with spanning tree off. pass |
| 49.392 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 49.392 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 49.392 | state | Both cables of every host are eligible in its LACP bond. pass |
| 49.392 | streams | measurement ended; captures wait for final replies |
| 49.903 | stopped | captures and streams stopped |
| 49.933 | switch-a1 log | script,info networka reboot-a-secondary end |
| 49.970 | switch-a2 log | script,info networka reboot-a-secondary end |
| 50.010 | switch-b1 log | script,info networka reboot-a-secondary end |
| 50.039 | switch-b2 log | script,info networka reboot-a-secondary end |
| 50.043 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
