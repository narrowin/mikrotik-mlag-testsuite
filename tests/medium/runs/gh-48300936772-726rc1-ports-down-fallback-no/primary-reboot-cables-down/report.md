# PASS — primary-reboot-cables-down

Reboot switch1 in its checked MLAG primary role with its cables following the switch as the ports of a switch on hardware do: up while RouterOS shuts down, down when the guest resets, and each back when the booted RouterOS starts that port. Measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 2 at one ping every 100 ms | 0.103022 to 0.311989 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 2 at one ping every 100 ms | 0.104382 to 0.313045 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 2 at one ping every 100 ms | 0.103055 to 0.312006 s | pass |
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

- Uptime before dispatch was 57 s. The switch reported 9 s at +12.1592 s.
- QEMU reported the switch's reset at +0.295672 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.376238 s.
- The switch started its port behind switch1:eth1 at +7.04489 s, and that cable was up at both ends by +7.10985 s.
- The switch started its port behind switch1:eth2 at +7.04551 s, and that cable was up at both ends by +7.10927 s.
- The switch started its port behind switch1:eth3 at +7.05436 s, and that cable was up at both ends by +7.10402 s.
- Full lab state was pass at +18.6532 s, against a 60 s limit.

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

- switch1 · 40 samples, 2 unreachable, longest interval 5.00498 s.
- switch2 · 47 samples, 0 unreachable, longest interval 1.00034 s.
- access-switch · 47 samples, 0 unreachable, longest interval 1.00026 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.716 s; first unreachable sample: switch1 at 8.715 s; traffic back: host1-to-host2 at 8.627 s, host2-to-host1 at 8.621 s, host1-via-switch1-to-host2 at 8.627 s, host1-via-switch2-to-host2 no outage; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.286 | 3.715 | 71 | 59 |
| switch1 | ether2 | -0.286 | 3.715 | 26 | 27 |
| switch1 | ether3 | -0.286 | 3.715 | 125 | 49 |
| switch1 | ether4 | -0.286 | 3.715 | 53 | 117 |
| switch1 | access-switch | -0.286 | 3.715 | 125 | 49 |
| switch1 | host2 | -0.286 | 3.715 | 53 | 117 |
| switch1 | lo | -0.286 | 3.715 | 1 | 1 |
| switch1 | mgmt | -0.286 | 3.715 | 73 | 61 |
| switch2 | ether1 | -0.285 | 3.716 | 72 | 65 |
| switch2 | ether2 | -0.285 | 3.716 | 27 | 26 |
| switch2 | ether3 | -0.285 | 3.716 | 49 | 123 |
| switch2 | ether4 | -0.285 | 3.716 | 127 | 45 |
| switch2 | access-switch | -0.285 | 3.716 | 49 | 123 |
| switch2 | host2 | -0.285 | 3.716 | 127 | 45 |
| switch2 | lo | -0.285 | 3.716 | 1 | 1 |
| switch2 | mgmt | -0.285 | 3.716 | 74 | 67 |
| access-switch | ether1 | -0.284 | 3.716 | 69 | 60 |
| access-switch | ether2 | -0.284 | 3.716 | 50 | 126 |
| access-switch | ether3 | -0.284 | 3.716 | 124 | 50 |
| access-switch | ether4 | -0.284 | 3.716 | 160 | 150 |
| access-switch | lo | -0.284 | 3.716 | 1 | 1 |
| access-switch | mgmt | -0.284 | 3.716 | 71 | 62 |
| access-switch | uplink | -0.284 | 3.716 | 174 | 176 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.715 | 7.715 | 34 | 28 |
| switch1 | ether2 | 3.715 | 7.715 | 12 | 12 |
| switch1 | ether3 | 3.715 | 7.715 | 122 | 44 |
| switch1 | ether4 | 3.715 | 7.715 | 44 | 123 |
| switch1 | access-switch | 3.715 | 7.715 | 122 | 44 |
| switch1 | host2 | 3.715 | 7.715 | 44 | 123 |
| switch1 | mgmt | 3.715 | 7.715 | 34 | 27 |
| switch2 | ether1 | 3.716 | 7.716 | 33 | 28 |
| switch2 | ether2 | 3.716 | 7.716 | 12 | 12 |
| switch2 | ether3 | 3.716 | 7.716 | 44 | 124 |
| switch2 | ether4 | 3.716 | 7.716 | 124 | 45 |
| switch2 | access-switch | 3.716 | 7.716 | 44 | 124 |
| switch2 | host2 | 3.716 | 7.716 | 124 | 45 |
| switch2 | mgmt | 3.716 | 7.716 | 33 | 28 |
| access-switch | ether1 | 3.716 | 7.716 | 32 | 30 |
| access-switch | ether2 | 3.716 | 7.716 | 44 | 122 |
| access-switch | ether3 | 3.716 | 7.716 | 124 | 44 |
| access-switch | ether4 | 3.716 | 7.716 | 160 | 162 |
| access-switch | mgmt | 3.716 | 7.716 | 32 | 30 |
| access-switch | uplink | 3.716 | 7.716 | 168 | 166 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.715 | 42.021 | 332 | 288 |
| switch1 | ether2 | 7.715 | 42.021 | 69 | 71 |
| switch1 | ether3 | 7.715 | 42.021 | 471 | 179 |
| switch1 | ether4 | 7.715 | 42.021 | 177 | 470 |
| switch1 | access-switch | 7.715 | 42.021 | 471 | 179 |
| switch1 | bridge | 7.715 | 42.021 | 9 | 0 |
| switch1 | host2 | 7.715 | 42.021 | 177 | 470 |
| switch1 | lo | 7.715 | 42.021 | 1 | 1 |
| switch1 | mgmt | 7.715 | 42.021 | 303 | 265 |
| switch2 | ether1 | 7.716 | 42.719 | 323 | 293 |
| switch2 | ether2 | 7.716 | 42.719 | 78 | 79 |
| switch2 | ether3 | 7.716 | 42.719 | 875 | 1215 |
| switch2 | ether4 | 7.716 | 42.719 | 1220 | 872 |
| switch2 | access-switch | 7.716 | 42.719 | 875 | 1215 |
| switch2 | bridge | 7.716 | 42.719 | 4 | 0 |
| switch2 | host2 | 7.716 | 42.719 | 1220 | 872 |
| switch2 | lo | 7.716 | 42.719 | 1 | 1 |
| switch2 | mgmt | 7.716 | 42.719 | 325 | 291 |
| access-switch | ether1 | 7.716 | 42.720 | 306 | 282 |
| access-switch | ether2 | 7.716 | 42.720 | 204 | 538 |
| access-switch | ether3 | 7.716 | 42.720 | 1215 | 875 |
| access-switch | ether4 | 7.716 | 42.720 | 1357 | 1351 |
| access-switch | lo | 7.716 | 42.720 | 1 | 1 |
| access-switch | mgmt | 7.716 | 42.720 | 308 | 280 |
| access-switch | uplink | 7.716 | 42.720 | 1419 | 1413 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 42.021 | 45.022 | 28 | 22 |
| switch1 | ether2 | 42.021 | 45.022 | 8 | 8 |
| switch1 | ether3 | 42.021 | 45.022 | 89 | 32 |
| switch1 | ether4 | 42.021 | 45.022 | 31 | 89 |
| switch1 | access-switch | 42.021 | 45.022 | 89 | 32 |
| switch1 | host2 | 42.021 | 45.022 | 31 | 89 |
| switch1 | mgmt | 42.021 | 45.022 | 28 | 22 |
| switch2 | ether1 | 42.719 | 45.719 | 24 | 24 |
| switch2 | ether2 | 42.719 | 45.719 | 8 | 13 |
| switch2 | ether3 | 42.719 | 45.719 | 33 | 91 |
| switch2 | ether4 | 42.719 | 45.719 | 91 | 33 |
| switch2 | access-switch | 42.719 | 45.719 | 33 | 91 |
| switch2 | host2 | 42.719 | 45.719 | 91 | 33 |
| switch2 | mgmt | 42.719 | 45.719 | 24 | 24 |
| access-switch | ether1 | 42.720 | 45.720 | 29 | 23 |
| access-switch | ether2 | 42.720 | 45.720 | 31 | 95 |
| access-switch | ether3 | 42.720 | 45.720 | 91 | 33 |
| access-switch | ether4 | 42.720 | 45.720 | 121 | 117 |
| access-switch | mgmt | 42.720 | 45.720 | 29 | 23 |
| access-switch | uplink | 42.720 | 45.720 | 122 | 128 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 461 samples, 0 unreachable, longest interval 0.12955 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.085 | 4.119 | 128 | 54 |
| host2 | eth2 | -0.085 | 4.119 | 47 | 137 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 4.119 | 8.124 | 120 | 44 |
| host2 | eth2 | 4.119 | 8.124 | 44 | 122 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 8.124 | 42.919 | 532 | 202 |
| host2 | eth2 | 8.124 | 42.919 | 872 | 1218 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 42.919 | 45.922 | 90 | 37 |
| host2 | eth2 | 42.919 | 45.922 | 32 | 89 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.742 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.184 | state | lab state before the test, try 1: fail |
| -0.942 | state | lab state before the test, try 2: pass |
| -0.909 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.878 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.836 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.833 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.286 | state | check before the steps: pass |
| -0.286 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.286 | state | All three switches run with spanning tree off. pass |
| -0.286 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.286 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.286 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.286 | state | watching host bonds on host2 |
| -0.286 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.285 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:24:5e:03 |
| -0.285 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:24:5e:03 |
| -0.285 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.284 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.070 | capture | started at access-switch:eth1 |
| -0.070 | capture | started at access-switch:eth2 |
| -0.070 | capture | started at host1:eth1 |
| -0.070 | capture | started at host1:via-switch1 |
| -0.070 | capture | started at host1:via-switch2 |
| -0.070 | capture | started at host2:bond0 |
| -0.070 | capture | started at host2:eth1 |
| -0.070 | capture | started at host2:eth2 |
| -0.070 | capture | started at switch1:eth1 |
| -0.070 | capture | started at switch2:eth1 |
| -0.016 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.013 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.010 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.006 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.159 | quiet window | clean |
| 4.159 | step | Baseline |
| 8.159 | step | Reboot switch1 with its cables down |
| 8.287 | reboot | dispatching the reboot to switch1 |
| 8.325 | reboot | switch1 command returned: accepted |
| 8.326 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.326 | switch2 log | bridge,warning "bridge" peer link down |
| 8.327 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.327 | switch1 log | bridge,warning "bridge" peer link down |
| 8.516 | host2-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.313 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.524 | host1-via-switch1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, request absent at destination; lost requests seen at access-switch:eth1 2 of 2, access-switch:eth2 0 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.524 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 2 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2; lost replies seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.583 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.625 | host2 eth1 | carrier yes → no; between 8.524 and 8.683 s |
| 8.648 | cable | switch1:eth3 set down |
| 8.654 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 5 ms |
| 8.659 | cable | switch1:eth2 set down |
| 8.660 | cable | switch1:eth2 down at both ends |
| 8.663 | cable | switch1:eth1 set down |
| 8.663 | cable | switch1:eth1 down at both ends |
| 8.715 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.716 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.725 | host2 eth1 | eligible yes → no; between 8.624 and 8.790 s |
| 8.776 | access-switch log | interface,info ether2 link down |
| 9.003 | switch2 log | interface,info ether2 link down |
| 14.720 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.331 | host2 eth1 | carrier no → yes; between 15.231 and 15.398 s |
| 15.332 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 15.333 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 15.342 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 15.386 | cable | switch1:eth3 set up |
| 15.391 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 5 ms |
| 15.396 | cable | switch1:eth2 set up |
| 15.396 | cable | switch1:eth2 up at both ends |
| 15.397 | cable | switch1:eth1 set up |
| 15.397 | cable | switch1:eth1 up at both ends |
| 15.432 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:24:5e:03 → 00:00:00:00:00:00; between 15.331 and 15.496 s |
| 15.782 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 16.002 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 21.177 | recovery | full lab state after reboot of switch1: fail |
| 21.334 | switch1 log | bridge,warning "bridge" peer link down |
| 23.339 | switch1 log | interface,info access-switch link up |
| 23.347 | switch1 log | interface,info host2 link up |
| 23.543 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:24:5e:03; between 23.443 and 23.598 s |
| 23.643 | host2 eth1 | aggregator 2 → 1; between 23.543 and 23.698 s |
| 23.717 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.020 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.334 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 24.334 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 25.945 | host2 eth1 | eligible no → yes; between 25.845 and 26.011 s |
| 26.940 | recovery | full lab state after reboot of switch1: pass |
| 42.941 | step | Reboot recovery |
| 45.941 | state | MLAG-state sampling stopped |
| 45.976 | state | host-bond sampling stopped |
| 45.976 | steps | last step ended |
| 47.120 | state | check after the steps: pass |
| 47.120 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 47.120 | state | All three switches run with spanning tree off. pass |
| 47.120 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 47.120 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 47.120 | streams | measurement ended; captures wait for final replies |
| 47.633 | stopped | captures and streams stopped |
| 47.656 | access-switch log | script,info networka primary-reboot-cables-down end |
| 47.685 | switch1 log | script,info networka primary-reboot-cables-down end |
| 47.725 | switch2 log | script,info networka primary-reboot-cables-down end |
| 47.733 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
