# PASS — switch-reboot-cables-down

Reboot switch1 in its current MLAG role as a switch on hardware does: its cables go down once it stops answering and come back when it answers again. Measure one host stream through switch1 and two around it. Prove the stream paths first, verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:bond0 → host2:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host3:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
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

- Uptime before dispatch was 58 s. The switch reported 19 s at +22.079 s.
- The switch stopped answering at +0.0580843 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 were down at both ends by +0.123167 s. It answered again at +16.9655 s, and the cables were up by +17.0345 s.
- Full lab state was pass at +23.0219 s, against a 60 s limit.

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

- switch1 · 25 samples, 4 unreachable, longest interval 5.0053 s.
- switch2 · 37 samples, 0 unreachable, longest interval 1.00022 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.657 s; first unreachable sample: switch1 at 8.657 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.344 | 3.656 | 75 | 63 |
| switch1 | ether2 | -0.344 | 3.656 | 26 | 24 |
| switch1 | ether3 | -0.344 | 3.656 | 51 | 47 |
| switch1 | ether4 | -0.344 | 3.656 | 17 | 8 |
| switch1 | ether5 | -0.344 | 3.656 | 52 | 46 |
| switch1 | bridge | -0.344 | 3.656 | 0 | 3 |
| switch1 | host1 | -0.344 | 3.656 | 51 | 47 |
| switch1 | host2 | -0.344 | 3.656 | 17 | 8 |
| switch1 | host3 | -0.344 | 3.656 | 52 | 46 |
| switch1 | lo | -0.344 | 3.656 | 1 | 1 |
| switch1 | mgmt | -0.344 | 3.656 | 77 | 65 |
| switch2 | ether1 | -0.344 | 3.657 | 71 | 59 |
| switch2 | ether2 | -0.344 | 3.657 | 24 | 26 |
| switch2 | ether3 | -0.344 | 3.657 | 51 | 44 |
| switch2 | ether4 | -0.344 | 3.657 | 85 | 83 |
| switch2 | ether5 | -0.344 | 3.657 | 50 | 45 |
| switch2 | bridge | -0.344 | 3.657 | 0 | 3 |
| switch2 | host1 | -0.344 | 3.657 | 51 | 44 |
| switch2 | host2 | -0.344 | 3.657 | 85 | 83 |
| switch2 | host3 | -0.344 | 3.657 | 50 | 45 |
| switch2 | lo | -0.344 | 3.657 | 1 | 1 |
| switch2 | mgmt | -0.344 | 3.657 | 73 | 60 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.656 | 7.657 | 36 | 27 |
| switch1 | ether2 | 3.656 | 7.657 | 12 | 11 |
| switch1 | ether3 | 3.656 | 7.657 | 43 | 44 |
| switch1 | ether4 | 3.656 | 7.657 | 5 | 4 |
| switch1 | ether5 | 3.656 | 7.657 | 43 | 44 |
| switch1 | host1 | 3.656 | 7.657 | 43 | 44 |
| switch1 | host2 | 3.656 | 7.657 | 5 | 4 |
| switch1 | host3 | 3.656 | 7.657 | 43 | 44 |
| switch1 | mgmt | 3.656 | 7.657 | 36 | 27 |
| switch2 | ether1 | 3.657 | 7.657 | 36 | 27 |
| switch2 | ether2 | 3.657 | 7.657 | 11 | 12 |
| switch2 | ether3 | 3.657 | 7.657 | 43 | 43 |
| switch2 | ether4 | 3.657 | 7.657 | 81 | 83 |
| switch2 | ether5 | 3.657 | 7.657 | 43 | 43 |
| switch2 | host1 | 3.657 | 7.657 | 43 | 43 |
| switch2 | host2 | 3.657 | 7.657 | 81 | 83 |
| switch2 | host3 | 3.657 | 7.657 | 43 | 43 |
| switch2 | mgmt | 3.657 | 7.657 | 36 | 27 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.657 | 35.673 | 230 | 180 |
| switch1 | ether2 | 7.657 | 35.673 | 44 | 46 |
| switch1 | ether3 | 7.657 | 35.673 | 84 | 84 |
| switch1 | ether4 | 7.657 | 35.673 | 14 | 13 |
| switch1 | ether5 | 7.657 | 35.673 | 85 | 83 |
| switch1 | bridge | 7.657 | 35.673 | 2 | 10 |
| switch1 | host1 | 7.657 | 35.673 | 84 | 84 |
| switch1 | host2 | 7.657 | 35.673 | 14 | 13 |
| switch1 | host3 | 7.657 | 35.673 | 85 | 83 |
| switch1 | lo | 7.657 | 35.673 | 1 | 1 |
| switch1 | mgmt | 7.657 | 35.673 | 202 | 143 |
| switch2 | ether1 | 7.657 | 35.660 | 279 | 205 |
| switch2 | ether2 | 7.657 | 35.660 | 51 | 51 |
| switch2 | ether3 | 7.657 | 35.660 | 500 | 492 |
| switch2 | ether4 | 7.657 | 35.660 | 576 | 569 |
| switch2 | ether5 | 7.657 | 35.660 | 500 | 494 |
| switch2 | bridge | 7.657 | 35.660 | 4 | 12 |
| switch2 | host1 | 7.657 | 35.660 | 500 | 492 |
| switch2 | host2 | 7.657 | 35.660 | 576 | 569 |
| switch2 | host3 | 7.657 | 35.660 | 500 | 494 |
| switch2 | lo | 7.657 | 35.660 | 1 | 1 |
| switch2 | mgmt | 7.657 | 35.660 | 280 | 203 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 37 samples, 0 unreachable, longest interval 1.00039 s.
- host2 · 37 samples, 0 unreachable, longest interval 1.00059 s.
- host3 · 37 samples, 0 unreachable, longest interval 1.00031 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.342 | 3.658 | 42 | 41 |
| host1 | eth2 | -0.342 | 3.658 | 40 | 42 |
| host2 | eth1 | -0.343 | 3.658 | 4 | 6 |
| host2 | eth2 | -0.343 | 3.658 | 78 | 77 |
| host3 | eth1 | -0.343 | 3.658 | 41 | 42 |
| host3 | eth2 | -0.343 | 3.658 | 41 | 41 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.658 | 7.659 | 45 | 45 |
| host1 | eth2 | 3.658 | 7.659 | 44 | 45 |
| host2 | eth1 | 3.658 | 7.658 | 4 | 6 |
| host2 | eth2 | 3.658 | 7.658 | 85 | 84 |
| host3 | eth1 | 3.658 | 7.658 | 45 | 45 |
| host3 | eth2 | 3.658 | 7.658 | 44 | 45 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.659 | 35.662 | 90 | 94 |
| host1 | eth2 | 7.659 | 35.662 | 492 | 499 |
| host2 | eth1 | 7.658 | 35.661 | 14 | 19 |
| host2 | eth2 | 7.658 | 35.661 | 569 | 575 |
| host3 | eth1 | 7.658 | 35.662 | 89 | 95 |
| host3 | eth2 | 7.658 | 35.662 | 494 | 499 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -7.092 | test | switch-reboot-cables-down started in lab small-mlag |
| -6.536 | state | lab state before the test, try 1: fail |
| -1.292 | state | lab state before the test, try 2: pass |
| -1.268 | switch1 log | script,info networka switch-reboot-cables-down start |
| -1.225 | switch2 log | script,info networka switch-reboot-cables-down start |
| -1.224 | switch log | marker 'networka switch-reboot-cables-down start' written on switch1, switch2 |
| -0.345 | state | check before the steps: pass |
| -0.345 | state | Both switches show MLAG connected. pass |
| -0.345 | state | Both switches run with spanning tree off. pass |
| -0.345 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.345 | state | watching MLAG state on switch1, switch2 |
| -0.345 | state | watching host bonds on host1, host2, host3 |
| -0.344 | switch1 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.344 | switch2 MLAG | mlag-state connected, mlag-active-role primary |
| -0.343 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:0d:7e:03 |
| -0.343 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:0d:7e:03 |
| -0.343 | host3 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:0d:7e:04 |
| -0.343 | host3 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:0d:7e:04 |
| -0.342 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:0d:7e:02 |
| -0.342 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:0d:7e:02 |
| -0.182 | capture | started at host1:bond0 |
| -0.182 | capture | started at host1:eth2 |
| -0.182 | capture | started at host3:eth1 |
| -0.182 | capture | started at host3:eth2 |
| -0.131 | capture | started at host1:eth1 |
| -0.131 | capture | started at host2:bond0 |
| -0.131 | capture | started at host2:eth2 |
| -0.131 | capture | started at host3:bond0 |
| -0.077 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.074 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.071 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.977 | quiet window | clean |
| 3.977 | step | Baseline |
| 7.978 | step | Reboot switch1 with its cables down |
| 8.055 | reboot | dispatching the reboot to switch1 |
| 8.094 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.095 | switch2 log | bridge,warning "bridge" peer link down |
| 8.097 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.098 | switch1 log | bridge,warning "bridge" peer link down |
| 8.098 | reboot | switch1 command returned: accepted |
| 8.113 | reboot | switch1 stopped answering; setting switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 down |
| 8.169 | cable | switch1:eth2 set down |
| 8.171 | cable | switch1:eth3 set down |
| 8.171 | cable | switch1:eth4 set down |
| 8.173 | cable | switch1:eth2 down at both ends, seen at host1:eth1 after 4 ms |
| 8.175 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 3 ms |
| 8.175 | cable | switch1:eth4 down at both ends, seen at host3:eth1 after 4 ms |
| 8.178 | cable | switch1:eth1 set down |
| 8.178 | cable | switch1:eth1 down at both ends |
| 8.657 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.657 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.658 | host2 eth1 | carrier yes → no, eligible yes → no |
| 8.659 | host3 eth1 | carrier yes → no, eligible yes → no |
| 8.659 | host1 eth1 | carrier yes → no, eligible yes → no |
| 9.143 | switch2 log | interface,info ether2 link down |
| 23.659 | switch2 MLAG | mlag-state peer port not running, mlag-active-role — |
| 24.673 | switch1 MLAG | mlag-state peer port not running, mlag-active-role — |
| 25.020 | reboot | switch1 answers again; setting its cables up |
| 25.075 | cable | switch1:eth3 set up |
| 25.079 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 4 ms |
| 25.081 | cable | switch1:eth4 set up |
| 25.082 | cable | switch1:eth2 set up |
| 25.084 | cable | switch1:eth4 up at both ends, seen at host3:eth1 after 3 ms |
| 25.086 | cable | switch1:eth2 up at both ends, seen at host1:eth1 after 4 ms |
| 25.089 | cable | switch1:eth1 set up |
| 25.089 | cable | switch1:eth1 up at both ends |
| 25.149 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 25.659 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 25.660 | host2 eth1 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:0d:7e:03 → 00:00:00:00:00:00 |
| 25.661 | host3 eth1 | carrier no → yes, aggregator 2 → 1, partner system 52:54:00:0d:7e:04 → 00:00:00:00:00:00 |
| 25.661 | host1 eth1 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:0d:7e:02 → 00:00:00:00:00:00 |
| 25.828 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 25.837 | switch1 log | interface,info host1 link up |
| 25.845 | switch1 log | interface,info host2 link up |
| 25.851 | switch1 log | interface,info host3 link up |
| 26.659 | switch2 MLAG | mlag-state connected, mlag-active-role primary |
| 26.660 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:0d:7e:03 |
| 26.661 | host3 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:0d:7e:04 |
| 26.661 | host1 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:0d:7e:02 |
| 26.673 | switch1 MLAG | mlag-state connected, mlag-active-role secondary |
| 26.828 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 26.828 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 26.828 | switch1 log | interface,info ether5 link up (speed 10G, full duplex) |
| 28.660 | host2 eth1 | eligible no → yes |
| 28.661 | host3 eth1 | eligible no → yes |
| 28.662 | host1 eth1 | eligible no → yes |
| 31.077 | recovery | full lab state after reboot of switch1: pass |
| 36.077 | state | MLAG-state sampling stopped |
| 36.078 | state | host-bond sampling stopped |
| 36.078 | steps | last step ended |
| 37.580 | state | check after the steps: pass |
| 37.580 | state | Both switches show MLAG connected. pass |
| 37.580 | state | Both switches run with spanning tree off. pass |
| 37.580 | state | Both cables of every host are eligible in its LACP bond. pass |
| 37.580 | streams | measurement ended; captures wait for final replies |
| 38.093 | stopped | captures and streams stopped |
| 38.114 | switch1 log | script,info networka switch-reboot-cables-down end |
| 38.139 | switch2 log | script,info networka switch-reboot-cables-down end |
| 38.140 | switch log | marker 'networka switch-reboot-cables-down end' written on switch1, switch2 |
