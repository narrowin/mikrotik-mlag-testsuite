# FAIL — switch-reboot-cables-down

Reboot switch1 in its current MLAG role with its cables down from its first missed SSH greeting, right after the reboot command returns, until the greeting returns. Measure one host stream through switch1 and two around it. Prove the stream paths first, verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

- Step Reboot switch1 with its cables down is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host3:bond0 | 0 s | 3 at one ping every 100 ms | 0.20701 to 0.415994 s | fail |
| Reboot switch1 with its cables down | host1:bond0 → host3:bond0 | 4 s | 3 at one ping every 100 ms | 0.207996 to 0.415999 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch1

Reboot switch1 with its cables down · pass

- Uptime before dispatch was 58 s. The switch reported 19 s at +22.0877 s.
- The switch stopped answering at +0.0553353 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 were down at both ends by +0.127666 s. It answered again at +16.9741 s, and the cables were up by +17.0438 s.
- The connection that got the greeting was opened at +15.9504 s, made at +16.9634 s and got it at +16.9738 s, 0.0104145 s after it was made.
- Full lab state was pass at +23.0276 s, against a 60 s limit.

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

- switch1 · 25 samples, 4 unreachable, longest interval 5.00517 s.
- switch2 · 37 samples, 0 unreachable, longest interval 1.00022 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.755 s; first unreachable sample: switch1 at 8.754 s; traffic back: host1-to-host2 no outage, host2-to-host3 at 8.524 s, host1-to-host3 at 8.524 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.247 | 3.753 | 76 | 58 |
| switch1 | ether2 | -0.247 | 3.753 | 26 | 24 |
| switch1 | ether3 | -0.247 | 3.753 | 52 | 48 |
| switch1 | ether4 | -0.247 | 3.753 | 17 | 8 |
| switch1 | ether5 | -0.247 | 3.753 | 53 | 47 |
| switch1 | bridge | -0.247 | 3.753 | 0 | 3 |
| switch1 | host1 | -0.247 | 3.753 | 52 | 48 |
| switch1 | host2 | -0.247 | 3.753 | 17 | 8 |
| switch1 | host3 | -0.247 | 3.753 | 53 | 47 |
| switch1 | lo | -0.247 | 3.753 | 1 | 1 |
| switch1 | mgmt | -0.247 | 3.753 | 78 | 60 |
| switch2 | ether1 | -0.246 | 3.755 | 74 | 60 |
| switch2 | ether2 | -0.246 | 3.755 | 24 | 26 |
| switch2 | ether3 | -0.246 | 3.755 | 53 | 45 |
| switch2 | ether4 | -0.246 | 3.755 | 88 | 85 |
| switch2 | ether5 | -0.246 | 3.755 | 52 | 46 |
| switch2 | bridge | -0.246 | 3.755 | 0 | 3 |
| switch2 | host1 | -0.246 | 3.755 | 53 | 45 |
| switch2 | host2 | -0.246 | 3.755 | 88 | 85 |
| switch2 | host3 | -0.246 | 3.755 | 52 | 46 |
| switch2 | lo | -0.246 | 3.755 | 1 | 1 |
| switch2 | mgmt | -0.246 | 3.755 | 76 | 61 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.753 | 7.754 | 37 | 28 |
| switch1 | ether2 | 3.753 | 7.754 | 12 | 11 |
| switch1 | ether3 | 3.753 | 7.754 | 44 | 44 |
| switch1 | ether4 | 3.753 | 7.754 | 6 | 4 |
| switch1 | ether5 | 3.753 | 7.754 | 44 | 44 |
| switch1 | host1 | 3.753 | 7.754 | 44 | 44 |
| switch1 | host2 | 3.753 | 7.754 | 6 | 4 |
| switch1 | host3 | 3.753 | 7.754 | 44 | 44 |
| switch1 | mgmt | 3.753 | 7.754 | 37 | 27 |
| switch2 | ether1 | 3.755 | 7.755 | 36 | 26 |
| switch2 | ether2 | 3.755 | 7.755 | 11 | 12 |
| switch2 | ether3 | 3.755 | 7.755 | 43 | 43 |
| switch2 | ether4 | 3.755 | 7.755 | 81 | 83 |
| switch2 | ether5 | 3.755 | 7.755 | 44 | 43 |
| switch2 | host1 | 3.755 | 7.755 | 43 | 43 |
| switch2 | host2 | 3.755 | 7.755 | 81 | 83 |
| switch2 | host3 | 3.755 | 7.755 | 44 | 43 |
| switch2 | mgmt | 3.755 | 7.755 | 36 | 26 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.754 | 36.002 | 234 | 168 |
| switch1 | ether2 | 7.754 | 36.002 | 44 | 47 |
| switch1 | ether3 | 7.754 | 36.002 | 86 | 85 |
| switch1 | ether4 | 7.754 | 36.002 | 14 | 13 |
| switch1 | ether5 | 7.754 | 36.002 | 86 | 85 |
| switch1 | bridge | 7.754 | 36.002 | 2 | 10 |
| switch1 | host1 | 7.754 | 36.002 | 86 | 85 |
| switch1 | host2 | 7.754 | 36.002 | 14 | 13 |
| switch1 | host3 | 7.754 | 36.002 | 86 | 85 |
| switch1 | lo | 7.754 | 36.002 | 1 | 1 |
| switch1 | mgmt | 7.754 | 36.002 | 208 | 150 |
| switch2 | ether1 | 7.755 | 35.757 | 264 | 206 |
| switch2 | ether2 | 7.755 | 35.757 | 53 | 53 |
| switch2 | ether3 | 7.755 | 35.757 | 498 | 494 |
| switch2 | ether4 | 7.755 | 35.757 | 573 | 569 |
| switch2 | ether5 | 7.755 | 35.757 | 496 | 488 |
| switch2 | bridge | 7.755 | 35.757 | 4 | 10 |
| switch2 | host1 | 7.755 | 35.757 | 498 | 494 |
| switch2 | host2 | 7.755 | 35.757 | 573 | 569 |
| switch2 | host3 | 7.755 | 35.757 | 496 | 488 |
| switch2 | lo | 7.755 | 35.757 | 1 | 1 |
| switch2 | mgmt | 7.755 | 35.757 | 265 | 204 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 37 samples, 0 unreachable, longest interval 1.00023 s.
- host2 · 37 samples, 0 unreachable, longest interval 1.0002 s.
- host3 · 37 samples, 0 unreachable, longest interval 1.00032 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.246 | 3.754 | 43 | 42 |
| host1 | eth2 | -0.246 | 3.754 | 41 | 43 |
| host2 | eth1 | -0.246 | 3.754 | 4 | 6 |
| host2 | eth2 | -0.246 | 3.754 | 80 | 79 |
| host3 | eth1 | -0.245 | 3.756 | 42 | 43 |
| host3 | eth2 | -0.245 | 3.756 | 42 | 42 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.754 | 7.754 | 45 | 45 |
| host1 | eth2 | 3.754 | 7.754 | 44 | 45 |
| host2 | eth1 | 3.754 | 7.755 | 4 | 6 |
| host2 | eth2 | 3.754 | 7.755 | 85 | 84 |
| host3 | eth1 | 3.756 | 7.756 | 45 | 45 |
| host3 | eth2 | 3.756 | 7.756 | 44 | 45 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.754 | 35.757 | 88 | 94 |
| host1 | eth2 | 7.754 | 35.757 | 494 | 497 |
| host2 | eth1 | 7.755 | 35.757 | 13 | 19 |
| host2 | eth2 | 7.755 | 35.757 | 569 | 572 |
| host3 | eth1 | 7.756 | 35.758 | 88 | 94 |
| host3 | eth2 | 7.756 | 35.758 | 488 | 496 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.995 | test | switch-reboot-cables-down started in lab small-mlag |
| -6.422 | state | lab state before the test, try 1: fail |
| -1.180 | state | lab state before the test, try 2: pass |
| -1.150 | switch1 log | script,info networka switch-reboot-cables-down start |
| -1.123 | switch2 log | script,info networka switch-reboot-cables-down start |
| -1.120 | switch log | marker 'networka switch-reboot-cables-down start' written on switch1, switch2 |
| -0.248 | state | check before the steps: pass |
| -0.248 | state | Both switches show MLAG connected. pass |
| -0.248 | state | Both switches run with spanning tree off. pass |
| -0.248 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.247 | state | watching MLAG state on switch1, switch2 |
| -0.247 | state | watching host bonds on host1, host2, host3 |
| -0.247 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.246 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:2c:b8:02 |
| -0.246 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:2c:b8:02 |
| -0.246 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:2c:b8:03 |
| -0.246 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:2c:b8:03 |
| -0.246 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.245 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:2c:b8:04 |
| -0.245 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:2c:b8:04 |
| -0.086 | capture | started at host1:bond0 |
| -0.086 | capture | started at host1:eth1 |
| -0.086 | capture | started at host1:eth2 |
| -0.086 | capture | started at host2:bond0 |
| -0.086 | capture | started at host2:eth2 |
| -0.086 | capture | started at host3:bond0 |
| -0.086 | capture | started at host3:eth1 |
| -0.086 | capture | started at host3:eth2 |
| -0.032 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.029 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.026 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.992 | quiet window | clean |
| 3.992 | step | Baseline |
| 7.992 | step | Reboot switch1 with its cables down |
| 8.072 | reboot | dispatching the reboot to switch1 |
| 8.114 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.115 | reboot | switch1 command returned: accepted |
| 8.118 | switch2 log | bridge,warning "bridge" peer link down |
| 8.118 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.118 | switch1 log | bridge,warning "bridge" peer link down |
| 8.128 | reboot | switch1 stopped answering; setting switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 down |
| 8.190 | cable | switch1:eth2 set down |
| 8.193 | cable | switch1:eth3 set down |
| 8.194 | cable | switch1:eth4 set down |
| 8.196 | cable | switch1:eth2 down at both ends, seen at host1:eth1 after 6 ms |
| 8.198 | cable | switch1:eth4 down at both ends, seen at host3:eth1 after 4 ms |
| 8.200 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 6 ms |
| 8.200 | cable | switch1:eth1 set down |
| 8.200 | cable | switch1:eth1 down at both ends |
| 8.316 | host1-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination |
| 8.316 | host2-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.207 to 0.416 s, request absent at destination |
| 8.754 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.754 | host1 eth1 | carrier yes → no, eligible yes → no |
| 8.754 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:2c:b8:02 → 52:54:00:df:22:02 |
| 8.755 | host2 eth1 | carrier yes → no, eligible yes → no |
| 8.755 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:2c:b8:03 → 52:54:00:df:22:03 |
| 8.755 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.756 | host3 eth1 | carrier yes → no, eligible yes → no |
| 8.756 | host3 eth2 | aggregator 1 → 2, partner system 52:54:00:2c:b8:04 → 52:54:00:df:22:04 |
| 8.890 | switch2 log | interface,info ether2 link down |
| 23.756 | switch2 MLAG | mlag-state peer port not running, mlag-active-role — |
| 24.768 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.047 | reboot | switch1 answers again, greeting 0.0104145 s after its connection was made; setting its cables up |
| 25.099 | cable | switch1:eth4 set up |
| 25.104 | cable | switch1:eth4 up at both ends, seen at host3:eth1 after 5 ms |
| 25.106 | cable | switch1:eth3 set up |
| 25.108 | cable | switch1:eth2 set up |
| 25.110 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 4 ms |
| 25.111 | cable | switch1:eth2 up at both ends, seen at host1:eth1 after 3 ms |
| 25.116 | cable | switch1:eth1 set up |
| 25.116 | cable | switch1:eth1 up at both ends |
| 25.756 | host1 eth1 | carrier no → yes, partner system 52:54:00:2c:b8:02 → 00:00:00:00:00:00 |
| 25.756 | host2 eth1 | carrier no → yes, partner system 52:54:00:2c:b8:03 → 00:00:00:00:00:00 |
| 25.758 | host3 eth1 | carrier no → yes, partner system 52:54:00:2c:b8:04 → 00:00:00:00:00:00 |
| 25.795 | switch1 log | interface,info lo link up |
| 25.795 | switch1 log | interface,info mgmt link up |
| 25.795 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 25.891 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 25.900 | switch1 log | interface,info host1 link up |
| 25.907 | switch1 log | interface,info host2 link up |
| 25.912 | switch1 log | interface,info host3 link up |
| 25.965 | switch1 log | script,error collector logging could not find the active management route |
| 26.756 | host1 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:2c:b8:02 |
| 26.756 | host1 eth2 | aggregator 2 → 1, partner system 52:54:00:df:22:02 → 52:54:00:2c:b8:02 |
| 26.756 | host2 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:2c:b8:03 |
| 26.756 | host2 eth2 | partner system 52:54:00:df:22:03 → 52:54:00:2c:b8:03 |
| 26.756 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 26.758 | host3 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:2c:b8:04 |
| 26.758 | host3 eth2 | aggregator 2 → 1, partner system 52:54:00:df:22:04 → 52:54:00:2c:b8:04 |
| 26.797 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 26.797 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 26.797 | switch1 log | interface,info ether5 link up (speed 10G, full duplex) |
| 28.756 | host1 eth1 | eligible no → yes |
| 28.756 | host2 eth1 | eligible no → yes |
| 28.758 | host3 eth1 | eligible no → yes |
| 31.100 | recovery | full lab state after reboot of switch1: pass |
| 36.101 | state | MLAG-state sampling stopped |
| 36.101 | state | host-bond sampling stopped |
| 36.101 | steps | last step ended |
| 37.573 | state | check after the steps: pass |
| 37.573 | state | Both switches show MLAG connected. pass |
| 37.573 | state | Both switches run with spanning tree off. pass |
| 37.573 | state | Both cables of every host are eligible in its LACP bond. pass |
| 37.573 | streams | measurement ended; captures wait for final replies |
| 38.088 | stopped | captures and streams stopped |
| 38.109 | switch1 log | script,info networka switch-reboot-cables-down end |
| 38.144 | switch2 log | script,info networka switch-reboot-cables-down end |
| 38.145 | switch log | marker 'networka switch-reboot-cables-down end' written on switch1, switch2 |
