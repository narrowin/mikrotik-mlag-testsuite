# FAIL — switch-reboot

Reboot switch1 in its current MLAG role while measuring one host stream through switch1 and two around it. Prove the stream paths first, verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

- Step Reboot switch1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:bond0 → host3:bond0 | 4 s | 82 at one ping every 100 ms | 5.92702 to 6.13602 s | fail |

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

- Uptime before dispatch was 159 s. The switch reported 4 s at +7.13512 s.
- Full lab state was pass at +21.8782 s, against a 60 s limit.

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

- switch1 · 31 samples, 2 unreachable, longest interval 5.00501 s.
- switch2 · 35 samples, 0 unreachable, longest interval 1.00021 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: switch2 connecting at 8.879 s; first unreachable sample: switch1 at 8.879 s; traffic back: host1-to-host2 no outage, host2-to-host3 no outage, host1-to-host3 at 21.948 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.122 | 3.879 | 233 | 167 |
| switch1 | ether2 | -0.122 | 3.879 | 17 | 17 |
| switch1 | ether3 | -0.122 | 3.879 | 45 | 44 |
| switch1 | ether4 | -0.122 | 3.879 | 6 | 7 |
| switch1 | ether5 | -0.122 | 3.879 | 44 | 45 |
| switch1 | host1 | -0.122 | 3.879 | 45 | 44 |
| switch1 | host2 | -0.122 | 3.879 | 6 | 7 |
| switch1 | host3 | -0.122 | 3.879 | 44 | 45 |
| switch1 | mgmt | -0.122 | 3.879 | 232 | 166 |
| switch2 | ether1 | -0.121 | 3.879 | 234 | 168 |
| switch2 | ether2 | -0.121 | 3.879 | 12 | 12 |
| switch2 | ether3 | -0.121 | 3.879 | 43 | 44 |
| switch2 | ether4 | -0.121 | 3.879 | 81 | 82 |
| switch2 | ether5 | -0.121 | 3.879 | 43 | 44 |
| switch2 | host1 | -0.121 | 3.879 | 43 | 44 |
| switch2 | host2 | -0.121 | 3.879 | 81 | 82 |
| switch2 | host3 | -0.121 | 3.879 | 43 | 44 |
| switch2 | mgmt | -0.121 | 3.879 | 233 | 167 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.879 | 7.879 | 35 | 27 |
| switch1 | ether2 | 3.879 | 7.879 | 10 | 10 |
| switch1 | ether3 | 3.879 | 7.879 | 43 | 43 |
| switch1 | ether4 | 3.879 | 7.879 | 4 | 3 |
| switch1 | ether5 | 3.879 | 7.879 | 43 | 42 |
| switch1 | host1 | 3.879 | 7.879 | 43 | 43 |
| switch1 | host2 | 3.879 | 7.879 | 4 | 3 |
| switch1 | host3 | 3.879 | 7.879 | 43 | 42 |
| switch1 | mgmt | 3.879 | 7.879 | 35 | 27 |
| switch2 | ether1 | 3.879 | 7.879 | 35 | 26 |
| switch2 | ether2 | 3.879 | 7.879 | 10 | 10 |
| switch2 | ether3 | 3.879 | 7.879 | 42 | 42 |
| switch2 | ether4 | 3.879 | 7.879 | 80 | 79 |
| switch2 | ether5 | 3.879 | 7.879 | 42 | 41 |
| switch2 | host1 | 3.879 | 7.879 | 42 | 42 |
| switch2 | host2 | 3.879 | 7.879 | 80 | 79 |
| switch2 | host3 | 3.879 | 7.879 | 42 | 41 |
| switch2 | mgmt | 3.879 | 7.879 | 36 | 26 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.879 | 33.886 | 506 | 340 |
| switch1 | ether2 | 7.879 | 33.886 | 46 | 40 |
| switch1 | ether3 | 7.879 | 33.886 | 133 | 187 |
| switch1 | ether4 | 7.879 | 33.886 | 26 | 21 |
| switch1 | ether5 | 7.879 | 33.886 | 133 | 130 |
| switch1 | bridge | 7.879 | 33.886 | 10 | 2 |
| switch1 | host1 | 7.879 | 33.886 | 133 | 187 |
| switch1 | host2 | 7.879 | 33.886 | 26 | 21 |
| switch1 | host3 | 7.879 | 33.886 | 133 | 130 |
| switch1 | lo | 7.879 | 33.886 | 1 | 1 |
| switch1 | mgmt | 7.879 | 33.886 | 477 | 320 |
| switch2 | ether1 | 7.879 | 33.882 | 410 | 322 |
| switch2 | ether2 | 7.879 | 33.882 | 43 | 52 |
| switch2 | ether3 | 7.879 | 33.882 | 333 | 328 |
| switch2 | ether4 | 7.879 | 33.882 | 532 | 529 |
| switch2 | ether5 | 7.879 | 33.882 | 334 | 329 |
| switch2 | bridge | 7.879 | 33.882 | 4 | 5 |
| switch2 | host1 | 7.879 | 33.882 | 333 | 328 |
| switch2 | host2 | 7.879 | 33.882 | 532 | 529 |
| switch2 | host3 | 7.879 | 33.882 | 334 | 329 |
| switch2 | lo | 7.879 | 33.882 | 1 | 1 |
| switch2 | mgmt | 7.879 | 33.882 | 411 | 322 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 35 samples, 0 unreachable, longest interval 1.00041 s.
- host2 · 35 samples, 0 unreachable, longest interval 1.00074 s.
- host3 · 35 samples, 0 unreachable, longest interval 1.00083 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.121 | 3.879 | 42 | 42 |
| host1 | eth2 | -0.121 | 3.879 | 42 | 42 |
| host2 | eth1 | -0.120 | 3.880 | 4 | 3 |
| host2 | eth2 | -0.120 | 3.880 | 80 | 79 |
| host3 | eth1 | -0.121 | 3.880 | 42 | 41 |
| host3 | eth2 | -0.121 | 3.880 | 42 | 41 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.879 | 7.880 | 43 | 44 |
| host1 | eth2 | 3.879 | 7.880 | 43 | 43 |
| host2 | eth1 | 3.880 | 7.880 | 3 | 4 |
| host2 | eth2 | 3.880 | 7.880 | 81 | 82 |
| host3 | eth1 | 3.880 | 7.880 | 43 | 44 |
| host3 | eth2 | 3.880 | 7.880 | 42 | 43 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.880 | 33.882 | 227 | 147 |
| host1 | eth2 | 7.880 | 33.882 | 328 | 333 |
| host2 | eth1 | 7.880 | 33.883 | 29 | 31 |
| host2 | eth2 | 7.880 | 33.883 | 530 | 533 |
| host3 | eth1 | 7.880 | 33.883 | 148 | 147 |
| host3 | eth2 | 7.880 | 33.883 | 330 | 335 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.282 | test | switch-reboot started in lab small-mlag-rstp |
| -0.624 | state | lab state before the test, try 1: pass |
| -0.591 | switch1 log | script,info networka switch-reboot start |
| -0.548 | switch2 log | script,info networka switch-reboot start |
| -0.539 | switch log | marker 'networka switch-reboot start' written on switch1, switch2 |
| -0.122 | state | check before the steps: pass |
| -0.122 | state | Both switches show MLAG connected. pass |
| -0.122 | state | Both switches run RSTP. pass |
| -0.122 | state | Both MLAG peers are the RSTP root bridge. pass |
| -0.122 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| -0.122 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.122 | state | watching MLAG state on switch1, switch2 |
| -0.122 | state | watching host bonds on host1, host2, host3 |
| -0.122 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.121 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.121 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:18:07:02 |
| -0.121 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:18:07:02 |
| -0.121 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:18:07:04 |
| -0.121 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:18:07:04 |
| -0.120 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:18:07:03 |
| -0.120 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:18:07:03 |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host1:eth1 |
| -0.060 | capture | started at host1:eth2 |
| -0.060 | capture | started at host2:bond0 |
| -0.060 | capture | started at host2:eth2 |
| -0.060 | capture | started at host3:bond0 |
| -0.060 | capture | started at host3:eth1 |
| -0.060 | capture | started at host3:eth2 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.004 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.911 | quiet window | clean |
| 3.911 | step | Baseline |
| 7.911 | step | Reboot switch1 |
| 7.981 | reboot | dispatching the reboot to switch1 |
| 8.015 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.015 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 8.015 | switch2 log | bridge,warning "bridge" peer link down |
| 8.016 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.016 | switch1 log | bridge,warning "bridge" peer link down |
| 8.024 | reboot | switch1 command returned: accepted |
| 8.221 | host1-to-host3 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.391 to 2.601 s, request absent at destination; lost requests seen at host1:eth1 24 of 24, host1:eth2 0 of 24, host2:eth2 0 of 24, host3:eth1 0 of 24, host3:eth2 0 of 24 |
| 8.879 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.879 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 10.880 | host1 eth1 | eligible yes → no; between 9.879 and 10.925 s |
| 10.881 | host3 eth1 | eligible yes → no; between 9.881 and 10.935 s |
| 10.881 | host2 eth1 | eligible yes → no; between 9.881 and 10.926 s |
| 14.331 | switch1 log | bridge,stp host1:0  becomes Designated |
| 14.331 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 14.331 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 14.331 | switch1 log | bridge,stp host1:0  learning |
| 14.331 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 14.331 | switch1 log | bridge,stp host1:0  forwarding |
| 14.331 | switch1 log | bridge,stp host2:0  becomes Designated |
| 14.331 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.331 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 14.331 | switch1 log | bridge,stp host2:0  learning |
| 14.331 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 14.331 | switch1 log | bridge,stp host2:0  forwarding |
| 14.331 | switch1 log | bridge,stp host3:0  becomes Designated |
| 14.331 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_SYNCED |
| 14.331 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_LEARN |
| 14.331 | switch1 log | bridge,stp host3:0  learning |
| 14.331 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_FORWARD |
| 14.331 | switch1 log | bridge,stp host3:0  forwarding |
| 14.331 | switch1 log | interface,info lo link up |
| 14.331 | switch1 log | interface,info mgmt link up |
| 14.331 | switch1 log | interface,info host1 link up |
| 14.331 | switch1 log | interface,info host2 link up |
| 14.331 | switch1 log | interface,info host3 link up |
| 14.884 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 16.021 | host1-to-host3 | 58 pings lost at one ping every 100 ms, traffic stopped for 5.927 to 6.136 s, request absent at destination; lost requests seen at host1:eth1 58 of 58, host1:eth2 0 of 58, host2:eth2 0 of 58, host3:eth1 0 of 58, host3:eth2 0 of 58 |
| 16.676 | recovery | full lab state after reboot of switch1: fail |
| 19.098 | switch1 log | bridge,warning "bridge" peer link down |
| 22.881 | host1 eth1 | eligible no → yes; between 21.880 and 22.930 s |
| 22.882 | host3 eth1 | eligible no → yes; between 21.881 and 22.946 s |
| 22.882 | host2 eth1 | eligible no → yes; between 21.882 and 22.950 s |
| 23.014 | switch1 log | bridge,stp ether2:0  learning |
| 23.014 | switch2 log | bridge,stp ether2:0  learning |
| 23.016 | switch1 log | bridge,stp ether2:0  forwarding |
| 23.016 | switch2 log | bridge,stp ether2:0  forwarding |
| 23.016 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.016 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.018 | switch1 log | interface,info host1 link down |
| 23.018 | switch1 log | interface,info host1 link up |
| 23.021 | switch1 log | interface,info host2 link down |
| 23.021 | switch1 log | interface,info host2 link up |
| 23.024 | switch1 log | interface,info host3 link down |
| 23.024 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.025 | switch1 log | interface,info host3 link up |
| 23.030 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.030 | switch1 log | bridge,stp host1:0  becomes Designated |
| 23.030 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 23.030 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 23.030 | switch1 log | bridge,stp host1:0  learning |
| 23.030 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 23.031 | switch1 log | bridge,stp host1:0  forwarding |
| 23.031 | switch1 log | bridge,stp host2:0  becomes Designated |
| 23.031 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.031 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 23.031 | switch1 log | bridge,stp host2:0  learning |
| 23.031 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 23.032 | switch1 log | bridge,stp host2:0  forwarding |
| 23.035 | switch1 log | bridge,stp host3:0  becomes Designated |
| 23.035 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_SYNCED |
| 23.035 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_LEARN |
| 23.035 | switch1 log | bridge,stp host3:0  learning |
| 23.035 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_FORWARD |
| 23.035 | switch1 log | bridge,stp host3:0  forwarding |
| 23.314 | recovery | full lab state after reboot of switch1: fail |
| 23.881 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.885 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.264 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.385 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 29.859 | recovery | full lab state after reboot of switch1: pass |
| 34.860 | state | MLAG-state sampling stopped |
| 34.860 | state | host-bond sampling stopped |
| 34.860 | steps | last step ended |
| 35.886 | state | check after the steps: pass |
| 35.886 | state | Both switches show MLAG connected. pass |
| 35.886 | state | Both switches run RSTP. pass |
| 35.886 | state | Both MLAG peers are the RSTP root bridge. pass |
| 35.886 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| 35.886 | state | Both cables of every host are eligible in its LACP bond. pass |
| 35.886 | streams | measurement ended; captures wait for final replies |
| 36.397 | stopped | captures and streams stopped |
| 36.424 | switch1 log | script,info networka switch-reboot end |
| 36.447 | switch2 log | script,info networka switch-reboot end |
| 36.450 | switch log | marker 'networka switch-reboot end' written on switch1, switch2 |
