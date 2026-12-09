# FAIL — primary-reboot-cables-down

Reboot switch1 in its checked MLAG primary role with its cables down from its first missed SSH greeting, right after the reboot command returns, until the greeting returns. Measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

- Step Reboot switch1 with its cables down is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 3 at one ping every 100 ms | 0.208046 to 0.42015 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 3 at one ping every 100 ms | 0.212026 to 0.416976 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 4 at one ping every 100 ms | 0.208007 to 0.420379 s | pass |
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 0 s | 3 at one ping every 100 ms | 0.208016 to 0.420849 s | fail |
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

- Uptime before dispatch was 57 s. The switch reported 18 s at +21.9064 s.
- The switch stopped answering at +0.0547315 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.118292 s. It answered again at +16.8118 s, and the cables were up by +16.8713 s.
- The connection that got the greeting was opened at +13.7414 s, made at +16.8004 s and got it at +16.8114 s, 0.0109952 s after it was made.
- Full lab state was pass at +22.6207 s, against a 60 s limit.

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

- switch1 · 38 samples, 4 unreachable, longest interval 5.00522 s.
- switch2 · 50 samples, 0 unreachable, longest interval 1.00011 s.
- access-switch · 50 samples, 0 unreachable, longest interval 1.00013 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.868 s; first unreachable sample: switch1 at 8.868 s; traffic back: host1-to-host2 at 8.600 s, host2-to-host1 at 8.617 s, host1-via-switch1-to-host2 at 8.624 s, host1-via-switch2-to-host2 at 8.624 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.133 | 3.867 | 71 | 62 |
| switch1 | ether2 | -0.133 | 3.867 | 31 | 29 |
| switch1 | ether3 | -0.133 | 3.867 | 129 | 54 |
| switch1 | ether4 | -0.133 | 3.867 | 58 | 126 |
| switch1 | access-switch | -0.133 | 3.867 | 129 | 54 |
| switch1 | host2 | -0.133 | 3.867 | 58 | 126 |
| switch1 | lo | -0.133 | 3.867 | 1 | 1 |
| switch1 | mgmt | -0.133 | 3.867 | 73 | 64 |
| switch2 | ether1 | -0.133 | 3.868 | 71 | 61 |
| switch2 | ether2 | -0.133 | 3.868 | 27 | 27 |
| switch2 | ether3 | -0.133 | 3.868 | 53 | 128 |
| switch2 | ether4 | -0.133 | 3.868 | 133 | 49 |
| switch2 | access-switch | -0.133 | 3.868 | 53 | 128 |
| switch2 | host2 | -0.133 | 3.868 | 133 | 49 |
| switch2 | lo | -0.133 | 3.868 | 1 | 1 |
| switch2 | mgmt | -0.133 | 3.868 | 73 | 63 |
| access-switch | ether1 | -0.132 | 3.868 | 69 | 60 |
| access-switch | ether2 | -0.132 | 3.868 | 54 | 129 |
| access-switch | ether3 | -0.132 | 3.868 | 130 | 55 |
| access-switch | ether4 | -0.132 | 3.868 | 170 | 160 |
| access-switch | lo | -0.132 | 3.868 | 1 | 1 |
| access-switch | mgmt | -0.132 | 3.868 | 71 | 62 |
| access-switch | uplink | -0.132 | 3.868 | 184 | 184 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.867 | 7.868 | 34 | 28 |
| switch1 | ether2 | 3.867 | 7.868 | 12 | 12 |
| switch1 | ether3 | 3.867 | 7.868 | 120 | 44 |
| switch1 | ether4 | 3.867 | 7.868 | 43 | 119 |
| switch1 | access-switch | 3.867 | 7.868 | 120 | 44 |
| switch1 | host2 | 3.867 | 7.868 | 43 | 119 |
| switch1 | mgmt | 3.867 | 7.868 | 34 | 28 |
| switch2 | ether1 | 3.868 | 7.868 | 30 | 29 |
| switch2 | ether2 | 3.868 | 7.868 | 12 | 12 |
| switch2 | ether3 | 3.868 | 7.868 | 42 | 121 |
| switch2 | ether4 | 3.868 | 7.868 | 120 | 42 |
| switch2 | access-switch | 3.868 | 7.868 | 42 | 121 |
| switch2 | host2 | 3.868 | 7.868 | 120 | 42 |
| switch2 | mgmt | 3.868 | 7.868 | 30 | 28 |
| access-switch | ether1 | 3.868 | 7.868 | 34 | 32 |
| access-switch | ether2 | 3.868 | 7.868 | 44 | 120 |
| access-switch | ether3 | 3.868 | 7.868 | 122 | 42 |
| access-switch | ether4 | 3.868 | 7.868 | 155 | 158 |
| access-switch | mgmt | 3.868 | 7.868 | 34 | 31 |
| access-switch | uplink | 3.868 | 7.868 | 166 | 162 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.868 | 46.132 | 308 | 491 |
| switch1 | ether2 | 7.868 | 46.132 | 75 | 77 |
| switch1 | ether3 | 7.868 | 46.132 | 550 | 202 |
| switch1 | ether4 | 7.868 | 46.132 | 202 | 539 |
| switch1 | access-switch | 7.868 | 46.132 | 550 | 202 |
| switch1 | bridge | 7.868 | 46.132 | 2 | 0 |
| switch1 | host2 | 7.868 | 46.132 | 202 | 539 |
| switch1 | lo | 7.868 | 46.132 | 2 | 2 |
| switch1 | mgmt | 7.868 | 46.132 | 280 | 239 |
| switch2 | ether1 | 7.868 | 45.871 | 332 | 299 |
| switch2 | ether2 | 7.868 | 45.871 | 80 | 81 |
| switch2 | ether3 | 7.868 | 45.871 | 967 | 1328 |
| switch2 | ether4 | 7.868 | 45.871 | 1323 | 965 |
| switch2 | access-switch | 7.868 | 45.871 | 967 | 1328 |
| switch2 | bridge | 7.868 | 45.871 | 4 | 0 |
| switch2 | host2 | 7.868 | 45.871 | 1323 | 965 |
| switch2 | lo | 7.868 | 45.871 | 1 | 1 |
| switch2 | mgmt | 7.868 | 45.871 | 334 | 298 |
| access-switch | ether1 | 7.868 | 45.871 | 328 | 295 |
| access-switch | ether2 | 7.868 | 45.871 | 207 | 566 |
| access-switch | ether3 | 7.868 | 45.871 | 1327 | 967 |
| access-switch | ether4 | 7.868 | 45.871 | 1469 | 1464 |
| access-switch | lo | 7.868 | 45.871 | 1 | 1 |
| access-switch | mgmt | 7.868 | 45.871 | 329 | 293 |
| access-switch | uplink | 7.868 | 45.871 | 1534 | 1533 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 46.132 | 49.132 | 24 | 24 |
| switch1 | ether2 | 46.132 | 49.132 | 6 | 8 |
| switch1 | ether3 | 46.132 | 49.132 | 91 | 33 |
| switch1 | ether4 | 46.132 | 49.132 | 33 | 91 |
| switch1 | access-switch | 46.132 | 49.132 | 91 | 33 |
| switch1 | host2 | 46.132 | 49.132 | 33 | 91 |
| switch1 | mgmt | 46.132 | 49.132 | 24 | 24 |
| switch2 | ether1 | 45.871 | 48.871 | 27 | 28 |
| switch2 | ether2 | 45.871 | 48.871 | 7 | 6 |
| switch2 | ether3 | 45.871 | 48.871 | 33 | 91 |
| switch2 | ether4 | 45.871 | 48.871 | 92 | 33 |
| switch2 | access-switch | 45.871 | 48.871 | 33 | 91 |
| switch2 | host2 | 45.871 | 48.871 | 92 | 33 |
| switch2 | mgmt | 45.871 | 48.871 | 27 | 28 |
| access-switch | ether1 | 45.871 | 48.872 | 24 | 23 |
| access-switch | ether2 | 45.871 | 48.872 | 33 | 91 |
| access-switch | ether3 | 45.871 | 48.872 | 91 | 33 |
| access-switch | ether4 | 45.871 | 48.872 | 118 | 119 |
| access-switch | mgmt | 45.871 | 48.872 | 24 | 23 |
| access-switch | uplink | 45.871 | 48.872 | 124 | 124 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 500 samples, 0 unreachable, longest interval 0.11905 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.031 | 4.073 | 121 | 48 |
| host2 | eth2 | -0.031 | 4.073 | 43 | 126 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 4.073 | 8.077 | 123 | 45 |
| host2 | eth2 | 4.073 | 8.077 | 44 | 124 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 8.077 | 46.835 | 573 | 219 |
| host2 | eth2 | 8.077 | 46.835 | 972 | 1344 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 46.835 | 49.838 | 88 | 31 |
| host2 | eth2 | 46.835 | 49.838 | 32 | 90 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.541 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.005 | state | lab state before the test, try 1: fail |
| -0.772 | state | lab state before the test, try 2: pass |
| -0.749 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.714 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.680 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.679 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.134 | state | check before the steps: pass |
| -0.134 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.134 | state | All three switches run with spanning tree off. pass |
| -0.134 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.134 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.133 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.133 | state | watching host bonds on host2 |
| -0.133 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.133 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.132 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.131 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:ea:0c:03 |
| -0.131 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:ea:0c:03 |
| -0.069 | capture | started at access-switch:eth1 |
| -0.069 | capture | started at access-switch:eth2 |
| -0.069 | capture | started at host1:eth1 |
| -0.069 | capture | started at host1:via-switch1 |
| -0.069 | capture | started at host1:via-switch2 |
| -0.069 | capture | started at host2:bond0 |
| -0.069 | capture | started at host2:eth1 |
| -0.069 | capture | started at host2:eth2 |
| -0.015 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.012 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.009 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.006 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.158 | quiet window | clean |
| 4.158 | step | Baseline |
| 8.158 | step | Reboot switch1 with its cables down |
| 8.248 | reboot | dispatching the reboot to switch1 |
| 8.288 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.289 | switch2 log | bridge,warning "bridge" peer link down |
| 8.290 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.290 | switch1 log | bridge,warning "bridge" peer link down |
| 8.291 | reboot | switch1 command returned: accepted |
| 8.303 | reboot | switch1 stopped answering; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.354 | cable | switch1:eth3 set down |
| 8.359 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 4 ms |
| 8.364 | cable | switch1:eth1 set down |
| 8.364 | cable | switch1:eth1 down at both ends |
| 8.366 | cable | switch1:eth2 set down |
| 8.366 | cable | switch1:eth2 down at both ends |
| 8.377 | host2 eth1 | carrier yes → no; between 8.277 and 8.442 s |
| 8.392 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.42 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 8.405 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.212 to 0.417 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 0 of 3, host2:eth1 0 of 3, host2:eth2 3 of 3 |
| 8.416 | host1-via-switch2-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.421 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 8.416 | host1-via-switch1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.42 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 8.477 | host2 eth1 | eligible yes → no; between 8.377 and 8.542 s |
| 8.577 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:ea:0c:03 → 52:54:00:6c:f0:03; between 8.477 and 8.642 s |
| 8.661 | switch2 log | interface,info ether2 link down |
| 8.868 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.868 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 9.206 | access-switch log | interface,info ether2 link down |
| 23.869 | switch2 MLAG | mlag-state peer port not running, mlag-active-role — |
| 24.883 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.060 | reboot | switch1 answers again, greeting 0.0109952 s after its connection was made; setting its cables up |
| 25.091 | host2 eth1 | carrier no → yes; between 24.990 and 25.147 s |
| 25.110 | cable | switch1:eth3 set up |
| 25.117 | cable | switch1:eth1 set up |
| 25.117 | cable | switch1:eth1 up at both ends |
| 25.119 | cable | switch1:eth2 set up |
| 25.119 | cable | switch1:eth2 up at both ends |
| 25.119 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 9 ms |
| 25.207 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 25.209 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 25.291 | host2 eth1 | partner system 52:54:00:ea:0c:03 → 00:00:00:00:00:00; between 25.191 and 25.340 s |
| 25.664 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 25.673 | switch1 log | interface,info access-switch link up |
| 25.679 | switch1 log | interface,info host2 link up |
| 25.692 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:ea:0c:03; between 25.591 and 25.746 s |
| 25.692 | host2 eth2 | partner system 52:54:00:6c:f0:03 → 52:54:00:ea:0c:03; between 25.591 and 25.746 s |
| 25.792 | host2 eth2 | aggregator 2 → 1; between 25.691 and 25.846 s |
| 25.869 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 26.204 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 26.204 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 28.074 | host1-via-switch1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1 |
| 28.294 | host2 eth1 | eligible no → yes; between 28.193 and 28.348 s |
| 30.869 | recovery | full lab state after reboot of switch1: pass |
| 46.869 | step | Reboot recovery |
| 49.869 | state | MLAG-state sampling stopped |
| 49.892 | state | host-bond sampling stopped |
| 49.892 | steps | last step ended |
| 51.013 | state | check after the steps: pass |
| 51.013 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 51.013 | state | All three switches run with spanning tree off. pass |
| 51.013 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 51.013 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 51.013 | streams | measurement ended; captures wait for final replies |
| 51.525 | stopped | captures and streams stopped |
| 51.554 | access-switch log | script,info networka primary-reboot-cables-down end |
| 51.589 | switch1 log | script,info networka primary-reboot-cables-down end |
| 51.623 | switch2 log | script,info networka primary-reboot-cables-down end |
| 51.633 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
