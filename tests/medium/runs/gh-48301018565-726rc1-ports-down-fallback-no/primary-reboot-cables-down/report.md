# PASS — primary-reboot-cables-down

Reboot switch1 in its checked MLAG primary role with its cables following the switch as the ports of a switch on hardware do: up while RouterOS shuts down, down when the guest resets, and each back when the booted RouterOS starts that port. Measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 2 at one ping every 100 ms | 0.10403 to 0.312007 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 1 at one ping every 100 ms | 0 to 0.208207 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 2 at one ping every 100 ms | 0.10399 to 0.309862 s | pass |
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

- Uptime before dispatch was 57 s. The switch reported 18 s at +22.0426 s.
- QEMU reported the switch's reset at +0.300311 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.382107 s.
- The switch started its port behind switch1:eth1 at +16.938 s, and that cable was up at both ends by +16.9985 s.
- The switch started its port behind switch1:eth2 at +16.9397 s, and that cable was up at both ends by +16.9956 s.
- The switch started its port behind switch1:eth3 at +16.9462 s, and that cable was up at both ends by +16.9966 s.
- Full lab state was pass at +22.7835 s, against a 60 s limit.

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

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 39 samples, 4 unreachable, longest interval 5.00498 s.
- switch2 · 51 samples, 0 unreachable, longest interval 1.00036 s.
- access-switch · 51 samples, 0 unreachable, longest interval 1.0003 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.715 s; first unreachable sample: switch1 at 8.714 s; traffic back: host1-to-host2 at 8.526 s, host2-to-host1 at 8.502 s, host1-via-switch1-to-host2 at 8.590 s, host1-via-switch2-to-host2 no outage; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.287 | 3.713 | 71 | 62 |
| switch1 | ether2 | -0.287 | 3.713 | 29 | 29 |
| switch1 | ether3 | -0.287 | 3.713 | 126 | 51 |
| switch1 | ether4 | -0.287 | 3.713 | 55 | 119 |
| switch1 | access-switch | -0.287 | 3.713 | 126 | 51 |
| switch1 | host2 | -0.287 | 3.713 | 55 | 119 |
| switch1 | lo | -0.287 | 3.713 | 1 | 1 |
| switch1 | mgmt | -0.287 | 3.713 | 73 | 64 |
| switch2 | ether1 | -0.287 | 3.714 | 72 | 65 |
| switch2 | ether2 | -0.287 | 3.714 | 31 | 31 |
| switch2 | ether3 | -0.287 | 3.714 | 52 | 124 |
| switch2 | ether4 | -0.287 | 3.714 | 129 | 48 |
| switch2 | access-switch | -0.287 | 3.714 | 52 | 124 |
| switch2 | host2 | -0.287 | 3.714 | 129 | 48 |
| switch2 | lo | -0.287 | 3.714 | 1 | 1 |
| switch2 | mgmt | -0.287 | 3.714 | 75 | 67 |
| access-switch | ether1 | -0.285 | 3.715 | 69 | 63 |
| access-switch | ether2 | -0.285 | 3.715 | 52 | 129 |
| access-switch | ether3 | -0.285 | 3.715 | 126 | 53 |
| access-switch | ether4 | -0.285 | 3.715 | 164 | 154 |
| access-switch | lo | -0.285 | 3.715 | 1 | 1 |
| access-switch | mgmt | -0.285 | 3.715 | 71 | 65 |
| access-switch | uplink | -0.285 | 3.715 | 178 | 182 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.713 | 7.714 | 33 | 25 |
| switch1 | ether2 | 3.713 | 7.714 | 10 | 10 |
| switch1 | ether3 | 3.713 | 7.714 | 121 | 44 |
| switch1 | ether4 | 3.713 | 7.714 | 43 | 122 |
| switch1 | access-switch | 3.713 | 7.714 | 121 | 44 |
| switch1 | host2 | 3.713 | 7.714 | 43 | 122 |
| switch1 | mgmt | 3.713 | 7.714 | 33 | 25 |
| switch2 | ether1 | 3.714 | 7.714 | 34 | 29 |
| switch2 | ether2 | 3.714 | 7.714 | 10 | 10 |
| switch2 | ether3 | 3.714 | 7.714 | 42 | 123 |
| switch2 | ether4 | 3.714 | 7.714 | 122 | 43 |
| switch2 | access-switch | 3.714 | 7.714 | 42 | 123 |
| switch2 | host2 | 3.714 | 7.714 | 122 | 43 |
| switch2 | mgmt | 3.714 | 7.714 | 33 | 29 |
| access-switch | ether1 | 3.715 | 7.715 | 32 | 31 |
| access-switch | ether2 | 3.715 | 7.715 | 44 | 120 |
| access-switch | ether3 | 3.715 | 7.715 | 122 | 42 |
| access-switch | ether4 | 3.715 | 7.715 | 156 | 158 |
| access-switch | mgmt | 3.715 | 7.715 | 32 | 31 |
| access-switch | uplink | 3.715 | 7.715 | 166 | 162 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.714 | 46.964 | 284 | 236 |
| switch1 | ether2 | 7.714 | 46.964 | 78 | 76 |
| switch1 | ether3 | 7.714 | 46.964 | 536 | 195 |
| switch1 | ether4 | 7.714 | 46.964 | 202 | 525 |
| switch1 | access-switch | 7.714 | 46.964 | 536 | 195 |
| switch1 | bridge | 7.714 | 46.964 | 2 | 0 |
| switch1 | host2 | 7.714 | 46.964 | 202 | 525 |
| switch1 | lo | 7.714 | 46.964 | 2 | 2 |
| switch1 | mgmt | 7.714 | 46.964 | 260 | 220 |
| switch2 | ether1 | 7.714 | 46.718 | 339 | 305 |
| switch2 | ether2 | 7.714 | 46.718 | 82 | 86 |
| switch2 | ether3 | 7.714 | 46.718 | 1005 | 1364 |
| switch2 | ether4 | 7.714 | 46.718 | 1369 | 1001 |
| switch2 | access-switch | 7.714 | 46.718 | 1005 | 1364 |
| switch2 | bridge | 7.714 | 46.718 | 4 | 0 |
| switch2 | host2 | 7.714 | 46.718 | 1369 | 1001 |
| switch2 | lo | 7.714 | 46.718 | 1 | 1 |
| switch2 | mgmt | 7.714 | 46.718 | 340 | 302 |
| access-switch | ether1 | 7.715 | 46.719 | 334 | 306 |
| access-switch | ether2 | 7.715 | 46.719 | 211 | 577 |
| access-switch | ether3 | 7.715 | 46.719 | 1364 | 1005 |
| access-switch | ether4 | 7.715 | 46.719 | 1517 | 1507 |
| access-switch | lo | 7.715 | 46.719 | 1 | 1 |
| access-switch | mgmt | 7.715 | 46.719 | 335 | 303 |
| access-switch | uplink | 7.715 | 46.719 | 1575 | 1582 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 46.964 | 49.965 | 24 | 24 |
| switch1 | ether2 | 46.964 | 49.965 | 6 | 6 |
| switch1 | ether3 | 46.964 | 49.965 | 89 | 32 |
| switch1 | ether4 | 46.964 | 49.965 | 31 | 89 |
| switch1 | access-switch | 46.964 | 49.965 | 89 | 32 |
| switch1 | host2 | 46.964 | 49.965 | 31 | 89 |
| switch1 | mgmt | 46.964 | 49.965 | 24 | 24 |
| switch2 | ether1 | 46.718 | 49.718 | 24 | 22 |
| switch2 | ether2 | 46.718 | 49.718 | 6 | 6 |
| switch2 | ether3 | 46.718 | 49.718 | 32 | 91 |
| switch2 | ether4 | 46.718 | 49.718 | 91 | 33 |
| switch2 | access-switch | 46.718 | 49.718 | 32 | 91 |
| switch2 | host2 | 46.718 | 49.718 | 91 | 33 |
| switch2 | mgmt | 46.718 | 49.718 | 24 | 22 |
| access-switch | ether1 | 46.719 | 49.719 | 24 | 23 |
| access-switch | ether2 | 46.719 | 49.719 | 32 | 90 |
| access-switch | ether3 | 46.719 | 49.719 | 91 | 32 |
| access-switch | ether4 | 46.719 | 49.719 | 117 | 117 |
| access-switch | mgmt | 46.719 | 49.719 | 24 | 23 |
| access-switch | uplink | 46.719 | 49.719 | 123 | 122 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 503 samples, 0 unreachable, longest interval 0.128057 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.086 | 4.118 | 128 | 52 |
| host2 | eth2 | -0.086 | 4.118 | 48 | 134 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 4.118 | 8.122 | 120 | 44 |
| host2 | eth2 | 4.118 | 8.122 | 43 | 121 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 8.122 | 47.004 | 560 | 218 |
| host2 | eth2 | 8.122 | 47.004 | 1001 | 1366 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 47.004 | 50.007 | 90 | 32 |
| host2 | eth2 | 47.004 | 50.007 | 32 | 90 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.705 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.171 | state | lab state before the test, try 1: fail |
| -0.938 | state | lab state before the test, try 2: pass |
| -0.916 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.881 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.831 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.828 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.288 | state | check before the steps: pass |
| -0.288 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.288 | state | All three switches run with spanning tree off. pass |
| -0.288 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.288 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.287 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.287 | state | watching host bonds on host2 |
| -0.287 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.287 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.286 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:8a:c4:03 |
| -0.286 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:8a:c4:03 |
| -0.285 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.071 | capture | started at access-switch:eth1 |
| -0.071 | capture | started at access-switch:eth2 |
| -0.071 | capture | started at host1:eth1 |
| -0.071 | capture | started at host1:via-switch1 |
| -0.071 | capture | started at host1:via-switch2 |
| -0.071 | capture | started at host2:bond0 |
| -0.071 | capture | started at host2:eth1 |
| -0.071 | capture | started at host2:eth2 |
| -0.071 | capture | started at switch1:eth1 |
| -0.071 | capture | started at switch2:eth1 |
| -0.017 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.013 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.010 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.007 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.135 | quiet window | clean |
| 4.136 | step | Baseline |
| 8.136 | step | Reboot switch1 with its cables down |
| 8.243 | reboot | dispatching the reboot to switch1 |
| 8.286 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.286 | switch2 log | bridge,warning "bridge" peer link down |
| 8.287 | reboot | switch1 command returned: accepted |
| 8.289 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.289 | switch1 log | bridge,warning "bridge" peer link down |
| 8.422 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 2 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2; lost replies seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.486 | host1-via-switch1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.31 s, request absent at destination; lost requests seen at access-switch:eth1 2 of 2, access-switch:eth2 0 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.502 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 8.543 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.607 | cable | switch1:eth3 set down |
| 8.612 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 5 ms |
| 8.620 | cable | switch1:eth1 set down |
| 8.620 | cable | switch1:eth1 down at both ends |
| 8.622 | host2 eth1 | carrier yes → no; between 8.522 and 8.678 s |
| 8.625 | cable | switch1:eth2 set down |
| 8.625 | cable | switch1:eth2 down at both ends |
| 8.714 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.715 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.722 | host2 eth1 | eligible yes → no; between 8.622 and 8.787 s |
| 8.971 | switch2 log | interface,info ether2 link down |
| 9.123 | access-switch log | interface,info ether2 link down |
| 23.716 | switch2 MLAG | mlag-state peer port not running, mlag-active-role — |
| 24.726 | switch1 MLAG | mlag-state peer port not running, mlag-active-role — |
| 25.181 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 25.182 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 25.189 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 25.231 | cable | switch1:eth3 set up |
| 25.238 | cable | switch1:eth2 set up |
| 25.238 | cable | switch1:eth2 up at both ends |
| 25.238 | host2 eth1 | carrier no → yes; between 25.137 and 25.304 s |
| 25.239 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 8 ms |
| 25.241 | cable | switch1:eth1 set up |
| 25.241 | cable | switch1:eth1 up at both ends |
| 25.339 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:8a:c4:03 → 00:00:00:00:00:00; between 25.238 and 25.393 s |
| 25.971 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 26.132 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 26.177 | switch1 log | interface,info lo link up |
| 26.177 | switch1 log | interface,info mgmt link up |
| 26.177 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 26.189 | switch1 log | interface,info access-switch link up |
| 26.197 | switch1 log | interface,info host2 link up |
| 26.338 | switch1 log | script,error collector logging could not find the active management route |
| 26.439 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:8a:c4:03; between 26.339 and 26.504 s |
| 26.716 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 26.962 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 27.176 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 27.176 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 28.841 | host2 eth1 | eligible no → yes; between 28.741 and 28.906 s |
| 31.026 | recovery | full lab state after reboot of switch1: pass |
| 47.027 | step | Reboot recovery |
| 50.027 | state | MLAG-state sampling stopped |
| 50.051 | state | host-bond sampling stopped |
| 50.052 | steps | last step ended |
| 51.202 | state | check after the steps: pass |
| 51.202 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 51.202 | state | All three switches run with spanning tree off. pass |
| 51.202 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 51.202 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 51.202 | streams | measurement ended; captures wait for final replies |
| 51.713 | stopped | captures and streams stopped |
| 51.752 | access-switch log | script,info networka primary-reboot-cables-down end |
| 51.794 | switch1 log | script,info networka primary-reboot-cables-down end |
| 51.825 | switch2 log | script,info networka primary-reboot-cables-down end |
| 51.826 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
