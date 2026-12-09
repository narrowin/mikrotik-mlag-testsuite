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

- Uptime before dispatch was 256 s. The switch reported 6 s at +9.17191 s.
- Full lab state was pass at +17.1792 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 45 samples, 0 unreachable, longest interval 1.00015 s.
- switch-a2 · 40 samples, 2 unreachable, longest interval 5.00982 s.
- switch-b1 · 45 samples, 0 unreachable, longest interval 1.00415 s.
- switch-b2 · 45 samples, 0 unreachable, longest interval 1.00021 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2**: first state other than connected: switch-a1 connecting at 8.878 s; first unreachable sample: switch-a2 at 8.880 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-b2 connected, switch-a2 connected, switch-b1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.122 | 3.878 | 30 | 28 |
| switch-a1 | ether2 | -0.122 | 3.878 | 10 | 10 |
| switch-a1 | ether3 | -0.122 | 3.878 | 62 | 61 |
| switch-a1 | ether4 | -0.122 | 3.878 | 62 | 62 |
| switch-a1 | host2 | -0.122 | 3.878 | 62 | 62 |
| switch-a1 | inter-pair | -0.122 | 3.878 | 62 | 61 |
| switch-a1 | mgmt | -0.122 | 3.878 | 29 | 27 |
| switch-a2 | ether1 | -0.121 | 3.879 | 24 | 24 |
| switch-a2 | ether2 | -0.121 | 3.879 | 10 | 10 |
| switch-a2 | ether3 | -0.121 | 3.879 | 3 | 4 |
| switch-a2 | ether4 | -0.121 | 3.879 | 4 | 4 |
| switch-a2 | host2 | -0.121 | 3.879 | 4 | 4 |
| switch-a2 | inter-pair | -0.121 | 3.879 | 3 | 4 |
| switch-a2 | mgmt | -0.121 | 3.879 | 24 | 24 |
| switch-b1 | ether1 | -0.121 | 3.882 | 31 | 31 |
| switch-b1 | ether2 | -0.121 | 3.882 | 10 | 10 |
| switch-b1 | ether3 | -0.121 | 3.882 | 76 | 75 |
| switch-b1 | ether4 | -0.121 | 3.882 | 76 | 76 |
| switch-b1 | host1 | -0.121 | 3.882 | 76 | 76 |
| switch-b1 | inter-pair | -0.121 | 3.882 | 76 | 75 |
| switch-b1 | mgmt | -0.121 | 3.882 | 30 | 30 |
| switch-b2 | ether1 | -0.122 | 3.879 | 29 | 26 |
| switch-b2 | ether2 | -0.122 | 3.879 | 10 | 10 |
| switch-b2 | ether3 | -0.122 | 3.879 | 4 | 3 |
| switch-b2 | ether4 | -0.122 | 3.879 | 4 | 4 |
| switch-b2 | host1 | -0.122 | 3.879 | 4 | 4 |
| switch-b2 | inter-pair | -0.122 | 3.879 | 4 | 3 |
| switch-b2 | mgmt | -0.122 | 3.879 | 28 | 25 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.878 | 7.878 | 32 | 27 |
| switch-a1 | ether2 | 3.878 | 7.878 | 10 | 10 |
| switch-a1 | ether3 | 3.878 | 7.878 | 79 | 80 |
| switch-a1 | ether4 | 3.878 | 7.878 | 79 | 80 |
| switch-a1 | host2 | 3.878 | 7.878 | 79 | 80 |
| switch-a1 | inter-pair | 3.878 | 7.878 | 79 | 80 |
| switch-a1 | mgmt | 3.878 | 7.878 | 32 | 27 |
| switch-a2 | ether1 | 3.879 | 7.880 | 26 | 24 |
| switch-a2 | ether2 | 3.879 | 7.880 | 10 | 10 |
| switch-a2 | ether3 | 3.879 | 7.880 | 4 | 3 |
| switch-a2 | ether4 | 3.879 | 7.880 | 4 | 4 |
| switch-a2 | host2 | 3.879 | 7.880 | 4 | 4 |
| switch-a2 | inter-pair | 3.879 | 7.880 | 4 | 3 |
| switch-a2 | mgmt | 3.879 | 7.880 | 26 | 24 |
| switch-b1 | ether1 | 3.882 | 7.884 | 31 | 28 |
| switch-b1 | ether2 | 3.882 | 7.884 | 8 | 8 |
| switch-b1 | ether3 | 3.882 | 7.884 | 82 | 82 |
| switch-b1 | ether4 | 3.882 | 7.884 | 82 | 82 |
| switch-b1 | host1 | 3.882 | 7.884 | 82 | 82 |
| switch-b1 | inter-pair | 3.882 | 7.884 | 82 | 82 |
| switch-b1 | mgmt | 3.882 | 7.884 | 31 | 28 |
| switch-b2 | ether1 | 3.879 | 7.879 | 29 | 26 |
| switch-b2 | ether2 | 3.879 | 7.879 | 8 | 8 |
| switch-b2 | ether3 | 3.879 | 7.879 | 3 | 4 |
| switch-b2 | ether4 | 3.879 | 7.879 | 3 | 4 |
| switch-b2 | host1 | 3.879 | 7.879 | 3 | 4 |
| switch-b2 | inter-pair | 3.879 | 7.879 | 3 | 4 |
| switch-b2 | mgmt | 3.879 | 7.879 | 29 | 26 |

**Reboot switch-a2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.878 | 40.882 | 334 | 292 |
| switch-a1 | ether2 | 7.878 | 40.882 | 66 | 69 |
| switch-a1 | ether3 | 7.878 | 40.882 | 672 | 676 |
| switch-a1 | ether4 | 7.878 | 40.882 | 680 | 667 |
| switch-a1 | bridge | 7.878 | 40.882 | 4 | 0 |
| switch-a1 | host2 | 7.878 | 40.882 | 680 | 667 |
| switch-a1 | inter-pair | 7.878 | 40.882 | 672 | 676 |
| switch-a1 | lo | 7.878 | 40.882 | 1 | 1 |
| switch-a1 | mgmt | 7.878 | 40.882 | 336 | 291 |
| switch-a2 | ether1 | 7.880 | 41.159 | 383 | 317 |
| switch-a2 | ether2 | 7.880 | 41.159 | 64 | 61 |
| switch-a2 | ether3 | 7.880 | 41.159 | 31 | 30 |
| switch-a2 | ether4 | 7.880 | 41.159 | 31 | 26 |
| switch-a2 | bridge | 7.880 | 41.159 | 11 | 0 |
| switch-a2 | host2 | 7.880 | 41.159 | 31 | 26 |
| switch-a2 | inter-pair | 7.880 | 41.159 | 31 | 30 |
| switch-a2 | lo | 7.880 | 41.159 | 1 | 1 |
| switch-a2 | mgmt | 7.880 | 41.159 | 356 | 296 |
| switch-b1 | ether1 | 7.884 | 40.890 | 340 | 302 |
| switch-b1 | ether2 | 7.884 | 40.890 | 96 | 91 |
| switch-b1 | ether3 | 7.884 | 40.890 | 674 | 670 |
| switch-b1 | ether4 | 7.884 | 40.890 | 678 | 666 |
| switch-b1 | host1 | 7.884 | 40.890 | 678 | 666 |
| switch-b1 | inter-pair | 7.884 | 40.890 | 674 | 670 |
| switch-b1 | lo | 7.884 | 40.890 | 2 | 2 |
| switch-b1 | mgmt | 7.884 | 40.890 | 344 | 303 |
| switch-b2 | ether1 | 7.879 | 40.883 | 342 | 303 |
| switch-b2 | ether2 | 7.879 | 40.883 | 91 | 96 |
| switch-b2 | ether3 | 7.879 | 40.883 | 36 | 37 |
| switch-b2 | ether4 | 7.879 | 40.883 | 39 | 32 |
| switch-b2 | host1 | 7.879 | 40.883 | 39 | 32 |
| switch-b2 | inter-pair | 7.879 | 40.883 | 36 | 37 |
| switch-b2 | lo | 7.879 | 40.883 | 1 | 1 |
| switch-b2 | mgmt | 7.879 | 40.883 | 344 | 301 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 40.882 | 43.882 | 22 | 19 |
| switch-a1 | ether2 | 40.882 | 43.882 | 6 | 6 |
| switch-a1 | ether3 | 40.882 | 43.882 | 61 | 61 |
| switch-a1 | ether4 | 40.882 | 43.882 | 61 | 61 |
| switch-a1 | host2 | 40.882 | 43.882 | 61 | 61 |
| switch-a1 | inter-pair | 40.882 | 43.882 | 61 | 61 |
| switch-a1 | mgmt | 40.882 | 43.882 | 22 | 19 |
| switch-a2 | ether1 | 41.159 | 44.159 | 25 | 24 |
| switch-a2 | ether2 | 41.159 | 44.159 | 7 | 7 |
| switch-a2 | ether3 | 41.159 | 44.159 | 3 | 2 |
| switch-a2 | ether4 | 41.159 | 44.159 | 3 | 3 |
| switch-a2 | host2 | 41.159 | 44.159 | 3 | 3 |
| switch-a2 | inter-pair | 41.159 | 44.159 | 3 | 2 |
| switch-a2 | mgmt | 41.159 | 44.159 | 25 | 24 |
| switch-b1 | ether1 | 40.890 | 43.894 | 23 | 23 |
| switch-b1 | ether2 | 40.890 | 43.894 | 8 | 8 |
| switch-b1 | ether3 | 40.890 | 43.894 | 61 | 61 |
| switch-b1 | ether4 | 40.890 | 43.894 | 61 | 60 |
| switch-b1 | host1 | 40.890 | 43.894 | 61 | 60 |
| switch-b1 | inter-pair | 40.890 | 43.894 | 61 | 61 |
| switch-b1 | mgmt | 40.890 | 43.894 | 23 | 23 |
| switch-b2 | ether1 | 40.883 | 43.883 | 23 | 22 |
| switch-b2 | ether2 | 40.883 | 43.883 | 8 | 8 |
| switch-b2 | ether3 | 40.883 | 43.883 | 3 | 2 |
| switch-b2 | ether4 | 40.883 | 43.883 | 3 | 2 |
| switch-b2 | host1 | 40.883 | 43.883 | 3 | 2 |
| switch-b2 | inter-pair | 40.883 | 43.883 | 3 | 2 |
| switch-b2 | mgmt | 40.883 | 43.883 | 23 | 22 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 45 samples, 0 unreachable, longest interval 1.00067 s.
- host2 · 45 samples, 0 unreachable, longest interval 1.00633 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.120 | 3.880 | 80 | 79 |
| host1 | eth2 | -0.120 | 3.880 | 4 | 4 |
| host2 | eth1 | -0.118 | 3.890 | 80 | 80 |
| host2 | eth2 | -0.118 | 3.890 | 4 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.880 | 7.881 | 82 | 82 |
| host1 | eth2 | 3.880 | 7.881 | 4 | 3 |
| host2 | eth1 | 3.890 | 7.890 | 81 | 81 |
| host2 | eth2 | 3.890 | 7.890 | 4 | 4 |

**Reboot switch-a2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.881 | 40.886 | 666 | 678 |
| host1 | eth2 | 7.881 | 40.886 | 32 | 39 |
| host2 | eth1 | 7.890 | 40.893 | 666 | 678 |
| host2 | eth2 | 7.890 | 40.893 | 33 | 37 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 40.886 | 43.887 | 61 | 61 |
| host1 | eth2 | 40.886 | 43.887 | 3 | 3 |
| host2 | eth1 | 40.893 | 43.895 | 61 | 61 |
| host2 | eth2 | 40.893 | 43.895 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.351 | test | reboot-a-secondary started in lab two-pair-strict-min-links-1 |
| -1.737 | state | lab state before the test, try 1: pass |
| -1.699 | switch-a1 log | script,info networka reboot-a-secondary start |
| -1.672 | switch-a2 log | script,info networka reboot-a-secondary start |
| -1.637 | switch-b1 log | script,info networka reboot-a-secondary start |
| -1.591 | switch-b2 log | script,info networka reboot-a-secondary start |
| -1.590 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.123 | state | check before the steps: pass |
| -0.123 | state | All four switches run RouterOS 7.26rc2. pass |
| -0.123 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.123 | state | All four switches run with spanning tree off. pass |
| -0.123 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.123 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.123 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.123 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.123 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.123 | state | watching host bonds on host1, host2 |
| -0.122 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.122 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.121 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.121 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.120 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:4e:e0:03 |
| -0.120 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:4e:e0:03 |
| -0.118 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:df:3e:03 |
| -0.118 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:df:3e:03 |
| -0.061 | capture | started at host1:bond0 |
| -0.061 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.939 | quiet window | clean |
| 3.939 | step | Baseline |
| 7.939 | step | Reboot switch-a2 |
| 8.028 | reboot | dispatching the reboot to switch-a2 |
| 8.069 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.070 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.071 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.072 | reboot | switch-a2 command returned: accepted |
| 8.073 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.878 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.880 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 8.890 | host2 eth2 | aggregator 2 → 1, eligible yes → no, partner system 52:54:00:df:3e:03 → 52:54:00:c8:5a:03; between 7.889 and 8.945 s |
| 11.459 | switch-b2 log | interface,info inter-pair link down |
| 14.890 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 14.891 | host2 eth2 | partner system 52:54:00:c8:5a:03 → 00:00:00:00:00:00; between 13.890 and 14.956 s |
| 15.891 | host2 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:c8:5a:03; between 14.890 and 15.956 s |
| 16.190 | switch-a2 log | interface,info lo link up |
| 16.190 | switch-a2 log | interface,info mgmt link up |
| 16.190 | switch-a2 log | interface,info host2 link up |
| 17.729 | switch-b2 log | interface,info inter-pair link up |
| 18.672 | recovery | full lab state after reboot of switch-a2: fail |
| 20.952 | switch-a2 log | bridge,warning "bridge" peer link down |
| 23.082 | switch-a2 log | interface,info inter-pair link up |
| 23.087 | switch-a2 log | interface,info host2 link down |
| 23.087 | switch-a2 log | interface,info host2 link up |
| 23.158 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.189 | switch-a2 log | interface,info inter-pair link down |
| 23.519 | switch-a2 log | interface,info inter-pair link up |
| 23.880 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.892 | host2 eth2 | aggregator 1 → 2, eligible no → yes, partner system 52:54:00:c8:5a:03 → 52:54:00:df:3e:03; between 22.891 and 23.957 s |
| 25.207 | recovery | full lab state after reboot of switch-a2: pass |
| 41.208 | step | Reboot recovery |
| 44.209 | state | MLAG-state sampling stopped |
| 44.209 | state | host-bond sampling stopped |
| 44.209 | steps | last step ended |
| 46.261 | state | check after the steps: pass |
| 46.261 | state | All four switches run RouterOS 7.26rc2. pass |
| 46.261 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 46.261 | state | All four switches run with spanning tree off. pass |
| 46.261 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 46.261 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 46.261 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 46.261 | state | Both cables of every host are eligible in its LACP bond. pass |
| 46.261 | streams | measurement ended; captures wait for final replies |
| 46.773 | stopped | captures and streams stopped |
| 46.816 | switch-a1 log | script,info networka reboot-a-secondary end |
| 46.849 | switch-a2 log | script,info networka reboot-a-secondary end |
| 46.875 | switch-b1 log | script,info networka reboot-a-secondary end |
| 46.912 | switch-b2 log | script,info networka reboot-a-secondary end |
| 46.919 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
