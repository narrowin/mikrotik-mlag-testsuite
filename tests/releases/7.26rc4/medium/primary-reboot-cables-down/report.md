# PASS — primary-reboot-cables-down

Reboot switch1 in its checked MLAG primary role with its cables following the switch as the ports of a switch on hardware do: up while RouterOS shuts down, down when the guest resets, and each back when the booted RouterOS starts that port. Measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 9 at one ping every 100 ms | 0.832007 to 1.04013 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 9 at one ping every 100 ms | 0.832007 to 1.04024 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 11 at one ping every 100 ms | 0.936027 to 1.14402 s | pass |
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch1

Reboot switch1 with its cables down · pass

- Uptime before dispatch was 42 s. The switch reported 9 s at +12.3292 s.
- QEMU reported the switch's reset at +1.06725 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +1.1741 s.
- The switch started its port behind switch1:eth1 at +7.24418 s, and that cable was up at both ends by +7.29454 s.
- The switch started its port behind switch1:eth2 at +7.2446 s, and that cable was up at both ends by +7.29217 s.
- The switch started its port behind switch1:eth3 at +7.24576 s, and that cable was up at both ends by +7.28894 s.
- Full lab state was pass at +18.814 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at access-switch:eth2 · 38 of 38 delivered pings.
- host1-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at access-switch:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at host2:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at access-switch:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at access-switch:eth2 · 38 of 38 delivered pings.
- host2-to-host1 replies at host2:eth2 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 requests at access-switch:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 requests at host2:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 replies at access-switch:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 requests at access-switch:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 replies at access-switch:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 replies at host2:eth2 · 38 of 38 delivered pings.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 41 samples, 2 unreachable, longest interval 5.00488 s.
- switch2 · 47 samples, 0 unreachable, longest interval 1.00011 s.
- access-switch · 47 samples, 0 unreachable, longest interval 1.00022 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.870 s; first unreachable sample: switch1 at 8.870 s; traffic back: host1-to-host2 at 9.252 s, host2-to-host1 at 9.252 s, host1-via-switch1-to-host2 at 9.356 s, host1-via-switch2-to-host2 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch2 connected, switch1 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.131 | 3.870 | 138 | 110 |
| switch1 | ether2 | -0.131 | 3.870 | 40 | 41 |
| switch1 | ether3 | -0.131 | 3.870 | 222 | 88 |
| switch1 | ether4 | -0.131 | 3.870 | 89 | 214 |
| switch1 | access-switch | -0.131 | 3.870 | 222 | 88 |
| switch1 | host2 | -0.131 | 3.870 | 89 | 214 |
| switch1 | lo | -0.131 | 3.870 | 1 | 1 |
| switch1 | mgmt | -0.131 | 3.870 | 140 | 111 |
| switch2 | ether1 | -0.131 | 3.869 | 155 | 111 |
| switch2 | ether2 | -0.131 | 3.869 | 41 | 40 |
| switch2 | ether3 | -0.131 | 3.869 | 86 | 220 |
| switch2 | ether4 | -0.131 | 3.869 | 223 | 81 |
| switch2 | access-switch | -0.131 | 3.869 | 86 | 220 |
| switch2 | host2 | -0.131 | 3.869 | 223 | 81 |
| switch2 | lo | -0.131 | 3.869 | 1 | 1 |
| switch2 | mgmt | -0.131 | 3.869 | 157 | 113 |
| access-switch | ether1 | -0.131 | 3.870 | 140 | 94 |
| access-switch | ether2 | -0.131 | 3.870 | 47 | 106 |
| access-switch | ether3 | -0.131 | 3.870 | 105 | 45 |
| access-switch | ether4 | -0.131 | 3.870 | 136 | 123 |
| access-switch | lo | -0.131 | 3.870 | 1 | 1 |
| access-switch | mgmt | -0.131 | 3.870 | 150 | 104 |
| access-switch | uplink | -0.131 | 3.870 | 194 | 194 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.870 | 7.870 | 30 | 26 |
| switch1 | ether2 | 3.870 | 7.870 | 10 | 10 |
| switch1 | ether3 | 3.870 | 7.870 | 118 | 41 |
| switch1 | ether4 | 3.870 | 7.870 | 41 | 118 |
| switch1 | access-switch | 3.870 | 7.870 | 118 | 41 |
| switch1 | host2 | 3.870 | 7.870 | 41 | 118 |
| switch1 | mgmt | 3.870 | 7.870 | 30 | 26 |
| switch2 | ether1 | 3.869 | 7.870 | 33 | 31 |
| switch2 | ether2 | 3.869 | 7.870 | 10 | 10 |
| switch2 | ether3 | 3.869 | 7.870 | 41 | 117 |
| switch2 | ether4 | 3.869 | 7.870 | 118 | 42 |
| switch2 | access-switch | 3.869 | 7.870 | 41 | 117 |
| switch2 | host2 | 3.869 | 7.870 | 118 | 42 |
| switch2 | mgmt | 3.869 | 7.870 | 32 | 30 |
| access-switch | ether1 | 3.870 | 7.870 | 31 | 31 |
| access-switch | ether2 | 3.870 | 7.870 | 42 | 122 |
| access-switch | ether3 | 3.870 | 7.870 | 120 | 42 |
| access-switch | ether4 | 3.870 | 7.870 | 156 | 156 |
| access-switch | mgmt | 3.870 | 7.870 | 23 | 22 |
| access-switch | uplink | 3.870 | 7.870 | 120 | 121 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.870 | 42.129 | 342 | 285 |
| switch1 | ether2 | 7.870 | 42.129 | 67 | 67 |
| switch1 | ether3 | 7.870 | 42.129 | 488 | 186 |
| switch1 | ether4 | 7.870 | 42.129 | 182 | 485 |
| switch1 | access-switch | 7.870 | 42.129 | 488 | 186 |
| switch1 | bridge | 7.870 | 42.129 | 8 | 0 |
| switch1 | host2 | 7.870 | 42.129 | 182 | 485 |
| switch1 | lo | 7.870 | 42.129 | 1 | 1 |
| switch1 | mgmt | 7.870 | 42.129 | 315 | 264 |
| switch2 | ether1 | 7.870 | 42.872 | 319 | 281 |
| switch2 | ether2 | 7.870 | 42.872 | 72 | 76 |
| switch2 | ether3 | 7.870 | 42.872 | 847 | 1198 |
| switch2 | ether4 | 7.870 | 42.872 | 1203 | 844 |
| switch2 | access-switch | 7.870 | 42.872 | 847 | 1198 |
| switch2 | bridge | 7.870 | 42.872 | 4 | 0 |
| switch2 | host2 | 7.870 | 42.872 | 1203 | 844 |
| switch2 | lo | 7.870 | 42.872 | 1 | 1 |
| switch2 | mgmt | 7.870 | 42.872 | 321 | 280 |
| access-switch | ether1 | 7.870 | 42.873 | 316 | 289 |
| access-switch | ether2 | 7.870 | 42.873 | 226 | 577 |
| access-switch | ether3 | 7.870 | 42.873 | 1226 | 857 |
| access-switch | ether4 | 7.870 | 42.873 | 1374 | 1381 |
| access-switch | lo | 7.870 | 42.873 | 1 | 1 |
| access-switch | mgmt | 7.870 | 42.873 | 317 | 289 |
| access-switch | uplink | 7.870 | 42.873 | 1452 | 1434 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 42.129 | 45.129 | 27 | 24 |
| switch1 | ether2 | 42.129 | 45.129 | 8 | 8 |
| switch1 | ether3 | 42.129 | 45.129 | 87 | 31 |
| switch1 | ether4 | 42.129 | 45.129 | 31 | 87 |
| switch1 | access-switch | 42.129 | 45.129 | 87 | 31 |
| switch1 | host2 | 42.129 | 45.129 | 31 | 87 |
| switch1 | mgmt | 42.129 | 45.129 | 27 | 24 |
| switch2 | ether1 | 42.872 | 45.873 | 24 | 22 |
| switch2 | ether2 | 42.872 | 45.873 | 8 | 13 |
| switch2 | ether3 | 42.872 | 45.873 | 33 | 91 |
| switch2 | ether4 | 42.872 | 45.873 | 91 | 33 |
| switch2 | access-switch | 42.872 | 45.873 | 33 | 91 |
| switch2 | host2 | 42.872 | 45.873 | 91 | 33 |
| switch2 | mgmt | 42.872 | 45.873 | 24 | 22 |
| access-switch | ether1 | 42.873 | 45.873 | 28 | 19 |
| access-switch | ether2 | 42.873 | 45.873 | 32 | 95 |
| access-switch | ether3 | 42.873 | 45.873 | 91 | 33 |
| access-switch | ether4 | 42.873 | 45.873 | 121 | 117 |
| access-switch | mgmt | 42.873 | 45.873 | 28 | 19 |
| access-switch | uplink | 42.873 | 45.873 | 123 | 128 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 461 samples, 0 unreachable, longest interval 0.118675 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.030 | 4.073 | 121 | 47 |
| host2 | eth2 | -0.030 | 4.073 | 43 | 124 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 4.073 | 8.077 | 120 | 43 |
| host2 | eth2 | 4.073 | 8.077 | 43 | 121 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 8.077 | 42.977 | 555 | 204 |
| host2 | eth2 | 8.077 | 42.977 | 842 | 1197 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 42.977 | 45.979 | 89 | 37 |
| host2 | eth2 | 42.977 | 45.979 | 33 | 91 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.017 | test | primary-reboot-cables-down started in lab medium-mlag |
| -0.500 | state | lab state before the test, try 1: pass |
| -0.465 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.423 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.375 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.371 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.132 | state | check before the steps: pass |
| -0.132 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.132 | state | All three switches run with spanning tree off. pass |
| -0.132 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.132 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.131 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.131 | state | watching host bonds on host2 |
| -0.131 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.131 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.131 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.130 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f7:61:03 |
| -0.130 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f7:61:03 |
| -0.115 | capture | started at access-switch:eth1 |
| -0.115 | capture | started at access-switch:eth2 |
| -0.115 | capture | started at host1:eth1 |
| -0.064 | capture | started at host1:via-switch1 |
| -0.064 | capture | started at host1:via-switch2 |
| -0.064 | capture | started at host2:bond0 |
| -0.064 | capture | started at host2:eth1 |
| -0.064 | capture | started at host2:eth2 |
| -0.064 | capture | started at switch1:eth1 |
| -0.064 | capture | started at switch2:eth1 |
| -0.010 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.004 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.085 | quiet window | clean |
| 4.085 | step | Baseline |
| 8.085 | step | Reboot switch1 with its cables down |
| 8.185 | reboot | dispatching the reboot to switch1 |
| 8.220 | reboot | switch1 command returned: accepted |
| 8.222 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.222 | switch2 log | bridge,warning "bridge" peer link down |
| 8.223 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.223 | switch1 log | bridge,warning "bridge" peer link down |
| 8.419 | host1-via-switch1-to-host2 | 10 pings lost at one ping every 100 ms, traffic stopped for 0.936 to 1.144 s, request absent at destination; lost requests seen at access-switch:eth1 10 of 10, access-switch:eth2 0 of 10, host2:eth1 0 of 10, host2:eth2 0 of 10, switch1:eth1 0 of 10, switch2:eth1 0 of 10 |
| 8.419 | host1-to-host2 | 9 pings lost at one ping every 100 ms, traffic stopped for 0.832 to 1.04 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 9, access-switch:eth2 9 of 9, host2:eth1 0 of 9, host2:eth2 9 of 9, switch1:eth1 0 of 9, switch2:eth1 0 of 9; lost replies seen at access-switch:eth1 0 of 9, access-switch:eth2 0 of 9, host2:eth1 9 of 9, host2:eth2 0 of 9, switch1:eth1 0 of 9, switch2:eth1 0 of 9 |
| 8.419 | host2-to-host1 | 9 pings lost at one ping every 100 ms, traffic stopped for 0.832 to 1.04 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 9, access-switch:eth2 0 of 9, host2:eth1 9 of 9, host2:eth2 0 of 9, switch1:eth1 0 of 9, switch2:eth1 0 of 9 |
| 8.870 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.870 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 9.253 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 9.347 | cable | switch1:eth3 set down |
| 9.350 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 3 ms |
| 9.357 | cable | switch1:eth1 set down |
| 9.357 | cable | switch1:eth1 down at both ends |
| 9.359 | cable | switch1:eth2 set down |
| 9.359 | cable | switch1:eth2 down at both ends |
| 9.378 | host2 eth1 | carrier yes → no; between 9.277 and 9.432 s |
| 9.556 | switch2 log | interface,info ether2 link down |
| 9.578 | host2 eth1 | eligible yes → no; between 9.478 and 9.627 s |
| 10.255 | access-switch log | interface,info ether2 link down |
| 14.875 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.430 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 15.430 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 15.431 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 15.470 | cable | switch1:eth3 set up |
| 15.474 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 5 ms |
| 15.477 | cable | switch1:eth2 set up |
| 15.478 | cable | switch1:eth2 up at both ends |
| 15.480 | cable | switch1:eth1 set up |
| 15.480 | cable | switch1:eth1 up at both ends |
| 15.483 | host2 eth1 | carrier no → yes; between 15.382 and 15.537 s |
| 15.559 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.583 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:f7:61:03 → 00:00:00:00:00:00; between 15.483 and 15.637 s |
| 16.255 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 21.270 | recovery | full lab state after reboot of switch1: fail |
| 21.431 | switch1 log | bridge,warning "bridge" peer link down |
| 23.225 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:f7:61:03; between 23.124 and 23.290 s |
| 23.233 | switch1 log | interface,info access-switch link up |
| 23.240 | switch1 log | interface,info host2 link up |
| 23.430 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.430 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 23.871 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.127 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.580 | host1-via-switch1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 25.927 | host2 eth1 | eligible no → yes; between 25.827 and 25.974 s |
| 26.999 | recovery | full lab state after reboot of switch1: pass |
| 43.000 | step | Reboot recovery |
| 46.000 | state | MLAG-state sampling stopped |
| 46.034 | state | host-bond sampling stopped |
| 46.034 | steps | last step ended |
| 46.869 | state | check after the steps: pass |
| 46.869 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 46.869 | state | All three switches run with spanning tree off. pass |
| 46.869 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 46.869 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 46.870 | streams | measurement ended; captures wait for final replies |
| 47.386 | stopped | captures and streams stopped |
| 47.415 | access-switch log | script,info networka primary-reboot-cables-down end |
| 47.458 | switch1 log | script,info networka primary-reboot-cables-down end |
| 47.486 | switch2 log | script,info networka primary-reboot-cables-down end |
| 47.489 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
