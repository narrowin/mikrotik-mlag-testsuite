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

- Uptime before dispatch was 210 s. The switch reported 5 s at +8.16705 s.
- Full lab state was pass at +21.6983 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 49 samples, 0 unreachable, longest interval 1.0005 s.
- switch-a2 · 49 samples, 0 unreachable, longest interval 1.0005 s.
- switch-b1 · 49 samples, 0 unreachable, longest interval 1.00069 s.
- switch-b2 · 45 samples, 2 unreachable, longest interval 5.00756 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b2**: first state other than connected: switch-b1 connecting at 8.882 s; first unreachable sample: switch-b2 at 8.883 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.120 | 2.881 | 21 | 21 |
| switch-a1 | ether2 | -0.120 | 2.881 | 13 | 8 |
| switch-a1 | ether3 | -0.120 | 2.881 | 60 | 55 |
| switch-a1 | ether4 | -0.120 | 2.881 | 60 | 54 |
| switch-a1 | host2 | -0.120 | 2.881 | 60 | 54 |
| switch-a1 | inter-pair | -0.120 | 2.881 | 60 | 55 |
| switch-a1 | lo | -0.120 | 2.881 | 1 | 1 |
| switch-a1 | mgmt | -0.120 | 2.881 | 22 | 22 |
| switch-a2 | ether1 | -0.119 | 2.881 | 23 | 23 |
| switch-a2 | ether2 | -0.119 | 2.881 | 8 | 8 |
| switch-a2 | ether3 | -0.119 | 2.881 | 3 | 3 |
| switch-a2 | ether4 | -0.119 | 2.881 | 3 | 3 |
| switch-a2 | host2 | -0.119 | 2.881 | 3 | 3 |
| switch-a2 | inter-pair | -0.119 | 2.881 | 3 | 3 |
| switch-a2 | mgmt | -0.119 | 2.881 | 22 | 22 |
| switch-b1 | ether1 | -0.119 | 2.881 | 50 | 43 |
| switch-b1 | ether2 | -0.119 | 2.881 | 6 | 6 |
| switch-b1 | ether3 | -0.119 | 2.881 | 42 | 42 |
| switch-b1 | ether4 | -0.119 | 2.881 | 42 | 43 |
| switch-b1 | host1 | -0.119 | 2.881 | 42 | 43 |
| switch-b1 | inter-pair | -0.119 | 2.881 | 42 | 42 |
| switch-b1 | mgmt | -0.119 | 2.881 | 50 | 43 |
| switch-b2 | ether1 | -0.118 | 2.882 | 23 | 22 |
| switch-b2 | ether2 | -0.118 | 2.882 | 8 | 12 |
| switch-b2 | ether3 | -0.118 | 2.882 | 3 | 2 |
| switch-b2 | ether4 | -0.118 | 2.882 | 3 | 3 |
| switch-b2 | host1 | -0.118 | 2.882 | 3 | 3 |
| switch-b2 | inter-pair | -0.118 | 2.882 | 3 | 2 |
| switch-b2 | mgmt | -0.118 | 2.882 | 22 | 21 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.881 | 6.881 | 30 | 28 |
| switch-a1 | ether2 | 2.881 | 6.881 | 10 | 10 |
| switch-a1 | ether3 | 2.881 | 6.881 | 82 | 82 |
| switch-a1 | ether4 | 2.881 | 6.881 | 82 | 82 |
| switch-a1 | host2 | 2.881 | 6.881 | 82 | 82 |
| switch-a1 | inter-pair | 2.881 | 6.881 | 82 | 82 |
| switch-a1 | mgmt | 2.881 | 6.881 | 30 | 28 |
| switch-a2 | ether1 | 2.881 | 6.881 | 29 | 28 |
| switch-a2 | ether2 | 2.881 | 6.881 | 8 | 13 |
| switch-a2 | ether3 | 2.881 | 6.881 | 4 | 3 |
| switch-a2 | ether4 | 2.881 | 6.881 | 4 | 4 |
| switch-a2 | host2 | 2.881 | 6.881 | 4 | 4 |
| switch-a2 | inter-pair | 2.881 | 6.881 | 4 | 3 |
| switch-a2 | mgmt | 2.881 | 6.881 | 29 | 28 |
| switch-b1 | ether1 | 2.881 | 6.882 | 25 | 25 |
| switch-b1 | ether2 | 2.881 | 6.882 | 14 | 10 |
| switch-b1 | ether3 | 2.881 | 6.882 | 82 | 87 |
| switch-b1 | ether4 | 2.881 | 6.882 | 86 | 81 |
| switch-b1 | host1 | 2.881 | 6.882 | 86 | 81 |
| switch-b1 | inter-pair | 2.881 | 6.882 | 82 | 87 |
| switch-b1 | mgmt | 2.881 | 6.882 | 25 | 25 |
| switch-b2 | ether1 | 2.882 | 6.883 | 29 | 29 |
| switch-b2 | ether2 | 2.882 | 6.883 | 8 | 8 |
| switch-b2 | ether3 | 2.882 | 6.883 | 4 | 4 |
| switch-b2 | ether4 | 2.882 | 6.883 | 3 | 4 |
| switch-b2 | host1 | 2.882 | 6.883 | 3 | 4 |
| switch-b2 | inter-pair | 2.882 | 6.883 | 4 | 4 |
| switch-b2 | mgmt | 2.882 | 6.883 | 29 | 29 |

**Reboot switch-b2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.881 | 44.885 | 378 | 332 |
| switch-a1 | ether2 | 6.881 | 44.885 | 97 | 101 |
| switch-a1 | ether3 | 6.881 | 44.885 | 769 | 771 |
| switch-a1 | ether4 | 6.881 | 44.885 | 773 | 767 |
| switch-a1 | host2 | 6.881 | 44.885 | 773 | 767 |
| switch-a1 | inter-pair | 6.881 | 44.885 | 769 | 771 |
| switch-a1 | lo | 6.881 | 44.885 | 1 | 1 |
| switch-a1 | mgmt | 6.881 | 44.885 | 380 | 331 |
| switch-a2 | ether1 | 6.881 | 44.885 | 380 | 342 |
| switch-a2 | ether2 | 6.881 | 44.885 | 103 | 99 |
| switch-a2 | ether3 | 6.881 | 44.885 | 41 | 45 |
| switch-a2 | ether4 | 6.881 | 44.885 | 47 | 36 |
| switch-a2 | host2 | 6.881 | 44.885 | 47 | 36 |
| switch-a2 | inter-pair | 6.881 | 44.885 | 41 | 45 |
| switch-a2 | lo | 6.881 | 44.885 | 1 | 1 |
| switch-a2 | mgmt | 6.881 | 44.885 | 382 | 341 |
| switch-b1 | ether1 | 6.882 | 44.886 | 385 | 335 |
| switch-b1 | ether2 | 6.882 | 44.886 | 75 | 86 |
| switch-b1 | ether3 | 6.882 | 44.886 | 772 | 769 |
| switch-b1 | ether4 | 6.882 | 44.886 | 776 | 767 |
| switch-b1 | bridge | 6.882 | 44.886 | 4 | 0 |
| switch-b1 | host1 | 6.882 | 44.886 | 776 | 767 |
| switch-b1 | inter-pair | 6.882 | 44.886 | 772 | 769 |
| switch-b1 | lo | 6.882 | 44.886 | 1 | 1 |
| switch-b1 | mgmt | 6.882 | 44.886 | 386 | 333 |
| switch-b2 | ether1 | 6.883 | 45.135 | 443 | 362 |
| switch-b2 | ether2 | 6.883 | 45.135 | 82 | 70 |
| switch-b2 | ether3 | 6.883 | 45.135 | 43 | 34 |
| switch-b2 | ether4 | 6.883 | 45.135 | 44 | 31 |
| switch-b2 | bridge | 6.883 | 45.135 | 11 | 0 |
| switch-b2 | host1 | 6.883 | 45.135 | 44 | 31 |
| switch-b2 | inter-pair | 6.883 | 45.135 | 43 | 34 |
| switch-b2 | lo | 6.883 | 45.135 | 2 | 2 |
| switch-b2 | mgmt | 6.883 | 45.135 | 417 | 344 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 44.885 | 47.885 | 24 | 21 |
| switch-a1 | ether2 | 44.885 | 47.885 | 8 | 12 |
| switch-a1 | ether3 | 44.885 | 47.885 | 61 | 61 |
| switch-a1 | ether4 | 44.885 | 47.885 | 61 | 61 |
| switch-a1 | host2 | 44.885 | 47.885 | 61 | 61 |
| switch-a1 | inter-pair | 44.885 | 47.885 | 61 | 61 |
| switch-a1 | mgmt | 44.885 | 47.885 | 24 | 21 |
| switch-a2 | ether1 | 44.885 | 47.886 | 25 | 23 |
| switch-a2 | ether2 | 44.885 | 47.886 | 12 | 8 |
| switch-a2 | ether3 | 44.885 | 47.886 | 3 | 8 |
| switch-a2 | ether4 | 44.885 | 47.886 | 7 | 3 |
| switch-a2 | host2 | 44.885 | 47.886 | 7 | 3 |
| switch-a2 | inter-pair | 44.885 | 47.886 | 3 | 8 |
| switch-a2 | mgmt | 44.885 | 47.886 | 25 | 23 |
| switch-b1 | ether1 | 44.886 | 47.887 | 23 | 23 |
| switch-b1 | ether2 | 44.886 | 47.887 | 6 | 11 |
| switch-b1 | ether3 | 44.886 | 47.887 | 61 | 61 |
| switch-b1 | ether4 | 44.886 | 47.887 | 61 | 61 |
| switch-b1 | host1 | 44.886 | 47.887 | 61 | 61 |
| switch-b1 | inter-pair | 44.886 | 47.887 | 61 | 61 |
| switch-b1 | mgmt | 44.886 | 47.887 | 23 | 23 |
| switch-b2 | ether1 | 45.135 | 48.135 | 23 | 23 |
| switch-b2 | ether2 | 45.135 | 48.135 | 6 | 6 |
| switch-b2 | ether3 | 45.135 | 48.135 | 2 | 3 |
| switch-b2 | ether4 | 45.135 | 48.135 | 2 | 3 |
| switch-b2 | host1 | 45.135 | 48.135 | 2 | 3 |
| switch-b2 | inter-pair | 45.135 | 48.135 | 2 | 3 |
| switch-b2 | mgmt | 45.135 | 48.135 | 23 | 23 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 49 samples, 0 unreachable, longest interval 1.00136 s.
- host2 · 49 samples, 0 unreachable, longest interval 1.00164 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.118 | 2.883 | 60 | 64 |
| host1 | eth2 | -0.118 | 2.883 | 2 | 3 |
| host2 | eth1 | -0.116 | 2.884 | 61 | 66 |
| host2 | eth2 | -0.116 | 2.884 | 3 | 2 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.883 | 6.883 | 80 | 80 |
| host1 | eth2 | 2.883 | 6.883 | 4 | 4 |
| host2 | eth1 | 2.884 | 6.886 | 80 | 80 |
| host2 | eth2 | 2.884 | 6.886 | 4 | 4 |

**Reboot switch-b2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.883 | 44.890 | 769 | 777 |
| host1 | eth2 | 6.883 | 44.890 | 37 | 50 |
| host2 | eth1 | 6.886 | 44.891 | 768 | 775 |
| host2 | eth2 | 6.886 | 44.891 | 37 | 52 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 44.890 | 47.891 | 61 | 61 |
| host1 | eth2 | 44.890 | 47.891 | 3 | 2 |
| host2 | eth1 | 44.891 | 47.891 | 59 | 59 |
| host2 | eth2 | 44.891 | 47.891 | 2 | 2 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.011 | test | reboot-b-secondary started in lab two-pair |
| -1.415 | state | lab state before the test, try 1: pass |
| -1.377 | switch-a1 log | script,info networka reboot-b-secondary start |
| -1.341 | switch-a2 log | script,info networka reboot-b-secondary start |
| -1.309 | switch-b1 log | script,info networka reboot-b-secondary start |
| -1.269 | switch-b2 log | script,info networka reboot-b-secondary start |
| -1.264 | switch log | marker 'networka reboot-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.120 | state | check before the steps: pass |
| -0.120 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.120 | state | All four switches run with spanning tree off. pass |
| -0.120 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.120 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.120 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.120 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.120 | state | watching host bonds on host1, host2 |
| -0.120 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.119 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.119 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.118 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.118 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c4:04:03 |
| -0.118 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c4:04:03 |
| -0.116 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:03:dd:03 |
| -0.116 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:03:dd:03 |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.879 | quiet window | clean |
| 3.879 | step | Baseline |
| 7.879 | step | Reboot switch-b2 |
| 7.998 | reboot | dispatching the reboot to switch-b2 |
| 8.038 | switch-b1 log | bridge,warning "bridge" peer rebooted |
| 8.039 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.039 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 8.041 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.041 | reboot | switch-b2 command returned: accepted |
| 8.882 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.883 | switch-b2 MLAG | unreachable: Device did not acknowledge the command |
| 8.884 | host1 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:c4:04:03 → 52:54:00:3e:56:03; between 7.883 and 8.938 s |
| 14.886 | host1 eth2 | partner system 52:54:00:3e:56:03 → 00:00:00:00:00:00; between 13.885 and 14.951 s |
| 14.891 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 15.846 | switch-b2 log | interface,info lo link up |
| 15.846 | switch-b2 log | interface,info mgmt link up |
| 15.846 | switch-b2 log | interface,info inter-pair link up |
| 15.846 | switch-b2 log | interface,info host1 link up |
| 15.886 | host1 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:3e:56:03; between 14.886 and 15.936 s |
| 17.385 | recovery | full lab state after reboot of switch-b2: fail |
| 20.537 | switch-b2 log | bridge,warning "bridge" peer link down |
| 23.042 | switch-b2 log | interface,info inter-pair link down |
| 23.042 | switch-b2 log | interface,info inter-pair link up |
| 23.048 | switch-b2 log | interface,info host1 link down |
| 23.049 | switch-b2 log | interface,info host1 link up |
| 23.133 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.511 | recovery | full lab state after reboot of switch-b2: fail |
| 23.884 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.888 | host1 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:3e:56:03 → 52:54:00:c4:04:03; between 22.887 and 23.944 s |
| 29.696 | recovery | full lab state after reboot of switch-b2: pass |
| 45.696 | step | Reboot recovery |
| 48.697 | state | MLAG-state sampling stopped |
| 48.697 | state | host-bond sampling stopped |
| 48.698 | steps | last step ended |
| 50.450 | state | check after the steps: pass |
| 50.450 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 50.450 | state | All four switches run with spanning tree off. pass |
| 50.450 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 50.450 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 50.450 | state | Both cables of every host are eligible in its LACP bond. pass |
| 50.450 | streams | measurement ended; captures wait for final replies |
| 50.962 | stopped | captures and streams stopped |
| 50.984 | switch-a1 log | script,info networka reboot-b-secondary end |
| 51.016 | switch-a2 log | script,info networka reboot-b-secondary end |
| 51.048 | switch-b1 log | script,info networka reboot-b-secondary end |
| 51.086 | switch-b2 log | script,info networka reboot-b-secondary end |
| 51.093 | switch log | marker 'networka reboot-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
