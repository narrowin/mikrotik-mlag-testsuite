# FAIL — primary-reboot-cables-down

Reboot switch1 in its checked MLAG primary role with its cables following the switch as the ports of a switch on hardware do: up while RouterOS shuts down, down when the guest resets, and each back when the booted RouterOS starts that port. Measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

- Step Reboot switch1 with its cables down is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 6 at one ping every 100 ms | 0.519012 to 0.731308 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 6 at one ping every 100 ms | 0.520002 to 0.728014 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 7 at one ping every 100 ms | 0.520012 to 0.731132 s | pass |
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 0 s | 6 at one ping every 100 ms | 0.520082 to 0.728015 s | fail |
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

- Uptime before dispatch was 56 s. The switch reported 7 s at +10.0851 s.
- QEMU reported the switch's reset at +0.278188 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.354565 s.
- The switch started its port behind switch1:eth1 at +5.00093 s, and that cable was up at both ends by +5.04109 s.
- The switch started its port behind switch1:eth2 at +5.00137 s, and that cable was up at both ends by +5.03963 s.
- The switch started its port behind switch1:eth3 at +5.00341 s, and that cable was up at both ends by +5.03709 s.
- Full lab state was pass at +22.2579 s, against a 60 s limit.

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

- switch1 · 46 samples, 2 unreachable, longest interval 5.00438 s.
- switch2 · 50 samples, 0 unreachable, longest interval 1.00017 s.
- access-switch · 50 samples, 0 unreachable, longest interval 1.00025 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.748 s; first unreachable sample: switch1 at 8.748 s; traffic back: host1-to-host2 at 8.836 s, host2-to-host1 at 8.828 s, host1-via-switch1-to-host2 at 8.836 s, host1-via-switch2-to-host2 at 8.836 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.253 | 3.748 | 72 | 62 |
| switch1 | ether2 | -0.253 | 3.748 | 30 | 30 |
| switch1 | ether3 | -0.253 | 3.748 | 124 | 51 |
| switch1 | ether4 | -0.253 | 3.748 | 55 | 120 |
| switch1 | access-switch | -0.253 | 3.748 | 124 | 51 |
| switch1 | host2 | -0.253 | 3.748 | 55 | 120 |
| switch1 | lo | -0.253 | 3.748 | 1 | 1 |
| switch1 | mgmt | -0.253 | 3.748 | 74 | 64 |
| switch2 | ether1 | -0.253 | 3.748 | 72 | 61 |
| switch2 | ether2 | -0.253 | 3.748 | 30 | 30 |
| switch2 | ether3 | -0.253 | 3.748 | 51 | 126 |
| switch2 | ether4 | -0.253 | 3.748 | 130 | 47 |
| switch2 | access-switch | -0.253 | 3.748 | 51 | 126 |
| switch2 | host2 | -0.253 | 3.748 | 130 | 47 |
| switch2 | lo | -0.253 | 3.748 | 1 | 1 |
| switch2 | mgmt | -0.253 | 3.748 | 74 | 63 |
| access-switch | ether1 | -0.252 | 3.748 | 69 | 58 |
| access-switch | ether2 | -0.252 | 3.748 | 51 | 123 |
| access-switch | ether3 | -0.252 | 3.748 | 126 | 50 |
| access-switch | ether4 | -0.252 | 3.748 | 164 | 155 |
| access-switch | lo | -0.252 | 3.748 | 1 | 1 |
| access-switch | mgmt | -0.252 | 3.748 | 72 | 60 |
| access-switch | uplink | -0.252 | 3.748 | 177 | 173 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.748 | 7.748 | 33 | 27 |
| switch1 | ether2 | 3.748 | 7.748 | 10 | 10 |
| switch1 | ether3 | 3.748 | 7.748 | 120 | 44 |
| switch1 | ether4 | 3.748 | 7.748 | 44 | 120 |
| switch1 | access-switch | 3.748 | 7.748 | 120 | 44 |
| switch1 | host2 | 3.748 | 7.748 | 44 | 120 |
| switch1 | mgmt | 3.748 | 7.748 | 33 | 27 |
| switch2 | ether1 | 3.748 | 7.748 | 34 | 28 |
| switch2 | ether2 | 3.748 | 7.748 | 10 | 10 |
| switch2 | ether3 | 3.748 | 7.748 | 43 | 121 |
| switch2 | ether4 | 3.748 | 7.748 | 121 | 43 |
| switch2 | access-switch | 3.748 | 7.748 | 43 | 121 |
| switch2 | host2 | 3.748 | 7.748 | 121 | 43 |
| switch2 | mgmt | 3.748 | 7.748 | 34 | 28 |
| access-switch | ether1 | 3.748 | 7.748 | 31 | 29 |
| access-switch | ether2 | 3.748 | 7.748 | 44 | 120 |
| access-switch | ether3 | 3.748 | 7.748 | 121 | 43 |
| access-switch | ether4 | 3.748 | 7.748 | 155 | 157 |
| access-switch | mgmt | 3.748 | 7.748 | 30 | 28 |
| access-switch | uplink | 3.748 | 7.748 | 165 | 163 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.748 | 45.971 | 378 | 331 |
| switch1 | ether2 | 7.748 | 45.971 | 83 | 78 |
| switch1 | ether3 | 7.748 | 45.971 | 597 | 225 |
| switch1 | ether4 | 7.748 | 45.971 | 224 | 590 |
| switch1 | access-switch | 7.748 | 45.971 | 597 | 225 |
| switch1 | bridge | 7.748 | 45.971 | 9 | 0 |
| switch1 | host2 | 7.748 | 45.971 | 224 | 590 |
| switch1 | lo | 7.748 | 45.971 | 2 | 2 |
| switch1 | mgmt | 7.748 | 45.971 | 351 | 310 |
| switch2 | ether1 | 7.748 | 45.751 | 351 | 309 |
| switch2 | ether2 | 7.748 | 45.751 | 85 | 93 |
| switch2 | ether3 | 7.748 | 45.751 | 892 | 1296 |
| switch2 | ether4 | 7.748 | 45.751 | 1294 | 892 |
| switch2 | access-switch | 7.748 | 45.751 | 892 | 1296 |
| switch2 | bridge | 7.748 | 45.751 | 4 | 0 |
| switch2 | host2 | 7.748 | 45.751 | 1294 | 892 |
| switch2 | lo | 7.748 | 45.751 | 1 | 1 |
| switch2 | mgmt | 7.748 | 45.751 | 352 | 306 |
| access-switch | ether1 | 7.748 | 45.752 | 342 | 298 |
| access-switch | ether2 | 7.748 | 45.752 | 243 | 636 |
| access-switch | ether3 | 7.748 | 45.752 | 1296 | 892 |
| access-switch | ether4 | 7.748 | 45.752 | 1461 | 1467 |
| access-switch | lo | 7.748 | 45.752 | 1 | 1 |
| access-switch | mgmt | 7.748 | 45.752 | 344 | 297 |
| access-switch | uplink | 7.748 | 45.752 | 1539 | 1528 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 45.971 | 48.971 | 23 | 22 |
| switch1 | ether2 | 45.971 | 48.971 | 6 | 7 |
| switch1 | ether3 | 45.971 | 48.971 | 90 | 32 |
| switch1 | ether4 | 45.971 | 48.971 | 32 | 90 |
| switch1 | access-switch | 45.971 | 48.971 | 90 | 32 |
| switch1 | host2 | 45.971 | 48.971 | 32 | 90 |
| switch1 | mgmt | 45.971 | 48.971 | 23 | 22 |
| switch2 | ether1 | 45.751 | 48.752 | 23 | 20 |
| switch2 | ether2 | 45.751 | 48.752 | 9 | 8 |
| switch2 | ether3 | 45.751 | 48.752 | 30 | 88 |
| switch2 | ether4 | 45.751 | 48.752 | 87 | 31 |
| switch2 | access-switch | 45.751 | 48.752 | 30 | 88 |
| switch2 | host2 | 45.751 | 48.752 | 87 | 31 |
| switch2 | mgmt | 45.751 | 48.752 | 23 | 20 |
| access-switch | ether1 | 45.752 | 48.752 | 24 | 22 |
| access-switch | ether2 | 45.752 | 48.752 | 30 | 87 |
| access-switch | ether3 | 45.752 | 48.752 | 88 | 30 |
| access-switch | ether4 | 45.752 | 48.752 | 112 | 113 |
| access-switch | mgmt | 45.752 | 48.752 | 24 | 22 |
| access-switch | uplink | 45.752 | 48.752 | 118 | 117 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 496 samples, 0 unreachable, longest interval 0.118155 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.052 | 4.053 | 125 | 54 |
| host2 | eth2 | -0.052 | 4.053 | 47 | 134 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 4.053 | 8.057 | 122 | 44 |
| host2 | eth2 | 4.053 | 8.057 | 42 | 122 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 8.057 | 46.359 | 634 | 245 |
| host2 | eth2 | 8.057 | 46.359 | 895 | 1302 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 46.359 | 49.362 | 90 | 31 |
| host2 | eth2 | 46.359 | 49.362 | 32 | 90 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.612 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.119 | state | lab state before the test, try 1: fail |
| -0.889 | state | lab state before the test, try 2: pass |
| -0.856 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.821 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.779 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.776 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.253 | state | check before the steps: pass |
| -0.253 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.253 | state | All three switches run with spanning tree off. pass |
| -0.253 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.253 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.253 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.253 | state | watching host bonds on host2 |
| -0.253 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.253 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.252 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.252 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:b9:9c:03 |
| -0.252 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:b9:9c:03 |
| -0.092 | capture | started at access-switch:eth1 |
| -0.092 | capture | started at access-switch:eth2 |
| -0.092 | capture | started at host1:eth1 |
| -0.092 | capture | started at host1:via-switch1 |
| -0.092 | capture | started at host1:via-switch2 |
| -0.092 | capture | started at host2:bond0 |
| -0.092 | capture | started at host2:eth1 |
| -0.092 | capture | started at host2:eth2 |
| -0.092 | capture | started at switch1:eth1 |
| -0.092 | capture | started at switch2:eth1 |
| -0.038 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.035 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.032 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.030 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.063 | quiet window | clean |
| 4.063 | step | Baseline |
| 8.063 | step | Reboot switch1 with its cables down |
| 8.141 | reboot | dispatching the reboot to switch1 |
| 8.177 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.178 | switch2 log | bridge,warning "bridge" peer link down |
| 8.179 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.179 | switch1 log | bridge,warning "bridge" peer link down |
| 8.181 | reboot | switch1 command returned: accepted |
| 8.257 | host2 eth2 | partner system 52:54:00:b9:9c:03 → 52:54:00:ee:b2:03; between 8.157 and 8.307 s |
| 8.308 | host2-to-host1 | 6 pings lost at one ping every 100 ms, traffic stopped for 0.52 to 0.728 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 6, access-switch:eth2 0 of 6, host2:eth1 2 of 6, host2:eth2 3 of 6, switch1:eth1 0 of 6, switch2:eth1 0 of 6 |
| 8.316 | host1-via-switch2-to-host2 | 6 pings lost at one ping every 100 ms, traffic stopped for 0.52 to 0.728 s, request absent at destination; lost requests seen at access-switch:eth1 2 of 6, access-switch:eth2 3 of 6, host2:eth1 0 of 6, host2:eth2 0 of 6, switch1:eth1 0 of 6, switch2:eth1 0 of 6 |
| 8.316 | host1-via-switch1-to-host2 | 6 pings lost at one ping every 100 ms, traffic stopped for 0.52 to 0.731 s, request absent at destination; lost requests seen at access-switch:eth1 2 of 6, access-switch:eth2 3 of 6, host2:eth1 0 of 6, host2:eth2 0 of 6, switch1:eth1 0 of 6, switch2:eth1 0 of 6 |
| 8.317 | host1-to-host2 | 6 pings lost at one ping every 100 ms, traffic stopped for 0.519 to 0.731 s, request absent at destination; lost requests seen at access-switch:eth1 2 of 6, access-switch:eth2 3 of 6, host2:eth1 0 of 6, host2:eth2 0 of 6, switch1:eth1 0 of 6, switch2:eth1 0 of 6 |
| 8.357 | host2 eth2 | aggregator 2 → 1, eligible yes → no; between 8.257 and 8.406 s |
| 8.419 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.457 | host2 eth1 | carrier yes → no; between 8.357 and 8.512 s |
| 8.493 | cable | switch1:eth3 set down |
| 8.494 | cable | switch1:eth2 set down |
| 8.494 | cable | switch1:eth2 down at both ends |
| 8.494 | cable | switch1:eth1 set down |
| 8.494 | cable | switch1:eth1 down at both ends |
| 8.495 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 3 ms |
| 8.557 | host2 eth1 | eligible yes → no; between 8.457 and 8.622 s |
| 8.748 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.748 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.833 | access-switch log | interface,info ether2 link down |
| 8.958 | host2 eth2 | eligible no → yes; between 8.857 and 9.012 s |
| 9.183 | switch2 log | interface,info ether2 link down |
| 13.142 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 13.142 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 13.144 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 13.162 | host2 eth1 | carrier no → yes; between 13.062 and 13.218 s |
| 13.173 | cable | switch1:eth3 set up |
| 13.178 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 5 ms |
| 13.179 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 13.181 | cable | switch1:eth2 set up |
| 13.181 | cable | switch1:eth2 up at both ends |
| 13.182 | cable | switch1:eth1 set up |
| 13.182 | cable | switch1:eth1 up at both ends |
| 13.362 | host2 eth1 | partner system 52:54:00:b9:9c:03 → 00:00:00:00:00:00; between 13.262 and 13.412 s |
| 13.832 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 14.752 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 18.923 | recovery | full lab state after reboot of switch1: fail |
| 19.142 | switch1 log | bridge,warning "bridge" peer link down |
| 23.188 | switch1 log | interface,info access-switch link up |
| 23.193 | switch1 log | interface,info host2 link up |
| 23.291 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:b9:9c:03; between 23.190 and 23.345 s |
| 23.391 | host2 eth2 | partner system 52:54:00:ee:b2:03 → 52:54:00:b9:9c:03; between 23.290 and 23.440 s |
| 23.491 | host2 eth2 | aggregator 1 → 2; between 23.390 and 23.540 s |
| 23.749 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.969 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.142 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 24.142 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 24.663 | recovery | full lab state after reboot of switch1: fail |
| 25.684 | host1-via-switch1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 25.728 | host2 eth1 | eligible no → yes; between 25.628 and 25.782 s |
| 30.399 | recovery | full lab state after reboot of switch1: pass |
| 46.399 | step | Reboot recovery |
| 49.400 | state | MLAG-state sampling stopped |
| 49.416 | state | host-bond sampling stopped |
| 49.416 | steps | last step ended |
| 50.527 | state | check after the steps: pass |
| 50.527 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 50.527 | state | All three switches run with spanning tree off. pass |
| 50.527 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 50.527 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 50.528 | streams | measurement ended; captures wait for final replies |
| 51.045 | stopped | captures and streams stopped |
| 51.071 | access-switch log | script,info networka primary-reboot-cables-down end |
| 51.101 | switch1 log | script,info networka primary-reboot-cables-down end |
| 51.141 | switch2 log | script,info networka primary-reboot-cables-down end |
| 51.147 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
