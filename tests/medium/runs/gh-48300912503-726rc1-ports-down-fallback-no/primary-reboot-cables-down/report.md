# PASS — primary-reboot-cables-down

Reboot switch1 in its checked MLAG primary role with its cables following the switch as the ports of a switch on hardware do: up while RouterOS shuts down, down when the guest resets, and each back when the booted RouterOS starts that port. Measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 2 at one ping every 100 ms | 0.104146 to 0.312009 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 4 at one ping every 100 ms | 0.208125 to 0.416047 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 3 at one ping every 100 ms | 0.104078 to 0.31104 s | pass |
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

- Uptime before dispatch was 57 s. The switch reported 9 s at +11.9606 s.
- QEMU reported the switch's reset at +0.316899 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.435142 s.
- The switch started its port behind switch1:eth1 at +6.85573 s, and that cable was up at both ends by +6.90985 s.
- The switch started its port behind switch1:eth2 at +6.85719 s, and that cable was up at both ends by +6.91611 s.
- The switch started its port behind switch1:eth3 at +6.86374 s, and that cable was up at both ends by +6.90734 s.
- Full lab state was pass at +18.4015 s, against a 60 s limit.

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

- switch1 · 41 samples, 2 unreachable, longest interval 5.00447 s.
- switch2 · 47 samples, 0 unreachable, longest interval 1.00043 s.
- access-switch · 47 samples, 0 unreachable, longest interval 1.00098 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.712 s; first unreachable sample: switch1 at 8.712 s; traffic back: host1-to-host2 at 8.714 s, host2-to-host1 at 8.730 s, host1-via-switch1-to-host2 at 8.706 s, host1-via-switch2-to-host2 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.289 | 3.711 | 70 | 62 |
| switch1 | ether2 | -0.289 | 3.711 | 31 | 30 |
| switch1 | ether3 | -0.289 | 3.711 | 125 | 50 |
| switch1 | ether4 | -0.289 | 3.711 | 54 | 118 |
| switch1 | access-switch | -0.289 | 3.711 | 125 | 50 |
| switch1 | host2 | -0.289 | 3.711 | 54 | 118 |
| switch1 | lo | -0.289 | 3.711 | 1 | 1 |
| switch1 | mgmt | -0.289 | 3.711 | 72 | 64 |
| switch2 | ether1 | -0.289 | 3.711 | 71 | 61 |
| switch2 | ether2 | -0.289 | 3.711 | 33 | 33 |
| switch2 | ether3 | -0.289 | 3.711 | 50 | 124 |
| switch2 | ether4 | -0.289 | 3.711 | 129 | 47 |
| switch2 | access-switch | -0.289 | 3.711 | 50 | 124 |
| switch2 | host2 | -0.289 | 3.711 | 129 | 47 |
| switch2 | lo | -0.289 | 3.711 | 1 | 1 |
| switch2 | mgmt | -0.289 | 3.711 | 73 | 63 |
| access-switch | ether1 | -0.289 | 3.712 | 70 | 64 |
| access-switch | ether2 | -0.289 | 3.712 | 51 | 126 |
| access-switch | ether3 | -0.289 | 3.712 | 124 | 50 |
| access-switch | ether4 | -0.289 | 3.712 | 160 | 151 |
| access-switch | lo | -0.289 | 3.712 | 1 | 1 |
| access-switch | mgmt | -0.289 | 3.712 | 72 | 66 |
| access-switch | uplink | -0.289 | 3.712 | 175 | 176 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.711 | 7.711 | 35 | 28 |
| switch1 | ether2 | 3.711 | 7.711 | 12 | 12 |
| switch1 | ether3 | 3.711 | 7.711 | 123 | 45 |
| switch1 | ether4 | 3.711 | 7.711 | 44 | 123 |
| switch1 | access-switch | 3.711 | 7.711 | 123 | 45 |
| switch1 | host2 | 3.711 | 7.711 | 44 | 123 |
| switch1 | mgmt | 3.711 | 7.711 | 35 | 28 |
| switch2 | ether1 | 3.711 | 7.712 | 34 | 26 |
| switch2 | ether2 | 3.711 | 7.712 | 12 | 12 |
| switch2 | ether3 | 3.711 | 7.712 | 45 | 125 |
| switch2 | ether4 | 3.711 | 7.712 | 124 | 45 |
| switch2 | access-switch | 3.711 | 7.712 | 45 | 125 |
| switch2 | host2 | 3.711 | 7.712 | 124 | 45 |
| switch2 | mgmt | 3.711 | 7.712 | 34 | 25 |
| access-switch | ether1 | 3.712 | 7.712 | 31 | 29 |
| access-switch | ether2 | 3.712 | 7.712 | 45 | 123 |
| access-switch | ether3 | 3.712 | 7.712 | 125 | 45 |
| access-switch | ether4 | 3.712 | 7.712 | 160 | 162 |
| access-switch | mgmt | 3.712 | 7.712 | 31 | 29 |
| access-switch | uplink | 3.712 | 7.712 | 170 | 168 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.711 | 41.973 | 340 | 277 |
| switch1 | ether2 | 7.711 | 41.973 | 67 | 68 |
| switch1 | ether3 | 7.711 | 41.973 | 475 | 182 |
| switch1 | ether4 | 7.711 | 41.973 | 177 | 473 |
| switch1 | access-switch | 7.711 | 41.973 | 475 | 182 |
| switch1 | bridge | 7.711 | 41.973 | 9 | 0 |
| switch1 | host2 | 7.711 | 41.973 | 177 | 473 |
| switch1 | lo | 7.711 | 41.973 | 1 | 1 |
| switch1 | mgmt | 7.711 | 41.973 | 310 | 257 |
| switch2 | ether1 | 7.712 | 42.715 | 320 | 276 |
| switch2 | ether2 | 7.712 | 42.715 | 75 | 77 |
| switch2 | ether3 | 7.712 | 42.715 | 866 | 1209 |
| switch2 | ether4 | 7.712 | 42.715 | 1214 | 863 |
| switch2 | access-switch | 7.712 | 42.715 | 866 | 1209 |
| switch2 | bridge | 7.712 | 42.715 | 4 | 0 |
| switch2 | host2 | 7.712 | 42.715 | 1214 | 863 |
| switch2 | lo | 7.712 | 42.715 | 1 | 1 |
| switch2 | mgmt | 7.712 | 42.715 | 322 | 275 |
| access-switch | ether1 | 7.712 | 42.716 | 309 | 275 |
| access-switch | ether2 | 7.712 | 42.716 | 208 | 546 |
| access-switch | ether3 | 7.712 | 42.716 | 1210 | 866 |
| access-switch | ether4 | 7.712 | 42.716 | 1355 | 1350 |
| access-switch | lo | 7.712 | 42.716 | 1 | 1 |
| access-switch | mgmt | 7.712 | 42.716 | 310 | 272 |
| access-switch | uplink | 7.712 | 42.716 | 1418 | 1412 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 41.973 | 44.973 | 27 | 23 |
| switch1 | ether2 | 41.973 | 44.973 | 8 | 8 |
| switch1 | ether3 | 41.973 | 44.973 | 89 | 31 |
| switch1 | ether4 | 41.973 | 44.973 | 31 | 89 |
| switch1 | access-switch | 41.973 | 44.973 | 89 | 31 |
| switch1 | host2 | 41.973 | 44.973 | 31 | 89 |
| switch1 | mgmt | 41.973 | 44.973 | 27 | 23 |
| switch2 | ether1 | 42.715 | 45.716 | 23 | 21 |
| switch2 | ether2 | 42.715 | 45.716 | 8 | 13 |
| switch2 | ether3 | 42.715 | 45.716 | 33 | 90 |
| switch2 | ether4 | 42.715 | 45.716 | 91 | 33 |
| switch2 | access-switch | 42.715 | 45.716 | 33 | 90 |
| switch2 | host2 | 42.715 | 45.716 | 91 | 33 |
| switch2 | mgmt | 42.715 | 45.716 | 23 | 21 |
| access-switch | ether1 | 42.716 | 45.716 | 27 | 16 |
| access-switch | ether2 | 42.716 | 45.716 | 31 | 93 |
| access-switch | ether3 | 42.716 | 45.716 | 89 | 33 |
| access-switch | ether4 | 42.716 | 45.716 | 119 | 115 |
| access-switch | mgmt | 42.716 | 45.716 | 27 | 16 |
| access-switch | uplink | 42.716 | 45.716 | 120 | 126 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 460 samples, 0 unreachable, longest interval 0.119475 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.088 | 4.116 | 128 | 55 |
| host2 | eth2 | -0.088 | 4.116 | 47 | 131 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 4.116 | 8.122 | 120 | 44 |
| host2 | eth2 | 4.116 | 8.122 | 44 | 122 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 8.122 | 42.709 | 534 | 201 |
| host2 | eth2 | 8.122 | 42.709 | 860 | 1204 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 42.709 | 45.712 | 90 | 37 |
| host2 | eth2 | 42.709 | 45.712 | 33 | 91 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.735 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.193 | state | lab state before the test, try 1: fail |
| -0.960 | state | lab state before the test, try 2: pass |
| -0.924 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.880 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.837 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.831 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.290 | state | check before the steps: pass |
| -0.290 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.290 | state | All three switches run with spanning tree off. pass |
| -0.290 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.290 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.290 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.290 | state | watching host bonds on host2 |
| -0.289 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.289 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.289 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.288 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:1d:19:03 |
| -0.288 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:1d:19:03 |
| -0.074 | capture | started at access-switch:eth1 |
| -0.074 | capture | started at access-switch:eth2 |
| -0.074 | capture | started at host1:eth1 |
| -0.074 | capture | started at host1:via-switch1 |
| -0.074 | capture | started at host1:via-switch2 |
| -0.074 | capture | started at host2:bond0 |
| -0.074 | capture | started at host2:eth1 |
| -0.074 | capture | started at host2:eth2 |
| -0.073 | capture | started at switch1:eth1 |
| -0.073 | capture | started at switch2:eth1 |
| -0.019 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.015 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.011 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.008 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.209 | quiet window | clean |
| 4.209 | step | Baseline |
| 8.210 | step | Reboot switch1 with its cables down |
| 8.337 | reboot | dispatching the reboot to switch1 |
| 8.389 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.389 | switch2 log | bridge,warning "bridge" peer link down |
| 8.390 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.390 | switch1 log | bridge,warning "bridge" peer link down |
| 8.393 | reboot | switch1 command returned: accepted |
| 8.522 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 0 of 3, host2:eth1 3 of 3, host2:eth2 0 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 8.602 | host1-via-switch1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.311 s, request absent at destination; lost requests seen at access-switch:eth1 2 of 2, access-switch:eth2 0 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.610 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 2 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2; lost replies seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.654 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.712 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.712 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.723 | host2 eth1 | carrier yes → no; between 8.622 and 8.790 s |
| 8.758 | cable | switch1:eth3 set down |
| 8.764 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 4 ms |
| 8.768 | cable | switch1:eth1 set down |
| 8.768 | cable | switch1:eth1 down at both ends |
| 8.772 | cable | switch1:eth2 set down |
| 8.772 | cable | switch1:eth2 down at both ends |
| 8.924 | host2 eth1 | eligible yes → no; between 8.823 and 8.988 s |
| 8.925 | switch2 log | interface,info ether2 link down |
| 9.024 | access-switch log | interface,info ether2 link down |
| 14.716 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.193 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 15.194 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 15.201 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 15.230 | host2 eth1 | carrier no → yes; between 15.129 and 15.285 s |
| 15.238 | cable | switch1:eth3 set up |
| 15.245 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 7 ms |
| 15.247 | cable | switch1:eth1 set up |
| 15.247 | cable | switch1:eth1 up at both ends |
| 15.253 | cable | switch1:eth2 set up |
| 15.253 | cable | switch1:eth2 up at both ends |
| 15.330 | host2 eth1 | aggregator 2 → 1, partner system 52:54:00:1d:19:03 → 00:00:00:00:00:00; between 15.230 and 15.380 s |
| 15.918 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 16.019 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 20.999 | recovery | full lab state after reboot of switch1: fail |
| 21.196 | switch1 log | bridge,warning "bridge" peer link down |
| 23.355 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:1d:19:03; between 23.254 and 23.420 s |
| 23.397 | switch1 log | interface,info access-switch link up |
| 23.403 | switch1 log | interface,info host2 link up |
| 23.455 | host2 eth1 | aggregator 1 → 2; between 23.354 and 23.520 s |
| 23.714 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.971 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.195 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 24.195 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 25.762 | host1-via-switch1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 25.786 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 26.058 | host2 eth1 | eligible no → yes; between 25.957 and 26.107 s |
| 26.739 | recovery | full lab state after reboot of switch1: pass |
| 42.739 | step | Reboot recovery |
| 45.740 | state | MLAG-state sampling stopped |
| 45.766 | state | host-bond sampling stopped |
| 45.767 | steps | last step ended |
| 46.905 | state | check after the steps: pass |
| 46.905 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 46.905 | state | All three switches run with spanning tree off. pass |
| 46.905 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 46.905 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 46.905 | streams | measurement ended; captures wait for final replies |
| 47.422 | stopped | captures and streams stopped |
| 47.455 | access-switch log | script,info networka primary-reboot-cables-down end |
| 47.502 | switch1 log | script,info networka primary-reboot-cables-down end |
| 47.533 | switch2 log | script,info networka primary-reboot-cables-down end |
| 47.541 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
