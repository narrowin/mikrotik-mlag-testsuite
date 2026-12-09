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
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 5 at one ping every 100 ms | 0.416016 to 0.62302 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 5 at one ping every 100 ms | 0.416997 to 0.624051 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 5 at one ping every 100 ms | 0.416025 to 0.624052 s | pass |
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 0 s | 5 at one ping every 100 ms | 0.417028 to 0.624011 s | fail |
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

- Uptime before dispatch was 56 s. The switch reported 9 s at +11.7272 s.
- QEMU reported the switch's reset at +0.285701 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.387138 s.
- The switch started its port behind switch1:eth1 at +6.63656 s, and that cable was up at both ends by +6.67064 s.
- The switch started its port behind switch1:eth2 at +6.64004 s, and that cable was up at both ends by +6.68192 s.
- The switch started its port behind switch1:eth3 at +6.64184 s, and that cable was up at both ends by +6.67948 s.
- Full lab state was pass at +18.2799 s, against a 60 s limit.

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

- switch1 · 42 samples, 2 unreachable, longest interval 5.00499 s.
- switch2 · 46 samples, 0 unreachable, longest interval 1.00011 s.
- access-switch · 46 samples, 0 unreachable, longest interval 1.00032 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.723 s; first unreachable sample: switch1 at 8.723 s; traffic back: host1-to-host2 at 8.837 s, host2-to-host1 at 8.830 s, host1-via-switch1-to-host2 at 8.829 s, host1-via-switch2-to-host2 at 8.838 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch2 connected, switch1 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.278 | 3.722 | 69 | 60 |
| switch1 | ether2 | -0.278 | 3.722 | 28 | 29 |
| switch1 | ether3 | -0.278 | 3.722 | 121 | 48 |
| switch1 | ether4 | -0.278 | 3.722 | 52 | 116 |
| switch1 | access-switch | -0.278 | 3.722 | 121 | 48 |
| switch1 | host2 | -0.278 | 3.722 | 52 | 116 |
| switch1 | lo | -0.278 | 3.722 | 1 | 1 |
| switch1 | mgmt | -0.278 | 3.722 | 71 | 62 |
| switch2 | ether1 | -0.278 | 3.722 | 74 | 62 |
| switch2 | ether2 | -0.278 | 3.722 | 27 | 26 |
| switch2 | ether3 | -0.278 | 3.722 | 51 | 122 |
| switch2 | ether4 | -0.278 | 3.722 | 125 | 44 |
| switch2 | access-switch | -0.278 | 3.722 | 51 | 122 |
| switch2 | host2 | -0.278 | 3.722 | 125 | 44 |
| switch2 | lo | -0.278 | 3.722 | 1 | 1 |
| switch2 | mgmt | -0.278 | 3.722 | 76 | 64 |
| access-switch | ether1 | -0.278 | 3.723 | 66 | 57 |
| access-switch | ether2 | -0.278 | 3.723 | 49 | 121 |
| access-switch | ether3 | -0.278 | 3.723 | 123 | 52 |
| access-switch | ether4 | -0.278 | 3.723 | 160 | 150 |
| access-switch | lo | -0.278 | 3.723 | 1 | 1 |
| access-switch | mgmt | -0.278 | 3.723 | 68 | 59 |
| access-switch | uplink | -0.278 | 3.723 | 172 | 173 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.722 | 7.723 | 34 | 24 |
| switch1 | ether2 | 3.722 | 7.723 | 10 | 10 |
| switch1 | ether3 | 3.722 | 7.723 | 122 | 45 |
| switch1 | ether4 | 3.722 | 7.723 | 45 | 123 |
| switch1 | access-switch | 3.722 | 7.723 | 122 | 45 |
| switch1 | host2 | 3.722 | 7.723 | 45 | 123 |
| switch1 | mgmt | 3.722 | 7.723 | 34 | 24 |
| switch2 | ether1 | 3.722 | 7.723 | 32 | 28 |
| switch2 | ether2 | 3.722 | 7.723 | 10 | 10 |
| switch2 | ether3 | 3.722 | 7.723 | 45 | 125 |
| switch2 | ether4 | 3.722 | 7.723 | 125 | 45 |
| switch2 | access-switch | 3.722 | 7.723 | 45 | 125 |
| switch2 | host2 | 3.722 | 7.723 | 125 | 45 |
| switch2 | mgmt | 3.722 | 7.723 | 32 | 27 |
| access-switch | ether1 | 3.723 | 7.723 | 30 | 29 |
| access-switch | ether2 | 3.723 | 7.723 | 45 | 122 |
| access-switch | ether3 | 3.723 | 7.723 | 125 | 45 |
| access-switch | ether4 | 3.723 | 7.723 | 160 | 162 |
| access-switch | mgmt | 3.723 | 7.723 | 30 | 28 |
| access-switch | uplink | 3.723 | 7.723 | 170 | 167 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.723 | 41.931 | 348 | 288 |
| switch1 | ether2 | 7.723 | 41.931 | 68 | 70 |
| switch1 | ether3 | 7.723 | 41.931 | 492 | 187 |
| switch1 | ether4 | 7.723 | 41.931 | 178 | 491 |
| switch1 | access-switch | 7.723 | 41.931 | 492 | 187 |
| switch1 | bridge | 7.723 | 41.931 | 9 | 0 |
| switch1 | host2 | 7.723 | 41.931 | 178 | 491 |
| switch1 | lo | 7.723 | 41.931 | 1 | 1 |
| switch1 | mgmt | 7.723 | 41.931 | 319 | 266 |
| switch2 | ether1 | 7.723 | 41.726 | 307 | 266 |
| switch2 | ether2 | 7.723 | 41.726 | 75 | 76 |
| switch2 | ether3 | 7.723 | 41.726 | 850 | 1175 |
| switch2 | ether4 | 7.723 | 41.726 | 1175 | 849 |
| switch2 | access-switch | 7.723 | 41.726 | 850 | 1175 |
| switch2 | bridge | 7.723 | 41.726 | 4 | 0 |
| switch2 | host2 | 7.723 | 41.726 | 1175 | 849 |
| switch2 | lo | 7.723 | 41.726 | 1 | 1 |
| switch2 | mgmt | 7.723 | 41.726 | 308 | 264 |
| access-switch | ether1 | 7.723 | 41.726 | 293 | 260 |
| access-switch | ether2 | 7.723 | 41.726 | 199 | 513 |
| access-switch | ether3 | 7.723 | 41.726 | 1175 | 850 |
| access-switch | ether4 | 7.723 | 41.726 | 1304 | 1309 |
| access-switch | lo | 7.723 | 41.726 | 1 | 1 |
| access-switch | mgmt | 7.723 | 41.726 | 295 | 259 |
| access-switch | uplink | 7.723 | 41.726 | 1374 | 1363 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 41.931 | 44.931 | 23 | 20 |
| switch1 | ether2 | 41.931 | 44.931 | 13 | 8 |
| switch1 | ether3 | 41.931 | 44.931 | 96 | 33 |
| switch1 | ether4 | 41.931 | 44.931 | 38 | 91 |
| switch1 | access-switch | 41.931 | 44.931 | 96 | 33 |
| switch1 | host2 | 41.931 | 44.931 | 38 | 91 |
| switch1 | lo | 41.931 | 44.931 | 1 | 1 |
| switch1 | mgmt | 41.931 | 44.931 | 25 | 22 |
| switch2 | ether1 | 41.726 | 44.726 | 24 | 20 |
| switch2 | ether2 | 41.726 | 44.726 | 8 | 13 |
| switch2 | ether3 | 41.726 | 44.726 | 33 | 90 |
| switch2 | ether4 | 41.726 | 44.726 | 91 | 33 |
| switch2 | access-switch | 41.726 | 44.726 | 33 | 90 |
| switch2 | host2 | 41.726 | 44.726 | 91 | 33 |
| switch2 | mgmt | 41.726 | 44.726 | 24 | 20 |
| access-switch | ether1 | 41.726 | 44.726 | 27 | 19 |
| access-switch | ether2 | 41.726 | 44.726 | 33 | 96 |
| access-switch | ether3 | 41.726 | 44.726 | 90 | 33 |
| access-switch | ether4 | 41.726 | 44.726 | 122 | 118 |
| access-switch | mgmt | 41.726 | 44.726 | 27 | 19 |
| access-switch | uplink | 41.726 | 44.726 | 123 | 129 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 457 samples, 0 unreachable, longest interval 0.128024 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.076 | 4.028 | 125 | 53 |
| host2 | eth2 | -0.076 | 4.028 | 46 | 134 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 4.028 | 8.032 | 120 | 44 |
| host2 | eth2 | 4.028 | 8.032 | 44 | 122 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 8.032 | 42.480 | 523 | 195 |
| host2 | eth2 | 8.032 | 42.480 | 853 | 1188 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 42.480 | 45.483 | 91 | 38 |
| host2 | eth2 | 42.480 | 45.483 | 33 | 90 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.658 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.158 | state | lab state before the test, try 1: fail |
| -0.918 | state | lab state before the test, try 2: pass |
| -0.895 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.855 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.822 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.818 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.279 | state | check before the steps: pass |
| -0.279 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.279 | state | All three switches run with spanning tree off. pass |
| -0.279 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.279 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.279 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.279 | state | watching host bonds on host2 |
| -0.278 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.278 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.278 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.277 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:fc:79:03 |
| -0.277 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:fc:79:03 |
| -0.067 | capture | started at access-switch:eth1 |
| -0.066 | capture | started at access-switch:eth2 |
| -0.066 | capture | started at host1:eth1 |
| -0.066 | capture | started at host1:via-switch1 |
| -0.066 | capture | started at host1:via-switch2 |
| -0.066 | capture | started at host2:bond0 |
| -0.066 | capture | started at host2:eth1 |
| -0.066 | capture | started at host2:eth2 |
| -0.066 | capture | started at switch1:eth1 |
| -0.066 | capture | started at switch2:eth1 |
| -0.012 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.009 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.007 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.004 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.119 | quiet window | clean |
| 4.119 | step | Baseline |
| 8.119 | step | Reboot switch1 with its cables down |
| 8.231 | reboot | dispatching the reboot to switch1 |
| 8.266 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.267 | reboot | switch1 command returned: accepted |
| 8.267 | switch2 log | bridge,warning "bridge" peer link down |
| 8.268 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.269 | switch1 log | bridge,warning "bridge" peer link down |
| 8.334 | host2 eth2 | partner system 52:54:00:fc:79:03 → 52:54:00:d8:47:03; between 8.234 and 8.383 s |
| 8.413 | host1-via-switch1-to-host2 | 5 pings lost at one ping every 100 ms, traffic stopped for 0.416 to 0.624 s, request absent at destination; lost requests seen at access-switch:eth1 2 of 5, access-switch:eth2 2 of 5, host2:eth1 0 of 5, host2:eth2 0 of 5, switch1:eth1 0 of 5, switch2:eth1 0 of 5 |
| 8.413 | host2-to-host1 | 5 pings lost at one ping every 100 ms, traffic stopped for 0.417 to 0.624 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 5, access-switch:eth2 0 of 5, host2:eth1 2 of 5, host2:eth2 3 of 5, switch1:eth1 0 of 5, switch2:eth1 0 of 5 |
| 8.421 | host1-via-switch2-to-host2 | 5 pings lost at one ping every 100 ms, traffic stopped for 0.417 to 0.624 s, request absent at destination; lost requests seen at access-switch:eth1 2 of 5, access-switch:eth2 2 of 5, host2:eth1 0 of 5, host2:eth2 0 of 5, switch1:eth1 0 of 5, switch2:eth1 0 of 5 |
| 8.421 | host1-to-host2 | 5 pings lost at one ping every 100 ms, traffic stopped for 0.416 to 0.623 s, request absent at destination; lost requests seen at access-switch:eth1 2 of 5, access-switch:eth2 2 of 5, host2:eth1 0 of 5, host2:eth2 0 of 5, switch1:eth1 0 of 5, switch2:eth1 0 of 5 |
| 8.434 | host2 eth2 | aggregator 1 → 2, eligible yes → no; between 8.334 and 8.489 s |
| 8.517 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.605 | cable | switch1:eth3 set down |
| 8.608 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 3 ms |
| 8.616 | cable | switch1:eth1 set down |
| 8.616 | cable | switch1:eth1 down at both ends |
| 8.618 | cable | switch1:eth2 set down |
| 8.618 | cable | switch1:eth2 down at both ends |
| 8.635 | host2 eth1 | carrier yes → no, eligible yes → no; between 8.534 and 8.699 s |
| 8.635 | host2 eth2 | eligible no → yes; between 8.534 and 8.699 s |
| 8.723 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.723 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.726 | switch2 log | interface,info ether2 link down |
| 8.735 | host2 eth2 | eligible yes → no; between 8.634 and 8.799 s |
| 9.035 | host2 eth2 | eligible no → yes; between 8.934 and 9.090 s |
| 9.399 | access-switch log | interface,info ether2 link down |
| 14.728 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 14.868 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 14.871 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 14.873 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 14.902 | cable | switch1:eth1 set up |
| 14.902 | cable | switch1:eth1 up at both ends |
| 14.908 | cable | switch1:eth3 set up |
| 14.911 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 3 ms |
| 14.913 | cable | switch1:eth2 set up |
| 14.913 | cable | switch1:eth2 up at both ends |
| 14.941 | host2 eth1 | carrier no → yes; between 14.840 and 14.988 s |
| 15.041 | host2 eth1 | partner system 52:54:00:fc:79:03 → 00:00:00:00:00:00; between 14.940 and 15.091 s |
| 15.400 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.724 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.867 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 20.750 | recovery | full lab state after reboot of switch1: fail |
| 20.866 | switch1 log | bridge,warning "bridge" peer link down |
| 23.275 | switch1 log | interface,info access-switch link up |
| 23.280 | switch1 log | interface,info host2 link up |
| 23.406 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:fc:79:03; between 23.305 and 23.460 s |
| 23.506 | host2 eth2 | partner system 52:54:00:d8:47:03 → 52:54:00:fc:79:03; between 23.405 and 23.560 s |
| 23.606 | host2 eth2 | aggregator 2 → 1; between 23.505 and 23.671 s |
| 23.724 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.865 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.865 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 23.929 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.808 | host2 eth1 | eligible no → yes; between 25.707 and 25.862 s |
| 26.511 | recovery | full lab state after reboot of switch1: pass |
| 42.511 | step | Reboot recovery |
| 45.512 | state | MLAG-state sampling stopped |
| 45.547 | state | host-bond sampling stopped |
| 45.548 | steps | last step ended |
| 46.673 | state | check after the steps: pass |
| 46.673 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 46.673 | state | All three switches run with spanning tree off. pass |
| 46.673 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 46.673 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 46.673 | streams | measurement ended; captures wait for final replies |
| 47.185 | stopped | captures and streams stopped |
| 47.216 | access-switch log | script,info networka primary-reboot-cables-down end |
| 47.243 | switch1 log | script,info networka primary-reboot-cables-down end |
| 47.272 | switch2 log | script,info networka primary-reboot-cables-down end |
| 47.278 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
