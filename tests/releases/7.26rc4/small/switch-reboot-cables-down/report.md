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
| Reboot switch1 with its cables down | host1:bond0 → host3:bond0 | 4 s | 3 at one ping every 100 ms | 0.103008 to 0.31409 s | pass |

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

- Uptime before dispatch was 161 s. The switch reported 10 s at +13.0768 s.
- QEMU reported the switch's reset at +0.30486 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 were down at both ends by +0.433291 s.
- The switch started its port behind switch1:eth1 at +7.96278 s, and that cable was up at both ends by +8.03235 s.
- The switch started its port behind switch1:eth2 at +7.96468 s, and that cable was up at both ends by +8.02651 s.
- The switch started its port behind switch1:eth3 at +7.96882 s, and that cable was up at both ends by +8.02938 s.
- The switch started its port behind switch1:eth4 at +7.97297 s, and that cable was up at both ends by +8.02729 s.
- Full lab state was pass at +19.9334 s, against a 60 s limit.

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

- switch1 · 28 samples, 2 unreachable, longest interval 5.00452 s.
- switch2 · 34 samples, 0 unreachable, longest interval 1.00039 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.868 s; first unreachable sample: switch1 at 8.867 s; traffic back: host1-to-host2 no outage, host2-to-host3 no outage, host1-to-host3 at 8.522 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.134 | 3.867 | 164 | 113 |
| switch1 | ether2 | -0.134 | 3.867 | 20 | 20 |
| switch1 | ether3 | -0.134 | 3.867 | 52 | 53 |
| switch1 | ether4 | -0.134 | 3.867 | 8 | 9 |
| switch1 | ether5 | -0.134 | 3.867 | 52 | 53 |
| switch1 | host1 | -0.134 | 3.867 | 52 | 53 |
| switch1 | host2 | -0.134 | 3.867 | 8 | 9 |
| switch1 | host3 | -0.134 | 3.867 | 52 | 53 |
| switch1 | mgmt | -0.134 | 3.867 | 163 | 112 |
| switch2 | ether1 | -0.133 | 3.867 | 142 | 95 |
| switch2 | ether2 | -0.133 | 3.867 | 14 | 14 |
| switch2 | ether3 | -0.133 | 3.867 | 43 | 44 |
| switch2 | ether4 | -0.133 | 3.867 | 82 | 82 |
| switch2 | ether5 | -0.133 | 3.867 | 43 | 44 |
| switch2 | host1 | -0.133 | 3.867 | 43 | 44 |
| switch2 | host2 | -0.133 | 3.867 | 82 | 82 |
| switch2 | host3 | -0.133 | 3.867 | 43 | 44 |
| switch2 | mgmt | -0.133 | 3.867 | 141 | 94 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.867 | 7.867 | 37 | 26 |
| switch1 | ether2 | 3.867 | 7.867 | 10 | 10 |
| switch1 | ether3 | 3.867 | 7.867 | 42 | 42 |
| switch1 | ether4 | 3.867 | 7.867 | 4 | 4 |
| switch1 | ether5 | 3.867 | 7.867 | 42 | 42 |
| switch1 | host1 | 3.867 | 7.867 | 42 | 42 |
| switch1 | host2 | 3.867 | 7.867 | 4 | 4 |
| switch1 | host3 | 3.867 | 7.867 | 42 | 42 |
| switch1 | mgmt | 3.867 | 7.867 | 37 | 26 |
| switch2 | ether1 | 3.867 | 7.868 | 38 | 27 |
| switch2 | ether2 | 3.867 | 7.868 | 10 | 10 |
| switch2 | ether3 | 3.867 | 7.868 | 42 | 42 |
| switch2 | ether4 | 3.867 | 7.868 | 79 | 80 |
| switch2 | ether5 | 3.867 | 7.868 | 42 | 42 |
| switch2 | host1 | 3.867 | 7.868 | 42 | 42 |
| switch2 | host2 | 3.867 | 7.868 | 79 | 80 |
| switch2 | host3 | 3.867 | 7.868 | 42 | 42 |
| switch2 | mgmt | 3.867 | 7.868 | 38 | 27 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.867 | 32.115 | 293 | 202 |
| switch1 | ether2 | 7.867 | 32.115 | 39 | 31 |
| switch1 | ether3 | 7.867 | 32.115 | 68 | 69 |
| switch1 | ether4 | 7.867 | 32.115 | 13 | 14 |
| switch1 | ether5 | 7.867 | 32.115 | 67 | 68 |
| switch1 | bridge | 7.867 | 32.115 | 8 | 2 |
| switch1 | host1 | 7.867 | 32.115 | 68 | 69 |
| switch1 | host2 | 7.867 | 32.115 | 13 | 14 |
| switch1 | host3 | 7.867 | 32.115 | 67 | 68 |
| switch1 | lo | 7.867 | 32.115 | 1 | 1 |
| switch1 | mgmt | 7.867 | 32.115 | 263 | 181 |
| switch2 | ether1 | 7.868 | 32.870 | 257 | 189 |
| switch2 | ether2 | 7.868 | 32.870 | 39 | 50 |
| switch2 | ether3 | 7.868 | 32.870 | 435 | 430 |
| switch2 | ether4 | 7.868 | 32.870 | 514 | 510 |
| switch2 | ether5 | 7.868 | 32.870 | 437 | 431 |
| switch2 | bridge | 7.868 | 32.870 | 4 | 9 |
| switch2 | host1 | 7.868 | 32.870 | 435 | 430 |
| switch2 | host2 | 7.868 | 32.870 | 514 | 510 |
| switch2 | host3 | 7.868 | 32.870 | 437 | 431 |
| switch2 | lo | 7.868 | 32.870 | 1 | 1 |
| switch2 | mgmt | 7.868 | 32.870 | 259 | 189 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 34 samples, 0 unreachable, longest interval 1.00027 s.
- host2 · 34 samples, 0 unreachable, longest interval 1.00065 s.
- host3 · 34 samples, 0 unreachable, longest interval 1.0002 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.133 | 3.868 | 42 | 41 |
| host1 | eth2 | -0.133 | 3.868 | 42 | 42 |
| host2 | eth1 | -0.132 | 3.868 | 4 | 3 |
| host2 | eth2 | -0.132 | 3.868 | 80 | 80 |
| host3 | eth1 | -0.132 | 3.869 | 42 | 41 |
| host3 | eth2 | -0.132 | 3.869 | 42 | 41 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.868 | 7.868 | 43 | 43 |
| host1 | eth2 | 3.868 | 7.868 | 43 | 43 |
| host2 | eth1 | 3.868 | 7.869 | 4 | 4 |
| host2 | eth2 | 3.868 | 7.869 | 82 | 81 |
| host3 | eth1 | 3.869 | 7.869 | 43 | 43 |
| host3 | eth2 | 3.869 | 7.869 | 43 | 43 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.868 | 32.871 | 94 | 95 |
| host1 | eth2 | 7.868 | 32.871 | 429 | 434 |
| host2 | eth1 | 7.869 | 32.871 | 16 | 21 |
| host2 | eth2 | 7.869 | 32.871 | 508 | 512 |
| host3 | eth1 | 7.869 | 32.871 | 91 | 96 |
| host3 | eth2 | 7.869 | 32.871 | 430 | 436 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.018 | test | switch-reboot-cables-down started in lab small-mlag |
| -0.446 | state | lab state before the test, try 1: pass |
| -0.420 | switch1 log | script,info networka switch-reboot-cables-down start |
| -0.387 | switch2 log | script,info networka switch-reboot-cables-down start |
| -0.385 | switch log | marker 'networka switch-reboot-cables-down start' written on switch1, switch2 |
| -0.134 | state | check before the steps: pass |
| -0.134 | state | Both switches show MLAG connected. pass |
| -0.134 | state | Both switches run with spanning tree off. pass |
| -0.134 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.134 | state | watching MLAG state on switch1, switch2 |
| -0.134 | state | watching host bonds on host1, host2, host3 |
| -0.134 | switch1 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.133 | switch2 MLAG | mlag-state connected, mlag-active-role primary |
| -0.133 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:98:cd:02 |
| -0.133 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:98:cd:02 |
| -0.132 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:98:cd:03 |
| -0.132 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:98:cd:03 |
| -0.132 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:98:cd:04 |
| -0.132 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:98:cd:04 |
| -0.066 | capture | started at host1:bond0 |
| -0.066 | capture | started at host1:eth1 |
| -0.066 | capture | started at host1:eth2 |
| -0.066 | capture | started at host2:bond0 |
| -0.066 | capture | started at host2:eth2 |
| -0.065 | capture | started at host3:bond0 |
| -0.065 | capture | started at host3:eth1 |
| -0.065 | capture | started at host3:eth2 |
| -0.011 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.007 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.003 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.051 | quiet window | clean |
| 4.051 | step | Baseline |
| 8.051 | step | Reboot switch1 with its cables down |
| 8.174 | reboot | dispatching the reboot to switch1 |
| 8.212 | reboot | switch1 command returned: accepted |
| 8.214 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.214 | switch2 log | bridge,warning "bridge" peer link down |
| 8.216 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.216 | switch1 log | bridge,warning "bridge" peer link down |
| 8.419 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.314 s, request absent at destination; lost requests seen at host1:eth1 2 of 2, host1:eth2 0 of 2, host2:eth2 0 of 2, host3:eth1 0 of 2, host3:eth2 0 of 2 |
| 8.479 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 down |
| 8.593 | cable | switch1:eth3 set down |
| 8.595 | cable | switch1:eth4 set down |
| 8.600 | cable | switch1:eth4 down at both ends, seen at host3:eth1 after 5 ms |
| 8.602 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 9 ms |
| 8.602 | cable | switch1:eth2 set down |
| 8.606 | cable | switch1:eth1 set down |
| 8.606 | cable | switch1:eth1 down at both ends |
| 8.607 | cable | switch1:eth2 down at both ends, seen at host1:eth1 after 5 ms |
| 8.836 | switch2 log | interface,info ether2 link down |
| 8.867 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.868 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.868 | host1 eth1 | carrier yes → no, eligible yes → no; between 7.868 and 8.933 s |
| 8.869 | host2 eth1 | carrier yes → no, eligible yes → no; between 7.868 and 8.918 s |
| 8.869 | host3 eth1 | carrier yes → no, eligible yes → no; between 7.868 and 8.924 s |
| 14.872 | switch1 MLAG | mlag-state peer port not running, mlag-active-role — |
| 16.137 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 16.138 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 16.143 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 16.147 | reboot | switch1 started its port behind switch1:eth4; setting the cable up |
| 16.196 | cable | switch1:eth2 set up |
| 16.197 | cable | switch1:eth4 set up |
| 16.198 | cable | switch1:eth3 set up |
| 16.200 | cable | switch1:eth2 up at both ends, seen at host1:eth1 after 4 ms |
| 16.201 | cable | switch1:eth4 up at both ends, seen at host3:eth1 after 4 ms |
| 16.203 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 5 ms |
| 16.206 | cable | switch1:eth1 set up |
| 16.206 | cable | switch1:eth1 up at both ends |
| 16.834 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 16.869 | host1 eth1 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:98:cd:02 → 00:00:00:00:00:00; between 15.868 and 16.934 s |
| 16.870 | host2 eth1 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:98:cd:03 → 00:00:00:00:00:00; between 15.869 and 16.924 s |
| 16.870 | host3 eth1 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:98:cd:04 → 00:00:00:00:00:00; between 15.869 and 16.935 s |
| 17.032 | switch1 log | interface,info lo link up |
| 17.032 | switch1 log | interface,info mgmt link up |
| 17.137 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 18.114 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 22.148 | switch1 log | bridge,warning "bridge" peer link down |
| 22.162 | recovery | full lab state after reboot of switch1: fail |
| 23.220 | switch1 log | interface,info host1 link up |
| 23.226 | switch1 log | interface,info host2 link up |
| 23.230 | switch1 log | interface,info host3 link up |
| 23.869 | switch2 MLAG | mlag-state connected, mlag-active-role primary |
| 23.869 | host1 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:98:cd:02; between 22.869 and 23.924 s |
| 23.870 | host3 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:98:cd:04; between 22.870 and 23.925 s |
| 23.871 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:98:cd:03; between 22.870 and 23.917 s |
| 24.114 | switch1 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.138 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 24.138 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 24.138 | switch1 log | interface,info ether5 link up (speed 10G, full duplex) |
| 25.579 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth2 0 of 1, host3:eth1 0 of 1, host3:eth2 0 of 1 |
| 25.870 | host1 eth1 | eligible no → yes; between 24.869 and 25.934 s |
| 25.871 | host3 eth1 | eligible no → yes; between 24.870 and 25.920 s |
| 25.871 | host2 eth1 | eligible no → yes; between 24.870 and 25.936 s |
| 28.107 | recovery | full lab state after reboot of switch1: pass |
| 33.108 | state | MLAG-state sampling stopped |
| 33.108 | state | host-bond sampling stopped |
| 33.109 | steps | last step ended |
| 33.969 | state | check after the steps: pass |
| 33.969 | state | Both switches show MLAG connected. pass |
| 33.969 | state | Both switches run with spanning tree off. pass |
| 33.969 | state | Both cables of every host are eligible in its LACP bond. pass |
| 33.970 | streams | measurement ended; captures wait for final replies |
| 34.485 | stopped | captures and streams stopped |
| 34.520 | switch1 log | script,info networka switch-reboot-cables-down end |
| 34.558 | switch2 log | script,info networka switch-reboot-cables-down end |
| 34.561 | switch log | marker 'networka switch-reboot-cables-down end' written on switch1, switch2 |
