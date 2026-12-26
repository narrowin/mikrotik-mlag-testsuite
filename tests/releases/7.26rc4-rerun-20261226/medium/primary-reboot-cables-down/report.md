# PASS — primary-reboot-cables-down

Reboot switch1 in its checked MLAG primary role with its cables following the switch as the ports of a switch on hardware do: up while RouterOS shuts down, down when the guest resets, and each back when the booted RouterOS starts that port. Measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 2 at one ping every 100 ms | 0.10403 to 0.312006 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 2 at one ping every 100 ms | 0.103028 to 0.312007 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 2 at one ping every 100 ms | 0.104021 to 0.312035 s | pass |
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

- Uptime before dispatch was 47 s. The switch reported 8 s at +11.8643 s.
- QEMU reported the switch's reset at +0.29588 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.370085 s.
- The switch started its port behind switch1:eth1 at +6.76918 s, and that cable was up at both ends by +6.82992 s.
- The switch started its port behind switch1:eth2 at +6.77012 s, and that cable was up at both ends by +6.8291 s.
- The switch started its port behind switch1:eth3 at +6.77753 s, and that cable was up at both ends by +6.81815 s.
- Full lab state was pass at +18.314 s, against a 60 s limit.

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

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 183 frames (89 from 52:54:00:56:ee:01, 94 from 52:54:00:a0:f0:01), most in 10 s: 63, from 23.0651 s (Reboot switch1 with its cables down), most in 1 s: 27 · pass.
- switch2:eth1 · 183 frames (89 from 52:54:00:56:ee:01, 94 from 52:54:00:a0:f0:01), most in 10 s: 63, from 23.0651 s (Reboot switch1 with its cables down), most in 1 s: 27 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 40 samples, 2 unreachable, longest interval 5.00503 s.
- switch2 · 46 samples, 0 unreachable, longest interval 1.00026 s.
- access-switch · 46 samples, 0 unreachable, longest interval 1.00025 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.864 s; first unreachable sample: switch1 at 8.864 s; traffic back: host1-to-host2 at 8.615 s, host2-to-host1 at 8.615 s, host1-via-switch1-to-host2 at 8.607 s, host1-via-switch2-to-host2 no outage; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.137 | 3.863 | 109 | 81 |
| switch1 | ether2 | -0.137 | 3.863 | 12 | 14 |
| switch1 | ether3 | -0.137 | 3.863 | 90 | 34 |
| switch1 | ether4 | -0.137 | 3.863 | 34 | 90 |
| switch1 | access-switch | -0.137 | 3.863 | 90 | 34 |
| switch1 | host2 | -0.137 | 3.863 | 34 | 90 |
| switch1 | mgmt | -0.137 | 3.863 | 108 | 80 |
| switch2 | ether1 | -0.137 | 3.864 | 112 | 85 |
| switch2 | ether2 | -0.137 | 3.864 | 19 | 19 |
| switch2 | ether3 | -0.137 | 3.864 | 45 | 122 |
| switch2 | ether4 | -0.137 | 3.864 | 121 | 47 |
| switch2 | access-switch | -0.137 | 3.864 | 45 | 122 |
| switch2 | host2 | -0.137 | 3.864 | 121 | 47 |
| switch2 | mgmt | -0.137 | 3.864 | 112 | 85 |
| access-switch | ether1 | -0.136 | 3.864 | 111 | 87 |
| access-switch | ether2 | -0.136 | 3.864 | 44 | 119 |
| access-switch | ether3 | -0.136 | 3.864 | 120 | 43 |
| access-switch | ether4 | -0.136 | 3.864 | 152 | 153 |
| access-switch | mgmt | -0.136 | 3.864 | 110 | 86 |
| access-switch | uplink | -0.136 | 3.864 | 164 | 162 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.863 | 7.864 | 31 | 30 |
| switch1 | ether2 | 3.863 | 7.864 | 15 | 14 |
| switch1 | ether3 | 3.863 | 7.864 | 120 | 49 |
| switch1 | ether4 | 3.863 | 7.864 | 47 | 121 |
| switch1 | access-switch | 3.863 | 7.864 | 120 | 49 |
| switch1 | host2 | 3.863 | 7.864 | 47 | 121 |
| switch1 | mgmt | 3.863 | 7.864 | 31 | 30 |
| switch2 | ether1 | 3.864 | 7.864 | 32 | 27 |
| switch2 | ether2 | 3.864 | 7.864 | 14 | 14 |
| switch2 | ether3 | 3.864 | 7.864 | 43 | 123 |
| switch2 | ether4 | 3.864 | 7.864 | 123 | 43 |
| switch2 | access-switch | 3.864 | 7.864 | 43 | 123 |
| switch2 | host2 | 3.864 | 7.864 | 123 | 43 |
| switch2 | mgmt | 3.864 | 7.864 | 32 | 27 |
| access-switch | ether1 | 3.864 | 7.865 | 32 | 29 |
| access-switch | ether2 | 3.864 | 7.865 | 47 | 118 |
| access-switch | ether3 | 3.864 | 7.865 | 123 | 43 |
| access-switch | ether4 | 3.864 | 7.865 | 158 | 153 |
| access-switch | lo | 3.864 | 7.865 | 1 | 1 |
| access-switch | mgmt | 3.864 | 7.865 | 34 | 31 |
| access-switch | uplink | 3.864 | 7.865 | 170 | 161 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.864 | 42.173 | 340 | 277 |
| switch1 | ether2 | 7.864 | 42.173 | 69 | 68 |
| switch1 | ether3 | 7.864 | 42.173 | 494 | 187 |
| switch1 | ether4 | 7.864 | 42.173 | 182 | 490 |
| switch1 | access-switch | 7.864 | 42.173 | 494 | 187 |
| switch1 | bridge | 7.864 | 42.173 | 8 | 0 |
| switch1 | host2 | 7.864 | 42.173 | 182 | 490 |
| switch1 | lo | 7.864 | 42.173 | 1 | 1 |
| switch1 | mgmt | 7.864 | 42.173 | 310 | 252 |
| switch2 | ether1 | 7.864 | 41.867 | 310 | 270 |
| switch2 | ether2 | 7.864 | 41.867 | 74 | 78 |
| switch2 | ether3 | 7.864 | 41.867 | 866 | 1187 |
| switch2 | ether4 | 7.864 | 41.867 | 1192 | 861 |
| switch2 | access-switch | 7.864 | 41.867 | 866 | 1187 |
| switch2 | bridge | 7.864 | 41.867 | 4 | 0 |
| switch2 | host2 | 7.864 | 41.867 | 1192 | 861 |
| switch2 | lo | 7.864 | 41.867 | 1 | 1 |
| switch2 | mgmt | 7.864 | 41.867 | 311 | 269 |
| access-switch | ether1 | 7.865 | 41.868 | 297 | 273 |
| access-switch | ether2 | 7.865 | 41.868 | 194 | 511 |
| access-switch | ether3 | 7.865 | 41.868 | 1187 | 866 |
| access-switch | ether4 | 7.865 | 41.868 | 1320 | 1313 |
| access-switch | lo | 7.865 | 41.868 | 1 | 1 |
| access-switch | mgmt | 7.865 | 41.868 | 299 | 272 |
| access-switch | uplink | 7.865 | 41.868 | 1381 | 1377 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 42.173 | 45.173 | 29 | 23 |
| switch1 | ether2 | 42.173 | 45.173 | 8 | 8 |
| switch1 | ether3 | 42.173 | 45.173 | 89 | 32 |
| switch1 | ether4 | 42.173 | 45.173 | 31 | 90 |
| switch1 | access-switch | 42.173 | 45.173 | 89 | 32 |
| switch1 | host2 | 42.173 | 45.173 | 31 | 90 |
| switch1 | mgmt | 42.173 | 45.173 | 29 | 23 |
| switch2 | ether1 | 41.867 | 44.868 | 24 | 22 |
| switch2 | ether2 | 41.867 | 44.868 | 8 | 8 |
| switch2 | ether3 | 41.867 | 44.868 | 32 | 90 |
| switch2 | ether4 | 41.867 | 44.868 | 90 | 32 |
| switch2 | access-switch | 41.867 | 44.868 | 32 | 90 |
| switch2 | host2 | 41.867 | 44.868 | 90 | 32 |
| switch2 | mgmt | 41.867 | 44.868 | 24 | 22 |
| access-switch | ether1 | 41.868 | 44.868 | 29 | 21 |
| access-switch | ether2 | 41.868 | 44.868 | 32 | 90 |
| access-switch | ether3 | 41.868 | 44.868 | 90 | 32 |
| access-switch | ether4 | 41.868 | 44.868 | 116 | 116 |
| access-switch | mgmt | 41.868 | 44.868 | 29 | 21 |
| access-switch | uplink | 41.868 | 44.868 | 122 | 122 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 457 samples, 0 unreachable, longest interval 0.127664 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.035 | 4.169 | 124 | 45 |
| host2 | eth2 | -0.035 | 4.169 | 44 | 124 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 4.169 | 8.173 | 120 | 46 |
| host2 | eth2 | 4.169 | 8.173 | 44 | 125 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 8.173 | 42.587 | 520 | 196 |
| host2 | eth2 | 8.173 | 42.587 | 866 | 1205 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 42.587 | 45.589 | 90 | 37 |
| host2 | eth2 | 42.587 | 45.589 | 33 | 91 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.4581 to 47.0458 s, switch1 -0.419113 to 47.0936 s, switch2 -0.38368 to 47.1366 s | must\_not heartbeat timeout | pass | not logged |
| Whole test | access-switch -0.4581 to 47.0458 s | must\_not uplink:0  becomes | pass | not logged |
| Whole test | access-switch -0.4581 to 47.0458 s | must\_not uplink:0  discarding | pass | not logged |
| Whole test | switch2 -0.38368 to 47.1366 s | must\_not :020000210102 cistEpc: | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.027 | test | primary-reboot-cables-down started in lab medium-mlag |
| -0.483 | state | lab state before the test, try 1: pass |
| -0.458 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.419 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.384 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.379 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.138 | state | check before the steps: pass |
| -0.138 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.138 | state | All three switches run with spanning tree off. pass |
| -0.138 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.138 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.137 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.137 | state | watching host bonds on host2 |
| -0.137 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.137 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.136 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.135 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a0:f0:03 |
| -0.135 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a0:f0:03 |
| -0.119 | capture | started at access-switch:eth1 |
| -0.118 | capture | started at access-switch:eth2 |
| -0.068 | capture | started at host1:eth1 |
| -0.068 | capture | started at host1:via-switch1 |
| -0.068 | capture | started at host1:via-switch2 |
| -0.068 | capture | started at host2:bond0 |
| -0.068 | capture | started at host2:eth1 |
| -0.068 | capture | started at host2:eth2 |
| -0.068 | capture | started at switch1:eth1 |
| -0.068 | capture | started at switch2:eth1 |
| -0.013 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.009 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.183 | quiet window | clean |
| 4.183 | step | Baseline |
| 8.183 | step | Reboot switch1 with its cables down |
| 8.295 | reboot | dispatching the reboot to switch1 |
| 8.333 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.333 | switch2 log | bridge,warning "bridge" peer link down |
| 8.335 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.335 | switch1 log | bridge,warning "bridge" peer link down |
| 8.341 | reboot | switch1 command returned: accepted |
| 8.503 | host1-via-switch1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination; lost requests seen at access-switch:eth1 2 of 2, access-switch:eth2 0 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.511 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 2 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2; lost replies seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.512 | host2-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.591 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.650 | cable | switch1:eth3 set down |
| 8.656 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 6 ms |
| 8.662 | cable | switch1:eth1 set down |
| 8.662 | cable | switch1:eth1 down at both ends |
| 8.665 | cable | switch1:eth2 set down |
| 8.665 | cable | switch1:eth2 down at both ends |
| 8.674 | host2 eth1 | carrier yes → no; between 8.573 and 8.728 s |
| 8.851 | access-switch log | interface,info ether2 link down |
| 8.864 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.864 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.874 | host2 eth1 | eligible yes → no; between 8.773 and 8.929 s |
| 9.270 | switch2 log | interface,info ether2 link down |
| 14.869 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.064 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 15.065 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 15.072 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 15.079 | host2 eth1 | carrier no → yes; between 14.979 and 15.139 s |
| 15.108 | cable | switch1:eth3 set up |
| 15.113 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 4 ms |
| 15.124 | cable | switch1:eth2 set up |
| 15.124 | cable | switch1:eth2 up at both ends |
| 15.124 | cable | switch1:eth1 set up |
| 15.125 | cable | switch1:eth1 up at both ends |
| 15.263 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.280 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:a0:f0:03 → 00:00:00:00:00:00; between 15.179 and 15.344 s |
| 15.862 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 20.878 | recovery | full lab state after reboot of switch1: fail |
| 21.063 | switch1 log | bridge,warning "bridge" peer link down |
| 23.348 | switch1 log | interface,info access-switch link up |
| 23.354 | switch1 log | interface,info host2 link up |
| 23.533 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:a0:f0:03; between 23.433 and 23.588 s |
| 23.633 | host2 eth1 | aggregator 2 → 1; between 23.533 and 23.688 s |
| 23.866 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.069 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 24.069 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 24.171 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.935 | host2 eth1 | eligible no → yes; between 25.835 and 25.984 s |
| 26.609 | recovery | full lab state after reboot of switch1: pass |
| 42.609 | step | Reboot recovery |
| 45.610 | state | MLAG-state sampling stopped |
| 45.654 | state | host-bond sampling stopped |
| 45.654 | steps | last step ended |
| 46.495 | state | check after the steps: pass |
| 46.495 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 46.495 | state | All three switches run with spanning tree off. pass |
| 46.495 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 46.495 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 46.495 | streams | measurement ended; captures wait for final replies |
| 47.011 | stopped | captures and streams stopped |
| 47.046 | access-switch log | script,info networka primary-reboot-cables-down end |
| 47.094 | switch1 log | script,info networka primary-reboot-cables-down end |
| 47.137 | switch2 log | script,info networka primary-reboot-cables-down end |
| 47.140 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
