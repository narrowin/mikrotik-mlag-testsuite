# FAIL — switch-reboot

Reboot switch1 in its current MLAG role while measuring one host stream through switch1 and two around it. Prove the stream paths first, verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

- Not valid: host1-to-host2 sent a ping at least every 450 ms.
- Step Reboot switch1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:bond0 → host2:bond0 | 0 s | 71 at one ping every 100 ms | at least 6.99712 s | fail |
| Reboot switch1 | host2:bond0 → host3:bond0 | 0 s | 135 at one ping every 100 ms | 13.544 to 13.752 s | fail |
| Reboot switch1 | host1:bond0 → host3:bond0 | 4 s | 62 at one ping every 100 ms | at least 6.20219 s | fail |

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

- Uptime before dispatch was 169 s. The switch reported 4 s at +7.09785 s.
- Full lab state was pass at +21.7506 s, against a 60 s limit.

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

- switch1 · 31 samples, 2 unreachable, longest interval 5.00722 s.
- switch2 · 35 samples, 0 unreachable, longest interval 1.00015 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: switch2 connecting at 8.876 s; first unreachable sample: switch1 at 8.876 s; traffic back: host1-to-host2 at 15.404 s, host2-to-host3 at 21.959 s, host1-to-host3 at 14.409 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.125 | 3.875 | 42 | 32 |
| switch1 | ether2 | -0.125 | 3.875 | 13 | 12 |
| switch1 | ether3 | -0.125 | 3.875 | 43 | 44 |
| switch1 | ether4 | -0.125 | 3.875 | 6 | 5 |
| switch1 | ether5 | -0.125 | 3.875 | 44 | 43 |
| switch1 | host1 | -0.125 | 3.875 | 43 | 44 |
| switch1 | host2 | -0.125 | 3.875 | 6 | 5 |
| switch1 | host3 | -0.125 | 3.875 | 44 | 43 |
| switch1 | mgmt | -0.125 | 3.875 | 41 | 31 |
| switch2 | ether1 | -0.125 | 3.876 | 285 | 215 |
| switch2 | ether2 | -0.125 | 3.876 | 31 | 32 |
| switch2 | ether3 | -0.125 | 3.876 | 89 | 90 |
| switch2 | ether4 | -0.125 | 3.876 | 166 | 167 |
| switch2 | ether5 | -0.125 | 3.876 | 89 | 90 |
| switch2 | host1 | -0.125 | 3.876 | 89 | 90 |
| switch2 | host2 | -0.125 | 3.876 | 166 | 167 |
| switch2 | host3 | -0.125 | 3.876 | 89 | 90 |
| switch2 | mgmt | -0.125 | 3.876 | 284 | 214 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.875 | 7.876 | 35 | 25 |
| switch1 | ether2 | 3.875 | 7.876 | 14 | 14 |
| switch1 | ether3 | 3.875 | 7.876 | 47 | 41 |
| switch1 | ether4 | 3.875 | 7.876 | 8 | 4 |
| switch1 | ether5 | 3.875 | 7.876 | 46 | 42 |
| switch1 | bridge | 3.875 | 7.876 | 0 | 3 |
| switch1 | host1 | 3.875 | 7.876 | 47 | 41 |
| switch1 | host2 | 3.875 | 7.876 | 8 | 4 |
| switch1 | host3 | 3.875 | 7.876 | 46 | 42 |
| switch1 | lo | 3.875 | 7.876 | 1 | 1 |
| switch1 | mgmt | 3.875 | 7.876 | 37 | 27 |
| switch2 | ether1 | 3.876 | 7.876 | 33 | 24 |
| switch2 | ether2 | 3.876 | 7.876 | 14 | 14 |
| switch2 | ether3 | 3.876 | 7.876 | 46 | 42 |
| switch2 | ether4 | 3.876 | 7.876 | 85 | 81 |
| switch2 | ether5 | 3.876 | 7.876 | 47 | 43 |
| switch2 | bridge | 3.876 | 7.876 | 0 | 3 |
| switch2 | host1 | 3.876 | 7.876 | 46 | 42 |
| switch2 | host2 | 3.876 | 7.876 | 85 | 81 |
| switch2 | host3 | 3.876 | 7.876 | 47 | 43 |
| switch2 | lo | 3.876 | 7.876 | 1 | 1 |
| switch2 | mgmt | 3.876 | 7.876 | 35 | 26 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.876 | 33.886 | 503 | 334 |
| switch1 | ether2 | 7.876 | 33.886 | 46 | 40 |
| switch1 | ether3 | 7.876 | 33.886 | 145 | 153 |
| switch1 | ether4 | 7.876 | 33.886 | 46 | 101 |
| switch1 | ether5 | 7.876 | 33.886 | 144 | 140 |
| switch1 | bridge | 7.876 | 33.886 | 11 | 2 |
| switch1 | host1 | 7.876 | 33.886 | 145 | 153 |
| switch1 | host2 | 7.876 | 33.886 | 46 | 101 |
| switch1 | host3 | 7.876 | 33.886 | 144 | 140 |
| switch1 | lo | 7.876 | 33.886 | 1 | 1 |
| switch1 | mgmt | 7.876 | 33.886 | 474 | 314 |
| switch2 | ether1 | 7.876 | 33.878 | 407 | 311 |
| switch2 | ether2 | 7.876 | 33.878 | 43 | 52 |
| switch2 | ether3 | 7.876 | 33.878 | 135 | 136 |
| switch2 | ether4 | 7.876 | 33.878 | 243 | 245 |
| switch2 | ether5 | 7.876 | 33.878 | 135 | 135 |
| switch2 | bridge | 7.876 | 33.878 | 4 | 5 |
| switch2 | host1 | 7.876 | 33.878 | 135 | 136 |
| switch2 | host2 | 7.876 | 33.878 | 243 | 245 |
| switch2 | host3 | 7.876 | 33.878 | 135 | 135 |
| switch2 | mgmt | 7.876 | 33.878 | 407 | 308 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 35 samples, 0 unreachable, longest interval 1.00022 s.
- host2 · 35 samples, 0 unreachable, longest interval 1.00084 s.
- host3 · 35 samples, 0 unreachable, longest interval 1.00068 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.125 | 3.876 | 43 | 42 |
| host1 | eth2 | -0.125 | 3.876 | 42 | 42 |
| host2 | eth1 | -0.124 | 3.877 | 4 | 5 |
| host2 | eth2 | -0.124 | 3.877 | 80 | 80 |
| host3 | eth1 | -0.124 | 3.877 | 42 | 43 |
| host3 | eth2 | -0.124 | 3.877 | 42 | 42 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.876 | 7.876 | 43 | 48 |
| host1 | eth2 | 3.876 | 7.876 | 43 | 48 |
| host2 | eth1 | 3.877 | 7.877 | 4 | 9 |
| host2 | eth2 | 3.877 | 7.877 | 83 | 88 |
| host3 | eth1 | 3.877 | 7.877 | 43 | 48 |
| host3 | eth2 | 3.877 | 7.877 | 44 | 49 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.876 | 33.879 | 214 | 159 |
| host1 | eth2 | 7.876 | 33.879 | 136 | 134 |
| host2 | eth1 | 7.877 | 33.880 | 134 | 52 |
| host2 | eth2 | 7.877 | 33.880 | 245 | 242 |
| host3 | eth1 | 7.877 | 33.881 | 155 | 158 |
| host3 | eth2 | 7.877 | 33.881 | 135 | 134 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.401 | test | switch-reboot started in lab small-mlag-rstp |
| -1.758 | state | lab state before the test, try 1: pass |
| -1.725 | switch1 log | script,info networka switch-reboot start |
| -1.680 | switch2 log | script,info networka switch-reboot start |
| -1.672 | switch log | marker 'networka switch-reboot start' written on switch1, switch2 |
| -0.126 | state | check before the steps: pass |
| -0.126 | state | Both switches show MLAG connected. pass |
| -0.126 | state | Both switches run RSTP. pass |
| -0.126 | state | Both MLAG peers are the RSTP root bridge. pass |
| -0.126 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| -0.126 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.125 | state | watching MLAG state on switch1, switch2 |
| -0.125 | state | watching host bonds on host1, host2, host3 |
| -0.125 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.125 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.125 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:17:47:02 |
| -0.125 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:17:47:02 |
| -0.124 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:17:47:03 |
| -0.124 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:17:47:03 |
| -0.124 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:17:47:04 |
| -0.124 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:17:47:04 |
| -0.062 | capture | started at host1:bond0 |
| -0.062 | capture | started at host1:eth1 |
| -0.062 | capture | started at host1:eth2 |
| -0.062 | capture | started at host2:bond0 |
| -0.062 | capture | started at host2:eth2 |
| -0.062 | capture | started at host3:bond0 |
| -0.062 | capture | started at host3:eth1 |
| -0.062 | capture | started at host3:eth2 |
| -0.008 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.005 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.976 | quiet window | clean |
| 3.976 | step | Baseline |
| 7.976 | step | Reboot switch1 |
| 8.047 | reboot | dispatching the reboot to switch1 |
| 8.084 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.085 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 8.085 | switch2 log | bridge,stp,debug host3:0  role transition DESIGNATED\_SYNCED |
| 8.085 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 8.085 | switch2 log | bridge,warning "bridge" peer link down |
| 8.086 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.086 | switch1 log | bridge,warning "bridge" peer link down |
| 8.090 | reboot | switch1 command returned: accepted |
| 8.207 | host1-to-host3 | 62 pings lost at one ping every 100 ms, traffic stopped for 6.202 to 14.632 s, request absent at destination; lost requests seen at host1:eth1 24 of 62, host1:eth2 0 of 62, host2:eth2 0 of 62, host3:eth1 0 of 62, host3:eth2 0 of 62 |
| 8.407 | host1-to-host2 | 70 pings lost at one ping every 100 ms, traffic stopped for 6.997 to 14.368 s, request absent at destination; lost requests seen at host1:eth1 22 of 70, host1:eth2 0 of 70, host2:eth2 0 of 70, host3:eth1 0 of 70, host3:eth2 0 of 70 |
| 8.415 | host2-to-host3 | 133 pings lost at one ping every 100 ms, traffic stopped for 13.544 to 13.752 s, request absent at destination; lost requests seen at host1:eth1 0 of 133, host1:eth2 0 of 133, host2:eth2 0 of 133, host3:eth1 0 of 133, host3:eth2 0 of 133 |
| 8.876 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.876 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.876 | host1 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:17:47:02 → 52:54:00:a0:91:02; between 7.876 and 8.941 s |
| 8.877 | host2 eth2 | aggregator 2 → 1, eligible yes → no, partner system 52:54:00:17:47:03 → 52:54:00:a0:91:03; between 7.876 and 8.931 s |
| 8.877 | host3 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:17:47:04 → 52:54:00:a0:91:04; between 7.877 and 8.932 s |
| 10.877 | host1 eth1 | eligible yes → no; between 9.876 and 10.931 s |
| 11.878 | host2 eth1 | eligible yes → no; between 10.877 and 11.943 s |
| 11.878 | host3 eth1 | eligible yes → no; between 10.878 and 11.933 s |
| 14.365 | switch1 log | bridge,stp host1:0  becomes Designated |
| 14.365 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 14.365 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 14.365 | switch1 log | bridge,stp host1:0  learning |
| 14.365 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 14.365 | switch1 log | bridge,stp host1:0  forwarding |
| 14.365 | switch1 log | bridge,stp host2:0  becomes Designated |
| 14.365 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.365 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 14.365 | switch1 log | bridge,stp host2:0  learning |
| 14.365 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 14.365 | switch1 log | bridge,stp host2:0  forwarding |
| 14.365 | switch1 log | bridge,stp host3:0  becomes Designated |
| 14.365 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_SYNCED |
| 14.365 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_LEARN |
| 14.365 | switch1 log | bridge,stp host3:0  learning |
| 14.365 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_FORWARD |
| 14.365 | switch1 log | bridge,stp host3:0  forwarding |
| 14.365 | switch1 log | interface,info lo link up |
| 14.365 | switch1 log | interface,info mgmt link up |
| 14.365 | switch1 log | interface,info host1 link up |
| 14.365 | switch1 log | interface,info host2 link up |
| 14.365 | switch1 log | interface,info host3 link up |
| 14.883 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 16.655 | recovery | full lab state after reboot of switch1: fail |
| 19.157 | switch1 log | bridge,warning "bridge" peer link down |
| 22.878 | host1 eth1 | eligible no → yes; between 21.877 and 22.943 s |
| 22.879 | host2 eth1 | eligible no → yes; between 21.879 and 22.967 s |
| 22.880 | host3 eth1 | eligible no → yes; between 21.879 and 22.934 s |
| 23.082 | switch1 log | bridge,stp ether2:0  learning |
| 23.082 | switch2 log | bridge,stp ether2:0  learning |
| 23.083 | switch2 log | bridge,stp ether2:0  forwarding |
| 23.083 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.083 | switch2 log | bridge,stp,debug host3:0  role transition DESIGNATED\_SYNCED |
| 23.083 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 23.083 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 23.083 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.084 | switch1 log | bridge,stp ether2:0  forwarding |
| 23.084 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 23.085 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.086 | switch2 log | bridge,stp,debug host3:0  role transition DESIGNATED\_SYNCED |
| 23.087 | switch1 log | interface,info host1 link down |
| 23.087 | switch1 log | interface,info host1 link up |
| 23.090 | switch1 log | interface,info host2 link down |
| 23.090 | switch1 log | interface,info host2 link up |
| 23.093 | switch1 log | interface,info host3 link down |
| 23.093 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.094 | switch1 log | interface,info host3 link up |
| 23.098 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 23.100 | switch1 log | bridge,stp host1:0  becomes Designated |
| 23.100 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 23.100 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 23.100 | switch1 log | bridge,stp host1:0  learning |
| 23.100 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 23.100 | switch1 log | bridge,stp host1:0  forwarding |
| 23.102 | switch1 log | bridge,stp host2:0  becomes Designated |
| 23.102 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.102 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 23.102 | switch1 log | bridge,stp host2:0  learning |
| 23.102 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 23.102 | switch1 log | bridge,stp host2:0  forwarding |
| 23.103 | host2-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination; lost requests seen at host1:eth1 0 of 2, host1:eth2 0 of 2, host2:eth2 2 of 2, host3:eth1 0 of 2, host3:eth2 0 of 2 |
| 23.106 | switch1 log | bridge,stp host3:0  becomes Designated |
| 23.106 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_SYNCED |
| 23.106 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_LEARN |
| 23.106 | switch1 log | bridge,stp host3:0  learning |
| 23.106 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_FORWARD |
| 23.106 | switch1 log | bridge,stp host3:0  forwarding |
| 23.183 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at host1:eth1 0 of 1, host1:eth2 1 of 1, host2:eth2 0 of 1, host3:eth1 0 of 1, host3:eth2 0 of 1 |
| 23.268 | recovery | full lab state after reboot of switch1: fail |
| 23.878 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.878 | host1 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:a0:91:02 → 52:54:00:17:47:02; between 22.877 and 23.942 s |
| 23.879 | host2 eth2 | aggregator 1 → 2, eligible no → yes, partner system 52:54:00:a0:91:03 → 52:54:00:17:47:03; between 22.879 and 23.926 s |
| 23.880 | host3 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:a0:91:04 → 52:54:00:17:47:04; between 22.879 and 23.944 s |
| 23.885 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.258 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.509 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 29.797 | recovery | full lab state after reboot of switch1: pass |
| 34.798 | state | MLAG-state sampling stopped |
| 34.798 | state | host-bond sampling stopped |
| 34.798 | steps | last step ended |
| 36.912 | state | check after the steps: pass |
| 36.912 | state | Both switches show MLAG connected. pass |
| 36.912 | state | Both switches run RSTP. pass |
| 36.912 | state | Both MLAG peers are the RSTP root bridge. pass |
| 36.912 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| 36.912 | state | Both cables of every host are eligible in its LACP bond. pass |
| 36.912 | streams | measurement ended; captures wait for final replies |
| 37.427 | stopped | captures and streams stopped |
| 37.459 | switch1 log | script,info networka switch-reboot end |
| 37.490 | switch2 log | script,info networka switch-reboot end |
| 37.493 | switch log | marker 'networka switch-reboot end' written on switch1, switch2 |
