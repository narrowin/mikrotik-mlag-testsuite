# PASS — switch-reboot

Reboot switch1 in its current MLAG role while measuring one host stream through switch1 and two around it. Prove the stream paths first, verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:bond0 → host3:bond0 | 4 s | 30 at one ping every 100 ms | 2.91203 to 3.119 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch1

Reboot switch1 · pass

- Uptime before dispatch was 161 s. The switch reported 5 s at +8.38432 s.
- Full lab state was pass at +22.5488 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at host1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host1:eth2 · 39 of 39 delivered pings.
- host2-to-host3 requests at host2:eth2 · 39 of 39 delivered pings.
- host2-to-host3 requests at host3:eth2 · 39 of 39 delivered pings.
- host2-to-host3 replies at host3:eth2 · 39 of 39 delivered pings.
- host2-to-host3 replies at host2:eth2 · 39 of 39 delivered pings.
- host1-to-host3 requests at host1:eth1 · 39 of 39 delivered pings.
- host1-to-host3 requests at host3:eth1 · 39 of 39 delivered pings.
- host1-to-host3 replies at host3:eth1 · 39 of 39 delivered pings.
- host1-to-host3 replies at host1:eth1 · 39 of 39 delivered pings.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 31 samples, 2 unreachable, longest interval 5.0078 s.
- switch2 · 36 samples, 0 unreachable, longest interval 1.00064 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: switch2 connecting at 8.876 s; first unreachable sample: switch1 at 8.874 s; traffic back: host1-to-host2 no outage, host2-to-host3 no outage, host1-to-host3 at 11.224 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.126 | 3.874 | 249 | 182 |
| switch1 | ether2 | -0.126 | 3.874 | 19 | 19 |
| switch1 | ether3 | -0.126 | 3.874 | 40 | 41 |
| switch1 | ether4 | -0.126 | 3.874 | 7 | 7 |
| switch1 | ether5 | -0.126 | 3.874 | 40 | 40 |
| switch1 | host1 | -0.126 | 3.874 | 40 | 41 |
| switch1 | host2 | -0.126 | 3.874 | 7 | 7 |
| switch1 | host3 | -0.126 | 3.874 | 40 | 40 |
| switch1 | mgmt | -0.126 | 3.874 | 248 | 181 |
| switch2 | ether1 | -0.125 | 3.875 | 195 | 137 |
| switch2 | ether2 | -0.125 | 3.875 | 14 | 14 |
| switch2 | ether3 | -0.125 | 3.875 | 44 | 44 |
| switch2 | ether4 | -0.125 | 3.875 | 82 | 82 |
| switch2 | ether5 | -0.125 | 3.875 | 44 | 44 |
| switch2 | host1 | -0.125 | 3.875 | 44 | 44 |
| switch2 | host2 | -0.125 | 3.875 | 82 | 82 |
| switch2 | host3 | -0.125 | 3.875 | 44 | 44 |
| switch2 | mgmt | -0.125 | 3.875 | 195 | 137 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.874 | 7.874 | 37 | 26 |
| switch1 | ether2 | 3.874 | 7.874 | 8 | 8 |
| switch1 | ether3 | 3.874 | 7.874 | 43 | 43 |
| switch1 | ether4 | 3.874 | 7.874 | 4 | 4 |
| switch1 | ether5 | 3.874 | 7.874 | 43 | 43 |
| switch1 | host1 | 3.874 | 7.874 | 43 | 43 |
| switch1 | host2 | 3.874 | 7.874 | 4 | 4 |
| switch1 | host3 | 3.874 | 7.874 | 43 | 43 |
| switch1 | mgmt | 3.874 | 7.874 | 37 | 26 |
| switch2 | ether1 | 3.875 | 7.876 | 35 | 27 |
| switch2 | ether2 | 3.875 | 7.876 | 8 | 8 |
| switch2 | ether3 | 3.875 | 7.876 | 42 | 42 |
| switch2 | ether4 | 3.875 | 7.876 | 80 | 81 |
| switch2 | ether5 | 3.875 | 7.876 | 42 | 43 |
| switch2 | host1 | 3.875 | 7.876 | 42 | 42 |
| switch2 | host2 | 3.875 | 7.876 | 80 | 81 |
| switch2 | host3 | 3.875 | 7.876 | 42 | 43 |
| switch2 | mgmt | 3.875 | 7.876 | 35 | 27 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.874 | 34.968 | 402 | 306 |
| switch1 | ether2 | 7.874 | 34.968 | 56 | 42 |
| switch1 | ether3 | 7.874 | 34.968 | 124 | 123 |
| switch1 | ether4 | 7.874 | 34.968 | 26 | 19 |
| switch1 | ether5 | 7.874 | 34.968 | 124 | 122 |
| switch1 | bridge | 7.874 | 34.968 | 9 | 2 |
| switch1 | host1 | 7.874 | 34.968 | 123 | 122 |
| switch1 | host2 | 7.874 | 34.968 | 21 | 18 |
| switch1 | host3 | 7.874 | 34.968 | 123 | 121 |
| switch1 | lo | 7.874 | 34.968 | 1 | 1 |
| switch1 | mgmt | 7.874 | 34.968 | 374 | 284 |
| switch2 | ether1 | 7.876 | 34.878 | 373 | 288 |
| switch2 | ether2 | 7.876 | 34.878 | 52 | 67 |
| switch2 | ether3 | 7.876 | 34.878 | 413 | 408 |
| switch2 | ether4 | 7.876 | 34.878 | 555 | 550 |
| switch2 | ether5 | 7.876 | 34.878 | 413 | 406 |
| switch2 | bridge | 7.876 | 34.878 | 4 | 13 |
| switch2 | host1 | 7.876 | 34.878 | 413 | 408 |
| switch2 | host2 | 7.876 | 34.878 | 555 | 550 |
| switch2 | host3 | 7.876 | 34.878 | 413 | 406 |
| switch2 | lo | 7.876 | 34.878 | 1 | 1 |
| switch2 | mgmt | 7.876 | 34.878 | 375 | 288 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 36 samples, 0 unreachable, longest interval 1.00018 s.
- host2 · 36 samples, 0 unreachable, longest interval 1.00121 s.
- host3 · 36 samples, 0 unreachable, longest interval 1.00084 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.126 | 3.874 | 42 | 41 |
| host1 | eth2 | -0.126 | 3.874 | 42 | 41 |
| host2 | eth1 | -0.126 | 3.875 | 4 | 4 |
| host2 | eth2 | -0.126 | 3.875 | 80 | 80 |
| host3 | eth1 | -0.125 | 3.875 | 42 | 42 |
| host3 | eth2 | -0.125 | 3.875 | 42 | 42 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.874 | 7.875 | 43 | 43 |
| host1 | eth2 | 3.874 | 7.875 | 43 | 43 |
| host2 | eth1 | 3.875 | 7.875 | 4 | 3 |
| host2 | eth2 | 3.875 | 7.875 | 83 | 82 |
| host3 | eth1 | 3.875 | 7.876 | 43 | 42 |
| host3 | eth2 | 3.875 | 7.876 | 44 | 43 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.875 | 34.877 | 170 | 140 |
| host1 | eth2 | 7.875 | 34.877 | 407 | 412 |
| host2 | eth1 | 7.875 | 34.879 | 28 | 32 |
| host2 | eth2 | 7.875 | 34.879 | 548 | 553 |
| host3 | eth1 | 7.876 | 34.880 | 142 | 141 |
| host3 | eth2 | 7.876 | 34.880 | 406 | 413 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.166 | test | switch-reboot started in lab small-strict |
| -0.533 | state | lab state before the test, try 1: pass |
| -0.507 | switch1 log | script,info networka switch-reboot start |
| -0.472 | switch2 log | script,info networka switch-reboot start |
| -0.462 | switch log | marker 'networka switch-reboot start' written on switch1, switch2 |
| -0.127 | state | check before the steps: pass |
| -0.127 | state | Both switches show MLAG connected. pass |
| -0.127 | state | Both switches run with spanning tree off. pass |
| -0.127 | state | Every host bond runs with lacp-strict=yes and min-links=1 on both switches. pass |
| -0.127 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.127 | state | watching MLAG state on switch1, switch2 |
| -0.127 | state | watching host bonds on host1, host2, host3 |
| -0.126 | switch1 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.126 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:27:58:02 |
| -0.126 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:27:58:02 |
| -0.126 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:27:58:03 |
| -0.126 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:27:58:03 |
| -0.125 | switch2 MLAG | mlag-state connected, mlag-active-role primary |
| -0.125 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:27:58:04 |
| -0.125 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:27:58:04 |
| -0.063 | capture | started at host1:bond0 |
| -0.063 | capture | started at host1:eth1 |
| -0.063 | capture | started at host1:eth2 |
| -0.063 | capture | started at host2:bond0 |
| -0.062 | capture | started at host2:eth2 |
| -0.062 | capture | started at host3:bond0 |
| -0.062 | capture | started at host3:eth1 |
| -0.062 | capture | started at host3:eth2 |
| -0.008 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.005 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.023 | quiet window | clean |
| 4.023 | step | Baseline |
| 8.023 | step | Reboot switch1 |
| 8.112 | reboot | dispatching the reboot to switch1 |
| 8.148 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.148 | switch2 log | bridge,warning "bridge" peer link down |
| 8.150 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.150 | switch1 log | bridge,warning "bridge" peer link down |
| 8.155 | reboot | switch1 command returned: accepted |
| 8.312 | host1-to-host3 | 29 pings lost at one ping every 100 ms, traffic stopped for 2.912 to 3.119 s, request absent at destination; lost requests seen at host1:eth1 29 of 29, host1:eth2 0 of 29, host2:eth2 0 of 29, host3:eth1 0 of 29, host3:eth2 0 of 29 |
| 8.874 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.876 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 11.875 | host1 eth1 | eligible yes → no; between 10.875 and 11.930 s |
| 11.877 | host2 eth1 | eligible yes → no; between 10.876 and 11.926 s |
| 11.877 | host3 eth1 | eligible yes → no; between 10.876 and 11.931 s |
| 14.876 | host1 eth1 | aggregator 1 → 2, partner system 52:54:00:27:58:02 → 00:00:00:00:00:00; between 13.875 and 14.930 s |
| 14.877 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:27:58:03 → 00:00:00:00:00:00; between 13.876 and 14.942 s |
| 14.877 | host3 eth1 | aggregator 1 → 2, partner system 52:54:00:27:58:04 → 00:00:00:00:00:00; between 13.877 and 14.932 s |
| 14.882 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.876 | host1 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:31:30:02; between 14.875 and 15.940 s |
| 15.877 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:31:30:03; between 14.876 and 15.942 s |
| 15.877 | host3 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:31:30:04; between 14.877 and 15.932 s |
| 17.867 | recovery | full lab state after reboot of switch1: fail |
| 20.802 | switch1 log | bridge,warning "bridge" peer link down |
| 23.255 | switch1 log | interface,info host1 link up |
| 23.365 | switch1 log | interface,info host2 link up |
| 23.375 | switch1 log | interface,info host3 link up |
| 23.600 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth2 0 of 1, host3:eth1 1 of 1, host3:eth2 0 of 1 |
| 23.876 | host1 eth1 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:31:30:02 → 52:54:00:27:58:02; between 22.876 and 23.931 s |
| 23.877 | switch2 MLAG | mlag-state connected, mlag-active-role primary |
| 23.878 | host2 eth1 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:31:30:03 → 52:54:00:27:58:03; between 22.877 and 23.951 s |
| 23.879 | host3 eth1 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:31:30:04 → 52:54:00:27:58:04; between 22.878 and 23.928 s |
| 23.967 | switch1 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.308 | recovery | full lab state after reboot of switch1: fail |
| 30.661 | recovery | full lab state after reboot of switch1: pass |
| 35.662 | state | MLAG-state sampling stopped |
| 35.662 | state | host-bond sampling stopped |
| 35.662 | steps | last step ended |
| 36.608 | state | check after the steps: pass |
| 36.608 | state | Both switches show MLAG connected. pass |
| 36.608 | state | Both switches run with spanning tree off. pass |
| 36.608 | state | Every host bond runs with lacp-strict=yes and min-links=1 on both switches. pass |
| 36.608 | state | Both cables of every host are eligible in its LACP bond. pass |
| 36.609 | streams | measurement ended; captures wait for final replies |
| 37.121 | stopped | captures and streams stopped |
| 37.146 | switch1 log | script,info networka switch-reboot end |
| 37.180 | switch2 log | script,info networka switch-reboot end |
| 37.181 | switch log | marker 'networka switch-reboot end' written on switch1, switch2 |
