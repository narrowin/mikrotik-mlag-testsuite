# PASS — access-switch-reboot

Reboot the access switch and measure how long traffic between host1 and host2 needs to return. In the lab with the access switch as RSTP root, the MLAG pair loses its root bridge and must agree to it again before the uplink forwards.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the access switch | host1:eth1 → host2:bond0 | 20 s | 131 at one ping every 100 ms | 13.52 to 13.728 s | pass |
| Reboot the access switch | host2:bond0 → host1:eth1 | 20 s | 131 at one ping every 100 ms | 13.52 to 13.728 s | pass |
| Reboot the access switch | host1:via-switch1 → host2:bond0 | 20 s | 131 at one ping every 100 ms | 13.52 to 13.728 s | pass |
| Reboot the access switch | host1:via-switch2 → host2:bond0 | 20 s | 131 at one ping every 100 ms | 13.519 to 13.728 s | pass |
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

- Uptime before dispatch was 54 s. The switch reported 5 s at +7.14801 s.
- Full lab state was pass at +18.8135 s, against a 60 s limit.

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

- switch1 · 47 samples, 0 unreachable, longest interval 1.00012 s.
- switch2 · 47 samples, 0 unreachable, longest interval 1.00024 s.
- access-switch · 43 samples, 2 unreachable, longest interval 5.01797 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot the access switch**: first state other than connected: access-switch None at 14.846 s; first unreachable sample: access-switch at 8.827 s; traffic back: host1-to-host2 at 21.825 s, host2-to-host1 at 21.833 s, host1-via-switch1-to-host2 at 21.841 s, host1-via-switch2-to-host2 at 21.841 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.174 | 3.827 | 133 | 96 |
| switch1 | ether2 | -0.174 | 3.827 | 26 | 25 |
| switch1 | ether3 | -0.174 | 3.827 | 123 | 49 |
| switch1 | ether4 | -0.174 | 3.827 | 53 | 119 |
| switch1 | access-switch | -0.174 | 3.827 | 123 | 49 |
| switch1 | host2 | -0.174 | 3.827 | 53 | 119 |
| switch1 | lo | -0.174 | 3.827 | 1 | 1 |
| switch1 | mgmt | -0.174 | 3.827 | 135 | 96 |
| switch2 | ether1 | -0.173 | 3.827 | 139 | 93 |
| switch2 | ether2 | -0.173 | 3.827 | 25 | 26 |
| switch2 | ether3 | -0.173 | 3.827 | 49 | 123 |
| switch2 | ether4 | -0.173 | 3.827 | 127 | 45 |
| switch2 | access-switch | -0.173 | 3.827 | 49 | 123 |
| switch2 | host2 | -0.173 | 3.827 | 127 | 45 |
| switch2 | lo | -0.173 | 3.827 | 1 | 1 |
| switch2 | mgmt | -0.173 | 3.827 | 141 | 94 |
| access-switch | ether1 | -0.173 | 3.827 | 133 | 101 |
| access-switch | ether2 | -0.173 | 3.827 | 54 | 127 |
| access-switch | ether3 | -0.173 | 3.827 | 127 | 50 |
| access-switch | ether4 | -0.173 | 3.827 | 166 | 159 |
| access-switch | lo | -0.173 | 3.827 | 1 | 1 |
| access-switch | mgmt | -0.173 | 3.827 | 135 | 100 |
| access-switch | uplink | -0.173 | 3.827 | 181 | 177 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.827 | 7.827 | 30 | 25 |
| switch1 | ether2 | 3.827 | 7.827 | 8 | 9 |
| switch1 | ether3 | 3.827 | 7.827 | 121 | 44 |
| switch1 | ether4 | 3.827 | 7.827 | 44 | 122 |
| switch1 | access-switch | 3.827 | 7.827 | 121 | 44 |
| switch1 | host2 | 3.827 | 7.827 | 44 | 122 |
| switch1 | mgmt | 3.827 | 7.827 | 30 | 25 |
| switch2 | ether1 | 3.827 | 7.827 | 32 | 28 |
| switch2 | ether2 | 3.827 | 7.827 | 9 | 8 |
| switch2 | ether3 | 3.827 | 7.827 | 44 | 124 |
| switch2 | ether4 | 3.827 | 7.827 | 124 | 45 |
| switch2 | access-switch | 3.827 | 7.827 | 44 | 124 |
| switch2 | host2 | 3.827 | 7.827 | 124 | 45 |
| switch2 | mgmt | 3.827 | 7.827 | 32 | 28 |
| access-switch | ether1 | 3.827 | 7.827 | 30 | 24 |
| access-switch | ether2 | 3.827 | 7.827 | 44 | 121 |
| access-switch | ether3 | 3.827 | 7.827 | 124 | 44 |
| access-switch | ether4 | 3.827 | 7.827 | 159 | 160 |
| access-switch | mgmt | 3.827 | 7.827 | 30 | 24 |
| access-switch | uplink | 3.827 | 7.827 | 168 | 165 |

**Reboot the access switch**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.827 | 42.830 | 327 | 293 |
| switch1 | ether2 | 7.827 | 42.830 | 93 | 92 |
| switch1 | ether3 | 7.827 | 42.830 | 737 | 295 |
| switch1 | ether4 | 7.827 | 42.830 | 247 | 783 |
| switch1 | access-switch | 7.827 | 42.830 | 737 | 295 |
| switch1 | host2 | 7.827 | 42.830 | 247 | 783 |
| switch1 | lo | 7.827 | 42.830 | 1 | 1 |
| switch1 | mgmt | 7.827 | 42.830 | 329 | 292 |
| switch2 | ether1 | 7.827 | 42.830 | 330 | 303 |
| switch2 | ether2 | 7.827 | 42.830 | 92 | 93 |
| switch2 | ether3 | 7.827 | 42.830 | 244 | 654 |
| switch2 | ether4 | 7.827 | 42.830 | 658 | 240 |
| switch2 | access-switch | 7.827 | 42.830 | 244 | 654 |
| switch2 | host2 | 7.827 | 42.830 | 658 | 240 |
| switch2 | lo | 7.827 | 42.830 | 1 | 1 |
| switch2 | mgmt | 7.827 | 42.830 | 332 | 302 |
| access-switch | ether1 | 7.827 | 42.848 | 347 | 316 |
| access-switch | ether2 | 7.827 | 42.848 | 281 | 676 |
| access-switch | ether3 | 7.827 | 42.848 | 620 | 227 |
| access-switch | ether4 | 7.827 | 42.848 | 789 | 1013 |
| access-switch | bridge | 7.827 | 42.848 | 5 | 0 |
| access-switch | lo | 7.827 | 42.848 | 1 | 1 |
| access-switch | mgmt | 7.827 | 42.848 | 323 | 295 |
| access-switch | uplink | 7.827 | 42.848 | 901 | 903 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 42.830 | 45.830 | 24 | 22 |
| switch1 | ether2 | 42.830 | 45.830 | 10 | 10 |
| switch1 | ether3 | 42.830 | 45.830 | 91 | 38 |
| switch1 | ether4 | 42.830 | 45.830 | 37 | 90 |
| switch1 | access-switch | 42.830 | 45.830 | 91 | 38 |
| switch1 | host2 | 42.830 | 45.830 | 37 | 90 |
| switch1 | mgmt | 42.830 | 45.830 | 24 | 22 |
| switch2 | ether1 | 42.830 | 45.831 | 24 | 24 |
| switch2 | ether2 | 42.830 | 45.831 | 10 | 10 |
| switch2 | ether3 | 42.830 | 45.831 | 34 | 97 |
| switch2 | ether4 | 42.830 | 45.831 | 96 | 33 |
| switch2 | access-switch | 42.830 | 45.831 | 34 | 97 |
| switch2 | host2 | 42.830 | 45.831 | 96 | 33 |
| switch2 | mgmt | 42.830 | 45.831 | 24 | 24 |
| access-switch | ether1 | 42.848 | 45.848 | 28 | 22 |
| access-switch | ether2 | 42.848 | 45.848 | 36 | 90 |
| access-switch | ether3 | 42.848 | 45.848 | 95 | 33 |
| access-switch | ether4 | 42.848 | 45.848 | 122 | 117 |
| access-switch | lo | 42.848 | 45.848 | 1 | 1 |
| access-switch | mgmt | 42.848 | 45.848 | 30 | 24 |
| access-switch | uplink | 42.848 | 45.848 | 131 | 123 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.055 | test | access-switch-reboot started in lab medium-mlag |
| -0.552 | state | lab state before the test, try 1: pass |
| -0.519 | access-switch log | script,info networka access-switch-reboot start |
| -0.478 | switch1 log | script,info networka access-switch-reboot start |
| -0.440 | switch2 log | script,info networka access-switch-reboot start |
| -0.434 | switch log | marker 'networka access-switch-reboot start' written on access-switch, switch1, switch2 |
| -0.174 | state | check before the steps: pass |
| -0.174 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.174 | state | All three switches run with spanning tree off. pass |
| -0.174 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.174 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.174 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.174 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.173 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.173 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.065 | capture | started at access-switch:eth1 |
| -0.065 | capture | started at access-switch:eth2 |
| -0.065 | capture | started at host1:eth1 |
| -0.065 | capture | started at host1:via-switch1 |
| -0.064 | capture | started at host1:via-switch2 |
| -0.064 | capture | started at host2:bond0 |
| -0.064 | capture | started at host2:eth1 |
| -0.064 | capture | started at host2:eth2 |
| -0.010 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.041 | quiet window | clean |
| 4.041 | step | Baseline |
| 8.041 | step | Reboot the access switch |
| 8.109 | reboot | dispatching the reboot to access-switch |
| 8.141 | reboot | access-switch command returned: accepted |
| 8.305 | host1-to-host2 | 131 pings lost at one ping every 100 ms, traffic stopped for 13.52 to 13.728 s, request absent at destination; lost requests seen at access-switch:eth1 16 of 131, access-switch:eth2 0 of 131, host2:eth1 0 of 131, host2:eth2 0 of 131 |
| 8.313 | host2-to-host1 | 131 pings lost at one ping every 100 ms, traffic stopped for 13.52 to 13.728 s, request absent at destination; lost requests seen at access-switch:eth1 81 of 131, access-switch:eth2 0 of 131, host2:eth1 131 of 131, host2:eth2 0 of 131 |
| 8.321 | host1-via-switch1-to-host2 | 131 pings lost at one ping every 100 ms, traffic stopped for 13.52 to 13.728 s, request absent at destination; lost requests seen at access-switch:eth1 16 of 131, access-switch:eth2 0 of 131, host2:eth1 0 of 131, host2:eth2 0 of 131 |
| 8.322 | host1-via-switch2-to-host2 | 131 pings lost at one ping every 100 ms, traffic stopped for 13.519 to 13.728 s, request absent at destination; lost requests seen at access-switch:eth1 16 of 131, access-switch:eth2 0 of 131, host2:eth1 0 of 131, host2:eth2 0 of 131 |
| 8.827 | access-switch MLAG | unreachable: Device did not acknowledge the command |
| 14.246 | access-switch log | interface,info lo link up |
| 14.246 | access-switch log | interface,info mgmt link up |
| 14.246 | access-switch log | interface,info uplink link up |
| 14.846 | access-switch MLAG | mlag-state —, mlag-active-role — |
| 15.811 | recovery | full lab state after reboot of access-switch: fail |
| 21.367 | recovery | full lab state after reboot of access-switch: fail |
| 26.922 | recovery | full lab state after reboot of access-switch: pass |
| 42.922 | step | Reboot recovery |
| 45.923 | state | MLAG-state sampling stopped |
| 45.923 | steps | last step ended |
| 46.785 | state | check after the steps: pass |
| 46.785 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 46.785 | state | All three switches run with spanning tree off. pass |
| 46.785 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 46.785 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 46.785 | streams | measurement ended; captures wait for final replies |
| 47.298 | stopped | captures and streams stopped |
| 47.327 | access-switch log | script,info networka access-switch-reboot end |
| 47.361 | switch1 log | script,info networka access-switch-reboot end |
| 47.389 | switch2 log | script,info networka access-switch-reboot end |
| 47.396 | switch log | marker 'networka access-switch-reboot end' written on access-switch, switch1, switch2 |
