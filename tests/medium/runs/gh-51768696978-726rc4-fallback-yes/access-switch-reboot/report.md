# PASS — access-switch-reboot

Reboot the access switch and measure how long traffic between host1 and host2 needs to return. In the lab with the access switch as RSTP root, the MLAG pair loses its root bridge and must agree to it again before the uplink forwards.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the access switch | host1:eth1 → host2:bond0 | 20 s | 118 at one ping every 100 ms | 6.13501 to 6.34401 s | pass |
| Reboot the access switch | host2:bond0 → host1:eth1 | 20 s | 117 at one ping every 100 ms | 6.13601 to 6.34401 s | pass |
| Reboot the access switch | host1:via-switch1 → host2:bond0 | 20 s | 117 at one ping every 100 ms | 6.13604 to 6.34301 s | pass |
| Reboot the access switch | host1:via-switch2 → host2:bond0 | 20 s | 141 at one ping every 100 ms | 14.56 to 14.768 s | pass |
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

## Reboot of access-switch

Reboot the access switch · pass

- Uptime before dispatch was 55 s. The switch reported 4 s at +7.1532 s.
- Full lab state was pass at +18.84 s, against a 60 s limit.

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

- switch1 · 47 samples, 0 unreachable, longest interval 1.00083 s.
- switch2 · 47 samples, 0 unreachable, longest interval 1.00025 s.
- access-switch · 43 samples, 2 unreachable, longest interval 5.01163 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot the access switch**: first state other than connected: access-switch None at 14.586 s; first unreachable sample: access-switch at 8.575 s; traffic back: host1-to-host2 at 22.865 s, host2-to-host1 at 22.873 s, host1-via-switch1-to-host2 at 22.881 s, host1-via-switch2-to-host2 at 22.881 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch2 connected, switch1 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.426 | 3.574 | 137 | 99 |
| switch1 | ether2 | -0.426 | 3.574 | 29 | 28 |
| switch1 | ether3 | -0.426 | 3.574 | 117 | 48 |
| switch1 | ether4 | -0.426 | 3.574 | 52 | 113 |
| switch1 | access-switch | -0.426 | 3.574 | 117 | 48 |
| switch1 | host2 | -0.426 | 3.574 | 52 | 113 |
| switch1 | lo | -0.426 | 3.574 | 1 | 1 |
| switch1 | mgmt | -0.426 | 3.574 | 140 | 100 |
| switch2 | ether1 | -0.427 | 3.574 | 122 | 93 |
| switch2 | ether2 | -0.427 | 3.574 | 27 | 28 |
| switch2 | ether3 | -0.427 | 3.574 | 47 | 118 |
| switch2 | ether4 | -0.427 | 3.574 | 122 | 43 |
| switch2 | access-switch | -0.427 | 3.574 | 47 | 118 |
| switch2 | host2 | -0.427 | 3.574 | 122 | 43 |
| switch2 | lo | -0.427 | 3.574 | 1 | 1 |
| switch2 | mgmt | -0.427 | 3.574 | 124 | 94 |
| access-switch | ether1 | -0.426 | 3.574 | 134 | 97 |
| access-switch | ether2 | -0.426 | 3.574 | 49 | 117 |
| access-switch | ether3 | -0.426 | 3.574 | 119 | 47 |
| access-switch | ether4 | -0.426 | 3.574 | 155 | 146 |
| access-switch | lo | -0.426 | 3.574 | 1 | 1 |
| access-switch | mgmt | -0.426 | 3.574 | 136 | 98 |
| access-switch | uplink | -0.426 | 3.574 | 168 | 164 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.574 | 7.574 | 31 | 29 |
| switch1 | ether2 | 3.574 | 7.574 | 9 | 8 |
| switch1 | ether3 | 3.574 | 7.574 | 120 | 43 |
| switch1 | ether4 | 3.574 | 7.574 | 43 | 120 |
| switch1 | access-switch | 3.574 | 7.574 | 120 | 43 |
| switch1 | host2 | 3.574 | 7.574 | 43 | 120 |
| switch1 | mgmt | 3.574 | 7.574 | 30 | 29 |
| switch2 | ether1 | 3.574 | 7.574 | 32 | 30 |
| switch2 | ether2 | 3.574 | 7.574 | 8 | 9 |
| switch2 | ether3 | 3.574 | 7.574 | 44 | 120 |
| switch2 | ether4 | 3.574 | 7.574 | 119 | 44 |
| switch2 | access-switch | 3.574 | 7.574 | 44 | 120 |
| switch2 | host2 | 3.574 | 7.574 | 119 | 44 |
| switch2 | mgmt | 3.574 | 7.574 | 32 | 30 |
| access-switch | ether1 | 3.574 | 7.575 | 31 | 29 |
| access-switch | ether2 | 3.574 | 7.575 | 43 | 120 |
| access-switch | ether3 | 3.574 | 7.575 | 120 | 44 |
| access-switch | ether4 | 3.574 | 7.575 | 156 | 155 |
| access-switch | mgmt | 3.574 | 7.575 | 31 | 28 |
| access-switch | uplink | 3.574 | 7.575 | 163 | 164 |

**Reboot the access switch**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.574 | 42.578 | 330 | 294 |
| switch1 | ether2 | 7.574 | 42.578 | 96 | 94 |
| switch1 | ether3 | 7.574 | 42.578 | 784 | 332 |
| switch1 | ether4 | 7.574 | 42.578 | 337 | 813 |
| switch1 | access-switch | 7.574 | 42.578 | 784 | 332 |
| switch1 | host2 | 7.574 | 42.578 | 337 | 813 |
| switch1 | lo | 7.574 | 42.578 | 1 | 1 |
| switch1 | mgmt | 7.574 | 42.578 | 332 | 294 |
| switch2 | ether1 | 7.574 | 42.578 | 329 | 296 |
| switch2 | ether2 | 7.574 | 42.578 | 94 | 96 |
| switch2 | ether3 | 7.574 | 42.578 | 260 | 629 |
| switch2 | ether4 | 7.574 | 42.578 | 634 | 257 |
| switch2 | access-switch | 7.574 | 42.578 | 260 | 629 |
| switch2 | host2 | 7.574 | 42.578 | 634 | 257 |
| switch2 | lo | 7.574 | 42.578 | 1 | 1 |
| switch2 | mgmt | 7.574 | 42.578 | 331 | 296 |
| access-switch | ether1 | 7.575 | 42.589 | 338 | 305 |
| access-switch | ether2 | 7.575 | 42.589 | 315 | 718 |
| access-switch | ether3 | 7.575 | 42.589 | 589 | 240 |
| access-switch | ether4 | 7.575 | 42.589 | 823 | 1020 |
| access-switch | bridge | 7.575 | 42.589 | 4 | 0 |
| access-switch | lo | 7.575 | 42.589 | 1 | 1 |
| access-switch | mgmt | 7.575 | 42.589 | 311 | 285 |
| access-switch | uplink | 7.575 | 42.589 | 904 | 958 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 42.578 | 45.579 | 24 | 24 |
| switch1 | ether2 | 42.578 | 45.579 | 10 | 10 |
| switch1 | ether3 | 42.578 | 45.579 | 90 | 37 |
| switch1 | ether4 | 42.578 | 45.579 | 36 | 90 |
| switch1 | access-switch | 42.578 | 45.579 | 90 | 37 |
| switch1 | host2 | 42.578 | 45.579 | 36 | 90 |
| switch1 | mgmt | 42.578 | 45.579 | 24 | 24 |
| switch2 | ether1 | 42.578 | 45.578 | 24 | 21 |
| switch2 | ether2 | 42.578 | 45.578 | 10 | 10 |
| switch2 | ether3 | 42.578 | 45.578 | 32 | 95 |
| switch2 | ether4 | 42.578 | 45.578 | 94 | 32 |
| switch2 | access-switch | 42.578 | 45.578 | 32 | 95 |
| switch2 | host2 | 42.578 | 45.578 | 94 | 32 |
| switch2 | mgmt | 42.578 | 45.578 | 24 | 21 |
| access-switch | ether1 | 42.589 | 45.589 | 27 | 21 |
| access-switch | ether2 | 42.589 | 45.589 | 36 | 90 |
| access-switch | ether3 | 42.589 | 45.589 | 95 | 32 |
| access-switch | ether4 | 42.589 | 45.589 | 122 | 117 |
| access-switch | lo | 42.589 | 45.589 | 1 | 1 |
| access-switch | mgmt | 42.589 | 45.589 | 29 | 23 |
| access-switch | uplink | 42.589 | 45.589 | 131 | 122 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.246 | test | access-switch-reboot started in lab medium-mlag |
| -0.769 | state | lab state before the test, try 1: pass |
| -0.733 | access-switch log | script,info networka access-switch-reboot start |
| -0.697 | switch1 log | script,info networka access-switch-reboot start |
| -0.664 | switch2 log | script,info networka access-switch-reboot start |
| -0.661 | switch log | marker 'networka access-switch-reboot start' written on access-switch, switch1, switch2 |
| -0.427 | state | check before the steps: pass |
| -0.427 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.427 | state | All three switches run with spanning tree off. pass |
| -0.427 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.427 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.427 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.427 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.426 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.426 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.065 | capture | started at access-switch:eth1 |
| -0.065 | capture | started at access-switch:eth2 |
| -0.065 | capture | started at host1:eth1 |
| -0.065 | capture | started at host1:via-switch1 |
| -0.065 | capture | started at host1:via-switch2 |
| -0.065 | capture | started at host2:bond0 |
| -0.064 | capture | started at host2:eth1 |
| -0.064 | capture | started at host2:eth2 |
| -0.010 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.008 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.072 | quiet window | clean |
| 4.072 | step | Baseline |
| 8.073 | step | Reboot the access switch |
| 8.152 | reboot | dispatching the reboot to access-switch |
| 8.196 | reboot | access-switch command returned: accepted |
| 8.306 | host1-to-host2 | 58 pings lost at one ping every 100 ms, traffic stopped for 5.927 to 6.136 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 58, access-switch:eth2 0 of 58, host2:eth1 0 of 58, host2:eth2 0 of 58 |
| 8.313 | host2-to-host1 | 57 pings lost at one ping every 100 ms, traffic stopped for 5.825 to 6.032 s, request absent at destination; lost requests seen at access-switch:eth1 25 of 57, access-switch:eth2 0 of 57, host2:eth1 57 of 57, host2:eth2 0 of 57 |
| 8.321 | host1-via-switch1-to-host2 | 57 pings lost at one ping every 100 ms, traffic stopped for 5.825 to 6.032 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 57, access-switch:eth2 0 of 57, host2:eth1 0 of 57, host2:eth2 0 of 57 |
| 8.321 | host1-via-switch2-to-host2 | 141 pings lost at one ping every 100 ms, traffic stopped for 14.56 to 14.768 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 24 of 141, access-switch:eth2 0 of 141, host2:eth1 24 of 141, host2:eth2 0 of 141; lost replies seen at access-switch:eth1 0 of 141, access-switch:eth2 24 of 141, host2:eth1 0 of 141, host2:eth2 24 of 141 |
| 8.575 | access-switch MLAG | unreachable: Device did not acknowledge the command |
| 14.586 | access-switch MLAG | mlag-state —, mlag-active-role — |
| 15.851 | recovery | full lab state after reboot of access-switch: fail |
| 16.730 | host1-to-host2 | 60 pings lost at one ping every 100 ms, traffic stopped for 6.135 to 6.344 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 60, access-switch:eth2 0 of 60, host2:eth1 0 of 60, host2:eth2 0 of 60 |
| 16.737 | host2-to-host1 | 60 pings lost at one ping every 100 ms, traffic stopped for 6.136 to 6.344 s, request absent at destination; lost requests seen at access-switch:eth1 60 of 60, access-switch:eth2 0 of 60, host2:eth1 60 of 60, host2:eth2 0 of 60 |
| 16.745 | host1-via-switch1-to-host2 | 60 pings lost at one ping every 100 ms, traffic stopped for 6.136 to 6.343 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 60, access-switch:eth2 0 of 60, host2:eth1 0 of 60, host2:eth2 0 of 60 |
| 21.416 | recovery | full lab state after reboot of access-switch: fail |
| 26.992 | recovery | full lab state after reboot of access-switch: pass |
| 42.993 | step | Reboot recovery |
| 45.993 | state | MLAG-state sampling stopped |
| 45.994 | steps | last step ended |
| 46.865 | state | check after the steps: pass |
| 46.865 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 46.865 | state | All three switches run with spanning tree off. pass |
| 46.865 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 46.865 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 46.865 | streams | measurement ended; captures wait for final replies |
| 47.378 | stopped | captures and streams stopped |
| 47.420 | access-switch log | script,info networka access-switch-reboot end |
| 47.455 | switch1 log | script,info networka access-switch-reboot end |
| 47.488 | switch2 log | script,info networka access-switch-reboot end |
| 47.492 | switch log | marker 'networka access-switch-reboot end' written on access-switch, switch1, switch2 |
