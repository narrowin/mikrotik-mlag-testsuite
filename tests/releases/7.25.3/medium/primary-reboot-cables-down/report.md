# PASS — primary-reboot-cables-down

Reboot switch1 in its checked MLAG primary role with its cables following the switch as the ports of a switch on hardware do: up while RouterOS shuts down, down when the guest resets, and each back when the booted RouterOS starts that port. Measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 2 at one ping every 100 ms | 0.105001 to 0.312001 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 2 at one ping every 100 ms | 0.105194 to 0.312 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 2 at one ping every 100 ms | 0.104002 to 0.312005 s | pass |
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

- Uptime before dispatch was 54 s. The switch reported 9 s at +12.5724 s.
- QEMU reported the switch's reset at +0.294056 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.366014 s.
- The switch started its port behind switch1:eth1 at +7.49266 s, and that cable was up at both ends by +7.5258 s.
- The switch started its port behind switch1:eth2 at +7.49318 s, and that cable was up at both ends by +7.52126 s.
- The switch started its port behind switch1:eth3 at +7.50085 s, and that cable was up at both ends by +7.527 s.
- Full lab state was pass at +13.2866 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at access-switch:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at host2:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at access-switch:eth1 · 39 of 39 delivered pings.
- host2-to-host1 replies at access-switch:eth2 · 39 of 39 delivered pings.
- host2-to-host1 replies at host2:eth2 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 requests at access-switch:eth1 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 requests at host2:eth1 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 replies at access-switch:eth1 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 36 samples, 2 unreachable, longest interval 5.00534 s.
- switch2 · 41 samples, 0 unreachable, longest interval 1.00048 s.
- access-switch · 41 samples, 0 unreachable, longest interval 1.00017 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 peer port not running at 8.876 s; first unreachable sample: switch1 at 8.876 s; traffic back: host1-to-host2 at 8.417 s, host2-to-host1 at 8.418 s, host1-via-switch1-to-host2 at 8.424 s, host1-via-switch2-to-host2 no outage; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.125 | 3.875 | 135 | 93 |
| switch1 | ether2 | -0.125 | 3.875 | 10 | 10 |
| switch1 | ether3 | -0.125 | 3.875 | 87 | 32 |
| switch1 | ether4 | -0.125 | 3.875 | 31 | 88 |
| switch1 | access-switch | -0.125 | 3.875 | 87 | 32 |
| switch1 | host2 | -0.125 | 3.875 | 42 | 119 |
| switch1 | mgmt | -0.125 | 3.875 | 140 | 98 |
| switch2 | ether1 | -0.125 | 3.876 | 123 | 88 |
| switch2 | ether2 | -0.125 | 3.876 | 13 | 12 |
| switch2 | ether3 | -0.125 | 3.876 | 43 | 119 |
| switch2 | ether4 | -0.125 | 3.876 | 119 | 43 |
| switch2 | access-switch | -0.125 | 3.876 | 43 | 119 |
| switch2 | host2 | -0.125 | 3.876 | 119 | 43 |
| switch2 | mgmt | -0.125 | 3.876 | 123 | 88 |
| access-switch | ether1 | -0.124 | 3.877 | 138 | 101 |
| access-switch | ether2 | -0.124 | 3.877 | 74 | 195 |
| access-switch | ether3 | -0.124 | 3.877 | 195 | 72 |
| access-switch | ether4 | -0.124 | 3.877 | 246 | 246 |
| access-switch | mgmt | -0.124 | 3.877 | 137 | 100 |
| access-switch | uplink | -0.124 | 3.877 | 269 | 267 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.875 | 7.876 | 31 | 30 |
| switch1 | ether2 | 3.875 | 7.876 | 8 | 8 |
| switch1 | ether3 | 3.875 | 7.876 | 121 | 43 |
| switch1 | ether4 | 3.875 | 7.876 | 43 | 121 |
| switch1 | access-switch | 3.875 | 7.876 | 121 | 43 |
| switch1 | host2 | 3.875 | 7.876 | 32 | 90 |
| switch1 | mgmt | 3.875 | 7.876 | 26 | 25 |
| switch2 | ether1 | 3.876 | 7.876 | 34 | 32 |
| switch2 | ether2 | 3.876 | 7.876 | 8 | 8 |
| switch2 | ether3 | 3.876 | 7.876 | 43 | 118 |
| switch2 | ether4 | 3.876 | 7.876 | 119 | 43 |
| switch2 | access-switch | 3.876 | 7.876 | 43 | 118 |
| switch2 | host2 | 3.876 | 7.876 | 119 | 43 |
| switch2 | mgmt | 3.876 | 7.876 | 33 | 31 |
| access-switch | ether1 | 3.877 | 7.877 | 32 | 31 |
| access-switch | ether2 | 3.877 | 7.877 | 43 | 121 |
| access-switch | ether3 | 3.877 | 7.877 | 121 | 44 |
| access-switch | ether4 | 3.877 | 7.877 | 157 | 157 |
| access-switch | mgmt | 3.877 | 7.877 | 32 | 31 |
| access-switch | uplink | 3.877 | 7.877 | 164 | 165 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.876 | 37.100 | 284 | 229 |
| switch1 | ether2 | 7.876 | 37.100 | 66 | 67 |
| switch1 | ether3 | 7.876 | 37.100 | 530 | 193 |
| switch1 | ether4 | 7.876 | 37.100 | 192 | 526 |
| switch1 | access-switch | 7.876 | 37.100 | 530 | 194 |
| switch1 | bridge | 7.876 | 37.100 | 6 | 0 |
| switch1 | host2 | 7.876 | 37.100 | 192 | 527 |
| switch1 | mgmt | 7.876 | 37.100 | 255 | 209 |
| switch2 | ether1 | 7.876 | 36.879 | 251 | 228 |
| switch2 | ether2 | 7.876 | 36.879 | 67 | 69 |
| switch2 | ether3 | 7.876 | 36.879 | 625 | 975 |
| switch2 | ether4 | 7.876 | 36.879 | 977 | 623 |
| switch2 | access-switch | 7.876 | 36.879 | 625 | 975 |
| switch2 | bridge | 7.876 | 36.879 | 4 | 0 |
| switch2 | host2 | 7.876 | 36.879 | 977 | 623 |
| switch2 | mgmt | 7.876 | 36.879 | 252 | 226 |
| access-switch | ether1 | 7.877 | 36.879 | 246 | 225 |
| access-switch | ether2 | 7.877 | 36.879 | 202 | 551 |
| access-switch | ether3 | 7.877 | 36.879 | 975 | 625 |
| access-switch | ether4 | 7.877 | 36.879 | 1125 | 1122 |
| access-switch | mgmt | 7.877 | 36.879 | 247 | 223 |
| access-switch | uplink | 7.877 | 36.879 | 1177 | 1176 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 37.100 | 40.100 | 23 | 23 |
| switch1 | ether2 | 37.100 | 40.100 | 6 | 6 |
| switch1 | ether3 | 37.100 | 40.100 | 89 | 31 |
| switch1 | ether4 | 37.100 | 40.100 | 31 | 90 |
| switch1 | access-switch | 37.100 | 40.100 | 89 | 31 |
| switch1 | host2 | 37.100 | 40.100 | 31 | 90 |
| switch1 | mgmt | 37.100 | 40.100 | 23 | 23 |
| switch2 | ether1 | 36.879 | 39.879 | 26 | 22 |
| switch2 | ether2 | 36.879 | 39.879 | 6 | 6 |
| switch2 | ether3 | 36.879 | 39.879 | 32 | 89 |
| switch2 | ether4 | 36.879 | 39.879 | 90 | 32 |
| switch2 | access-switch | 36.879 | 39.879 | 32 | 89 |
| switch2 | host2 | 36.879 | 39.879 | 90 | 32 |
| switch2 | mgmt | 36.879 | 39.879 | 26 | 22 |
| access-switch | ether1 | 36.879 | 39.879 | 24 | 24 |
| access-switch | ether2 | 36.879 | 39.879 | 31 | 90 |
| access-switch | ether3 | 36.879 | 39.879 | 88 | 31 |
| access-switch | ether4 | 36.879 | 39.879 | 115 | 115 |
| access-switch | mgmt | 36.879 | 39.879 | 24 | 24 |
| access-switch | uplink | 36.879 | 39.879 | 119 | 121 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 405 samples, 0 unreachable, longest interval 0.129141 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.024 | 3.981 | 118 | 41 |
| host2 | eth2 | -0.024 | 3.981 | 42 | 117 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 3.981 | 7.985 | 121 | 43 |
| host2 | eth2 | 3.981 | 7.985 | 44 | 122 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 7.985 | 37.374 | 558 | 204 |
| host2 | eth2 | 7.985 | 37.374 | 627 | 986 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 37.374 | 40.377 | 90 | 32 |
| host2 | eth2 | 37.374 | 40.377 | 32 | 90 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.267 | test | primary-reboot-cables-down started in lab medium-mlag |
| -0.767 | state | lab state before the test, try 1: pass |
| -0.742 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.708 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.669 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.664 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.126 | state | check before the steps: pass |
| -0.126 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.126 | state | All three switches run with spanning tree off. pass |
| -0.126 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.126 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.125 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.125 | state | watching host bonds on host2 |
| -0.125 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.125 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.124 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:47:e2:03 |
| -0.124 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:47:e2:03 |
| -0.124 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.112 | capture | started at access-switch:eth2 |
| -0.061 | capture | started at access-switch:eth1 |
| -0.061 | capture | started at host1:eth1 |
| -0.061 | capture | started at host1:via-switch1 |
| -0.061 | capture | started at host1:via-switch2 |
| -0.061 | capture | started at host2:bond0 |
| -0.061 | capture | started at host2:eth1 |
| -0.061 | capture | started at host2:eth2 |
| -0.061 | capture | started at switch1:eth1 |
| -0.061 | capture | started at switch2:eth1 |
| -0.009 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.006 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.004 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.012 | quiet window | clean |
| 4.012 | step | Baseline |
| 8.012 | step | Reboot switch1 with its cables down |
| 8.108 | reboot | dispatching the reboot to switch1 |
| 8.152 | reboot | switch1 command returned: accepted |
| 8.312 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.312 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 2 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2; lost replies seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.312 | host2-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.312 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.320 | host1-via-switch1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination; lost requests seen at access-switch:eth1 2 of 2, access-switch:eth2 0 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.385 | host2 eth1 | carrier yes → no; between 8.285 and 8.450 s |
| 8.402 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.472 | cable | switch1:eth3 set down |
| 8.472 | cable | switch1:eth1 set down |
| 8.472 | cable | switch1:eth1 down at both ends |
| 8.473 | cable | switch1:eth2 set down |
| 8.473 | cable | switch1:eth2 down at both ends |
| 8.474 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 2 ms |
| 8.570 | switch2 log | interface,info ether2 link down |
| 8.573 | switch2 log | bridge,warning "bridge" peer link down |
| 8.585 | host2 eth1 | eligible yes → no; between 8.485 and 8.650 s |
| 8.785 | host2 eth2 | partner system 52:54:00:47:e2:03 → 52:54:00:78:80:03; between 8.685 and 8.834 s |
| 8.876 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.876 | switch2 MLAG | mlag-state peer port not running, mlag-active-role — |
| 8.886 | host2 eth2 | aggregator 1 → 2; between 8.785 and 8.940 s |
| 9.251 | access-switch log | interface,info ether2 link down |
| 14.881 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 15.591 | host2 eth1 | carrier no → yes; between 15.491 and 15.638 s |
| 15.600 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 15.601 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 15.608 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 15.629 | cable | switch1:eth2 set up |
| 15.629 | cable | switch1:eth2 up at both ends |
| 15.632 | cable | switch1:eth3 set up |
| 15.633 | cable | switch1:eth1 set up |
| 15.633 | cable | switch1:eth1 up at both ends |
| 15.635 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 2 ms |
| 15.691 | host2 eth1 | partner system 52:54:00:47:e2:03 → 00:00:00:00:00:00; between 15.591 and 15.745 s |
| 16.252 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 16.611 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 16.692 | host2 eth2 | partner system 52:54:00:78:80:03 → 52:54:00:47:e2:03; between 16.592 and 16.742 s |
| 16.792 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:47:e2:03; between 16.692 and 16.847 s |
| 16.877 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 16.892 | host2 eth1 | aggregator 1 → 2; between 16.792 and 16.957 s |
| 17.621 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 17.621 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 19.195 | host2 eth1 | eligible no → yes; between 19.094 and 19.260 s |
| 21.394 | recovery | full lab state after reboot of switch1: pass |
| 37.395 | step | Reboot recovery |
| 40.395 | state | MLAG-state sampling stopped |
| 40.441 | state | host-bond sampling stopped |
| 40.441 | steps | last step ended |
| 41.585 | state | check after the steps: pass |
| 41.585 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 41.585 | state | All three switches run with spanning tree off. pass |
| 41.585 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 41.585 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 41.586 | streams | measurement ended; captures wait for final replies |
| 42.104 | stopped | captures and streams stopped |
| 42.125 | access-switch log | script,info networka primary-reboot-cables-down end |
| 42.167 | switch1 log | script,info networka primary-reboot-cables-down end |
| 42.193 | switch2 log | script,info networka primary-reboot-cables-down end |
| 42.197 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
