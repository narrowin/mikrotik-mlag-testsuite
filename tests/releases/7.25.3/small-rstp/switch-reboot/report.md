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
| Reboot switch1 | host1:bond0 → host3:bond0 | 4 s | 29 at one ping every 100 ms | 2.80901 to 3.01601 s | pass |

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

- Uptime before dispatch was 167 s. The switch reported 4 s at +7.15018 s.
- Full lab state was pass at +8.68008 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at host1:eth2 · 38 of 38 delivered pings.
- host1-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at host2:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at host1:eth2 · 38 of 38 delivered pings.
- host2-to-host3 requests at host2:eth2 · 38 of 38 delivered pings.
- host2-to-host3 requests at host3:eth2 · 38 of 38 delivered pings.
- host2-to-host3 replies at host3:eth2 · 38 of 38 delivered pings.
- host2-to-host3 replies at host2:eth2 · 38 of 38 delivered pings.
- host1-to-host3 requests at host1:eth1 · 38 of 38 delivered pings.
- host1-to-host3 requests at host3:eth1 · 38 of 38 delivered pings.
- host1-to-host3 replies at host3:eth1 · 38 of 38 delivered pings.
- host1-to-host3 replies at host1:eth1 · 38 of 38 delivered pings.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 18 samples, 2 unreachable, longest interval 5.00706 s.
- switch2 · 22 samples, 0 unreachable, longest interval 1.00015 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: none; first unreachable sample: switch1 at 8.874 s; traffic back: host1-to-host2 no outage, host2-to-host3 no outage, host1-to-host3 at 11.029 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.127 | 3.874 | 36 | 31 |
| switch1 | ether2 | -0.127 | 3.874 | 10 | 10 |
| switch1 | ether3 | -0.127 | 3.874 | 42 | 42 |
| switch1 | ether4 | -0.127 | 3.874 | 4 | 5 |
| switch1 | ether5 | -0.127 | 3.874 | 42 | 43 |
| switch1 | host1 | -0.127 | 3.874 | 42 | 42 |
| switch1 | host2 | -0.127 | 3.874 | 4 | 5 |
| switch1 | host3 | -0.127 | 3.874 | 42 | 43 |
| switch1 | mgmt | -0.127 | 3.874 | 35 | 30 |
| switch2 | ether1 | -0.126 | 3.874 | 280 | 216 |
| switch2 | ether2 | -0.126 | 3.874 | 33 | 32 |
| switch2 | ether3 | -0.126 | 3.874 | 86 | 85 |
| switch2 | ether4 | -0.126 | 3.874 | 157 | 159 |
| switch2 | ether5 | -0.126 | 3.874 | 85 | 85 |
| switch2 | host1 | -0.126 | 3.874 | 86 | 85 |
| switch2 | host2 | -0.126 | 3.874 | 157 | 159 |
| switch2 | host3 | -0.126 | 3.874 | 85 | 85 |
| switch2 | mgmt | -0.126 | 3.874 | 279 | 215 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.874 | 7.874 | 34 | 28 |
| switch1 | ether2 | 3.874 | 7.874 | 8 | 8 |
| switch1 | ether3 | 3.874 | 7.874 | 41 | 42 |
| switch1 | ether4 | 3.874 | 7.874 | 3 | 3 |
| switch1 | ether5 | 3.874 | 7.874 | 41 | 41 |
| switch1 | host1 | 3.874 | 7.874 | 41 | 42 |
| switch1 | host2 | 3.874 | 7.874 | 3 | 3 |
| switch1 | host3 | 3.874 | 7.874 | 41 | 41 |
| switch1 | mgmt | 3.874 | 7.874 | 34 | 28 |
| switch2 | ether1 | 3.874 | 7.874 | 36 | 28 |
| switch2 | ether2 | 3.874 | 7.874 | 8 | 8 |
| switch2 | ether3 | 3.874 | 7.874 | 41 | 42 |
| switch2 | ether4 | 3.874 | 7.874 | 79 | 79 |
| switch2 | ether5 | 3.874 | 7.874 | 41 | 41 |
| switch2 | host1 | 3.874 | 7.874 | 41 | 42 |
| switch2 | host2 | 3.874 | 7.874 | 79 | 79 |
| switch2 | host3 | 3.874 | 7.874 | 41 | 41 |
| switch2 | mgmt | 3.874 | 7.874 | 36 | 28 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.874 | 20.882 | 267 | 157 |
| switch1 | ether2 | 7.874 | 20.882 | 35 | 31 |
| switch1 | ether3 | 7.874 | 20.882 | 54 | 52 |
| switch1 | ether4 | 7.874 | 20.882 | 11 | 8 |
| switch1 | ether5 | 7.874 | 20.882 | 55 | 51 |
| switch1 | bridge | 7.874 | 20.882 | 8 | 3 |
| switch1 | host1 | 7.874 | 20.882 | 54 | 52 |
| switch1 | host2 | 7.874 | 20.882 | 11 | 8 |
| switch1 | host3 | 7.874 | 20.882 | 55 | 51 |
| switch1 | mgmt | 7.874 | 20.882 | 238 | 136 |
| switch2 | ether1 | 7.874 | 20.876 | 196 | 137 |
| switch2 | ether2 | 7.874 | 20.876 | 47 | 38 |
| switch2 | ether3 | 7.874 | 20.876 | 189 | 186 |
| switch2 | ether4 | 7.874 | 20.876 | 268 | 265 |
| switch2 | ether5 | 7.874 | 20.876 | 190 | 186 |
| switch2 | bridge | 7.874 | 20.876 | 2 | 10 |
| switch2 | host1 | 7.874 | 20.876 | 189 | 186 |
| switch2 | host2 | 7.874 | 20.876 | 268 | 265 |
| switch2 | host3 | 7.874 | 20.876 | 190 | 186 |
| switch2 | mgmt | 7.874 | 20.876 | 197 | 136 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 22 samples, 0 unreachable, longest interval 1.0002 s.
- host2 · 22 samples, 0 unreachable, longest interval 1.00088 s.
- host3 · 22 samples, 0 unreachable, longest interval 1.00083 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.126 | 3.874 | 42 | 42 |
| host1 | eth2 | -0.126 | 3.874 | 42 | 42 |
| host2 | eth1 | -0.126 | 3.875 | 4 | 4 |
| host2 | eth2 | -0.126 | 3.875 | 80 | 80 |
| host3 | eth1 | -0.125 | 3.875 | 42 | 42 |
| host3 | eth2 | -0.125 | 3.875 | 42 | 42 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.874 | 7.875 | 43 | 42 |
| host1 | eth2 | 3.874 | 7.875 | 43 | 42 |
| host2 | eth1 | 3.875 | 7.875 | 3 | 3 |
| host2 | eth2 | 3.875 | 7.875 | 81 | 81 |
| host3 | eth1 | 3.875 | 7.876 | 42 | 42 |
| host3 | eth2 | 3.875 | 7.876 | 42 | 42 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.875 | 20.876 | 94 | 66 |
| host1 | eth2 | 7.875 | 20.876 | 186 | 189 |
| host2 | eth1 | 7.875 | 20.877 | 15 | 15 |
| host2 | eth2 | 7.875 | 20.877 | 265 | 268 |
| host3 | eth1 | 7.876 | 20.877 | 68 | 67 |
| host3 | eth2 | 7.876 | 20.877 | 186 | 190 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.373 | test | switch-reboot started in lab small-mlag-rstp |
| -1.698 | state | lab state before the test, try 1: pass |
| -1.673 | switch1 log | script,info networka switch-reboot start |
| -1.647 | switch2 log | script,info networka switch-reboot start |
| -1.645 | switch log | marker 'networka switch-reboot start' written on switch1, switch2 |
| -0.127 | state | check before the steps: pass |
| -0.127 | state | Both switches show MLAG connected. pass |
| -0.127 | state | Both switches run RSTP. pass |
| -0.127 | state | Both MLAG peers are the RSTP root bridge. pass |
| -0.127 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| -0.127 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.127 | state | watching MLAG state on switch1, switch2 |
| -0.127 | state | watching host bonds on host1, host2, host3 |
| -0.127 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.126 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.126 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e0:f4:02 |
| -0.126 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e0:f4:02 |
| -0.126 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e0:f4:03 |
| -0.126 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e0:f4:03 |
| -0.125 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e0:f4:04 |
| -0.125 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e0:f4:04 |
| -0.112 | capture | started at host1:bond0 |
| -0.112 | capture | started at host1:eth1 |
| -0.062 | capture | started at host1:eth2 |
| -0.062 | capture | started at host2:bond0 |
| -0.061 | capture | started at host2:eth2 |
| -0.061 | capture | started at host3:bond0 |
| -0.061 | capture | started at host3:eth1 |
| -0.061 | capture | started at host3:eth2 |
| -0.008 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.004 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.967 | quiet window | clean |
| 3.967 | step | Baseline |
| 7.967 | step | Reboot switch1 |
| 8.055 | reboot | dispatching the reboot to switch1 |
| 8.098 | reboot | switch1 command returned: accepted |
| 8.220 | host1-to-host3 | 28 pings lost at one ping every 100 ms, traffic stopped for 2.809 to 3.016 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 27 of 28, host1:eth2 1 of 28, host2:eth2 0 of 28, host3:eth1 0 of 28, host3:eth2 1 of 28; lost replies seen at host1:eth1 0 of 28, host1:eth2 0 of 28, host2:eth2 0 of 28, host3:eth1 1 of 28, host3:eth2 0 of 28 |
| 8.874 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 11.875 | host1 eth1 | eligible yes → no; between 10.875 and 11.940 s |
| 11.877 | host2 eth1 | eligible yes → no; between 10.876 and 11.926 s |
| 11.877 | host3 eth1 | eligible yes → no; between 10.876 and 11.926 s |
| 14.123 | switch2 log | bridge,warning "bridge" peer disconnected |
| 14.124 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 14.124 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.124 | switch2 log | bridge,stp,debug host3:0  role transition DESIGNATED\_SYNCED |
| 14.124 | switch2 log | bridge,warning "bridge" peer link down |
| 14.126 | switch2 log | bridge,stp ether2:0  learning |
| 14.126 | switch2 log | bridge,stp ether2:0  forwarding |
| 14.126 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 14.126 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.126 | switch2 log | bridge,stp,debug host3:0  role transition DESIGNATED\_SYNCED |
| 14.126 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 14.126 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 14.128 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 14.128 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.128 | switch2 log | bridge,stp,debug host3:0  role transition DESIGNATED\_SYNCED |
| 14.881 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 15.150 | switch1 log | bridge,stp host1:0  becomes Designated |
| 15.150 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 15.150 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 15.150 | switch1 log | bridge,stp host1:0  learning |
| 15.150 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 15.150 | switch1 log | bridge,stp host1:0  forwarding |
| 15.150 | switch1 log | bridge,stp host2:0  becomes Designated |
| 15.150 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 15.150 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 15.150 | switch1 log | bridge,stp host2:0  learning |
| 15.150 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 15.150 | switch1 log | bridge,stp host2:0  forwarding |
| 15.150 | switch1 log | bridge,stp host3:0  becomes Designated |
| 15.150 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_SYNCED |
| 15.150 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_LEARN |
| 15.150 | switch1 log | bridge,stp host3:0  learning |
| 15.150 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_FORWARD |
| 15.150 | switch1 log | bridge,stp host3:0  forwarding |
| 15.150 | switch1 log | bridge,stp ether2:0  learning |
| 15.150 | switch1 log | bridge,stp ether2:0  forwarding |
| 15.150 | switch1 log | interface,info lo link up |
| 15.150 | switch1 log | interface,info mgmt link up |
| 15.150 | switch1 log | interface,info host1 link up |
| 15.150 | switch1 log | interface,info host2 link up |
| 15.150 | switch1 log | interface,info host3 link up |
| 15.150 | switch1 log | interface,info host1 link down |
| 15.150 | switch1 log | interface,info host1 link up |
| 15.150 | switch1 log | interface,info host2 link down |
| 15.150 | switch1 log | interface,info host2 link up |
| 15.150 | switch1 log | interface,info host3 link down |
| 15.150 | switch1 log | interface,info host3 link up |
| 15.150 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 15.150 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 15.150 | switch1 log | bridge,stp host1:0  becomes Designated |
| 15.150 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 15.150 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 15.150 | switch1 log | bridge,stp host1:0  learning |
| 15.150 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 15.150 | switch1 log | bridge,stp host1:0  forwarding |
| 15.150 | switch1 log | bridge,stp host2:0  becomes Designated |
| 15.150 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 15.150 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 15.150 | switch1 log | bridge,stp host2:0  learning |
| 15.150 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 15.150 | switch1 log | bridge,stp host2:0  forwarding |
| 15.150 | switch1 log | bridge,stp host3:0  becomes Designated |
| 15.150 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_SYNCED |
| 15.150 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_LEARN |
| 15.150 | switch1 log | bridge,stp host3:0  learning |
| 15.150 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_FORWARD |
| 15.150 | switch1 log | bridge,stp host3:0  forwarding |
| 15.876 | host1 eth1 | eligible no → yes; between 14.875 and 15.940 s |
| 15.916 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth2 0 of 1, host3:eth1 1 of 1, host3:eth2 0 of 1 |
| 16.237 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 16.307 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 16.735 | recovery | full lab state after reboot of switch1: pass |
| 16.877 | host2 eth1 | eligible no → yes; between 15.876 and 16.923 s |
| 16.877 | host3 eth1 | eligible no → yes; between 15.877 and 16.942 s |
| 21.736 | state | MLAG-state sampling stopped |
| 21.736 | state | host-bond sampling stopped |
| 21.736 | steps | last step ended |
| 23.833 | state | check after the steps: pass |
| 23.833 | state | Both switches show MLAG connected. pass |
| 23.833 | state | Both switches run RSTP. pass |
| 23.833 | state | Both MLAG peers are the RSTP root bridge. pass |
| 23.833 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| 23.833 | state | Both cables of every host are eligible in its LACP bond. pass |
| 23.834 | streams | measurement ended; captures wait for final replies |
| 24.346 | stopped | captures and streams stopped |
| 24.380 | switch1 log | script,info networka switch-reboot end |
| 24.425 | switch2 log | script,info networka switch-reboot end |
| 24.434 | switch log | marker 'networka switch-reboot end' written on switch1, switch2 |
