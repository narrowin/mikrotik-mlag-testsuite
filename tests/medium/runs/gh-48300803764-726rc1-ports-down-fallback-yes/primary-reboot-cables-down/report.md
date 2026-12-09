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
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 6 at one ping every 100 ms | 0.520005 to 0.72803 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 6 at one ping every 100 ms | 0.519871 to 0.728901 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 6 at one ping every 100 ms | 0.520008 to 0.727886 s | pass |
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 0 s | 5 at one ping every 100 ms | 0.41601 to 0.624015 s | fail |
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

- Uptime before dispatch was 56 s. The switch reported 9 s at +12.8358 s.
- QEMU reported the switch's reset at +0.292346 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.369033 s.
- The switch started its port behind switch1:eth1 at +7.75298 s, and that cable was up at both ends by +7.79163 s.
- The switch started its port behind switch1:eth2 at +7.75349 s, and that cable was up at both ends by +7.79076 s.
- The switch started its port behind switch1:eth3 at +7.75463 s, and that cable was up at both ends by +7.78519 s.
- Full lab state was pass at +19.2427 s, against a 60 s limit.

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

- switch1 · 41 samples, 2 unreachable, longest interval 5.00567 s.
- switch2 · 47 samples, 0 unreachable, longest interval 1.00016 s.
- access-switch · 47 samples, 0 unreachable, longest interval 1.00044 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.729 s; first unreachable sample: switch1 at 8.728 s; traffic back: host1-to-host2 at 8.820 s, host2-to-host1 at 8.828 s, host1-via-switch1-to-host2 at 8.836 s, host1-via-switch2-to-host2 at 8.836 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.272 | 3.728 | 73 | 59 |
| switch1 | ether2 | -0.272 | 3.728 | 31 | 31 |
| switch1 | ether3 | -0.272 | 3.728 | 121 | 49 |
| switch1 | ether4 | -0.272 | 3.728 | 53 | 117 |
| switch1 | access-switch | -0.272 | 3.728 | 121 | 49 |
| switch1 | host2 | -0.272 | 3.728 | 53 | 117 |
| switch1 | lo | -0.272 | 3.728 | 1 | 1 |
| switch1 | mgmt | -0.272 | 3.728 | 75 | 61 |
| switch2 | ether1 | -0.272 | 3.728 | 72 | 64 |
| switch2 | ether2 | -0.272 | 3.728 | 31 | 31 |
| switch2 | ether3 | -0.272 | 3.728 | 53 | 123 |
| switch2 | ether4 | -0.272 | 3.728 | 128 | 45 |
| switch2 | access-switch | -0.272 | 3.728 | 53 | 123 |
| switch2 | host2 | -0.272 | 3.728 | 128 | 45 |
| switch2 | lo | -0.272 | 3.728 | 1 | 1 |
| switch2 | mgmt | -0.272 | 3.728 | 74 | 66 |
| access-switch | ether1 | -0.272 | 3.729 | 68 | 61 |
| access-switch | ether2 | -0.272 | 3.729 | 50 | 121 |
| access-switch | ether3 | -0.272 | 3.729 | 124 | 53 |
| access-switch | ether4 | -0.272 | 3.729 | 162 | 152 |
| access-switch | lo | -0.272 | 3.729 | 1 | 1 |
| access-switch | mgmt | -0.272 | 3.729 | 70 | 63 |
| access-switch | uplink | -0.272 | 3.729 | 174 | 174 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.728 | 7.728 | 32 | 26 |
| switch1 | ether2 | 3.728 | 7.728 | 10 | 10 |
| switch1 | ether3 | 3.728 | 7.728 | 122 | 45 |
| switch1 | ether4 | 3.728 | 7.728 | 45 | 122 |
| switch1 | access-switch | 3.728 | 7.728 | 122 | 45 |
| switch1 | host2 | 3.728 | 7.728 | 45 | 122 |
| switch1 | mgmt | 3.728 | 7.728 | 32 | 26 |
| switch2 | ether1 | 3.728 | 7.729 | 35 | 28 |
| switch2 | ether2 | 3.728 | 7.729 | 10 | 10 |
| switch2 | ether3 | 3.728 | 7.729 | 45 | 123 |
| switch2 | ether4 | 3.728 | 7.729 | 122 | 44 |
| switch2 | access-switch | 3.728 | 7.729 | 45 | 123 |
| switch2 | host2 | 3.728 | 7.729 | 122 | 44 |
| switch2 | mgmt | 3.728 | 7.729 | 35 | 28 |
| access-switch | ether1 | 3.729 | 7.729 | 30 | 28 |
| access-switch | ether2 | 3.729 | 7.729 | 45 | 122 |
| access-switch | ether3 | 3.729 | 7.729 | 123 | 45 |
| access-switch | ether4 | 3.729 | 7.729 | 158 | 160 |
| access-switch | mgmt | 3.729 | 7.729 | 30 | 27 |
| access-switch | uplink | 3.729 | 7.729 | 168 | 167 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.728 | 42.980 | 311 | 272 |
| switch1 | ether2 | 7.728 | 42.980 | 70 | 72 |
| switch1 | ether3 | 7.728 | 42.980 | 522 | 197 |
| switch1 | ether4 | 7.728 | 42.980 | 192 | 520 |
| switch1 | access-switch | 7.728 | 42.980 | 522 | 197 |
| switch1 | bridge | 7.728 | 42.980 | 9 | 0 |
| switch1 | host2 | 7.728 | 42.980 | 192 | 520 |
| switch1 | lo | 7.728 | 42.980 | 1 | 1 |
| switch1 | mgmt | 7.728 | 42.980 | 281 | 249 |
| switch2 | ether1 | 7.729 | 42.732 | 306 | 280 |
| switch2 | ether2 | 7.729 | 42.732 | 75 | 76 |
| switch2 | ether3 | 7.729 | 42.732 | 859 | 1205 |
| switch2 | ether4 | 7.729 | 42.732 | 1203 | 859 |
| switch2 | access-switch | 7.729 | 42.732 | 859 | 1205 |
| switch2 | bridge | 7.729 | 42.732 | 4 | 0 |
| switch2 | host2 | 7.729 | 42.732 | 1203 | 859 |
| switch2 | lo | 7.729 | 42.732 | 1 | 1 |
| switch2 | mgmt | 7.729 | 42.732 | 307 | 277 |
| access-switch | ether1 | 7.729 | 42.732 | 296 | 273 |
| access-switch | ether2 | 7.729 | 42.732 | 204 | 537 |
| access-switch | ether3 | 7.729 | 42.732 | 1205 | 859 |
| access-switch | ether4 | 7.729 | 42.732 | 1337 | 1344 |
| access-switch | lo | 7.729 | 42.732 | 1 | 1 |
| access-switch | mgmt | 7.729 | 42.732 | 298 | 272 |
| access-switch | uplink | 7.729 | 42.732 | 1409 | 1396 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 42.980 | 45.980 | 25 | 21 |
| switch1 | ether2 | 42.980 | 45.980 | 13 | 8 |
| switch1 | ether3 | 42.980 | 45.980 | 96 | 33 |
| switch1 | ether4 | 42.980 | 45.980 | 38 | 91 |
| switch1 | access-switch | 42.980 | 45.980 | 96 | 33 |
| switch1 | host2 | 42.980 | 45.980 | 38 | 91 |
| switch1 | lo | 42.980 | 45.980 | 1 | 1 |
| switch1 | mgmt | 42.980 | 45.980 | 27 | 23 |
| switch2 | ether1 | 42.732 | 45.732 | 23 | 23 |
| switch2 | ether2 | 42.732 | 45.732 | 8 | 8 |
| switch2 | ether3 | 42.732 | 45.732 | 33 | 90 |
| switch2 | ether4 | 42.732 | 45.732 | 90 | 33 |
| switch2 | access-switch | 42.732 | 45.732 | 33 | 90 |
| switch2 | host2 | 42.732 | 45.732 | 90 | 33 |
| switch2 | mgmt | 42.732 | 45.732 | 23 | 23 |
| access-switch | ether1 | 42.732 | 45.732 | 28 | 21 |
| access-switch | ether2 | 42.732 | 45.732 | 33 | 90 |
| access-switch | ether3 | 42.732 | 45.732 | 90 | 33 |
| access-switch | ether4 | 42.732 | 45.732 | 117 | 117 |
| access-switch | mgmt | 42.732 | 45.732 | 28 | 21 |
| access-switch | uplink | 42.732 | 45.732 | 123 | 123 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 466 samples, 0 unreachable, longest interval 0.11885 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.071 | 3.934 | 122 | 53 |
| host2 | eth2 | -0.071 | 3.934 | 46 | 131 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 3.934 | 7.938 | 119 | 43 |
| host2 | eth2 | 3.934 | 7.938 | 42 | 120 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 7.938 | 43.326 | 549 | 207 |
| host2 | eth2 | 7.938 | 43.326 | 865 | 1218 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 43.326 | 46.329 | 91 | 37 |
| host2 | eth2 | 43.326 | 46.329 | 32 | 89 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.619 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.118 | state | lab state before the test, try 1: fail |
| -0.898 | state | lab state before the test, try 2: pass |
| -0.865 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.823 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.783 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.779 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.273 | state | check before the steps: pass |
| -0.273 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.273 | state | All three switches run with spanning tree off. pass |
| -0.273 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.273 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.273 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.273 | state | watching host bonds on host2 |
| -0.272 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.272 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.272 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.271 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:af:29:03 |
| -0.271 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:af:29:03 |
| -0.062 | capture | started at access-switch:eth1 |
| -0.062 | capture | started at access-switch:eth2 |
| -0.062 | capture | started at host1:eth1 |
| -0.062 | capture | started at host1:via-switch1 |
| -0.062 | capture | started at host1:via-switch2 |
| -0.062 | capture | started at host2:bond0 |
| -0.062 | capture | started at host2:eth1 |
| -0.062 | capture | started at host2:eth2 |
| -0.062 | capture | started at switch1:eth1 |
| -0.062 | capture | started at switch2:eth1 |
| -0.009 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.004 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.022 | quiet window | clean |
| 4.022 | step | Baseline |
| 8.022 | step | Reboot switch1 with its cables down |
| 8.103 | reboot | dispatching the reboot to switch1 |
| 8.141 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.142 | switch2 log | bridge,warning "bridge" peer link down |
| 8.143 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.144 | switch1 log | bridge,warning "bridge" peer link down |
| 8.145 | reboot | switch1 command returned: accepted |
| 8.300 | host1-to-host2 | 6 pings lost at one ping every 100 ms, traffic stopped for 0.52 to 0.728 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 1 of 6, access-switch:eth2 4 of 6, host2:eth1 0 of 6, host2:eth2 1 of 6, switch1:eth1 0 of 6, switch2:eth1 0 of 6; lost replies seen at access-switch:eth1 0 of 6, access-switch:eth2 0 of 6, host2:eth1 1 of 6, host2:eth2 0 of 6, switch1:eth1 0 of 6, switch2:eth1 0 of 6 |
| 8.308 | host2-to-host1 | 6 pings lost at one ping every 100 ms, traffic stopped for 0.52 to 0.729 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 6, access-switch:eth2 0 of 6, host2:eth1 2 of 6, host2:eth2 4 of 6, switch1:eth1 0 of 6, switch2:eth1 0 of 6 |
| 8.316 | host1-via-switch1-to-host2 | 6 pings lost at one ping every 100 ms, traffic stopped for 0.52 to 0.728 s, request absent at destination; lost requests seen at access-switch:eth1 2 of 6, access-switch:eth2 3 of 6, host2:eth1 0 of 6, host2:eth2 0 of 6, switch1:eth1 0 of 6, switch2:eth1 0 of 6 |
| 8.339 | host2 eth2 | aggregator 2 → 1, eligible yes → no, partner system 52:54:00:af:29:03 → 52:54:00:36:7c:03; between 8.238 and 8.388 s |
| 8.396 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.420 | host1-via-switch2-to-host2 | 5 pings lost at one ping every 100 ms, traffic stopped for 0.416 to 0.624 s, request absent at destination; lost requests seen at access-switch:eth1 1 of 5, access-switch:eth2 3 of 5, host2:eth1 0 of 5, host2:eth2 0 of 5, switch1:eth1 0 of 5, switch2:eth1 0 of 5 |
| 8.439 | host2 eth1 | carrier yes → no, eligible yes → no; between 8.338 and 8.504 s |
| 8.439 | host2 eth2 | eligible no → yes; between 8.338 and 8.504 s |
| 8.470 | cable | switch1:eth3 set down |
| 8.470 | cable | switch1:eth2 set down |
| 8.471 | cable | switch1:eth2 down at both ends |
| 8.471 | cable | switch1:eth1 set down |
| 8.471 | cable | switch1:eth1 down at both ends |
| 8.472 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 2 ms |
| 8.639 | host2 eth2 | eligible yes → no; between 8.539 and 8.694 s |
| 8.728 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.729 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.773 | access-switch log | interface,info ether2 link down |
| 8.939 | host2 eth2 | eligible no → yes; between 8.839 and 8.994 s |
| 9.294 | switch2 log | interface,info ether2 link down |
| 14.734 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.845 | host2 eth1 | carrier no → yes; between 15.745 and 15.912 s |
| 15.856 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 15.857 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 15.858 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 15.886 | cable | switch1:eth3 set up |
| 15.889 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 3 ms |
| 15.894 | cable | switch1:eth2 set up |
| 15.894 | cable | switch1:eth2 up at both ends |
| 15.895 | cable | switch1:eth1 set up |
| 15.895 | cable | switch1:eth1 up at both ends |
| 16.045 | host2 eth1 | partner system 52:54:00:af:29:03 → 00:00:00:00:00:00; between 15.945 and 16.110 s |
| 16.298 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 16.774 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 21.632 | recovery | full lab state after reboot of switch1: fail |
| 21.860 | switch1 log | bridge,warning "bridge" peer link down |
| 23.150 | switch1 log | interface,info access-switch link up |
| 23.156 | switch1 log | interface,info host2 link up |
| 23.188 | host2 eth2 | partner system 52:54:00:36:7c:03 → 52:54:00:af:29:03; between 23.087 and 23.237 s |
| 23.388 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:af:29:03; between 23.287 and 23.453 s |
| 23.488 | host2 eth1 | aggregator 2 → 1; between 23.387 and 23.553 s |
| 23.730 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.858 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.858 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 23.978 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.790 | host2 eth1 | eligible no → yes; between 25.690 and 25.845 s |
| 27.346 | recovery | full lab state after reboot of switch1: pass |
| 43.346 | step | Reboot recovery |
| 46.347 | state | MLAG-state sampling stopped |
| 46.394 | state | host-bond sampling stopped |
| 46.394 | steps | last step ended |
| 47.534 | state | check after the steps: pass |
| 47.534 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 47.534 | state | All three switches run with spanning tree off. pass |
| 47.534 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 47.534 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 47.534 | streams | measurement ended; captures wait for final replies |
| 48.051 | stopped | captures and streams stopped |
| 48.087 | access-switch log | script,info networka primary-reboot-cables-down end |
| 48.127 | switch1 log | script,info networka primary-reboot-cables-down end |
| 48.170 | switch2 log | script,info networka primary-reboot-cables-down end |
| 48.180 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
