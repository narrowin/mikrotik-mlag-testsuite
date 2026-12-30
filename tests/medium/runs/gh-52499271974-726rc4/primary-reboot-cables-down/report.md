# PASS — primary-reboot-cables-down

Reboot switch1 in its checked MLAG primary role with its cables following the switch as the ports of a switch on hardware do: up while RouterOS shuts down, down when the guest resets, and each back when the booted RouterOS starts that port. Measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 2 at one ping every 100 ms | 0.104036 to 0.311019 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 2 at one ping every 100 ms | 0.104085 to 0.312022 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 2 at one ping every 100 ms | 0.10459 to 0.311021 s | pass |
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

- Uptime before dispatch was 107 s. The switch reported 8 s at +10.5224 s.
- QEMU reported the switch's reset at +0.282544 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.380962 s.
- The switch started its port behind switch1:eth1 at +5.42946 s, and that cable was up at both ends by +5.47175 s.
- The switch started its port behind switch1:eth2 at +5.42997 s, and that cable was up at both ends by +5.47844 s.
- The switch started its port behind switch1:eth3 at +5.43124 s, and that cable was up at both ends by +5.47193 s.
- Full lab state was pass at +22.7225 s, against a 60 s limit.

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
- switch1:eth1 · 202 frames (104 from 52:54:00:4a:60:01, 98 from 52:54:00:f8:cd:01), most in 10 s: 70, from 23.2068 s (Reboot switch1 with its cables down), most in 1 s: 27 · pass.
- switch2:eth1 · 202 frames (104 from 52:54:00:4a:60:01, 98 from 52:54:00:f8:cd:01), most in 10 s: 70, from 23.2068 s (Reboot switch1 with its cables down), most in 1 s: 27 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 46 samples, 2 unreachable, longest interval 5.99998 s.
- switch2 · 51 samples, 0 unreachable, longest interval 1.00007 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.873 s; first unreachable sample: switch1 at 8.873 s; traffic back: host1-to-host2 at 8.522 s, host2-to-host1 at 8.522 s, host1-via-switch1-to-host2 at 8.523 s, host1-via-switch2-to-host2 no outage; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.127 | 3.873 | 124 | 85 |
| switch1 | ether2 | -0.127 | 3.873 | 10 | 11 |
| switch1 | ether3 | -0.127 | 3.873 | 97 | 35 |
| switch1 | ether4 | -0.127 | 3.873 | 35 | 97 |
| switch1 | access-switch | -0.127 | 3.873 | 97 | 35 |
| switch1 | host2 | -0.127 | 3.873 | 35 | 97 |
| switch1 | mgmt | -0.127 | 3.873 | 123 | 84 |
| switch2 | ether1 | -0.127 | 3.873 | 125 | 82 |
| switch2 | ether2 | -0.127 | 3.873 | 11 | 10 |
| switch2 | ether3 | -0.127 | 3.873 | 35 | 98 |
| switch2 | ether4 | -0.127 | 3.873 | 98 | 35 |
| switch2 | access-switch | -0.127 | 3.873 | 35 | 98 |
| switch2 | host2 | -0.127 | 3.873 | 98 | 35 |
| switch2 | mgmt | -0.127 | 3.873 | 124 | 81 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.873 | 7.873 | 32 | 31 |
| switch1 | ether2 | 3.873 | 7.873 | 10 | 9 |
| switch1 | ether3 | 3.873 | 7.873 | 118 | 42 |
| switch1 | ether4 | 3.873 | 7.873 | 43 | 117 |
| switch1 | access-switch | 3.873 | 7.873 | 118 | 42 |
| switch1 | host2 | 3.873 | 7.873 | 43 | 117 |
| switch1 | mgmt | 3.873 | 7.873 | 32 | 31 |
| switch2 | ether1 | 3.873 | 7.873 | 31 | 30 |
| switch2 | ether2 | 3.873 | 7.873 | 9 | 10 |
| switch2 | ether3 | 3.873 | 7.873 | 42 | 117 |
| switch2 | ether4 | 3.873 | 7.873 | 118 | 41 |
| switch2 | access-switch | 3.873 | 7.873 | 42 | 117 |
| switch2 | host2 | 3.873 | 7.873 | 118 | 41 |
| switch2 | mgmt | 3.873 | 7.873 | 31 | 30 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.873 | 46.873 | 408 | 336 |
| switch1 | ether2 | 7.873 | 46.873 | 81 | 79 |
| switch1 | ether3 | 7.873 | 46.873 | 637 | 228 |
| switch1 | ether4 | 7.873 | 46.873 | 233 | 629 |
| switch1 | access-switch | 7.873 | 46.873 | 637 | 228 |
| switch1 | bridge | 7.873 | 46.873 | 8 | 0 |
| switch1 | host2 | 7.873 | 46.873 | 233 | 629 |
| switch1 | lo | 7.873 | 46.873 | 2 | 2 |
| switch1 | mgmt | 7.873 | 46.873 | 382 | 318 |
| switch2 | ether1 | 7.873 | 46.873 | 371 | 329 |
| switch2 | ether2 | 7.873 | 46.873 | 82 | 87 |
| switch2 | ether3 | 7.873 | 46.873 | 926 | 1339 |
| switch2 | ether4 | 7.873 | 46.873 | 1347 | 918 |
| switch2 | access-switch | 7.873 | 46.873 | 926 | 1339 |
| switch2 | bridge | 7.873 | 46.873 | 4 | 0 |
| switch2 | host2 | 7.873 | 46.873 | 1347 | 918 |
| switch2 | lo | 7.873 | 46.873 | 2 | 2 |
| switch2 | mgmt | 7.873 | 46.873 | 375 | 330 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 46.873 | 49.873 | 24 | 22 |
| switch1 | ether2 | 46.873 | 49.873 | 8 | 8 |
| switch1 | ether3 | 46.873 | 49.873 | 89 | 32 |
| switch1 | ether4 | 46.873 | 49.873 | 31 | 90 |
| switch1 | access-switch | 46.873 | 49.873 | 89 | 32 |
| switch1 | host2 | 46.873 | 49.873 | 31 | 90 |
| switch1 | mgmt | 46.873 | 49.873 | 24 | 22 |
| switch2 | ether1 | 46.873 | 49.873 | 23 | 21 |
| switch2 | ether2 | 46.873 | 49.873 | 8 | 8 |
| switch2 | ether3 | 46.873 | 49.873 | 32 | 88 |
| switch2 | ether4 | 46.873 | 49.873 | 88 | 32 |
| switch2 | access-switch | 46.873 | 49.873 | 32 | 88 |
| switch2 | host2 | 46.873 | 49.873 | 88 | 32 |
| switch2 | mgmt | 46.873 | 49.873 | 23 | 21 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 500 samples, 0 unreachable, longest interval 0.108885 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.026 | 3.977 | 117 | 42 |
| host2 | eth2 | -0.026 | 3.977 | 41 | 119 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 3.977 | 7.981 | 121 | 43 |
| host2 | eth2 | 3.977 | 7.981 | 43 | 120 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 7.981 | 46.857 | 652 | 245 |
| host2 | eth2 | 7.981 | 46.857 | 916 | 1342 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 46.857 | 49.860 | 90 | 32 |
| host2 | eth2 | 46.857 | 49.860 | 32 | 90 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.4376 to 51.3171 s, switch1 -0.405693 to 51.3528 s, switch2 -0.360471 to 51.3819 s | must\_not heartbeat timeout | pass | not logged |
| Whole test | access-switch -0.4376 to 51.3171 s | must\_not uplink:0  becomes | pass | not logged |
| Whole test | access-switch -0.4376 to 51.3171 s | must\_not uplink:0  discarding | pass | not logged |
| Whole test | switch2 -0.360471 to 51.3819 s | must\_not :020000210102 cistEpc: | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.968 | test | primary-reboot-cables-down started in lab medium-mlag |
| -0.465 | state | lab state before the test, try 1: pass |
| -0.438 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.406 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.360 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.356 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.128 | state | check before the steps: pass |
| -0.128 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.128 | state | All three switches run with spanning tree off. pass |
| -0.128 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.128 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.127 | state | watching MLAG state on switch1, switch2 |
| -0.127 | state | watching host bonds on host2 |
| -0.127 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.127 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.127 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:4a:60:03 |
| -0.127 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:4a:60:03 |
| -0.114 | capture | started at access-switch:eth2 |
| -0.064 | capture | started at access-switch:eth1 |
| -0.064 | capture | started at host1:eth1 |
| -0.064 | capture | started at host1:via-switch1 |
| -0.064 | capture | started at host1:via-switch2 |
| -0.064 | capture | started at host2:bond0 |
| -0.064 | capture | started at host2:eth1 |
| -0.064 | capture | started at host2:eth2 |
| -0.063 | capture | started at switch1:eth1 |
| -0.063 | capture | started at switch2:eth1 |
| -0.010 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.004 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.065 | quiet window | clean |
| 4.065 | step | Baseline |
| 8.065 | step | Reboot switch1 with its cables down |
| 8.167 | reboot | dispatching the reboot to switch1 |
| 8.203 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.203 | switch2 log | bridge,warning "bridge" peer link down |
| 8.204 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.204 | switch1 log | bridge,warning "bridge" peer link down |
| 8.212 | reboot | switch1 command returned: accepted |
| 8.418 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.311 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 2 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2; lost replies seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.418 | host2-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.418 | host1-via-switch1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.311 s, request absent at destination; lost requests seen at access-switch:eth1 2 of 2, access-switch:eth2 0 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.449 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.534 | cable | switch1:eth3 set down |
| 8.537 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 3 ms |
| 8.545 | cable | switch1:eth1 set down |
| 8.545 | cable | switch1:eth1 down at both ends |
| 8.548 | cable | switch1:eth2 set down |
| 8.548 | cable | switch1:eth2 down at both ends |
| 8.581 | host2 eth1 | carrier yes → no, eligible yes → no; between 8.481 and 8.626 s |
| 8.873 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.873 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.906 | access-switch log | interface,info ether2 link down |
| 9.198 | switch2 log | interface,info ether2 link down |
| 13.586 | host2 eth1 | carrier no → yes; between 13.485 and 13.643 s |
| 13.596 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 13.597 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 13.598 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 13.635 | cable | switch1:eth3 set up |
| 13.638 | cable | switch1:eth1 set up |
| 13.639 | cable | switch1:eth1 up at both ends |
| 13.639 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 4 ms |
| 13.645 | cable | switch1:eth2 set up |
| 13.645 | cable | switch1:eth2 up at both ends |
| 13.786 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:4a:60:03 → 00:00:00:00:00:00; between 13.685 and 13.840 s |
| 13.916 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 14.197 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.873 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 19.453 | recovery | full lab state after reboot of switch1: fail |
| 19.598 | switch1 log | bridge,warning "bridge" peer link down |
| 23.212 | switch1 log | interface,info access-switch link up |
| 23.216 | switch1 log | interface,info host2 link up |
| 23.411 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:4a:60:03; between 23.310 and 23.455 s |
| 23.511 | host2 eth1 | aggregator 2 → 1; between 23.410 and 23.575 s |
| 23.590 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.590 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 23.873 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.873 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 25.169 | recovery | full lab state after reboot of switch1: fail |
| 25.823 | host2 eth1 | eligible no → yes; between 25.722 and 25.887 s |
| 30.889 | recovery | full lab state after reboot of switch1: pass |
| 46.890 | step | Reboot recovery |
| 49.890 | state | MLAG-state sampling stopped |
| 49.924 | state | host-bond sampling stopped |
| 49.924 | steps | last step ended |
| 50.764 | state | check after the steps: pass |
| 50.764 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 50.764 | state | All three switches run with spanning tree off. pass |
| 50.764 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 50.764 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 50.764 | streams | measurement ended; captures wait for final replies |
| 51.281 | stopped | captures and streams stopped |
| 51.317 | access-switch log | script,info networka primary-reboot-cables-down end |
| 51.353 | switch1 log | script,info networka primary-reboot-cables-down end |
| 51.382 | switch2 log | script,info networka primary-reboot-cables-down end |
| 51.384 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
