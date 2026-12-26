# PASS — primary-reboot-cables-down

Reboot switch1 in its checked MLAG primary role with its cables following the switch as the ports of a switch on hardware do: up while RouterOS shuts down, down when the guest resets, and each back when the booted RouterOS starts that port. Measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 2 at one ping every 100 ms | 0.104018 to 0.313014 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 4 at one ping every 100 ms | 0.207027 to 0.418827 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 4 at one ping every 100 ms | 0.208255 to 0.416999 s | pass |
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

- Uptime before dispatch was 47 s. The switch reported 8 s at +11.6321 s.
- QEMU reported the switch's reset at +0.294657 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.404331 s.
- The switch started its port behind switch1:eth1 at +6.53311 s, and that cable was up at both ends by +6.57776 s.
- The switch started its port behind switch1:eth2 at +6.53367 s, and that cable was up at both ends by +6.58701 s.
- The switch started its port behind switch1:eth3 at +6.54052 s, and that cable was up at both ends by +6.58176 s.
- Full lab state was pass at +23.8132 s, against a 60 s limit.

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

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 211 frames (108 from 52:54:00:b7:60:01, 103 from 52:54:00:ba:9e:01), most in 10 s: 63, from 22.7893 s (Reboot switch1 with its cables down), most in 1 s: 27 · pass.
- switch2:eth1 · 211 frames (108 from 52:54:00:b7:60:01, 103 from 52:54:00:ba:9e:01), most in 10 s: 63, from 22.7894 s (Reboot switch1 with its cables down), most in 1 s: 27 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 47 samples, 2 unreachable, longest interval 5.00509 s.
- switch2 · 52 samples, 0 unreachable, longest interval 1.00019 s.
- access-switch · 52 samples, 0 unreachable, longest interval 1.00055 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.860 s; first unreachable sample: switch1 at 8.861 s; traffic back: host1-to-host2 at 8.581 s, host2-to-host1 at 8.621 s, host1-via-switch1-to-host2 at 8.629 s, host1-via-switch2-to-host2 no outage; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: no (switch2 connected, switch1 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.140 | 3.860 | 134 | 90 |
| switch1 | ether2 | -0.140 | 3.860 | 19 | 18 |
| switch1 | ether3 | -0.140 | 3.860 | 90 | 34 |
| switch1 | ether4 | -0.140 | 3.860 | 34 | 90 |
| switch1 | access-switch | -0.140 | 3.860 | 90 | 34 |
| switch1 | host2 | -0.140 | 3.860 | 34 | 90 |
| switch1 | mgmt | -0.140 | 3.860 | 134 | 90 |
| switch2 | ether1 | -0.141 | 3.860 | 122 | 89 |
| switch2 | ether2 | -0.141 | 3.860 | 20 | 21 |
| switch2 | ether3 | -0.141 | 3.860 | 45 | 121 |
| switch2 | ether4 | -0.141 | 3.860 | 121 | 45 |
| switch2 | access-switch | -0.141 | 3.860 | 45 | 121 |
| switch2 | host2 | -0.141 | 3.860 | 121 | 45 |
| switch2 | mgmt | -0.141 | 3.860 | 122 | 88 |
| access-switch | ether1 | -0.139 | 3.861 | 106 | 85 |
| access-switch | ether2 | -0.139 | 3.861 | 43 | 120 |
| access-switch | ether3 | -0.139 | 3.861 | 119 | 43 |
| access-switch | ether4 | -0.139 | 3.861 | 152 | 152 |
| access-switch | mgmt | -0.139 | 3.861 | 106 | 85 |
| access-switch | uplink | -0.139 | 3.861 | 162 | 163 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.860 | 7.861 | 31 | 31 |
| switch1 | ether2 | 3.860 | 7.861 | 10 | 10 |
| switch1 | ether3 | 3.860 | 7.861 | 121 | 44 |
| switch1 | ether4 | 3.860 | 7.861 | 43 | 122 |
| switch1 | access-switch | 3.860 | 7.861 | 121 | 44 |
| switch1 | host2 | 3.860 | 7.861 | 43 | 122 |
| switch1 | mgmt | 3.860 | 7.861 | 30 | 30 |
| switch2 | ether1 | 3.860 | 7.860 | 33 | 28 |
| switch2 | ether2 | 3.860 | 7.860 | 14 | 14 |
| switch2 | ether3 | 3.860 | 7.860 | 42 | 124 |
| switch2 | ether4 | 3.860 | 7.860 | 122 | 42 |
| switch2 | access-switch | 3.860 | 7.860 | 42 | 124 |
| switch2 | host2 | 3.860 | 7.860 | 122 | 42 |
| switch2 | mgmt | 3.860 | 7.860 | 32 | 28 |
| access-switch | ether1 | 3.861 | 7.862 | 33 | 32 |
| access-switch | ether2 | 3.861 | 7.862 | 48 | 119 |
| access-switch | ether3 | 3.861 | 7.862 | 124 | 42 |
| access-switch | ether4 | 3.861 | 7.862 | 159 | 154 |
| access-switch | lo | 3.861 | 7.862 | 1 | 1 |
| access-switch | mgmt | 3.861 | 7.862 | 34 | 33 |
| access-switch | uplink | 3.861 | 7.862 | 172 | 161 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.861 | 47.127 | 398 | 340 |
| switch1 | ether2 | 7.861 | 47.127 | 87 | 81 |
| switch1 | ether3 | 7.861 | 47.127 | 647 | 240 |
| switch1 | ether4 | 7.861 | 47.127 | 241 | 640 |
| switch1 | access-switch | 7.861 | 47.127 | 647 | 240 |
| switch1 | bridge | 7.861 | 47.127 | 8 | 0 |
| switch1 | host2 | 7.861 | 47.127 | 241 | 640 |
| switch1 | lo | 7.861 | 47.127 | 2 | 2 |
| switch1 | mgmt | 7.861 | 47.127 | 372 | 320 |
| switch2 | ether1 | 7.860 | 47.864 | 377 | 336 |
| switch2 | ether2 | 7.860 | 47.864 | 86 | 96 |
| switch2 | ether3 | 7.860 | 47.864 | 922 | 1361 |
| switch2 | ether4 | 7.860 | 47.864 | 1367 | 919 |
| switch2 | access-switch | 7.860 | 47.864 | 922 | 1361 |
| switch2 | bridge | 7.860 | 47.864 | 4 | 0 |
| switch2 | host2 | 7.860 | 47.864 | 1367 | 919 |
| switch2 | lo | 7.860 | 47.864 | 1 | 1 |
| switch2 | mgmt | 7.860 | 47.864 | 379 | 336 |
| access-switch | ether1 | 7.862 | 47.866 | 361 | 326 |
| access-switch | ether2 | 7.862 | 47.866 | 260 | 697 |
| access-switch | ether3 | 7.862 | 47.866 | 1361 | 922 |
| access-switch | ether4 | 7.862 | 47.866 | 1551 | 1543 |
| access-switch | lo | 7.862 | 47.866 | 1 | 1 |
| access-switch | mgmt | 7.862 | 47.866 | 363 | 326 |
| access-switch | uplink | 7.862 | 47.866 | 1621 | 1619 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 47.127 | 50.127 | 23 | 23 |
| switch1 | ether2 | 47.127 | 50.127 | 8 | 8 |
| switch1 | ether3 | 47.127 | 50.127 | 90 | 32 |
| switch1 | ether4 | 47.127 | 50.127 | 32 | 90 |
| switch1 | access-switch | 47.127 | 50.127 | 90 | 32 |
| switch1 | host2 | 47.127 | 50.127 | 32 | 90 |
| switch1 | mgmt | 47.127 | 50.127 | 23 | 23 |
| switch2 | ether1 | 47.864 | 50.864 | 25 | 23 |
| switch2 | ether2 | 47.864 | 50.864 | 8 | 8 |
| switch2 | ether3 | 47.864 | 50.864 | 32 | 90 |
| switch2 | ether4 | 47.864 | 50.864 | 90 | 31 |
| switch2 | access-switch | 47.864 | 50.864 | 32 | 90 |
| switch2 | host2 | 47.864 | 50.864 | 90 | 31 |
| switch2 | mgmt | 47.864 | 50.864 | 25 | 23 |
| access-switch | ether1 | 47.866 | 50.866 | 24 | 24 |
| access-switch | ether2 | 47.866 | 50.866 | 32 | 89 |
| access-switch | ether3 | 47.866 | 50.866 | 90 | 32 |
| access-switch | ether4 | 47.866 | 50.866 | 116 | 116 |
| access-switch | mgmt | 47.866 | 50.866 | 24 | 24 |
| access-switch | uplink | 47.866 | 50.866 | 122 | 121 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 511 samples, 0 unreachable, longest interval 0.121523 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.039 | 4.065 | 121 | 43 |
| host2 | eth2 | -0.039 | 4.065 | 42 | 120 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 4.065 | 8.069 | 121 | 47 |
| host2 | eth2 | 4.065 | 8.069 | 43 | 125 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 8.069 | 48.050 | 690 | 261 |
| host2 | eth2 | 8.069 | 48.050 | 918 | 1365 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 48.050 | 51.053 | 90 | 32 |
| host2 | eth2 | 48.050 | 51.053 | 32 | 90 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.460346 to 52.5036 s, switch1 -0.429378 to 52.5375 s, switch2 -0.389041 to 52.5794 s | must\_not heartbeat timeout | pass | not logged |
| Whole test | access-switch -0.460346 to 52.5036 s | must\_not uplink:0  becomes | pass | not logged |
| Whole test | access-switch -0.460346 to 52.5036 s | must\_not uplink:0  discarding | pass | not logged |
| Whole test | switch2 -0.389041 to 52.5794 s | must\_not :020000210102 cistEpc: | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.023 | test | primary-reboot-cables-down started in lab medium-mlag |
| -0.483 | state | lab state before the test, try 1: pass |
| -0.460 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.429 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.389 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.382 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.141 | state | check before the steps: pass |
| -0.141 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.141 | state | All three switches run with spanning tree off. pass |
| -0.141 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.141 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.141 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.141 | state | watching host bonds on host2 |
| -0.141 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.140 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.139 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:b7:60:03 |
| -0.139 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:b7:60:03 |
| -0.139 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.116 | capture | started at access-switch:eth1 |
| -0.116 | capture | started at access-switch:eth2 |
| -0.116 | capture | started at host1:eth1 |
| -0.116 | capture | started at host1:via-switch1 |
| -0.116 | capture | started at host1:via-switch2 |
| -0.066 | capture | started at host2:bond0 |
| -0.065 | capture | started at host2:eth1 |
| -0.065 | capture | started at host2:eth2 |
| -0.065 | capture | started at switch1:eth1 |
| -0.065 | capture | started at switch2:eth1 |
| -0.011 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.008 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.137 | quiet window | clean |
| 4.137 | step | Baseline |
| 8.137 | step | Reboot switch1 with its cables down |
| 8.257 | reboot | dispatching the reboot to switch1 |
| 8.293 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.293 | switch2 log | bridge,warning "bridge" peer link down |
| 8.293 | reboot | switch1 command returned: accepted |
| 8.294 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.294 | switch1 log | bridge,warning "bridge" peer link down |
| 8.414 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.207 to 0.419 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 0 of 3, host2:eth1 3 of 3, host2:eth2 0 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 8.420 | host1-via-switch1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.417 s, request absent at destination; lost requests seen at access-switch:eth1 3 of 3, access-switch:eth2 0 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 8.476 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.313 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 2 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2; lost replies seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.552 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.642 | cable | switch1:eth3 set down |
| 8.646 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 4 ms |
| 8.660 | cable | switch1:eth1 set down |
| 8.660 | cable | switch1:eth1 down at both ends |
| 8.661 | cable | switch1:eth2 set down |
| 8.661 | cable | switch1:eth2 down at both ends |
| 8.670 | host2 eth1 | carrier yes → no; between 8.569 and 8.715 s |
| 8.860 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.861 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.870 | host2 eth1 | eligible yes → no; between 8.769 and 8.915 s |
| 9.208 | access-switch log | interface,info ether2 link down |
| 9.437 | switch2 log | interface,info ether2 link down |
| 14.790 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 14.791 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 14.798 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 14.835 | cable | switch1:eth1 set up |
| 14.835 | cable | switch1:eth1 up at both ends |
| 14.836 | cable | switch1:eth3 set up |
| 14.839 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 3 ms |
| 14.844 | cable | switch1:eth2 set up |
| 14.844 | cable | switch1:eth2 up at both ends |
| 14.867 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 14.876 | host2 eth1 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:b7:60:03 → 00:00:00:00:00:00; between 14.775 and 14.920 s |
| 15.207 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.437 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 20.605 | recovery | full lab state after reboot of switch1: fail |
| 20.790 | switch1 log | bridge,warning "bridge" peer link down |
| 23.261 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:b7:60:03; between 23.160 and 23.326 s |
| 23.302 | switch1 log | interface,info access-switch link up |
| 23.310 | switch1 log | interface,info host2 link up |
| 23.361 | host2 eth1 | aggregator 2 → 1; between 23.260 and 23.426 s |
| 23.786 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.786 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 23.862 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.125 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.668 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 25.677 | host1-via-switch1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 25.964 | host2 eth1 | eligible no → yes; between 25.863 and 26.041 s |
| 26.343 | recovery | full lab state after reboot of switch1: fail |
| 32.070 | recovery | full lab state after reboot of switch1: pass |
| 48.071 | step | Reboot recovery |
| 51.071 | state | MLAG-state sampling stopped |
| 51.107 | state | host-bond sampling stopped |
| 51.108 | steps | last step ended |
| 51.959 | state | check after the steps: pass |
| 51.959 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 51.959 | state | All three switches run with spanning tree off. pass |
| 51.959 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 51.959 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 51.960 | streams | measurement ended; captures wait for final replies |
| 52.476 | stopped | captures and streams stopped |
| 52.504 | access-switch log | script,info networka primary-reboot-cables-down end |
| 52.537 | switch1 log | script,info networka primary-reboot-cables-down end |
| 52.579 | switch2 log | script,info networka primary-reboot-cables-down end |
| 52.585 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
