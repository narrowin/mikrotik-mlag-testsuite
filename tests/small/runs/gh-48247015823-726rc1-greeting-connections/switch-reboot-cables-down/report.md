# FAIL — switch-reboot-cables-down

Reboot switch1 in its current MLAG role with its cables down from its first missed SSH greeting, right after the reboot command returns, until the greeting returns. Measure one host stream through switch1 and two around it. Prove the stream paths first, verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

- Step Reboot switch1 with its cables down is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:bond0 → host2:bond0 | 0 s | 3 at one ping every 100 ms | 0.207993 to 0.41602 s | fail |
| Reboot switch1 with its cables down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:bond0 → host3:bond0 | 4 s | 4 at one ping every 100 ms | 0.208006 to 0.416028 s | pass |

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

- Uptime before dispatch was 56 s. The switch reported 9 s at +11.8553 s.
- The switch stopped answering at +0.0438498 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 were down at both ends by +0.100523 s. It answered again at +6.75587 s, and the cables were up by +6.81116 s.
- The connection that got the greeting was made at +6.74719 s and got it at +6.75547 s, 0.0082768 s later.
- Full lab state was pass at +18.7403 s, against a 60 s limit.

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

- switch1 · 28 samples, 2 unreachable, longest interval 5.00496 s.
- switch2 · 33 samples, 0 unreachable, longest interval 1.00034 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.774 s; first unreachable sample: switch1 at 8.773 s; traffic back: host1-to-host2 at 23.607 s, host2-to-host3 no outage, host1-to-host3 at 23.599 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.228 | 3.773 | 73 | 55 |
| switch1 | ether2 | -0.228 | 3.773 | 25 | 23 |
| switch1 | ether3 | -0.228 | 3.773 | 51 | 48 |
| switch1 | ether4 | -0.228 | 3.773 | 16 | 8 |
| switch1 | ether5 | -0.228 | 3.773 | 52 | 47 |
| switch1 | bridge | -0.228 | 3.773 | 0 | 3 |
| switch1 | host1 | -0.228 | 3.773 | 51 | 48 |
| switch1 | host2 | -0.228 | 3.773 | 16 | 8 |
| switch1 | host3 | -0.228 | 3.773 | 52 | 47 |
| switch1 | lo | -0.228 | 3.773 | 1 | 1 |
| switch1 | mgmt | -0.228 | 3.773 | 75 | 57 |
| switch2 | ether1 | -0.227 | 3.773 | 77 | 58 |
| switch2 | ether2 | -0.227 | 3.773 | 21 | 23 |
| switch2 | ether3 | -0.227 | 3.773 | 51 | 44 |
| switch2 | ether4 | -0.227 | 3.773 | 86 | 84 |
| switch2 | ether5 | -0.227 | 3.773 | 50 | 45 |
| switch2 | bridge | -0.227 | 3.773 | 0 | 3 |
| switch2 | host1 | -0.227 | 3.773 | 51 | 44 |
| switch2 | host2 | -0.227 | 3.773 | 86 | 84 |
| switch2 | host3 | -0.227 | 3.773 | 50 | 45 |
| switch2 | lo | -0.227 | 3.773 | 1 | 1 |
| switch2 | mgmt | -0.227 | 3.773 | 80 | 59 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.773 | 7.773 | 35 | 27 |
| switch1 | ether2 | 3.773 | 7.773 | 12 | 11 |
| switch1 | ether3 | 3.773 | 7.773 | 43 | 44 |
| switch1 | ether4 | 3.773 | 7.773 | 5 | 4 |
| switch1 | ether5 | 3.773 | 7.773 | 43 | 44 |
| switch1 | host1 | 3.773 | 7.773 | 43 | 44 |
| switch1 | host2 | 3.773 | 7.773 | 5 | 4 |
| switch1 | host3 | 3.773 | 7.773 | 43 | 44 |
| switch1 | mgmt | 3.773 | 7.773 | 35 | 26 |
| switch2 | ether1 | 3.773 | 7.774 | 37 | 25 |
| switch2 | ether2 | 3.773 | 7.774 | 11 | 12 |
| switch2 | ether3 | 3.773 | 7.774 | 43 | 43 |
| switch2 | ether4 | 3.773 | 7.774 | 81 | 83 |
| switch2 | ether5 | 3.773 | 7.774 | 43 | 43 |
| switch2 | host1 | 3.773 | 7.774 | 43 | 43 |
| switch2 | host2 | 3.773 | 7.774 | 81 | 83 |
| switch2 | host3 | 3.773 | 7.774 | 43 | 43 |
| switch2 | mgmt | 3.773 | 7.774 | 36 | 25 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.773 | 30.976 | 288 | 211 |
| switch1 | ether2 | 7.773 | 30.976 | 41 | 39 |
| switch1 | ether3 | 7.773 | 30.976 | 63 | 65 |
| switch1 | ether4 | 7.773 | 30.976 | 13 | 14 |
| switch1 | ether5 | 7.773 | 30.976 | 63 | 64 |
| switch1 | bridge | 7.773 | 30.976 | 9 | 6 |
| switch1 | host1 | 7.773 | 30.976 | 63 | 65 |
| switch1 | host2 | 7.773 | 30.976 | 13 | 14 |
| switch1 | host3 | 7.773 | 30.976 | 63 | 64 |
| switch1 | lo | 7.773 | 30.976 | 1 | 1 |
| switch1 | mgmt | 7.773 | 30.976 | 260 | 191 |
| switch2 | ether1 | 7.774 | 31.776 | 252 | 189 |
| switch2 | ether2 | 7.774 | 31.776 | 47 | 53 |
| switch2 | ether3 | 7.774 | 31.776 | 424 | 423 |
| switch2 | ether4 | 7.774 | 31.776 | 490 | 484 |
| switch2 | ether5 | 7.774 | 31.776 | 424 | 418 |
| switch2 | bridge | 7.774 | 31.776 | 4 | 13 |
| switch2 | host1 | 7.774 | 31.776 | 424 | 423 |
| switch2 | host2 | 7.774 | 31.776 | 490 | 484 |
| switch2 | host3 | 7.774 | 31.776 | 424 | 418 |
| switch2 | lo | 7.774 | 31.776 | 1 | 1 |
| switch2 | mgmt | 7.774 | 31.776 | 253 | 187 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 33 samples, 0 unreachable, longest interval 1.00046 s.
- host2 · 33 samples, 0 unreachable, longest interval 1.00042 s.
- host3 · 33 samples, 0 unreachable, longest interval 1.00055 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.226 | 3.775 | 43 | 47 |
| host1 | eth2 | -0.226 | 3.775 | 41 | 48 |
| host2 | eth1 | -0.227 | 3.774 | 4 | 11 |
| host2 | eth2 | -0.227 | 3.774 | 80 | 84 |
| host3 | eth1 | -0.223 | 3.777 | 42 | 48 |
| host3 | eth2 | -0.223 | 3.777 | 42 | 47 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.775 | 7.775 | 45 | 45 |
| host1 | eth2 | 3.775 | 7.775 | 44 | 44 |
| host2 | eth1 | 3.774 | 7.774 | 4 | 5 |
| host2 | eth2 | 3.774 | 7.774 | 85 | 83 |
| host3 | eth1 | 3.777 | 7.777 | 45 | 44 |
| host3 | eth2 | 3.777 | 7.777 | 44 | 44 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.775 | 31.777 | 81 | 85 |
| host1 | eth2 | 7.775 | 31.777 | 423 | 424 |
| host2 | eth1 | 7.774 | 31.777 | 15 | 21 |
| host2 | eth2 | 7.774 | 31.777 | 484 | 490 |
| host3 | eth1 | 7.777 | 31.780 | 80 | 85 |
| host3 | eth2 | 7.777 | 31.780 | 418 | 424 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.966 | test | switch-reboot-cables-down started in lab small-mlag |
| -6.416 | state | lab state before the test, try 1: fail |
| -1.175 | state | lab state before the test, try 2: pass |
| -1.154 | switch1 log | script,info networka switch-reboot-cables-down start |
| -1.127 | switch2 log | script,info networka switch-reboot-cables-down start |
| -1.125 | switch log | marker 'networka switch-reboot-cables-down start' written on switch1, switch2 |
| -0.228 | state | check before the steps: pass |
| -0.228 | state | Both switches show MLAG connected. pass |
| -0.228 | state | Both switches run with spanning tree off. pass |
| -0.228 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.228 | state | watching MLAG state on switch1, switch2 |
| -0.228 | state | watching host bonds on host1, host2, host3 |
| -0.228 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.227 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.227 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c4:28:03 |
| -0.227 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c4:28:03 |
| -0.226 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c4:28:02 |
| -0.226 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c4:28:02 |
| -0.223 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c4:28:04 |
| -0.223 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c4:28:04 |
| -0.066 | capture | started at host1:bond0 |
| -0.066 | capture | started at host1:eth1 |
| -0.066 | capture | started at host1:eth2 |
| -0.066 | capture | started at host2:bond0 |
| -0.066 | capture | started at host2:eth2 |
| -0.066 | capture | started at host3:bond0 |
| -0.066 | capture | started at host3:eth1 |
| -0.066 | capture | started at host3:eth2 |
| -0.011 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.008 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.005 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.003 | quiet window | clean |
| 4.003 | step | Baseline |
| 8.003 | step | Reboot switch1 with its cables down |
| 8.092 | reboot | dispatching the reboot to switch1 |
| 8.123 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.124 | switch2 log | bridge,warning "bridge" peer link down |
| 8.126 | reboot | switch1 command returned: accepted |
| 8.126 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.126 | switch1 log | bridge,warning "bridge" peer link down |
| 8.136 | reboot | switch1 stopped answering; setting switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 down |
| 8.180 | cable | switch1:eth4 set down |
| 8.181 | cable | switch1:eth2 set down |
| 8.182 | cable | switch1:eth3 set down |
| 8.183 | cable | switch1:eth4 down at both ends, seen at host3:eth1 after 3 ms |
| 8.184 | cable | switch1:eth2 down at both ends, seen at host1:eth1 after 4 ms |
| 8.185 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 3 ms |
| 8.193 | cable | switch1:eth1 set down |
| 8.193 | cable | switch1:eth1 down at both ends |
| 8.773 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.774 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.774 | host2 eth1 | carrier yes → no, eligible yes → no |
| 8.774 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:c4:28:03 → 52:54:00:e5:59:03 |
| 8.775 | host1 eth1 | carrier yes → no, eligible yes → no |
| 8.775 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:c4:28:02 → 52:54:00:e5:59:02 |
| 8.777 | host3 eth1 | carrier yes → no, eligible yes → no |
| 8.777 | host3 eth2 | aggregator 1 → 2, partner system 52:54:00:c4:28:04 → 52:54:00:e5:59:04 |
| 9.138 | switch2 log | interface,info ether2 link down |
| 14.778 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 14.848 | reboot | switch1 answers again, greeting 0.0082768 s after its connection was made; setting its cables up |
| 14.894 | cable | switch1:eth2 set up |
| 14.897 | cable | switch1:eth3 set up |
| 14.898 | cable | switch1:eth4 set up |
| 14.898 | cable | switch1:eth2 up at both ends, seen at host1:eth1 after 3 ms |
| 14.900 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 3 ms |
| 14.902 | cable | switch1:eth4 up at both ends, seen at host3:eth1 after 4 ms |
| 14.903 | cable | switch1:eth1 set up |
| 14.903 | cable | switch1:eth1 up at both ends |
| 15.145 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.609 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.775 | host2 eth1 | carrier no → yes, partner system 52:54:00:c4:28:03 → 00:00:00:00:00:00 |
| 15.776 | host1 eth1 | carrier no → yes, partner system 52:54:00:c4:28:02 → 00:00:00:00:00:00 |
| 15.778 | host3 eth1 | carrier no → yes, partner system 52:54:00:c4:28:04 → 00:00:00:00:00:00 |
| 20.618 | switch1 log | bridge,warning "bridge" peer link down |
| 20.933 | recovery | full lab state after reboot of switch1: fail |
| 23.135 | switch1 log | interface,info host1 link up |
| 23.139 | switch1 log | interface,info host2 link up |
| 23.143 | switch1 log | interface,info host3 link up |
| 23.391 | host1-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination |
| 23.399 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination |
| 23.610 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.610 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 23.610 | switch1 log | interface,info ether5 link up (speed 10G, full duplex) |
| 23.775 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.776 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:c4:28:03 |
| 23.776 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:e5:59:03 → 52:54:00:c4:28:03 |
| 23.777 | host1 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:c4:28:02 |
| 23.777 | host1 eth2 | aggregator 2 → 1, partner system 52:54:00:e5:59:02 → 52:54:00:c4:28:02 |
| 23.778 | host3 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:c4:28:04 |
| 23.778 | host3 eth2 | aggregator 2 → 1, partner system 52:54:00:e5:59:04 → 52:54:00:c4:28:04 |
| 23.976 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.471 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 25.776 | host2 eth1 | eligible no → yes |
| 25.777 | host1 eth1 | eligible no → yes |
| 25.779 | host3 eth1 | eligible no → yes |
| 26.833 | recovery | full lab state after reboot of switch1: pass |
| 31.833 | state | MLAG-state sampling stopped |
| 31.833 | state | host-bond sampling stopped |
| 31.834 | steps | last step ended |
| 33.326 | state | check after the steps: pass |
| 33.326 | state | Both switches show MLAG connected. pass |
| 33.326 | state | Both switches run with spanning tree off. pass |
| 33.326 | state | Both cables of every host are eligible in its LACP bond. pass |
| 33.326 | streams | measurement ended; captures wait for final replies |
| 33.841 | stopped | captures and streams stopped |
| 33.875 | switch1 log | script,info networka switch-reboot-cables-down end |
| 33.923 | switch2 log | script,info networka switch-reboot-cables-down end |
| 33.927 | switch log | marker 'networka switch-reboot-cables-down end' written on switch1, switch2 |
