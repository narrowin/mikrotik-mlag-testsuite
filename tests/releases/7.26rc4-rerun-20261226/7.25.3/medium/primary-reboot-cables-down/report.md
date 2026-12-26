# PASS — primary-reboot-cables-down

Reboot switch1 in its checked MLAG primary role with its cables following the switch as the ports of a switch on hardware do: up while RouterOS shuts down, down when the guest resets, and each back when the booted RouterOS starts that port. Measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 2 at one ping every 100 ms | 0.107893 to 0.312986 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 3 at one ping every 100 ms | 0.104038 to 0.312007 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 3 at one ping every 100 ms | 0.103397 to 0.312035 s | pass |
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

- Uptime before dispatch was 56 s. The switch reported 9 s at +11.8536 s.
- QEMU reported the switch's reset at +0.311045 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.382322 s.
- The switch started its port behind switch1:eth1 at +6.75153 s, and that cable was up at both ends by +6.80684 s.
- The switch started its port behind switch1:eth2 at +6.7522 s, and that cable was up at both ends by +6.80888 s.
- The switch started its port behind switch1:eth3 at +6.75846 s, and that cable was up at both ends by +6.80246 s.
- Full lab state was pass at +12.5663 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at access-switch:eth1 · 39 of 39 delivered pings.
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
- switch1:eth1 · 183 frames (92 from 52:54:00:b5:99:01, 91 from 52:54:00:bc:0a:01), most in 10 s: 70, from 16.0617 s (Reboot switch1 with its cables down), most in 1 s: 27 · pass.
- switch2:eth1 · 183 frames (92 from 52:54:00:b5:99:01, 91 from 52:54:00:bc:0a:01), most in 10 s: 70, from 16.0617 s (Reboot switch1 with its cables down), most in 1 s: 27 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 35 samples, 2 unreachable, longest interval 5.00491 s.
- switch2 · 40 samples, 0 unreachable, longest interval 1.0002 s.
- access-switch · 40 samples, 0 unreachable, longest interval 1.00045 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: access-switch None at 8.865 s; first unreachable sample: switch1 at 8.864 s; traffic back: host1-to-host2 at 8.583 s, host2-to-host1 at 8.623 s, host1-via-switch1-to-host2 at 8.632 s, host1-via-switch2-to-host2 no outage; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: no (switch2 connected, switch1 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.137 | 3.864 | 137 | 97 |
| switch1 | ether2 | -0.137 | 3.864 | 16 | 16 |
| switch1 | ether3 | -0.137 | 3.864 | 120 | 45 |
| switch1 | ether4 | -0.137 | 3.864 | 44 | 121 |
| switch1 | access-switch | -0.137 | 3.864 | 120 | 45 |
| switch1 | host2 | -0.137 | 3.864 | 44 | 121 |
| switch1 | mgmt | -0.137 | 3.864 | 137 | 97 |
| switch2 | ether1 | -0.137 | 3.863 | 139 | 96 |
| switch2 | ether2 | -0.137 | 3.863 | 16 | 16 |
| switch2 | ether3 | -0.137 | 3.863 | 44 | 121 |
| switch2 | ether4 | -0.137 | 3.863 | 120 | 45 |
| switch2 | access-switch | -0.137 | 3.863 | 44 | 121 |
| switch2 | host2 | -0.137 | 3.863 | 120 | 45 |
| switch2 | mgmt | -0.137 | 3.863 | 138 | 95 |
| access-switch | ether1 | -0.137 | 3.864 | 141 | 108 |
| access-switch | ether2 | -0.137 | 3.864 | 74 | 195 |
| access-switch | ether3 | -0.137 | 3.864 | 194 | 73 |
| access-switch | ether4 | -0.137 | 3.864 | 243 | 243 |
| access-switch | mgmt | -0.137 | 3.864 | 140 | 107 |
| access-switch | uplink | -0.137 | 3.864 | 268 | 268 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.864 | 7.864 | 33 | 32 |
| switch1 | ether2 | 3.864 | 7.864 | 10 | 13 |
| switch1 | ether3 | 3.864 | 7.864 | 119 | 42 |
| switch1 | ether4 | 3.864 | 7.864 | 42 | 119 |
| switch1 | access-switch | 3.864 | 7.864 | 119 | 42 |
| switch1 | host2 | 3.864 | 7.864 | 42 | 119 |
| switch1 | mgmt | 3.864 | 7.864 | 32 | 30 |
| switch2 | ether1 | 3.863 | 7.864 | 32 | 28 |
| switch2 | ether2 | 3.863 | 7.864 | 13 | 10 |
| switch2 | ether3 | 3.863 | 7.864 | 45 | 118 |
| switch2 | ether4 | 3.863 | 7.864 | 122 | 42 |
| switch2 | access-switch | 3.863 | 7.864 | 45 | 118 |
| switch2 | host2 | 3.863 | 7.864 | 122 | 42 |
| switch2 | mgmt | 3.863 | 7.864 | 33 | 30 |
| access-switch | ether1 | 3.864 | 7.864 | 31 | 29 |
| access-switch | ether2 | 3.864 | 7.864 | 42 | 120 |
| access-switch | ether3 | 3.864 | 7.864 | 120 | 45 |
| access-switch | ether4 | 3.864 | 7.864 | 157 | 155 |
| access-switch | mgmt | 3.864 | 7.864 | 31 | 29 |
| access-switch | uplink | 3.864 | 7.864 | 162 | 165 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.864 | 36.147 | 282 | 228 |
| switch1 | ether2 | 7.864 | 36.147 | 65 | 64 |
| switch1 | ether3 | 7.864 | 36.147 | 506 | 184 |
| switch1 | ether4 | 7.864 | 36.147 | 184 | 501 |
| switch1 | access-switch | 7.864 | 36.147 | 506 | 185 |
| switch1 | bridge | 7.864 | 36.147 | 7 | 0 |
| switch1 | host2 | 7.864 | 36.147 | 184 | 502 |
| switch1 | mgmt | 7.864 | 36.147 | 253 | 208 |
| switch2 | ether1 | 7.864 | 35.866 | 246 | 218 |
| switch2 | ether2 | 7.864 | 35.866 | 64 | 68 |
| switch2 | ether3 | 7.864 | 35.866 | 587 | 935 |
| switch2 | ether4 | 7.864 | 35.866 | 933 | 587 |
| switch2 | access-switch | 7.864 | 35.866 | 587 | 935 |
| switch2 | bridge | 7.864 | 35.866 | 4 | 0 |
| switch2 | host2 | 7.864 | 35.866 | 933 | 587 |
| switch2 | mgmt | 7.864 | 35.866 | 246 | 215 |
| access-switch | ether1 | 7.864 | 35.867 | 246 | 222 |
| access-switch | ether2 | 7.864 | 35.867 | 200 | 547 |
| access-switch | ether3 | 7.864 | 35.867 | 935 | 587 |
| access-switch | ether4 | 7.864 | 35.867 | 1080 | 1081 |
| access-switch | mgmt | 7.864 | 35.867 | 247 | 221 |
| access-switch | uplink | 7.864 | 35.867 | 1135 | 1134 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 36.147 | 39.148 | 23 | 23 |
| switch1 | ether2 | 36.147 | 39.148 | 8 | 11 |
| switch1 | ether3 | 36.147 | 39.148 | 90 | 31 |
| switch1 | ether4 | 36.147 | 39.148 | 32 | 90 |
| switch1 | access-switch | 36.147 | 39.148 | 90 | 31 |
| switch1 | host2 | 36.147 | 39.148 | 32 | 90 |
| switch1 | mgmt | 36.147 | 39.148 | 23 | 23 |
| switch2 | ether1 | 35.866 | 38.867 | 24 | 23 |
| switch2 | ether2 | 35.866 | 38.867 | 11 | 8 |
| switch2 | ether3 | 35.866 | 38.867 | 34 | 90 |
| switch2 | ether4 | 35.866 | 38.867 | 93 | 32 |
| switch2 | access-switch | 35.866 | 38.867 | 34 | 90 |
| switch2 | host2 | 35.866 | 38.867 | 93 | 32 |
| switch2 | mgmt | 35.866 | 38.867 | 25 | 25 |
| access-switch | ether1 | 35.867 | 38.868 | 24 | 23 |
| access-switch | ether2 | 35.867 | 38.868 | 32 | 90 |
| access-switch | ether3 | 35.867 | 38.868 | 90 | 35 |
| access-switch | ether4 | 35.867 | 38.868 | 118 | 116 |
| access-switch | mgmt | 35.867 | 38.868 | 24 | 23 |
| access-switch | uplink | 35.867 | 38.868 | 122 | 125 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 400 samples, 0 unreachable, longest interval 0.113162 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.035 | 4.169 | 124 | 43 |
| host2 | eth2 | -0.035 | 4.169 | 44 | 123 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 4.169 | 8.174 | 121 | 43 |
| host2 | eth2 | 4.169 | 8.174 | 43 | 124 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 8.174 | 36.816 | 563 | 206 |
| host2 | eth2 | 8.174 | 36.816 | 593 | 956 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 36.816 | 39.819 | 91 | 32 |
| host2 | eth2 | 36.816 | 39.819 | 32 | 91 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.446502 to 41.2471 s, switch1 -0.407946 to 41.2842 s, switch2 -0.37186 to 41.3191 s | must\_not heartbeat timeout | pass | not logged |
| Whole test | access-switch -0.446502 to 41.2471 s | must\_not uplink:0  becomes | pass | not logged |
| Whole test | access-switch -0.446502 to 41.2471 s | must\_not uplink:0  discarding | pass | not logged |
| Whole test | switch2 -0.37186 to 41.3191 s | must\_not :020000210102 cistEpc: | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.002 | test | primary-reboot-cables-down started in lab medium-mlag |
| -0.478 | state | lab state before the test, try 1: pass |
| -0.447 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.408 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.372 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.369 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.138 | state | check before the steps: pass |
| -0.138 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.138 | state | All three switches run with spanning tree off. pass |
| -0.138 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.138 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.138 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.138 | state | watching host bonds on host2 |
| -0.137 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.137 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.137 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.135 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:bc:0a:03 |
| -0.135 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:bc:0a:03 |
| -0.116 | capture | started at access-switch:eth1 |
| -0.116 | capture | started at access-switch:eth2 |
| -0.116 | capture | started at host1:via-switch2 |
| -0.065 | capture | started at host1:eth1 |
| -0.065 | capture | started at host1:via-switch1 |
| -0.065 | capture | started at host2:bond0 |
| -0.065 | capture | started at host2:eth1 |
| -0.065 | capture | started at host2:eth2 |
| -0.065 | capture | started at switch1:eth1 |
| -0.065 | capture | started at switch2:eth1 |
| -0.011 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.008 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.177 | quiet window | clean |
| 4.177 | step | Baseline |
| 8.177 | step | Reboot switch1 with its cables down |
| 8.285 | reboot | dispatching the reboot to switch1 |
| 8.330 | reboot | switch1 command returned: accepted |
| 8.475 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.108 to 0.313 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 2 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2; lost replies seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.519 | host2-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.528 | host1-via-switch1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, request absent at destination; lost requests seen at access-switch:eth1 2 of 2, access-switch:eth2 0 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.596 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.657 | cable | switch1:eth3 set down |
| 8.660 | cable | switch1:eth1 set down |
| 8.660 | cable | switch1:eth1 down at both ends |
| 8.661 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 4 ms |
| 8.667 | cable | switch1:eth2 set down |
| 8.667 | cable | switch1:eth2 down at both ends |
| 8.674 | host2 eth1 | carrier yes → no, eligible yes → no; between 8.574 and 8.729 s |
| 8.864 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 9.059 | switch2 log | interface,info ether2 link down |
| 9.063 | switch2 log | bridge,warning "bridge" peer link down |
| 9.092 | access-switch log | interface,info ether2 link down |
| 9.864 | switch2 MLAG | mlag-state peer port not running, mlag-active-role — |
| 14.869 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 15.036 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 15.037 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 15.043 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 15.081 | host2 eth1 | carrier no → yes; between 14.980 and 15.139 s |
| 15.082 | cable | switch1:eth3 set up |
| 15.087 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 4 ms |
| 15.091 | cable | switch1:eth1 set up |
| 15.091 | cable | switch1:eth1 up at both ends |
| 15.093 | cable | switch1:eth2 set up |
| 15.093 | cable | switch1:eth2 up at both ends |
| 15.181 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:bc:0a:03 → 00:00:00:00:00:00; between 15.080 and 15.236 s |
| 16.059 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 16.091 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 16.282 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:bc:0a:03; between 16.181 and 16.336 s |
| 16.865 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 17.032 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 17.032 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 18.584 | host2 eth1 | eligible no → yes; between 18.484 and 18.629 s |
| 18.607 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 18.614 | host1-via-switch1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.211 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1; lost replies seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 20.851 | recovery | full lab state after reboot of switch1: pass |
| 36.851 | step | Reboot recovery |
| 39.852 | state | MLAG-state sampling stopped |
| 39.884 | state | host-bond sampling stopped |
| 39.884 | steps | last step ended |
| 40.711 | state | check after the steps: pass |
| 40.711 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 40.711 | state | All three switches run with spanning tree off. pass |
| 40.711 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 40.711 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 40.711 | streams | measurement ended; captures wait for final replies |
| 41.224 | stopped | captures and streams stopped |
| 41.247 | access-switch log | script,info networka primary-reboot-cables-down end |
| 41.284 | switch1 log | script,info networka primary-reboot-cables-down end |
| 41.319 | switch2 log | script,info networka primary-reboot-cables-down end |
| 41.325 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
