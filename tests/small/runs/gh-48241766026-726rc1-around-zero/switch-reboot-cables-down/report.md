# FAIL — switch-reboot-cables-down

Reboot switch1 in its current MLAG role with its cables down from its first missed SSH greeting, right after the reboot command returns, until the greeting returns. Measure one host stream through switch1 and two around it. Prove the stream paths first, verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

- Step Reboot switch1 with its cables down is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:bond0 → host2:bond0 | 0 s | 4 at one ping every 100 ms | 0.313036 to 0.520996 s | fail |
| Reboot switch1 with its cables down | host2:bond0 → host3:bond0 | 0 s | 4 at one ping every 100 ms | 0.313036 to 0.520032 s | fail |
| Reboot switch1 with its cables down | host1:bond0 → host3:bond0 | 4 s | 4 at one ping every 100 ms | 0.313036 to 0.520031 s | pass |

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

- Uptime before dispatch was 56 s. The switch reported 9 s at +11.597 s.
- The switch stopped answering at +0.050942 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 were down at both ends by +0.095816 s. It answered again at +6.5201 s, and the cables were up by +6.56811 s.
- Full lab state was pass at +18.4774 s, against a 60 s limit.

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

- switch1 · 28 samples, 2 unreachable, longest interval 5.00453 s.
- switch2 · 32 samples, 0 unreachable, longest interval 1.00052 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.776 s; first unreachable sample: switch1 at 8.775 s; traffic back: host1-to-host2 at 8.532 s, host2-to-host3 at 8.532 s, host1-to-host3 at 8.532 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.226 | 3.774 | 76 | 61 |
| switch1 | ether2 | -0.226 | 3.774 | 25 | 23 |
| switch1 | ether3 | -0.226 | 3.774 | 52 | 48 |
| switch1 | ether4 | -0.226 | 3.774 | 17 | 8 |
| switch1 | ether5 | -0.226 | 3.774 | 53 | 47 |
| switch1 | bridge | -0.226 | 3.774 | 0 | 3 |
| switch1 | host1 | -0.226 | 3.774 | 52 | 48 |
| switch1 | host2 | -0.226 | 3.774 | 17 | 8 |
| switch1 | host3 | -0.226 | 3.774 | 53 | 47 |
| switch1 | lo | -0.226 | 3.774 | 1 | 1 |
| switch1 | mgmt | -0.226 | 3.774 | 78 | 63 |
| switch2 | ether1 | -0.226 | 3.775 | 76 | 61 |
| switch2 | ether2 | -0.226 | 3.775 | 23 | 25 |
| switch2 | ether3 | -0.226 | 3.775 | 53 | 45 |
| switch2 | ether4 | -0.226 | 3.775 | 88 | 85 |
| switch2 | ether5 | -0.226 | 3.775 | 52 | 46 |
| switch2 | bridge | -0.226 | 3.775 | 0 | 3 |
| switch2 | host1 | -0.226 | 3.775 | 53 | 45 |
| switch2 | host2 | -0.226 | 3.775 | 88 | 85 |
| switch2 | host3 | -0.226 | 3.775 | 52 | 46 |
| switch2 | lo | -0.226 | 3.775 | 1 | 1 |
| switch2 | mgmt | -0.226 | 3.775 | 78 | 62 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.774 | 7.775 | 37 | 25 |
| switch1 | ether2 | 3.774 | 7.775 | 12 | 11 |
| switch1 | ether3 | 3.774 | 7.775 | 43 | 43 |
| switch1 | ether4 | 3.774 | 7.775 | 5 | 3 |
| switch1 | ether5 | 3.774 | 7.775 | 43 | 43 |
| switch1 | host1 | 3.774 | 7.775 | 43 | 43 |
| switch1 | host2 | 3.774 | 7.775 | 5 | 3 |
| switch1 | host3 | 3.774 | 7.775 | 43 | 43 |
| switch1 | mgmt | 3.774 | 7.775 | 37 | 25 |
| switch2 | ether1 | 3.775 | 7.775 | 36 | 25 |
| switch2 | ether2 | 3.775 | 7.775 | 11 | 12 |
| switch2 | ether3 | 3.775 | 7.775 | 43 | 42 |
| switch2 | ether4 | 3.775 | 7.775 | 81 | 82 |
| switch2 | ether5 | 3.775 | 7.775 | 43 | 42 |
| switch2 | host1 | 3.775 | 7.775 | 43 | 42 |
| switch2 | host2 | 3.775 | 7.775 | 81 | 82 |
| switch2 | host3 | 3.775 | 7.775 | 43 | 42 |
| switch2 | mgmt | 3.775 | 7.775 | 36 | 25 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.775 | 30.781 | 282 | 199 |
| switch1 | ether2 | 7.775 | 30.781 | 41 | 39 |
| switch1 | ether3 | 7.775 | 30.781 | 58 | 59 |
| switch1 | ether4 | 7.775 | 30.781 | 12 | 13 |
| switch1 | ether5 | 7.775 | 30.781 | 58 | 60 |
| switch1 | bridge | 7.775 | 30.781 | 9 | 6 |
| switch1 | host1 | 7.775 | 30.781 | 58 | 59 |
| switch1 | host2 | 7.775 | 30.781 | 12 | 13 |
| switch1 | host3 | 7.775 | 30.781 | 58 | 60 |
| switch1 | lo | 7.775 | 30.781 | 1 | 1 |
| switch1 | mgmt | 7.775 | 30.781 | 253 | 179 |
| switch2 | ether1 | 7.775 | 30.778 | 241 | 180 |
| switch2 | ether2 | 7.775 | 30.778 | 45 | 52 |
| switch2 | ether3 | 7.775 | 30.778 | 413 | 415 |
| switch2 | ether4 | 7.775 | 30.778 | 463 | 463 |
| switch2 | ether5 | 7.775 | 30.778 | 413 | 408 |
| switch2 | bridge | 7.775 | 30.778 | 4 | 12 |
| switch2 | host1 | 7.775 | 30.778 | 413 | 415 |
| switch2 | host2 | 7.775 | 30.778 | 463 | 463 |
| switch2 | host3 | 7.775 | 30.778 | 413 | 408 |
| switch2 | lo | 7.775 | 30.778 | 1 | 1 |
| switch2 | mgmt | 7.775 | 30.778 | 242 | 178 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 32 samples, 0 unreachable, longest interval 1.00023 s.
- host2 · 32 samples, 0 unreachable, longest interval 1.00063 s.
- host3 · 32 samples, 0 unreachable, longest interval 1.00036 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.226 | 3.775 | 43 | 47 |
| host1 | eth2 | -0.226 | 3.775 | 41 | 43 |
| host2 | eth1 | -0.225 | 3.775 | 4 | 11 |
| host2 | eth2 | -0.225 | 3.775 | 80 | 79 |
| host3 | eth1 | -0.224 | 3.776 | 42 | 48 |
| host3 | eth2 | -0.224 | 3.776 | 42 | 42 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.775 | 7.775 | 44 | 44 |
| host1 | eth2 | 3.775 | 7.775 | 43 | 44 |
| host2 | eth1 | 3.775 | 7.776 | 3 | 5 |
| host2 | eth2 | 3.775 | 7.776 | 84 | 83 |
| host3 | eth1 | 3.776 | 7.776 | 44 | 44 |
| host3 | eth2 | 3.776 | 7.776 | 43 | 44 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.775 | 30.777 | 68 | 72 |
| host1 | eth2 | 7.775 | 30.777 | 415 | 413 |
| host2 | eth1 | 7.776 | 30.778 | 15 | 19 |
| host2 | eth2 | 7.776 | 30.778 | 463 | 463 |
| host3 | eth1 | 7.776 | 30.779 | 69 | 72 |
| host3 | eth2 | 7.776 | 30.779 | 408 | 413 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.920 | test | switch-reboot-cables-down started in lab small-mlag |
| -6.398 | state | lab state before the test, try 1: fail |
| -1.159 | state | lab state before the test, try 2: pass |
| -1.124 | switch1 log | script,info networka switch-reboot-cables-down start |
| -1.088 | switch2 log | script,info networka switch-reboot-cables-down start |
| -1.083 | switch log | marker 'networka switch-reboot-cables-down start' written on switch1, switch2 |
| -0.227 | state | check before the steps: pass |
| -0.227 | state | Both switches show MLAG connected. pass |
| -0.227 | state | Both switches run with spanning tree off. pass |
| -0.227 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.226 | state | watching MLAG state on switch1, switch2 |
| -0.226 | state | watching host bonds on host1, host2, host3 |
| -0.226 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.226 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:4e:07:02 |
| -0.226 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:4e:07:02 |
| -0.226 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.225 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:4e:07:03 |
| -0.225 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:4e:07:03 |
| -0.224 | host3 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:4e:07:04 |
| -0.224 | host3 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:4e:07:04 |
| -0.067 | capture | started at host1:bond0 |
| -0.067 | capture | started at host1:eth1 |
| -0.067 | capture | started at host1:eth2 |
| -0.067 | capture | started at host2:bond0 |
| -0.067 | capture | started at host2:eth2 |
| -0.067 | capture | started at host3:bond0 |
| -0.067 | capture | started at host3:eth1 |
| -0.067 | capture | started at host3:eth2 |
| -0.013 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.010 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.007 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.939 | quiet window | clean |
| 3.939 | step | Baseline |
| 7.939 | step | Reboot switch1 with its cables down |
| 8.019 | reboot | dispatching the reboot to switch1 |
| 8.058 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.059 | switch2 log | bridge,warning "bridge" peer link down |
| 8.060 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.061 | switch1 log | bridge,warning "bridge" peer link down |
| 8.062 | reboot | switch1 command returned: accepted |
| 8.070 | reboot | switch1 stopped answering; setting switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 down |
| 8.106 | cable | switch1:eth3 set down |
| 8.109 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 3 ms |
| 8.109 | cable | switch1:eth4 set down |
| 8.112 | cable | switch1:eth2 set down |
| 8.113 | cable | switch1:eth4 down at both ends, seen at host3:eth1 after 3 ms |
| 8.114 | cable | switch1:eth2 down at both ends, seen at host1:eth1 after 3 ms |
| 8.115 | cable | switch1:eth1 set down |
| 8.115 | cable | switch1:eth1 down at both ends |
| 8.192 | switch2 log | interface,info ether2 link down |
| 8.219 | host1-to-host2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.313 to 0.521 s, request absent at destination |
| 8.219 | host2-to-host3 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.313 to 0.52 s, request absent at destination |
| 8.219 | host1-to-host3 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.313 to 0.52 s, request absent at destination |
| 8.775 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.775 | host1 eth1 | carrier yes → no, eligible yes → no |
| 8.775 | host1 eth2 | aggregator 2 → 1, partner system 52:54:00:4e:07:02 → 52:54:00:59:d2:02 |
| 8.776 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.776 | host2 eth1 | carrier yes → no, eligible yes → no |
| 8.776 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:4e:07:03 → 52:54:00:59:d2:03 |
| 8.776 | host3 eth1 | carrier yes → no, eligible yes → no |
| 8.776 | host3 eth2 | aggregator 2 → 1, partner system 52:54:00:4e:07:04 → 52:54:00:59:d2:04 |
| 14.539 | reboot | switch1 answers again; setting its cables up |
| 14.578 | cable | switch1:eth2 set up |
| 14.581 | cable | switch1:eth4 set up |
| 14.582 | cable | switch1:eth3 set up |
| 14.583 | cable | switch1:eth2 up at both ends, seen at host1:eth1 after 4 ms |
| 14.586 | cable | switch1:eth4 up at both ends, seen at host3:eth1 after 4 ms |
| 14.586 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 4 ms |
| 14.587 | cable | switch1:eth1 set up |
| 14.587 | cable | switch1:eth1 up at both ends |
| 14.776 | host1 eth1 | carrier no → yes, partner system 52:54:00:4e:07:02 → 00:00:00:00:00:00 |
| 14.776 | host2 eth1 | carrier no → yes, partner system 52:54:00:4e:07:03 → 00:00:00:00:00:00 |
| 14.777 | host3 eth1 | carrier no → yes, partner system 52:54:00:4e:07:04 → 00:00:00:00:00:00 |
| 14.779 | switch1 MLAG | mlag-state peer port not running, mlag-active-role — |
| 15.201 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.286 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.780 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 20.284 | switch1 log | bridge,warning "bridge" peer link down |
| 20.554 | recovery | full lab state after reboot of switch1: fail |
| 23.065 | switch1 log | interface,info host1 link up |
| 23.069 | switch1 log | interface,info host2 link up |
| 23.073 | switch1 log | interface,info host3 link up |
| 23.284 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.285 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 23.285 | switch1 log | interface,info ether5 link up (speed 10G, full duplex) |
| 23.777 | host1 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:4e:07:02 |
| 23.777 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:59:d2:02 → 52:54:00:4e:07:02 |
| 23.777 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.778 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:4e:07:03 |
| 23.778 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:59:d2:03 → 52:54:00:4e:07:03 |
| 23.778 | host3 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:4e:07:04 |
| 23.778 | host3 eth2 | aggregator 1 → 2, partner system 52:54:00:59:d2:04 → 52:54:00:4e:07:04 |
| 23.781 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.777 | host1 eth1 | eligible no → yes |
| 25.778 | host2 eth1 | eligible no → yes |
| 25.778 | host3 eth1 | eligible no → yes |
| 26.496 | recovery | full lab state after reboot of switch1: pass |
| 31.497 | state | MLAG-state sampling stopped |
| 31.497 | state | host-bond sampling stopped |
| 31.498 | steps | last step ended |
| 32.996 | state | check after the steps: pass |
| 32.996 | state | Both switches show MLAG connected. pass |
| 32.996 | state | Both switches run with spanning tree off. pass |
| 32.996 | state | Both cables of every host are eligible in its LACP bond. pass |
| 32.996 | streams | measurement ended; captures wait for final replies |
| 33.509 | stopped | captures and streams stopped |
| 33.530 | switch1 log | script,info networka switch-reboot-cables-down end |
| 33.570 | switch2 log | script,info networka switch-reboot-cables-down end |
| 33.575 | switch log | marker 'networka switch-reboot-cables-down end' written on switch1, switch2 |
