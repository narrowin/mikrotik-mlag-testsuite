# PASS — primary-reboot-cables-down

Reboot switch1 in its checked MLAG primary role with its cables following the switch as the ports of a switch on hardware do: up while RouterOS shuts down, down when the guest resets, and each back when the booted RouterOS starts that port. Measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 3 at one ping every 100 ms | 0.104007 to 0.311022 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 3 at one ping every 100 ms | 0.105029 to 0.312005 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 3 at one ping every 100 ms | 0.104073 to 0.312007 s | pass |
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

- Uptime before dispatch was 56 s. The switch reported 7 s at +9.99463 s.
- QEMU reported the switch's reset at +0.284876 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.37481 s.
- The switch started its port behind switch1:eth1 at +4.92048 s, and that cable was up at both ends by +4.96074 s.
- The switch started its port behind switch1:eth2 at +4.92089 s, and that cable was up at both ends by +4.95901 s.
- The switch started its port behind switch1:eth3 at +4.92207 s, and that cable was up at both ends by +4.95826 s.
- Full lab state was pass at +22.1604 s, against a 60 s limit.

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

- switch1 · 46 samples, 2 unreachable, longest interval 5.00505 s.
- switch2 · 50 samples, 0 unreachable, longest interval 1.00017 s.
- access-switch · 50 samples, 0 unreachable, longest interval 1.00028 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.775 s; first unreachable sample: switch1 at 8.774 s; traffic back: host1-to-host2 at 8.419 s, host2-to-host1 at 8.420 s, host1-via-switch1-to-host2 at 8.420 s, host1-via-switch2-to-host2 no outage; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.226 | 3.774 | 73 | 65 |
| switch1 | ether2 | -0.226 | 3.774 | 29 | 29 |
| switch1 | ether3 | -0.226 | 3.774 | 124 | 51 |
| switch1 | ether4 | -0.226 | 3.774 | 55 | 120 |
| switch1 | access-switch | -0.226 | 3.774 | 124 | 51 |
| switch1 | host2 | -0.226 | 3.774 | 55 | 120 |
| switch1 | lo | -0.226 | 3.774 | 1 | 1 |
| switch1 | mgmt | -0.226 | 3.774 | 75 | 67 |
| switch2 | ether1 | -0.226 | 3.774 | 70 | 58 |
| switch2 | ether2 | -0.226 | 3.774 | 29 | 29 |
| switch2 | ether3 | -0.226 | 3.774 | 56 | 126 |
| switch2 | ether4 | -0.226 | 3.774 | 130 | 47 |
| switch2 | access-switch | -0.226 | 3.774 | 56 | 126 |
| switch2 | host2 | -0.226 | 3.774 | 130 | 47 |
| switch2 | lo | -0.226 | 3.774 | 1 | 1 |
| switch2 | mgmt | -0.226 | 3.774 | 72 | 60 |
| access-switch | ether1 | -0.226 | 3.775 | 68 | 60 |
| access-switch | ether2 | -0.226 | 3.775 | 52 | 125 |
| access-switch | ether3 | -0.226 | 3.775 | 127 | 57 |
| access-switch | ether4 | -0.226 | 3.775 | 165 | 155 |
| access-switch | lo | -0.226 | 3.775 | 1 | 1 |
| access-switch | mgmt | -0.226 | 3.775 | 71 | 61 |
| access-switch | uplink | -0.226 | 3.775 | 179 | 182 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.774 | 7.774 | 33 | 27 |
| switch1 | ether2 | 3.774 | 7.774 | 12 | 12 |
| switch1 | ether3 | 3.774 | 7.774 | 119 | 44 |
| switch1 | ether4 | 3.774 | 7.774 | 44 | 120 |
| switch1 | access-switch | 3.774 | 7.774 | 119 | 44 |
| switch1 | host2 | 3.774 | 7.774 | 44 | 120 |
| switch1 | mgmt | 3.774 | 7.774 | 33 | 27 |
| switch2 | ether1 | 3.774 | 7.775 | 34 | 25 |
| switch2 | ether2 | 3.774 | 7.775 | 12 | 12 |
| switch2 | ether3 | 3.774 | 7.775 | 42 | 121 |
| switch2 | ether4 | 3.774 | 7.775 | 121 | 43 |
| switch2 | access-switch | 3.774 | 7.775 | 42 | 121 |
| switch2 | host2 | 3.774 | 7.775 | 121 | 43 |
| switch2 | mgmt | 3.774 | 7.775 | 34 | 24 |
| access-switch | ether1 | 3.775 | 7.775 | 30 | 29 |
| access-switch | ether2 | 3.775 | 7.775 | 44 | 119 |
| access-switch | ether3 | 3.775 | 7.775 | 121 | 42 |
| access-switch | ether4 | 3.775 | 7.775 | 155 | 157 |
| access-switch | mgmt | 3.775 | 7.775 | 29 | 29 |
| access-switch | uplink | 3.775 | 7.775 | 165 | 161 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.774 | 45.783 | 399 | 341 |
| switch1 | ether2 | 7.774 | 45.783 | 83 | 78 |
| switch1 | ether3 | 7.774 | 45.783 | 597 | 223 |
| switch1 | ether4 | 7.774 | 45.783 | 224 | 594 |
| switch1 | access-switch | 7.774 | 45.783 | 597 | 223 |
| switch1 | bridge | 7.774 | 45.783 | 9 | 0 |
| switch1 | host2 | 7.774 | 45.783 | 224 | 594 |
| switch1 | lo | 7.774 | 45.783 | 2 | 2 |
| switch1 | mgmt | 7.774 | 45.783 | 371 | 321 |
| switch2 | ether1 | 7.775 | 45.778 | 355 | 309 |
| switch2 | ether2 | 7.775 | 45.778 | 83 | 91 |
| switch2 | ether3 | 7.775 | 45.778 | 902 | 1304 |
| switch2 | ether4 | 7.775 | 45.778 | 1310 | 899 |
| switch2 | access-switch | 7.775 | 45.778 | 902 | 1304 |
| switch2 | bridge | 7.775 | 45.778 | 4 | 0 |
| switch2 | host2 | 7.775 | 45.778 | 1310 | 899 |
| switch2 | lo | 7.775 | 45.778 | 1 | 1 |
| switch2 | mgmt | 7.775 | 45.778 | 356 | 307 |
| access-switch | ether1 | 7.775 | 45.778 | 338 | 295 |
| access-switch | ether2 | 7.775 | 45.778 | 238 | 639 |
| access-switch | ether3 | 7.775 | 45.778 | 1304 | 902 |
| access-switch | ether4 | 7.775 | 45.778 | 1477 | 1469 |
| access-switch | lo | 7.775 | 45.778 | 1 | 1 |
| access-switch | mgmt | 7.775 | 45.778 | 340 | 294 |
| access-switch | uplink | 7.775 | 45.778 | 1542 | 1541 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 45.783 | 48.783 | 24 | 24 |
| switch1 | ether2 | 45.783 | 48.783 | 6 | 6 |
| switch1 | ether3 | 45.783 | 48.783 | 90 | 32 |
| switch1 | ether4 | 45.783 | 48.783 | 32 | 89 |
| switch1 | access-switch | 45.783 | 48.783 | 90 | 32 |
| switch1 | host2 | 45.783 | 48.783 | 32 | 89 |
| switch1 | mgmt | 45.783 | 48.783 | 24 | 24 |
| switch2 | ether1 | 45.778 | 48.778 | 24 | 23 |
| switch2 | ether2 | 45.778 | 48.778 | 8 | 10 |
| switch2 | ether3 | 45.778 | 48.778 | 32 | 90 |
| switch2 | ether4 | 45.778 | 48.778 | 89 | 31 |
| switch2 | access-switch | 45.778 | 48.778 | 32 | 90 |
| switch2 | host2 | 45.778 | 48.778 | 89 | 31 |
| switch2 | mgmt | 45.778 | 48.778 | 24 | 23 |
| access-switch | ether1 | 45.778 | 48.778 | 23 | 22 |
| access-switch | ether2 | 45.778 | 48.778 | 32 | 91 |
| access-switch | ether3 | 45.778 | 48.778 | 90 | 32 |
| access-switch | ether4 | 45.778 | 48.778 | 117 | 117 |
| access-switch | mgmt | 45.778 | 48.778 | 23 | 22 |
| access-switch | uplink | 45.778 | 48.778 | 122 | 123 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 495 samples, 0 unreachable, longest interval 0.117782 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.025 | 3.979 | 117 | 50 |
| host2 | eth2 | -0.025 | 3.979 | 41 | 125 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 3.979 | 7.982 | 123 | 44 |
| host2 | eth2 | 3.979 | 7.982 | 44 | 124 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 7.982 | 46.264 | 642 | 245 |
| host2 | eth2 | 7.982 | 46.264 | 901 | 1316 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 46.264 | 49.267 | 91 | 32 |
| host2 | eth2 | 46.264 | 49.267 | 32 | 90 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.576 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.089 | state | lab state before the test, try 1: fail |
| -0.861 | state | lab state before the test, try 2: pass |
| -0.823 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.795 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.754 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.750 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.227 | state | check before the steps: pass |
| -0.227 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.227 | state | All three switches run with spanning tree off. pass |
| -0.227 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.227 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.227 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.227 | state | watching host bonds on host2 |
| -0.226 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.226 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.226 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.225 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:05:6c:03 |
| -0.225 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:05:6c:03 |
| -0.065 | capture | started at access-switch:eth1 |
| -0.065 | capture | started at access-switch:eth2 |
| -0.065 | capture | started at host1:eth1 |
| -0.065 | capture | started at host1:via-switch1 |
| -0.065 | capture | started at host1:via-switch2 |
| -0.065 | capture | started at host2:bond0 |
| -0.065 | capture | started at host2:eth1 |
| -0.065 | capture | started at host2:eth2 |
| -0.065 | capture | started at switch1:eth1 |
| -0.065 | capture | started at switch2:eth1 |
| -0.011 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.009 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.006 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.004 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.037 | quiet window | clean |
| 4.037 | step | Baseline |
| 8.037 | step | Reboot switch1 with its cables down |
| 8.126 | reboot | dispatching the reboot to switch1 |
| 8.165 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.165 | switch2 log | bridge,warning "bridge" peer link down |
| 8.166 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.166 | switch1 log | bridge,warning "bridge" peer link down |
| 8.167 | reboot | switch1 command returned: accepted |
| 8.315 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.311 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 2 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2; lost replies seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.315 | host2-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.312 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.316 | host1-via-switch1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination; lost requests seen at access-switch:eth1 2 of 2, access-switch:eth2 0 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.411 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.483 | host2 eth1 | carrier yes → no; between 8.382 and 8.548 s |
| 8.489 | cable | switch1:eth3 set down |
| 8.492 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 2 ms |
| 8.498 | cable | switch1:eth1 set down |
| 8.498 | cable | switch1:eth1 down at both ends |
| 8.500 | cable | switch1:eth2 set down |
| 8.500 | cable | switch1:eth2 down at both ends |
| 8.517 | switch2 log | interface,info ether2 link down |
| 8.576 | access-switch log | interface,info ether2 link down |
| 8.683 | host2 eth1 | eligible yes → no; between 8.583 and 8.738 s |
| 8.774 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.775 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 13.046 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 13.047 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 13.048 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 13.080 | cable | switch1:eth3 set up |
| 13.084 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 3 ms |
| 13.085 | cable | switch1:eth2 set up |
| 13.085 | cable | switch1:eth2 up at both ends |
| 13.086 | cable | switch1:eth1 set up |
| 13.086 | cable | switch1:eth1 up at both ends |
| 13.087 | host2 eth1 | carrier no → yes; between 12.987 and 13.142 s |
| 13.187 | host2 eth1 | aggregator 2 → 1, partner system 52:54:00:05:6c:03 → 00:00:00:00:00:00; between 13.087 and 13.242 s |
| 13.527 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 13.576 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 14.780 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 18.853 | recovery | full lab state after reboot of switch1: fail |
| 19.064 | switch1 log | bridge,warning "bridge" peer link down |
| 23.120 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:05:6c:03; between 23.020 and 23.185 s |
| 23.173 | switch1 log | interface,info access-switch link up |
| 23.179 | switch1 log | interface,info host2 link up |
| 23.220 | host2 eth1 | aggregator 1 → 2; between 23.120 and 23.275 s |
| 23.776 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.781 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.059 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 24.059 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 24.574 | recovery | full lab state after reboot of switch1: fail |
| 25.571 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1; lost replies seen at access-switch:eth1 0 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 25.571 | host1-via-switch1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1; lost replies seen at access-switch:eth1 0 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 25.580 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 25.829 | host2 eth1 | eligible no → yes; between 25.729 and 25.894 s |
| 30.286 | recovery | full lab state after reboot of switch1: pass |
| 46.286 | step | Reboot recovery |
| 49.287 | state | MLAG-state sampling stopped |
| 49.321 | state | host-bond sampling stopped |
| 49.322 | steps | last step ended |
| 50.424 | state | check after the steps: pass |
| 50.424 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 50.424 | state | All three switches run with spanning tree off. pass |
| 50.424 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 50.424 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 50.424 | streams | measurement ended; captures wait for final replies |
| 50.941 | stopped | captures and streams stopped |
| 50.973 | access-switch log | script,info networka primary-reboot-cables-down end |
| 51.003 | switch1 log | script,info networka primary-reboot-cables-down end |
| 51.028 | switch2 log | script,info networka primary-reboot-cables-down end |
| 51.031 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
