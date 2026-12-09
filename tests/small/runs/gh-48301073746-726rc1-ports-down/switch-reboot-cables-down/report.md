# PASS — switch-reboot-cables-down

Reboot switch1 in its current MLAG role with its cables following the switch as the ports of a switch on hardware do: up while RouterOS shuts down, down when the guest resets, and each back when the booted RouterOS starts that port. Measure one host stream through switch1 and two around it. Prove the stream paths first, verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:bond0 → host3:bond0 | 4 s | 4 at one ping every 100 ms | 0.20843 to 0.416023 s | pass |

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

- Uptime before dispatch was 58 s. The switch reported 8 s at +11.6537 s.
- QEMU reported the switch's reset at +0.304182 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 were down at both ends by +0.432536 s.
- The switch started its port behind switch1:eth1 at +6.54567 s, and that cable was up at both ends by +6.61885 s.
- The switch started its port behind switch1:eth2 at +6.54622 s, and that cable was up at both ends by +6.61528 s.
- The switch started its port behind switch1:eth3 at +6.5483 s, and that cable was up at both ends by +6.61304 s.
- The switch started its port behind switch1:eth4 at +6.5534 s, and that cable was up at both ends by +6.61919 s.
- Full lab state was pass at +18.5048 s, against a 60 s limit.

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

- switch1 · 27 samples, 2 unreachable, longest interval 5.00448 s.
- switch2 · 32 samples, 0 unreachable, longest interval 1.00011 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.853 s; first unreachable sample: switch1 at 8.853 s; traffic back: host1-to-host2 no outage, host2-to-host3 no outage, host1-to-host3 at 8.526 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.148 | 3.852 | 72 | 57 |
| switch1 | ether2 | -0.148 | 3.852 | 28 | 26 |
| switch1 | ether3 | -0.148 | 3.852 | 53 | 49 |
| switch1 | ether4 | -0.148 | 3.852 | 17 | 8 |
| switch1 | ether5 | -0.148 | 3.852 | 54 | 48 |
| switch1 | bridge | -0.148 | 3.852 | 0 | 3 |
| switch1 | host1 | -0.148 | 3.852 | 53 | 49 |
| switch1 | host2 | -0.148 | 3.852 | 17 | 8 |
| switch1 | host3 | -0.148 | 3.852 | 54 | 48 |
| switch1 | lo | -0.148 | 3.852 | 1 | 1 |
| switch1 | mgmt | -0.148 | 3.852 | 75 | 59 |
| switch2 | ether1 | -0.148 | 3.853 | 75 | 61 |
| switch2 | ether2 | -0.148 | 3.853 | 26 | 28 |
| switch2 | ether3 | -0.148 | 3.853 | 54 | 46 |
| switch2 | ether4 | -0.148 | 3.853 | 90 | 87 |
| switch2 | ether5 | -0.148 | 3.853 | 53 | 47 |
| switch2 | bridge | -0.148 | 3.853 | 0 | 3 |
| switch2 | host1 | -0.148 | 3.853 | 54 | 46 |
| switch2 | host2 | -0.148 | 3.853 | 90 | 87 |
| switch2 | host3 | -0.148 | 3.853 | 53 | 47 |
| switch2 | lo | -0.148 | 3.853 | 1 | 1 |
| switch2 | mgmt | -0.148 | 3.853 | 77 | 63 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.852 | 7.853 | 36 | 24 |
| switch1 | ether2 | 3.852 | 7.853 | 12 | 11 |
| switch1 | ether3 | 3.852 | 7.853 | 44 | 44 |
| switch1 | ether4 | 3.852 | 7.853 | 6 | 4 |
| switch1 | ether5 | 3.852 | 7.853 | 44 | 44 |
| switch1 | host1 | 3.852 | 7.853 | 44 | 44 |
| switch1 | host2 | 3.852 | 7.853 | 6 | 4 |
| switch1 | host3 | 3.852 | 7.853 | 44 | 44 |
| switch1 | mgmt | 3.852 | 7.853 | 35 | 24 |
| switch2 | ether1 | 3.853 | 7.853 | 36 | 26 |
| switch2 | ether2 | 3.853 | 7.853 | 11 | 12 |
| switch2 | ether3 | 3.853 | 7.853 | 44 | 43 |
| switch2 | ether4 | 3.853 | 7.853 | 82 | 83 |
| switch2 | ether5 | 3.853 | 7.853 | 44 | 43 |
| switch2 | host1 | 3.853 | 7.853 | 44 | 43 |
| switch2 | host2 | 3.853 | 7.853 | 82 | 83 |
| switch2 | host3 | 3.853 | 7.853 | 44 | 43 |
| switch2 | mgmt | 3.853 | 7.853 | 36 | 25 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.853 | 31.094 | 275 | 193 |
| switch1 | ether2 | 7.853 | 31.094 | 47 | 38 |
| switch1 | ether3 | 7.853 | 31.094 | 64 | 66 |
| switch1 | ether4 | 7.853 | 31.094 | 14 | 15 |
| switch1 | ether5 | 7.853 | 31.094 | 64 | 65 |
| switch1 | bridge | 7.853 | 31.094 | 9 | 6 |
| switch1 | host1 | 7.853 | 31.094 | 64 | 66 |
| switch1 | host2 | 7.853 | 31.094 | 14 | 15 |
| switch1 | host3 | 7.853 | 31.094 | 64 | 65 |
| switch1 | lo | 7.853 | 31.094 | 1 | 1 |
| switch1 | mgmt | 7.853 | 31.094 | 246 | 172 |
| switch2 | ether1 | 7.853 | 30.855 | 249 | 186 |
| switch2 | ether2 | 7.853 | 30.855 | 42 | 54 |
| switch2 | ether3 | 7.853 | 30.855 | 416 | 410 |
| switch2 | ether4 | 7.853 | 30.855 | 475 | 469 |
| switch2 | ether5 | 7.853 | 30.855 | 416 | 410 |
| switch2 | bridge | 7.853 | 30.855 | 4 | 15 |
| switch2 | host1 | 7.853 | 30.855 | 416 | 410 |
| switch2 | host2 | 7.853 | 30.855 | 475 | 469 |
| switch2 | host3 | 7.853 | 30.855 | 416 | 410 |
| switch2 | lo | 7.853 | 30.855 | 1 | 1 |
| switch2 | mgmt | 7.853 | 30.855 | 251 | 185 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 32 samples, 0 unreachable, longest interval 1.00041 s.
- host2 · 32 samples, 0 unreachable, longest interval 1.00032 s.
- host3 · 32 samples, 0 unreachable, longest interval 1.00208 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.147 | 3.853 | 44 | 43 |
| host1 | eth2 | -0.147 | 3.853 | 42 | 44 |
| host2 | eth1 | -0.147 | 3.854 | 4 | 6 |
| host2 | eth2 | -0.147 | 3.854 | 82 | 81 |
| host3 | eth1 | -0.146 | 3.854 | 43 | 44 |
| host3 | eth2 | -0.146 | 3.854 | 43 | 43 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.853 | 7.853 | 45 | 45 |
| host1 | eth2 | 3.853 | 7.853 | 44 | 45 |
| host2 | eth1 | 3.854 | 7.854 | 4 | 6 |
| host2 | eth2 | 3.854 | 7.854 | 85 | 84 |
| host3 | eth1 | 3.854 | 7.856 | 44 | 44 |
| host3 | eth2 | 3.854 | 7.856 | 43 | 44 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.853 | 30.856 | 74 | 74 |
| host1 | eth2 | 7.853 | 30.856 | 410 | 416 |
| host2 | eth1 | 7.854 | 30.856 | 15 | 19 |
| host2 | eth2 | 7.854 | 30.856 | 469 | 475 |
| host3 | eth1 | 7.856 | 30.859 | 71 | 75 |
| host3 | eth2 | 7.856 | 30.859 | 411 | 417 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.920 | test | switch-reboot-cables-down started in lab small-mlag |
| -6.355 | state | lab state before the test, try 1: fail |
| -1.113 | state | lab state before the test, try 2: pass |
| -1.091 | switch1 log | script,info networka switch-reboot-cables-down start |
| -1.063 | switch2 log | script,info networka switch-reboot-cables-down start |
| -1.058 | switch log | marker 'networka switch-reboot-cables-down start' written on switch1, switch2 |
| -0.149 | state | check before the steps: pass |
| -0.149 | state | Both switches show MLAG connected. pass |
| -0.149 | state | Both switches run with spanning tree off. pass |
| -0.149 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.148 | state | watching MLAG state on switch1, switch2 |
| -0.148 | state | watching host bonds on host1, host2, host3 |
| -0.148 | switch1 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.148 | switch2 MLAG | mlag-state connected, mlag-active-role primary |
| -0.147 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:2f:49:02 |
| -0.147 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:2f:49:02 |
| -0.147 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:2f:49:03 |
| -0.147 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:2f:49:03 |
| -0.146 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:2f:49:04 |
| -0.146 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:2f:49:04 |
| -0.079 | capture | started at host1:bond0 |
| -0.079 | capture | started at host1:eth1 |
| -0.079 | capture | started at host1:eth2 |
| -0.079 | capture | started at host2:bond0 |
| -0.079 | capture | started at host2:eth2 |
| -0.079 | capture | started at host3:bond0 |
| -0.079 | capture | started at host3:eth1 |
| -0.079 | capture | started at host3:eth2 |
| -0.025 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.021 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.018 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.021 | quiet window | clean |
| 4.021 | step | Baseline |
| 8.021 | step | Reboot switch1 with its cables down |
| 8.134 | reboot | dispatching the reboot to switch1 |
| 8.172 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.173 | switch2 log | bridge,warning "bridge" peer link down |
| 8.174 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.176 | switch1 log | bridge,warning "bridge" peer link down |
| 8.179 | reboot | switch1 command returned: accepted |
| 8.317 | host1-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at host1:eth1 3 of 3, host1:eth2 0 of 3, host2:eth2 0 of 3, host3:eth1 0 of 3, host3:eth2 0 of 3 |
| 8.438 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 down |
| 8.551 | cable | switch1:eth3 set down |
| 8.553 | cable | switch1:eth4 set down |
| 8.556 | cable | switch1:eth2 set down |
| 8.559 | cable | switch1:eth4 down at both ends, seen at host3:eth1 after 6 ms |
| 8.562 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 9 ms |
| 8.562 | cable | switch1:eth2 down at both ends, seen at host1:eth1 after 6 ms |
| 8.567 | cable | switch1:eth1 set down |
| 8.567 | cable | switch1:eth1 down at both ends |
| 8.853 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.853 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.854 | host1 eth1 | carrier yes → no, eligible yes → no; between 7.853 and 8.908 s |
| 8.854 | host2 eth1 | carrier yes → no, eligible yes → no; between 7.854 and 8.919 s |
| 8.857 | host3 eth1 | carrier yes → no, eligible yes → no; between 7.856 and 8.911 s |
| 8.909 | switch2 log | interface,info ether2 link down |
| 14.680 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 14.680 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 14.682 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 14.688 | reboot | switch1 started its port behind switch1:eth4; setting the cable up |
| 14.740 | cable | switch1:eth3 set up |
| 14.742 | cable | switch1:eth2 set up |
| 14.747 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 6 ms |
| 14.749 | cable | switch1:eth4 set up |
| 14.749 | cable | switch1:eth2 up at both ends, seen at host1:eth1 after 7 ms |
| 14.753 | cable | switch1:eth1 set up |
| 14.753 | cable | switch1:eth1 up at both ends |
| 14.753 | cable | switch1:eth4 up at both ends, seen at host3:eth1 after 4 ms |
| 14.854 | host1 eth1 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:2f:49:02 → 00:00:00:00:00:00; between 13.854 and 14.905 s |
| 14.855 | host2 eth1 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:2f:49:03 → 00:00:00:00:00:00; between 13.854 and 14.920 s |
| 14.857 | host3 eth1 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:2f:49:04 → 00:00:00:00:00:00; between 13.856 and 14.906 s |
| 14.857 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 14.910 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 20.678 | switch1 log | bridge,warning "bridge" peer link down |
| 20.698 | recovery | full lab state after reboot of switch1: fail |
| 23.184 | switch1 log | interface,info host1 link up |
| 23.191 | switch1 log | interface,info host2 link up |
| 23.194 | switch1 log | interface,info host3 link up |
| 23.674 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.674 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 23.674 | switch1 log | interface,info ether5 link up (speed 10G, full duplex) |
| 23.855 | switch2 MLAG | mlag-state connected, mlag-active-role primary |
| 23.855 | host1 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:2f:49:02; between 22.855 and 23.901 s |
| 23.856 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:2f:49:03; between 22.855 and 23.920 s |
| 23.858 | host3 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:2f:49:04; between 22.857 and 23.904 s |
| 24.094 | switch1 MLAG | mlag-state connected, mlag-active-role secondary |
| 25.581 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth2 0 of 1, host3:eth1 0 of 1, host3:eth2 0 of 1 |
| 25.855 | host1 eth1 | eligible no → yes; between 24.855 and 25.920 s |
| 25.856 | host2 eth1 | eligible no → yes; between 24.855 and 25.920 s |
| 25.858 | host3 eth1 | eligible no → yes; between 24.858 and 25.904 s |
| 26.639 | recovery | full lab state after reboot of switch1: pass |
| 31.640 | state | MLAG-state sampling stopped |
| 31.640 | state | host-bond sampling stopped |
| 31.640 | steps | last step ended |
| 33.169 | state | check after the steps: pass |
| 33.169 | state | Both switches show MLAG connected. pass |
| 33.169 | state | Both switches run with spanning tree off. pass |
| 33.169 | state | Both cables of every host are eligible in its LACP bond. pass |
| 33.169 | streams | measurement ended; captures wait for final replies |
| 33.682 | stopped | captures and streams stopped |
| 33.707 | switch1 log | script,info networka switch-reboot-cables-down end |
| 33.747 | switch2 log | script,info networka switch-reboot-cables-down end |
| 33.753 | switch log | marker 'networka switch-reboot-cables-down end' written on switch1, switch2 |
