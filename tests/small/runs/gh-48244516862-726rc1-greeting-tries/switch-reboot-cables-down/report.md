# PASS — switch-reboot-cables-down

Reboot switch1 in its current MLAG role with its cables down from its first missed SSH greeting, right after the reboot command returns, until the greeting returns. Measure one host stream through switch1 and two around it. Prove the stream paths first, verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:bond0 → host3:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |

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

- Uptime before dispatch was 58 s. The switch reported 10 s at +13.4483 s.
- The switch stopped answering at +0.0539841 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 were down at both ends by +0.122735 s. It answered again at +8.33281 s, and the cables were up by +8.40368 s.
- Full lab state was pass at +20.3071 s, against a 60 s limit.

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

- switch1 · 30 samples, 2 unreachable, longest interval 5.00106 s.
- switch2 · 34 samples, 0 unreachable, longest interval 1.0003 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.823 s; first unreachable sample: switch1 at 8.821 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.179 | 3.821 | 71 | 57 |
| switch1 | ether2 | -0.179 | 3.821 | 26 | 24 |
| switch1 | ether3 | -0.179 | 3.821 | 42 | 38 |
| switch1 | ether4 | -0.179 | 3.821 | 16 | 7 |
| switch1 | ether5 | -0.179 | 3.821 | 43 | 37 |
| switch1 | bridge | -0.179 | 3.821 | 0 | 3 |
| switch1 | host1 | -0.179 | 3.821 | 52 | 48 |
| switch1 | host2 | -0.179 | 3.821 | 17 | 8 |
| switch1 | host3 | -0.179 | 3.821 | 53 | 47 |
| switch1 | lo | -0.179 | 3.821 | 1 | 1 |
| switch1 | mgmt | -0.179 | 3.821 | 79 | 63 |
| switch2 | ether1 | -0.178 | 3.822 | 74 | 60 |
| switch2 | ether2 | -0.178 | 3.822 | 26 | 28 |
| switch2 | ether3 | -0.178 | 3.822 | 53 | 45 |
| switch2 | ether4 | -0.178 | 3.822 | 88 | 85 |
| switch2 | ether5 | -0.178 | 3.822 | 52 | 46 |
| switch2 | bridge | -0.178 | 3.822 | 0 | 3 |
| switch2 | host1 | -0.178 | 3.822 | 53 | 45 |
| switch2 | host2 | -0.178 | 3.822 | 88 | 85 |
| switch2 | host3 | -0.178 | 3.822 | 52 | 46 |
| switch2 | lo | -0.178 | 3.822 | 1 | 1 |
| switch2 | mgmt | -0.178 | 3.822 | 76 | 62 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.821 | 7.821 | 34 | 25 |
| switch1 | ether2 | 3.821 | 7.821 | 11 | 10 |
| switch1 | ether3 | 3.821 | 7.821 | 44 | 44 |
| switch1 | ether4 | 3.821 | 7.821 | 6 | 4 |
| switch1 | ether5 | 3.821 | 7.821 | 44 | 44 |
| switch1 | host1 | 3.821 | 7.821 | 34 | 34 |
| switch1 | host2 | 3.821 | 7.821 | 5 | 3 |
| switch1 | host3 | 3.821 | 7.821 | 34 | 34 |
| switch1 | mgmt | 3.821 | 7.821 | 28 | 21 |
| switch2 | ether1 | 3.822 | 7.823 | 37 | 28 |
| switch2 | ether2 | 3.822 | 7.823 | 10 | 11 |
| switch2 | ether3 | 3.822 | 7.823 | 45 | 44 |
| switch2 | ether4 | 3.822 | 7.823 | 84 | 85 |
| switch2 | ether5 | 3.822 | 7.823 | 45 | 44 |
| switch2 | host1 | 3.822 | 7.823 | 45 | 44 |
| switch2 | host2 | 3.822 | 7.823 | 84 | 85 |
| switch2 | host3 | 3.822 | 7.823 | 45 | 44 |
| switch2 | mgmt | 3.822 | 7.823 | 37 | 28 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.821 | 33.076 | 306 | 223 |
| switch1 | ether2 | 7.821 | 33.076 | 46 | 45 |
| switch1 | ether3 | 7.821 | 33.076 | 75 | 79 |
| switch1 | ether4 | 7.821 | 33.076 | 13 | 15 |
| switch1 | ether5 | 7.821 | 33.076 | 77 | 79 |
| switch1 | bridge | 7.821 | 33.076 | 9 | 8 |
| switch1 | host1 | 7.821 | 33.076 | 75 | 79 |
| switch1 | host2 | 7.821 | 33.076 | 13 | 15 |
| switch1 | host3 | 7.821 | 33.076 | 77 | 79 |
| switch1 | lo | 7.821 | 33.076 | 1 | 1 |
| switch1 | mgmt | 7.821 | 33.076 | 278 | 201 |
| switch2 | ether1 | 7.823 | 32.825 | 262 | 198 |
| switch2 | ether2 | 7.823 | 32.825 | 50 | 54 |
| switch2 | ether3 | 7.823 | 32.825 | 442 | 436 |
| switch2 | ether4 | 7.823 | 32.825 | 513 | 507 |
| switch2 | ether5 | 7.823 | 32.825 | 442 | 436 |
| switch2 | bridge | 7.823 | 32.825 | 4 | 10 |
| switch2 | host1 | 7.823 | 32.825 | 442 | 436 |
| switch2 | host2 | 7.823 | 32.825 | 513 | 507 |
| switch2 | host3 | 7.823 | 32.825 | 442 | 436 |
| switch2 | lo | 7.823 | 32.825 | 1 | 1 |
| switch2 | mgmt | 7.823 | 32.825 | 263 | 195 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 34 samples, 0 unreachable, longest interval 1.00028 s.
- host2 · 34 samples, 0 unreachable, longest interval 1.00161 s.
- host3 · 34 samples, 0 unreachable, longest interval 1.00039 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.179 | 3.822 | 44 | 43 |
| host1 | eth2 | -0.179 | 3.822 | 42 | 44 |
| host2 | eth1 | -0.178 | 3.824 | 4 | 6 |
| host2 | eth2 | -0.178 | 3.824 | 82 | 81 |
| host3 | eth1 | -0.178 | 3.822 | 43 | 44 |
| host3 | eth2 | -0.178 | 3.822 | 43 | 43 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.822 | 7.822 | 44 | 44 |
| host1 | eth2 | 3.822 | 7.822 | 43 | 44 |
| host2 | eth1 | 3.824 | 7.825 | 4 | 6 |
| host2 | eth2 | 3.824 | 7.825 | 83 | 82 |
| host3 | eth1 | 3.822 | 7.823 | 44 | 44 |
| host3 | eth2 | 3.822 | 7.823 | 43 | 44 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.822 | 32.825 | 87 | 89 |
| host1 | eth2 | 7.822 | 32.825 | 437 | 443 |
| host2 | eth1 | 7.825 | 32.827 | 15 | 19 |
| host2 | eth2 | 7.825 | 32.827 | 509 | 515 |
| host3 | eth1 | 7.823 | 32.825 | 87 | 91 |
| host3 | eth2 | 7.823 | 32.825 | 437 | 443 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.991 | test | switch-reboot-cables-down started in lab small-mlag |
| -6.423 | state | lab state before the test, try 1: fail |
| -1.181 | state | lab state before the test, try 2: pass |
| -1.142 | switch1 log | script,info networka switch-reboot-cables-down start |
| -1.103 | switch2 log | script,info networka switch-reboot-cables-down start |
| -1.095 | switch log | marker 'networka switch-reboot-cables-down start' written on switch1, switch2 |
| -0.180 | state | check before the steps: pass |
| -0.180 | state | Both switches show MLAG connected. pass |
| -0.180 | state | Both switches run with spanning tree off. pass |
| -0.180 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.180 | state | watching MLAG state on switch1, switch2 |
| -0.180 | state | watching host bonds on host1, host2, host3 |
| -0.179 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.179 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:08:b7:02 |
| -0.179 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:08:b7:02 |
| -0.178 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.178 | host3 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:08:b7:04 |
| -0.178 | host3 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:08:b7:04 |
| -0.178 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:08:b7:03 |
| -0.178 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:08:b7:03 |
| -0.068 | capture | started at host1:bond0 |
| -0.068 | capture | started at host1:eth1 |
| -0.068 | capture | started at host1:eth2 |
| -0.068 | capture | started at host2:bond0 |
| -0.068 | capture | started at host2:eth2 |
| -0.068 | capture | started at host3:bond0 |
| -0.068 | capture | started at host3:eth1 |
| -0.068 | capture | started at host3:eth2 |
| -0.014 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.011 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.008 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.989 | quiet window | clean |
| 3.989 | step | Baseline |
| 7.989 | step | Reboot switch1 with its cables down |
| 8.065 | reboot | dispatching the reboot to switch1 |
| 8.104 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.105 | switch2 log | bridge,warning "bridge" peer link down |
| 8.107 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.108 | switch1 log | bridge,warning "bridge" peer link down |
| 8.108 | reboot | switch1 command returned: accepted |
| 8.119 | reboot | switch1 stopped answering; setting switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 down |
| 8.174 | cable | switch1:eth3 set down |
| 8.179 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 5 ms |
| 8.179 | cable | switch1:eth2 set down |
| 8.181 | cable | switch1:eth4 set down |
| 8.184 | cable | switch1:eth2 down at both ends, seen at host1:eth1 after 4 ms |
| 8.184 | cable | switch1:eth4 down at both ends, seen at host3:eth1 after 3 ms |
| 8.187 | cable | switch1:eth1 set down |
| 8.187 | cable | switch1:eth1 down at both ends |
| 8.821 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.822 | host1 eth1 | carrier yes → no, eligible yes → no |
| 8.822 | host1 eth2 | aggregator 2 → 1, partner system 52:54:00:08:b7:02 → 52:54:00:2d:0d:02 |
| 8.823 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.823 | host3 eth1 | carrier yes → no, eligible yes → no |
| 8.823 | host3 eth2 | aggregator 2 → 1, partner system 52:54:00:08:b7:04 → 52:54:00:2d:0d:04 |
| 8.825 | host2 eth1 | carrier yes → no, eligible yes → no |
| 8.825 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:08:b7:03 → 52:54:00:2d:0d:03 |
| 9.058 | switch2 log | interface,info ether2 link down |
| 14.823 | switch1 MLAG | mlag-state peer port not running, mlag-active-role — |
| 16.398 | reboot | switch1 answers again; setting its cables up |
| 16.455 | cable | switch1:eth3 set up |
| 16.460 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 5 ms |
| 16.463 | cable | switch1:eth4 set up |
| 16.465 | cable | switch1:eth2 set up |
| 16.467 | cable | switch1:eth1 set up |
| 16.467 | cable | switch1:eth1 up at both ends |
| 16.468 | cable | switch1:eth4 up at both ends, seen at host3:eth1 after 4 ms |
| 16.468 | cable | switch1:eth2 up at both ends, seen at host1:eth1 after 4 ms |
| 16.823 | host1 eth1 | carrier no → yes, partner system 52:54:00:08:b7:02 → 00:00:00:00:00:00 |
| 16.824 | host3 eth1 | carrier no → yes, partner system 52:54:00:08:b7:04 → 00:00:00:00:00:00 |
| 16.825 | host2 eth1 | carrier no → yes, partner system 52:54:00:08:b7:03 → 00:00:00:00:00:00 |
| 17.058 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 17.389 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 18.074 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 22.390 | switch1 log | bridge,warning "bridge" peer link down |
| 22.477 | recovery | full lab state after reboot of switch1: fail |
| 23.395 | switch1 log | interface,info host1 link up |
| 23.402 | switch1 log | interface,info host2 link up |
| 23.407 | switch1 log | interface,info host3 link up |
| 23.824 | host1 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:08:b7:02 |
| 23.824 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:2d:0d:02 → 52:54:00:08:b7:02 |
| 23.824 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.824 | host3 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:08:b7:04 |
| 23.824 | host3 eth2 | aggregator 1 → 2, partner system 52:54:00:2d:0d:04 → 52:54:00:08:b7:04 |
| 23.826 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:08:b7:03 |
| 23.826 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:2d:0d:03 → 52:54:00:08:b7:03 |
| 24.075 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.391 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 24.391 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 24.391 | switch1 log | interface,info ether5 link up (speed 10G, full duplex) |
| 25.824 | host1 eth1 | eligible no → yes |
| 25.825 | host3 eth1 | eligible no → yes |
| 25.826 | host2 eth1 | eligible no → yes |
| 28.372 | recovery | full lab state after reboot of switch1: pass |
| 33.372 | state | MLAG-state sampling stopped |
| 33.373 | state | host-bond sampling stopped |
| 33.373 | steps | last step ended |
| 34.878 | state | check after the steps: pass |
| 34.878 | state | Both switches show MLAG connected. pass |
| 34.878 | state | Both switches run with spanning tree off. pass |
| 34.878 | state | Both cables of every host are eligible in its LACP bond. pass |
| 34.878 | streams | measurement ended; captures wait for final replies |
| 35.390 | stopped | captures and streams stopped |
| 35.411 | switch1 log | script,info networka switch-reboot-cables-down end |
| 35.441 | switch2 log | script,info networka switch-reboot-cables-down end |
| 35.446 | switch log | marker 'networka switch-reboot-cables-down end' written on switch1, switch2 |
