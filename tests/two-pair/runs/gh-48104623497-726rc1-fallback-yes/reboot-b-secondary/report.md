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

- Uptime before dispatch was 222 s. The switch reported 4 s at +7.20937 s.
- Full lab state was pass at +20.7388 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 48 samples, 0 unreachable, longest interval 1.0003 s.
- switch-a2 · 48 samples, 0 unreachable, longest interval 1.00111 s.
- switch-b1 · 48 samples, 0 unreachable, longest interval 1.00114 s.
- switch-b2 · 44 samples, 2 unreachable, longest interval 5.01054 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b2**: first state other than connected: switch-b1 connecting at 8.890 s; first unreachable sample: switch-b2 at 8.889 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b2 connected, switch-b1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.112 | 2.888 | 22 | 21 |
| switch-a1 | ether2 | -0.112 | 2.888 | 12 | 7 |
| switch-a1 | ether3 | -0.112 | 2.888 | 50 | 44 |
| switch-a1 | ether4 | -0.112 | 2.888 | 50 | 45 |
| switch-a1 | host2 | -0.112 | 2.888 | 50 | 45 |
| switch-a1 | inter-pair | -0.112 | 2.888 | 50 | 44 |
| switch-a1 | lo | -0.112 | 2.888 | 1 | 1 |
| switch-a1 | mgmt | -0.112 | 2.888 | 23 | 22 |
| switch-a2 | ether1 | -0.112 | 2.888 | 24 | 22 |
| switch-a2 | ether2 | -0.112 | 2.888 | 7 | 12 |
| switch-a2 | ether3 | -0.112 | 2.888 | 3 | 3 |
| switch-a2 | ether4 | -0.112 | 2.888 | 3 | 2 |
| switch-a2 | host2 | -0.112 | 2.888 | 3 | 2 |
| switch-a2 | inter-pair | -0.112 | 2.888 | 3 | 3 |
| switch-a2 | mgmt | -0.112 | 2.888 | 23 | 21 |
| switch-b1 | ether1 | -0.112 | 2.889 | 29 | 26 |
| switch-b1 | ether2 | -0.112 | 2.889 | 10 | 6 |
| switch-b1 | ether3 | -0.112 | 2.889 | 46 | 52 |
| switch-b1 | ether4 | -0.112 | 2.889 | 50 | 47 |
| switch-b1 | host1 | -0.112 | 2.889 | 50 | 47 |
| switch-b1 | inter-pair | -0.112 | 2.889 | 46 | 52 |
| switch-b1 | mgmt | -0.112 | 2.889 | 28 | 25 |
| switch-b2 | ether1 | -0.111 | 2.889 | 21 | 19 |
| switch-b2 | ether2 | -0.111 | 2.889 | 6 | 10 |
| switch-b2 | ether3 | -0.111 | 2.889 | 2 | 3 |
| switch-b2 | ether4 | -0.111 | 2.889 | 3 | 3 |
| switch-b2 | host1 | -0.111 | 2.889 | 3 | 3 |
| switch-b2 | inter-pair | -0.111 | 2.889 | 2 | 3 |
| switch-b2 | mgmt | -0.111 | 2.889 | 20 | 18 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.888 | 6.888 | 31 | 30 |
| switch-a1 | ether2 | 2.888 | 6.888 | 10 | 10 |
| switch-a1 | ether3 | 2.888 | 6.888 | 81 | 82 |
| switch-a1 | ether4 | 2.888 | 6.888 | 81 | 81 |
| switch-a1 | host2 | 2.888 | 6.888 | 81 | 81 |
| switch-a1 | inter-pair | 2.888 | 6.888 | 81 | 82 |
| switch-a1 | mgmt | 2.888 | 6.888 | 31 | 30 |
| switch-a2 | ether1 | 2.888 | 6.889 | 31 | 29 |
| switch-a2 | ether2 | 2.888 | 6.889 | 10 | 10 |
| switch-a2 | ether3 | 2.888 | 6.889 | 3 | 4 |
| switch-a2 | ether4 | 2.888 | 6.889 | 3 | 4 |
| switch-a2 | host2 | 2.888 | 6.889 | 3 | 4 |
| switch-a2 | inter-pair | 2.888 | 6.889 | 3 | 4 |
| switch-a2 | mgmt | 2.888 | 6.889 | 31 | 29 |
| switch-b1 | ether1 | 2.889 | 6.890 | 32 | 29 |
| switch-b1 | ether2 | 2.889 | 6.890 | 10 | 10 |
| switch-b1 | ether3 | 2.889 | 6.890 | 81 | 79 |
| switch-b1 | ether4 | 2.889 | 6.890 | 80 | 80 |
| switch-b1 | host1 | 2.889 | 6.890 | 80 | 80 |
| switch-b1 | inter-pair | 2.889 | 6.890 | 81 | 79 |
| switch-b1 | mgmt | 2.889 | 6.890 | 32 | 29 |
| switch-b2 | ether1 | 2.889 | 6.889 | 30 | 28 |
| switch-b2 | ether2 | 2.889 | 6.889 | 10 | 10 |
| switch-b2 | ether3 | 2.889 | 6.889 | 4 | 4 |
| switch-b2 | ether4 | 2.889 | 6.889 | 3 | 4 |
| switch-b2 | host1 | 2.889 | 6.889 | 3 | 4 |
| switch-b2 | inter-pair | 2.889 | 6.889 | 4 | 4 |
| switch-b2 | mgmt | 2.889 | 6.889 | 30 | 28 |

**Reboot switch-b2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.888 | 43.892 | 377 | 323 |
| switch-a1 | ether2 | 6.888 | 43.892 | 93 | 93 |
| switch-a1 | ether3 | 6.888 | 43.892 | 751 | 752 |
| switch-a1 | ether4 | 6.888 | 43.892 | 755 | 748 |
| switch-a1 | host2 | 6.888 | 43.892 | 755 | 748 |
| switch-a1 | inter-pair | 6.888 | 43.892 | 751 | 752 |
| switch-a1 | lo | 6.888 | 43.892 | 1 | 1 |
| switch-a1 | mgmt | 6.888 | 43.892 | 379 | 321 |
| switch-a2 | ether1 | 6.889 | 43.893 | 366 | 327 |
| switch-a2 | ether2 | 6.889 | 43.893 | 93 | 93 |
| switch-a2 | ether3 | 6.889 | 43.893 | 41 | 45 |
| switch-a2 | ether4 | 6.889 | 43.893 | 43 | 36 |
| switch-a2 | host2 | 6.889 | 43.893 | 43 | 36 |
| switch-a2 | inter-pair | 6.889 | 43.893 | 41 | 45 |
| switch-a2 | lo | 6.889 | 43.893 | 1 | 1 |
| switch-a2 | mgmt | 6.889 | 43.893 | 368 | 325 |
| switch-b1 | ether1 | 6.890 | 43.895 | 371 | 321 |
| switch-b1 | ether2 | 6.890 | 43.895 | 71 | 83 |
| switch-b1 | ether3 | 6.890 | 43.895 | 751 | 751 |
| switch-b1 | ether4 | 6.890 | 43.895 | 756 | 747 |
| switch-b1 | bridge | 6.890 | 43.895 | 4 | 0 |
| switch-b1 | host1 | 6.890 | 43.895 | 756 | 747 |
| switch-b1 | inter-pair | 6.890 | 43.895 | 751 | 751 |
| switch-b1 | lo | 6.890 | 43.895 | 1 | 1 |
| switch-b1 | mgmt | 6.890 | 43.895 | 373 | 319 |
| switch-b2 | ether1 | 6.889 | 43.903 | 419 | 343 |
| switch-b2 | ether2 | 6.889 | 43.903 | 79 | 66 |
| switch-b2 | ether3 | 6.889 | 43.903 | 45 | 34 |
| switch-b2 | ether4 | 6.889 | 43.903 | 45 | 31 |
| switch-b2 | bridge | 6.889 | 43.903 | 11 | 0 |
| switch-b2 | host1 | 6.889 | 43.903 | 45 | 31 |
| switch-b2 | inter-pair | 6.889 | 43.903 | 45 | 34 |
| switch-b2 | lo | 6.889 | 43.903 | 2 | 2 |
| switch-b2 | mgmt | 6.889 | 43.903 | 394 | 325 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 43.892 | 46.892 | 24 | 19 |
| switch-a1 | ether2 | 43.892 | 46.892 | 8 | 12 |
| switch-a1 | ether3 | 43.892 | 46.892 | 59 | 58 |
| switch-a1 | ether4 | 43.892 | 46.892 | 59 | 59 |
| switch-a1 | host2 | 43.892 | 46.892 | 59 | 59 |
| switch-a1 | inter-pair | 43.892 | 46.892 | 59 | 58 |
| switch-a1 | mgmt | 43.892 | 46.892 | 24 | 19 |
| switch-a2 | ether1 | 43.893 | 46.893 | 23 | 23 |
| switch-a2 | ether2 | 43.893 | 46.893 | 12 | 8 |
| switch-a2 | ether3 | 43.893 | 46.893 | 3 | 8 |
| switch-a2 | ether4 | 43.893 | 46.893 | 7 | 3 |
| switch-a2 | host2 | 43.893 | 46.893 | 7 | 3 |
| switch-a2 | inter-pair | 43.893 | 46.893 | 3 | 8 |
| switch-a2 | mgmt | 43.893 | 46.893 | 23 | 23 |
| switch-b1 | ether1 | 43.895 | 46.896 | 23 | 20 |
| switch-b1 | ether2 | 43.895 | 46.896 | 6 | 11 |
| switch-b1 | ether3 | 43.895 | 46.896 | 61 | 61 |
| switch-b1 | ether4 | 43.895 | 46.896 | 60 | 61 |
| switch-b1 | host1 | 43.895 | 46.896 | 60 | 61 |
| switch-b1 | inter-pair | 43.895 | 46.896 | 61 | 61 |
| switch-b1 | mgmt | 43.895 | 46.896 | 23 | 20 |
| switch-b2 | ether1 | 43.903 | 46.904 | 23 | 23 |
| switch-b2 | ether2 | 43.903 | 46.904 | 6 | 6 |
| switch-b2 | ether3 | 43.903 | 46.904 | 2 | 3 |
| switch-b2 | ether4 | 43.903 | 46.904 | 2 | 3 |
| switch-b2 | host1 | 43.903 | 46.904 | 2 | 3 |
| switch-b2 | inter-pair | 43.903 | 46.904 | 2 | 3 |
| switch-b2 | mgmt | 43.903 | 46.904 | 23 | 23 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 48 samples, 0 unreachable, longest interval 1.00236 s.
- host2 · 48 samples, 0 unreachable, longest interval 1.00053 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.110 | 2.893 | 61 | 65 |
| host1 | eth2 | -0.110 | 2.893 | 3 | 3 |
| host2 | eth1 | -0.110 | 2.890 | 61 | 65 |
| host2 | eth2 | -0.110 | 2.890 | 3 | 2 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.893 | 6.893 | 80 | 80 |
| host1 | eth2 | 2.893 | 6.893 | 4 | 3 |
| host2 | eth1 | 2.890 | 6.890 | 80 | 80 |
| host2 | eth2 | 2.890 | 6.890 | 4 | 4 |

**Reboot switch-b2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.893 | 43.898 | 748 | 756 |
| host1 | eth2 | 6.893 | 43.898 | 39 | 51 |
| host2 | eth1 | 6.890 | 43.894 | 748 | 755 |
| host2 | eth2 | 6.890 | 43.894 | 35 | 46 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 43.898 | 46.898 | 61 | 60 |
| host1 | eth2 | 43.898 | 46.898 | 3 | 3 |
| host2 | eth1 | 43.894 | 46.895 | 61 | 60 |
| host2 | eth2 | 43.894 | 46.895 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.075 | test | reboot-b-secondary started in lab two-pair |
| -1.404 | state | lab state before the test, try 1: pass |
| -1.371 | switch-a1 log | script,info networka reboot-b-secondary start |
| -1.330 | switch-a2 log | script,info networka reboot-b-secondary start |
| -1.296 | switch-b1 log | script,info networka reboot-b-secondary start |
| -1.261 | switch-b2 log | script,info networka reboot-b-secondary start |
| -1.252 | switch log | marker 'networka reboot-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.113 | state | check before the steps: pass |
| -0.113 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.113 | state | All four switches run with spanning tree off. pass |
| -0.113 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.113 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.113 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.113 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.113 | state | watching host bonds on host1, host2 |
| -0.112 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.112 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.112 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.111 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.110 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:00:61:03 |
| -0.110 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:00:61:03 |
| -0.110 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:41:a4:03 |
| -0.110 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:41:a4:03 |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.844 | quiet window | clean |
| 3.844 | step | Baseline |
| 7.844 | step | Reboot switch-b2 |
| 7.942 | reboot | dispatching the reboot to switch-b2 |
| 7.971 | switch-b1 log | bridge,warning "bridge" peer rebooted |
| 7.971 | switch-b1 log | bridge,warning "bridge" peer link down |
| 7.972 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 7.973 | switch-b2 log | bridge,warning "bridge" peer link down |
| 7.975 | reboot | switch-b2 command returned: accepted |
| 8.889 | switch-b2 MLAG | unreachable: Device did not acknowledge the command |
| 8.890 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 11.894 | host1 eth2 | eligible yes → no |
| 13.894 | host1 eth2 | aggregator 2 → 1, partner system 52:54:00:41:a4:03 → 52:54:00:15:cb:03 |
| 14.710 | switch-b2 log | interface,info lo link up |
| 14.710 | switch-b2 log | interface,info mgmt link up |
| 14.710 | switch-b2 log | interface,info inter-pair link up |
| 14.710 | switch-b2 log | interface,info host1 link up |
| 14.901 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.354 | recovery | full lab state after reboot of switch-b2: fail |
| 19.466 | switch-b2 log | bridge,warning "bridge" peer link down |
| 22.511 | recovery | full lab state after reboot of switch-b2: fail |
| 22.984 | switch-b2 log | interface,info inter-pair link down |
| 22.984 | switch-b2 log | interface,info inter-pair link up |
| 22.987 | switch-b2 log | interface,info host1 link down |
| 22.988 | switch-b2 log | interface,info host1 link up |
| 23.893 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.895 | host1 eth2 | aggregator 1 → 2, eligible no → yes, partner system 52:54:00:15:cb:03 → 52:54:00:41:a4:03 |
| 23.901 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 28.681 | recovery | full lab state after reboot of switch-b2: pass |
| 44.681 | step | Reboot recovery |
| 47.682 | state | MLAG-state sampling stopped |
| 47.682 | state | host-bond sampling stopped |
| 47.682 | steps | last step ended |
| 49.426 | state | check after the steps: pass |
| 49.426 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 49.426 | state | All four switches run with spanning tree off. pass |
| 49.426 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 49.426 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 49.426 | state | Both cables of every host are eligible in its LACP bond. pass |
| 49.426 | streams | measurement ended; captures wait for final replies |
| 49.941 | stopped | captures and streams stopped |
| 49.967 | switch-a1 log | script,info networka reboot-b-secondary end |
| 49.990 | switch-a2 log | script,info networka reboot-b-secondary end |
| 50.029 | switch-b1 log | script,info networka reboot-b-secondary end |
| 50.059 | switch-b2 log | script,info networka reboot-b-secondary end |
| 50.061 | switch log | marker 'networka reboot-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
