# PASS — primary-reboot-cables-down

Reboot switch1 in its checked MLAG primary role with its cables following the switch as the ports of a switch on hardware do: up while RouterOS shuts down, down when the guest resets, and each back when the booted RouterOS starts that port. Measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 2 at one ping every 100 ms | 0.105098 to 0.311997 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 2 at one ping every 100 ms | 0.105634 to 0.313018 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 3 at one ping every 100 ms | 0.104039 to 0.312021 s | pass |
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

- Uptime before dispatch was 57 s. The switch reported 9 s at +12.1652 s.
- QEMU reported the switch's reset at +0.30031 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.377943 s.
- The switch started its port behind switch1:eth1 at +7.05587 s, and that cable was up at both ends by +7.12059 s.
- The switch started its port behind switch1:eth2 at +7.05664 s, and that cable was up at both ends by +7.12082 s.
- The switch started its port behind switch1:eth3 at +7.06027 s, and that cable was up at both ends by +7.10335 s.
- Full lab state was pass at +18.6422 s, against a 60 s limit.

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
- host1-via-switch2-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 40 samples, 2 unreachable, longest interval 5.00458 s.
- switch2 · 47 samples, 0 unreachable, longest interval 1.00031 s.
- access-switch · 47 samples, 0 unreachable, longest interval 1.00029 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.869 s; first unreachable sample: switch1 at 8.868 s; traffic back: host1-to-host2 at 8.614 s, host2-to-host1 at 8.615 s, host1-via-switch1-to-host2 at 8.605 s, host1-via-switch2-to-host2 no outage; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.132 | 3.868 | 70 | 55 |
| switch1 | ether2 | -0.132 | 3.868 | 31 | 31 |
| switch1 | ether3 | -0.132 | 3.868 | 128 | 53 |
| switch1 | ether4 | -0.132 | 3.868 | 57 | 124 |
| switch1 | access-switch | -0.132 | 3.868 | 128 | 53 |
| switch1 | host2 | -0.132 | 3.868 | 57 | 124 |
| switch1 | lo | -0.132 | 3.868 | 1 | 1 |
| switch1 | mgmt | -0.132 | 3.868 | 72 | 57 |
| switch2 | ether1 | -0.132 | 3.868 | 71 | 63 |
| switch2 | ether2 | -0.132 | 3.868 | 29 | 29 |
| switch2 | ether3 | -0.132 | 3.868 | 57 | 129 |
| switch2 | ether4 | -0.132 | 3.868 | 133 | 49 |
| switch2 | access-switch | -0.132 | 3.868 | 57 | 129 |
| switch2 | host2 | -0.132 | 3.868 | 133 | 49 |
| switch2 | lo | -0.132 | 3.868 | 1 | 1 |
| switch2 | mgmt | -0.132 | 3.868 | 73 | 64 |
| access-switch | ether1 | -0.132 | 3.869 | 68 | 60 |
| access-switch | ether2 | -0.132 | 3.869 | 53 | 128 |
| access-switch | ether3 | -0.132 | 3.869 | 130 | 58 |
| access-switch | ether4 | -0.132 | 3.869 | 169 | 159 |
| access-switch | lo | -0.132 | 3.869 | 1 | 1 |
| access-switch | mgmt | -0.132 | 3.869 | 70 | 62 |
| access-switch | uplink | -0.132 | 3.869 | 183 | 186 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.868 | 7.868 | 33 | 27 |
| switch1 | ether2 | 3.868 | 7.868 | 10 | 10 |
| switch1 | ether3 | 3.868 | 7.868 | 119 | 44 |
| switch1 | ether4 | 3.868 | 7.868 | 43 | 119 |
| switch1 | access-switch | 3.868 | 7.868 | 119 | 44 |
| switch1 | host2 | 3.868 | 7.868 | 43 | 119 |
| switch1 | mgmt | 3.868 | 7.868 | 33 | 27 |
| switch2 | ether1 | 3.868 | 7.869 | 33 | 26 |
| switch2 | ether2 | 3.868 | 7.869 | 10 | 10 |
| switch2 | ether3 | 3.868 | 7.869 | 42 | 121 |
| switch2 | ether4 | 3.868 | 7.869 | 120 | 42 |
| switch2 | access-switch | 3.868 | 7.869 | 42 | 121 |
| switch2 | host2 | 3.868 | 7.869 | 120 | 42 |
| switch2 | mgmt | 3.868 | 7.869 | 33 | 26 |
| access-switch | ether1 | 3.869 | 7.869 | 31 | 30 |
| access-switch | ether2 | 3.869 | 7.869 | 44 | 119 |
| access-switch | ether3 | 3.869 | 7.869 | 121 | 42 |
| access-switch | ether4 | 3.869 | 7.869 | 155 | 157 |
| access-switch | mgmt | 3.869 | 7.869 | 31 | 30 |
| access-switch | uplink | 3.869 | 7.869 | 165 | 161 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.868 | 42.168 | 328 | 283 |
| switch1 | ether2 | 7.868 | 42.168 | 65 | 67 |
| switch1 | ether3 | 7.868 | 42.168 | 470 | 181 |
| switch1 | ether4 | 7.868 | 42.168 | 177 | 469 |
| switch1 | access-switch | 7.868 | 42.168 | 470 | 181 |
| switch1 | bridge | 7.868 | 42.168 | 9 | 0 |
| switch1 | host2 | 7.868 | 42.168 | 177 | 469 |
| switch1 | lo | 7.868 | 42.168 | 1 | 1 |
| switch1 | mgmt | 7.868 | 42.168 | 301 | 259 |
| switch2 | ether1 | 7.869 | 42.872 | 325 | 290 |
| switch2 | ether2 | 7.869 | 42.872 | 76 | 77 |
| switch2 | ether3 | 7.869 | 42.872 | 874 | 1215 |
| switch2 | ether4 | 7.869 | 42.872 | 1219 | 871 |
| switch2 | access-switch | 7.869 | 42.872 | 874 | 1215 |
| switch2 | bridge | 7.869 | 42.872 | 4 | 0 |
| switch2 | host2 | 7.869 | 42.872 | 1219 | 871 |
| switch2 | lo | 7.869 | 42.872 | 1 | 1 |
| switch2 | mgmt | 7.869 | 42.872 | 326 | 288 |
| access-switch | ether1 | 7.869 | 42.872 | 308 | 289 |
| access-switch | ether2 | 7.869 | 42.872 | 205 | 539 |
| access-switch | ether3 | 7.869 | 42.872 | 1215 | 874 |
| access-switch | ether4 | 7.869 | 42.872 | 1357 | 1352 |
| access-switch | lo | 7.869 | 42.872 | 1 | 1 |
| access-switch | mgmt | 7.869 | 42.872 | 310 | 287 |
| access-switch | uplink | 7.869 | 42.872 | 1420 | 1413 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 42.168 | 45.169 | 28 | 20 |
| switch1 | ether2 | 42.168 | 45.169 | 7 | 7 |
| switch1 | ether3 | 42.168 | 45.169 | 89 | 31 |
| switch1 | ether4 | 42.168 | 45.169 | 31 | 89 |
| switch1 | access-switch | 42.168 | 45.169 | 89 | 31 |
| switch1 | host2 | 42.168 | 45.169 | 31 | 89 |
| switch1 | mgmt | 42.168 | 45.169 | 28 | 20 |
| switch2 | ether1 | 42.872 | 45.872 | 21 | 18 |
| switch2 | ether2 | 42.872 | 45.872 | 7 | 12 |
| switch2 | ether3 | 42.872 | 45.872 | 32 | 89 |
| switch2 | ether4 | 42.872 | 45.872 | 90 | 32 |
| switch2 | access-switch | 42.872 | 45.872 | 32 | 89 |
| switch2 | host2 | 42.872 | 45.872 | 90 | 32 |
| switch2 | mgmt | 42.872 | 45.872 | 21 | 18 |
| access-switch | ether1 | 42.872 | 45.872 | 30 | 22 |
| access-switch | ether2 | 42.872 | 45.872 | 32 | 95 |
| access-switch | ether3 | 42.872 | 45.872 | 89 | 32 |
| access-switch | ether4 | 42.872 | 45.872 | 120 | 116 |
| access-switch | mgmt | 42.872 | 45.872 | 30 | 22 |
| access-switch | uplink | 42.872 | 45.872 | 121 | 127 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 460 samples, 0 unreachable, longest interval 0.118987 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.031 | 4.073 | 121 | 51 |
| host2 | eth2 | -0.031 | 4.073 | 43 | 124 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 4.073 | 8.076 | 123 | 45 |
| host2 | eth2 | 4.073 | 8.076 | 44 | 123 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 8.076 | 42.867 | 529 | 202 |
| host2 | eth2 | 8.076 | 42.867 | 867 | 1210 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 42.867 | 45.870 | 89 | 36 |
| host2 | eth2 | 42.867 | 45.870 | 32 | 90 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.581 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.018 | state | lab state before the test, try 1: fail |
| -0.787 | state | lab state before the test, try 2: pass |
| -0.764 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.722 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.682 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.678 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.133 | state | check before the steps: pass |
| -0.133 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.133 | state | All three switches run with spanning tree off. pass |
| -0.133 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.133 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.133 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.133 | state | watching host bonds on host2 |
| -0.132 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.132 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.132 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.131 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:86:4a:03 |
| -0.131 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:86:4a:03 |
| -0.068 | capture | started at access-switch:eth1 |
| -0.068 | capture | started at access-switch:eth2 |
| -0.068 | capture | started at host1:eth1 |
| -0.068 | capture | started at host1:via-switch1 |
| -0.068 | capture | started at host1:via-switch2 |
| -0.068 | capture | started at host2:bond0 |
| -0.068 | capture | started at host2:eth1 |
| -0.068 | capture | started at host2:eth2 |
| -0.068 | capture | started at switch1:eth1 |
| -0.067 | capture | started at switch2:eth1 |
| -0.014 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.010 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.007 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.004 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.150 | quiet window | clean |
| 4.150 | step | Baseline |
| 8.150 | step | Reboot switch1 with its cables down |
| 8.258 | reboot | dispatching the reboot to switch1 |
| 8.301 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.301 | switch2 log | bridge,warning "bridge" peer link down |
| 8.302 | reboot | switch1 command returned: accepted |
| 8.303 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.303 | switch1 log | bridge,warning "bridge" peer link down |
| 8.501 | host1-via-switch1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination; lost requests seen at access-switch:eth1 2 of 2, access-switch:eth2 0 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.509 | host2-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.106 to 0.313 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.509 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.312 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 2 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2; lost replies seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.558 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.577 | host2 eth1 | carrier yes → no; between 8.476 and 8.641 s |
| 8.627 | cable | switch1:eth3 set down |
| 8.635 | cable | switch1:eth1 set down |
| 8.635 | cable | switch1:eth1 down at both ends |
| 8.635 | cable | switch1:eth2 set down |
| 8.636 | cable | switch1:eth2 down at both ends |
| 8.636 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 9 ms |
| 8.643 | access-switch log | interface,info ether2 link down |
| 8.648 | switch2 log | interface,info ether2 link down |
| 8.777 | host2 eth1 | eligible yes → no; between 8.676 and 8.832 s |
| 8.868 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.869 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 14.873 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.314 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 15.315 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 15.318 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 15.357 | cable | switch1:eth3 set up |
| 15.361 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 4 ms |
| 15.379 | cable | switch1:eth1 set up |
| 15.379 | cable | switch1:eth1 up at both ends |
| 15.379 | cable | switch1:eth2 set up |
| 15.379 | cable | switch1:eth2 up at both ends |
| 15.382 | host2 eth1 | carrier no → yes; between 15.282 and 15.437 s |
| 15.482 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:86:4a:03 → 00:00:00:00:00:00; between 15.382 and 15.537 s |
| 15.644 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.655 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 21.160 | recovery | full lab state after reboot of switch1: fail |
| 21.301 | switch1 log | bridge,warning "bridge" peer link down |
| 23.312 | switch1 log | interface,info access-switch link up |
| 23.319 | switch1 log | interface,info host2 link up |
| 23.515 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:86:4a:03; between 23.415 and 23.564 s |
| 23.615 | host2 eth1 | aggregator 2 → 1; between 23.515 and 23.664 s |
| 23.870 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.167 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.301 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 24.301 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 25.870 | host1-via-switch1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 25.917 | host2 eth1 | eligible no → yes; between 25.817 and 25.963 s |
| 26.900 | recovery | full lab state after reboot of switch1: pass |
| 42.901 | step | Reboot recovery |
| 45.901 | state | MLAG-state sampling stopped |
| 45.924 | state | host-bond sampling stopped |
| 45.924 | steps | last step ended |
| 47.062 | state | check after the steps: pass |
| 47.062 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 47.062 | state | All three switches run with spanning tree off. pass |
| 47.062 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 47.062 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 47.062 | streams | measurement ended; captures wait for final replies |
| 47.572 | stopped | captures and streams stopped |
| 47.598 | access-switch log | script,info networka primary-reboot-cables-down end |
| 47.635 | switch1 log | script,info networka primary-reboot-cables-down end |
| 47.683 | switch2 log | script,info networka primary-reboot-cables-down end |
| 47.686 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
