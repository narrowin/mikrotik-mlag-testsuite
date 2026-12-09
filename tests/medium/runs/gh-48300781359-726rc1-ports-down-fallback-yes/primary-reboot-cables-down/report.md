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
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 6 at one ping every 100 ms | 0.520019 to 0.728011 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 6 at one ping every 100 ms | 0.520015 to 0.727016 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 7 at one ping every 100 ms | 0.519034 to 0.727011 s | pass |
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 0 s | 5 at one ping every 100 ms | 0.4153 to 0.625004 s | fail |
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

- Uptime before dispatch was 57 s. The switch reported 9 s at +12.8856 s.
- QEMU reported the switch's reset at +0.289156 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.362578 s.
- The switch started its port behind switch1:eth1 at +7.80103 s, and that cable was up at both ends by +7.84127 s.
- The switch started its port behind switch1:eth2 at +7.80151 s, and that cable was up at both ends by +7.83953 s.
- The switch started its port behind switch1:eth3 at +7.80353 s, and that cable was up at both ends by +7.83467 s.
- Full lab state was pass at +19.4006 s, against a 60 s limit.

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

- switch1 · 41 samples, 2 unreachable, longest interval 5.00496 s.
- switch2 · 47 samples, 0 unreachable, longest interval 1.00026 s.
- access-switch · 47 samples, 0 unreachable, longest interval 1.00029 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.778 s; first unreachable sample: switch1 at 8.778 s; traffic back: host1-to-host2 at 8.831 s, host2-to-host1 at 8.831 s, host1-via-switch1-to-host2 at 8.831 s, host1-via-switch2-to-host2 at 8.839 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.223 | 3.777 | 72 | 59 |
| switch1 | ether2 | -0.223 | 3.777 | 26 | 27 |
| switch1 | ether3 | -0.223 | 3.777 | 124 | 50 |
| switch1 | ether4 | -0.223 | 3.777 | 53 | 117 |
| switch1 | access-switch | -0.223 | 3.777 | 124 | 50 |
| switch1 | host2 | -0.223 | 3.777 | 53 | 117 |
| switch1 | lo | -0.223 | 3.777 | 1 | 1 |
| switch1 | mgmt | -0.223 | 3.777 | 74 | 60 |
| switch2 | ether1 | -0.223 | 3.777 | 68 | 58 |
| switch2 | ether2 | -0.223 | 3.777 | 29 | 29 |
| switch2 | ether3 | -0.223 | 3.777 | 50 | 125 |
| switch2 | ether4 | -0.223 | 3.777 | 128 | 46 |
| switch2 | access-switch | -0.223 | 3.777 | 50 | 125 |
| switch2 | host2 | -0.223 | 3.777 | 128 | 46 |
| switch2 | lo | -0.223 | 3.777 | 1 | 1 |
| switch2 | mgmt | -0.223 | 3.777 | 70 | 60 |
| access-switch | ether1 | -0.223 | 3.778 | 67 | 60 |
| access-switch | ether2 | -0.223 | 3.778 | 52 | 128 |
| access-switch | ether3 | -0.223 | 3.778 | 128 | 52 |
| access-switch | ether4 | -0.223 | 3.778 | 165 | 156 |
| access-switch | lo | -0.223 | 3.778 | 1 | 1 |
| access-switch | mgmt | -0.223 | 3.778 | 69 | 62 |
| access-switch | uplink | -0.223 | 3.778 | 180 | 180 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.777 | 7.777 | 32 | 26 |
| switch1 | ether2 | 3.777 | 7.777 | 11 | 11 |
| switch1 | ether3 | 3.777 | 7.777 | 121 | 44 |
| switch1 | ether4 | 3.777 | 7.777 | 44 | 120 |
| switch1 | access-switch | 3.777 | 7.777 | 121 | 44 |
| switch1 | host2 | 3.777 | 7.777 | 44 | 120 |
| switch1 | mgmt | 3.777 | 7.777 | 32 | 26 |
| switch2 | ether1 | 3.777 | 7.778 | 36 | 29 |
| switch2 | ether2 | 3.777 | 7.778 | 11 | 11 |
| switch2 | ether3 | 3.777 | 7.778 | 43 | 121 |
| switch2 | ether4 | 3.777 | 7.778 | 121 | 43 |
| switch2 | access-switch | 3.777 | 7.778 | 43 | 121 |
| switch2 | host2 | 3.777 | 7.778 | 121 | 43 |
| switch2 | mgmt | 3.777 | 7.778 | 36 | 29 |
| access-switch | ether1 | 3.778 | 7.778 | 30 | 27 |
| access-switch | ether2 | 3.778 | 7.778 | 44 | 121 |
| access-switch | ether3 | 3.778 | 7.778 | 121 | 43 |
| access-switch | ether4 | 3.778 | 7.778 | 155 | 157 |
| access-switch | mgmt | 3.778 | 7.778 | 30 | 27 |
| access-switch | uplink | 3.778 | 7.778 | 165 | 164 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.777 | 43.029 | 338 | 286 |
| switch1 | ether2 | 7.777 | 43.029 | 68 | 71 |
| switch1 | ether3 | 7.777 | 43.029 | 533 | 200 |
| switch1 | ether4 | 7.777 | 43.029 | 196 | 530 |
| switch1 | access-switch | 7.777 | 43.029 | 533 | 200 |
| switch1 | bridge | 7.777 | 43.029 | 9 | 0 |
| switch1 | host2 | 7.777 | 43.029 | 196 | 530 |
| switch1 | lo | 7.777 | 43.029 | 1 | 1 |
| switch1 | mgmt | 7.777 | 43.029 | 309 | 264 |
| switch2 | ether1 | 7.778 | 42.781 | 309 | 285 |
| switch2 | ether2 | 7.778 | 42.781 | 74 | 74 |
| switch2 | ether3 | 7.778 | 42.781 | 852 | 1202 |
| switch2 | ether4 | 7.778 | 42.781 | 1202 | 852 |
| switch2 | access-switch | 7.778 | 42.781 | 852 | 1202 |
| switch2 | bridge | 7.778 | 42.781 | 4 | 0 |
| switch2 | host2 | 7.778 | 42.781 | 1202 | 852 |
| switch2 | lo | 7.778 | 42.781 | 1 | 1 |
| switch2 | mgmt | 7.778 | 42.781 | 310 | 282 |
| access-switch | ether1 | 7.778 | 42.782 | 300 | 280 |
| access-switch | ether2 | 7.778 | 42.782 | 206 | 546 |
| access-switch | ether3 | 7.778 | 42.782 | 1202 | 852 |
| access-switch | ether4 | 7.778 | 42.782 | 1338 | 1346 |
| access-switch | lo | 7.778 | 42.782 | 1 | 1 |
| access-switch | mgmt | 7.778 | 42.782 | 301 | 277 |
| access-switch | uplink | 7.778 | 42.782 | 1408 | 1398 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 43.029 | 46.029 | 27 | 23 |
| switch1 | ether2 | 43.029 | 46.029 | 13 | 8 |
| switch1 | ether3 | 43.029 | 46.029 | 92 | 32 |
| switch1 | ether4 | 43.029 | 46.029 | 36 | 87 |
| switch1 | access-switch | 43.029 | 46.029 | 92 | 32 |
| switch1 | host2 | 43.029 | 46.029 | 36 | 87 |
| switch1 | lo | 43.029 | 46.029 | 1 | 1 |
| switch1 | mgmt | 43.029 | 46.029 | 29 | 25 |
| switch2 | ether1 | 42.781 | 45.782 | 23 | 23 |
| switch2 | ether2 | 42.781 | 45.782 | 8 | 8 |
| switch2 | ether3 | 42.781 | 45.782 | 33 | 91 |
| switch2 | ether4 | 42.781 | 45.782 | 92 | 34 |
| switch2 | access-switch | 42.781 | 45.782 | 33 | 91 |
| switch2 | host2 | 42.781 | 45.782 | 92 | 34 |
| switch2 | mgmt | 42.781 | 45.782 | 23 | 23 |
| access-switch | ether1 | 42.782 | 45.782 | 27 | 19 |
| access-switch | ether2 | 42.782 | 45.782 | 33 | 91 |
| access-switch | ether3 | 42.782 | 45.782 | 91 | 33 |
| access-switch | ether4 | 42.782 | 45.782 | 119 | 119 |
| access-switch | mgmt | 42.782 | 45.782 | 27 | 19 |
| access-switch | uplink | 42.782 | 45.782 | 124 | 124 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 466 samples, 0 unreachable, longest interval 0.128976 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.022 | 3.982 | 118 | 50 |
| host2 | eth2 | -0.022 | 3.982 | 42 | 126 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 3.982 | 7.986 | 122 | 44 |
| host2 | eth2 | 3.982 | 7.986 | 43 | 123 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 7.986 | 43.478 | 556 | 208 |
| host2 | eth2 | 7.986 | 43.478 | 858 | 1216 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 43.478 | 46.481 | 91 | 38 |
| host2 | eth2 | 43.478 | 46.481 | 32 | 90 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.629 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.121 | state | lab state before the test, try 1: fail |
| -0.880 | state | lab state before the test, try 2: pass |
| -0.853 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.828 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.791 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.781 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.224 | state | check before the steps: pass |
| -0.224 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.224 | state | All three switches run with spanning tree off. pass |
| -0.224 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.224 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.224 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.224 | state | watching host bonds on host2 |
| -0.223 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.223 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.223 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.222 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:18:93:03 |
| -0.222 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:18:93:03 |
| -0.063 | capture | started at access-switch:eth1 |
| -0.063 | capture | started at access-switch:eth2 |
| -0.063 | capture | started at host1:eth1 |
| -0.063 | capture | started at host1:via-switch1 |
| -0.063 | capture | started at host1:via-switch2 |
| -0.063 | capture | started at host2:bond0 |
| -0.063 | capture | started at host2:eth1 |
| -0.063 | capture | started at host2:eth2 |
| -0.063 | capture | started at switch1:eth1 |
| -0.063 | capture | started at switch2:eth1 |
| -0.010 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.017 | quiet window | clean |
| 4.017 | step | Baseline |
| 8.018 | step | Reboot switch1 with its cables down |
| 8.096 | reboot | dispatching the reboot to switch1 |
| 8.133 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.134 | switch2 log | bridge,warning "bridge" peer link down |
| 8.134 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.135 | switch1 log | bridge,warning "bridge" peer link down |
| 8.138 | reboot | switch1 command returned: accepted |
| 8.311 | host1-to-host2 | 6 pings lost at one ping every 100 ms, traffic stopped for 0.52 to 0.728 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 0 of 6, access-switch:eth2 4 of 6, host2:eth1 0 of 6, host2:eth2 2 of 6, switch1:eth1 0 of 6, switch2:eth1 0 of 6; lost replies seen at access-switch:eth1 0 of 6, access-switch:eth2 0 of 6, host2:eth1 2 of 6, host2:eth2 0 of 6, switch1:eth1 0 of 6, switch2:eth1 0 of 6 |
| 8.311 | host2-to-host1 | 6 pings lost at one ping every 100 ms, traffic stopped for 0.52 to 0.727 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 6, access-switch:eth2 0 of 6, host2:eth1 2 of 6, host2:eth2 3 of 6, switch1:eth1 0 of 6, switch2:eth1 0 of 6 |
| 8.312 | host1-via-switch1-to-host2 | 6 pings lost at one ping every 100 ms, traffic stopped for 0.519 to 0.727 s, request absent at destination; lost requests seen at access-switch:eth1 2 of 6, access-switch:eth2 2 of 6, host2:eth1 0 of 6, host2:eth2 0 of 6, switch1:eth1 0 of 6, switch2:eth1 0 of 6 |
| 8.386 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.387 | host2 eth1 | carrier yes → no, eligible yes → no; between 8.286 and 8.437 s |
| 8.387 | host2 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:18:93:03 → 52:54:00:af:87:03; between 8.286 and 8.437 s |
| 8.424 | host1-via-switch2-to-host2 | 5 pings lost at one ping every 100 ms, traffic stopped for 0.415 to 0.625 s, request absent at destination; lost requests seen at access-switch:eth1 1 of 5, access-switch:eth2 2 of 5, host2:eth1 0 of 5, host2:eth2 0 of 5, switch1:eth1 0 of 5, switch2:eth1 0 of 5 |
| 8.457 | cable | switch1:eth3 set down |
| 8.457 | cable | switch1:eth1 set down |
| 8.457 | cable | switch1:eth1 down at both ends |
| 8.458 | cable | switch1:eth2 set down |
| 8.458 | cable | switch1:eth2 down at both ends |
| 8.459 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 2 ms |
| 8.487 | host2 eth2 | eligible no → yes; between 8.386 and 8.541 s |
| 8.678 | access-switch log | interface,info ether2 link down |
| 8.687 | host2 eth2 | eligible yes → no; between 8.586 and 8.751 s |
| 8.778 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.778 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.781 | switch2 log | interface,info ether2 link down |
| 9.087 | host2 eth2 | eligible no → yes; between 8.987 and 9.142 s |
| 14.783 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.893 | host2 eth1 | carrier no → yes; between 15.793 and 15.944 s |
| 15.897 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 15.898 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 15.900 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 15.928 | cable | switch1:eth3 set up |
| 15.931 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 3 ms |
| 15.936 | cable | switch1:eth2 set up |
| 15.936 | cable | switch1:eth2 up at both ends |
| 15.938 | cable | switch1:eth1 set up |
| 15.938 | cable | switch1:eth1 up at both ends |
| 15.993 | host2 eth1 | partner system 52:54:00:18:93:03 → 00:00:00:00:00:00; between 15.893 and 16.048 s |
| 16.679 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 16.777 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 21.724 | recovery | full lab state after reboot of switch1: fail |
| 21.903 | switch1 log | bridge,warning "bridge" peer link down |
| 23.139 | switch1 log | interface,info access-switch link up |
| 23.144 | switch1 log | interface,info host2 link up |
| 23.189 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:18:93:03; between 23.088 and 23.254 s |
| 23.289 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:af:87:03 → 52:54:00:18:93:03; between 23.188 and 23.354 s |
| 23.779 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.900 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.900 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 24.027 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.471 | host1-via-switch1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 25.792 | host2 eth1 | eligible no → yes; between 25.691 and 25.841 s |
| 27.497 | recovery | full lab state after reboot of switch1: pass |
| 43.497 | step | Reboot recovery |
| 46.498 | state | MLAG-state sampling stopped |
| 46.546 | state | host-bond sampling stopped |
| 46.547 | steps | last step ended |
| 47.673 | state | check after the steps: pass |
| 47.673 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 47.673 | state | All three switches run with spanning tree off. pass |
| 47.673 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 47.673 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 47.673 | streams | measurement ended; captures wait for final replies |
| 48.186 | stopped | captures and streams stopped |
| 48.212 | access-switch log | script,info networka primary-reboot-cables-down end |
| 48.249 | switch1 log | script,info networka primary-reboot-cables-down end |
| 48.280 | switch2 log | script,info networka primary-reboot-cables-down end |
| 48.285 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
