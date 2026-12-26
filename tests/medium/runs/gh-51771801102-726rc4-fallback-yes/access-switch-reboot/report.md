# PASS — access-switch-reboot

Reboot the access switch and measure how long traffic between host1 and host2 needs to return. In the lab with the access switch as RSTP root, the MLAG pair loses its root bridge and must agree to it again before the uplink forwards.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the access switch | host1:eth1 → host2:bond0 | 20 s | 134 at one ping every 100 ms | 13.832 to 14.04 s | pass |
| Reboot the access switch | host2:bond0 → host1:eth1 | 20 s | 134 at one ping every 100 ms | 13.832 to 14.04 s | pass |
| Reboot the access switch | host1:via-switch1 → host2:bond0 | 20 s | 134 at one ping every 100 ms | 13.832 to 14.04 s | pass |
| Reboot the access switch | host1:via-switch2 → host2:bond0 | 20 s | 134 at one ping every 100 ms | 13.831 to 14.04 s | pass |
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

- Uptime before dispatch was 55 s. The switch reported 4 s at +7.13948 s.
- Full lab state was pass at +18.7937 s, against a 60 s limit.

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
- switch2 · 47 samples, 0 unreachable, longest interval 1.00021 s.
- access-switch · 43 samples, 2 unreachable, longest interval 5.01224 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot the access switch**: first state other than connected: access-switch None at 14.837 s; first unreachable sample: access-switch at 8.825 s; traffic back: host1-to-host2 at 22.241 s, host2-to-host1 at 22.249 s, host1-via-switch1-to-host2 at 22.249 s, host1-via-switch2-to-host2 at 22.249 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.177 | 3.823 | 121 | 95 |
| switch1 | ether2 | -0.177 | 3.823 | 25 | 24 |
| switch1 | ether3 | -0.177 | 3.823 | 124 | 49 |
| switch1 | ether4 | -0.177 | 3.823 | 53 | 118 |
| switch1 | access-switch | -0.177 | 3.823 | 124 | 49 |
| switch1 | host2 | -0.177 | 3.823 | 53 | 118 |
| switch1 | lo | -0.177 | 3.823 | 1 | 1 |
| switch1 | mgmt | -0.177 | 3.823 | 124 | 95 |
| switch2 | ether1 | -0.177 | 3.823 | 131 | 97 |
| switch2 | ether2 | -0.177 | 3.823 | 26 | 27 |
| switch2 | ether3 | -0.177 | 3.823 | 49 | 124 |
| switch2 | ether4 | -0.177 | 3.823 | 127 | 45 |
| switch2 | access-switch | -0.177 | 3.823 | 49 | 124 |
| switch2 | host2 | -0.177 | 3.823 | 127 | 45 |
| switch2 | lo | -0.177 | 3.823 | 1 | 1 |
| switch2 | mgmt | -0.177 | 3.823 | 133 | 98 |
| access-switch | ether1 | -0.176 | 3.825 | 134 | 97 |
| access-switch | ether2 | -0.176 | 3.825 | 50 | 125 |
| access-switch | ether3 | -0.176 | 3.825 | 124 | 49 |
| access-switch | ether4 | -0.176 | 3.825 | 164 | 154 |
| access-switch | lo | -0.176 | 3.825 | 1 | 1 |
| access-switch | mgmt | -0.176 | 3.825 | 136 | 98 |
| access-switch | uplink | -0.176 | 3.825 | 174 | 174 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.823 | 7.824 | 34 | 32 |
| switch1 | ether2 | 3.823 | 7.824 | 9 | 8 |
| switch1 | ether3 | 3.823 | 7.824 | 124 | 44 |
| switch1 | ether4 | 3.823 | 7.824 | 44 | 122 |
| switch1 | access-switch | 3.823 | 7.824 | 124 | 44 |
| switch1 | host2 | 3.823 | 7.824 | 44 | 122 |
| switch1 | mgmt | 3.823 | 7.824 | 33 | 32 |
| switch2 | ether1 | 3.823 | 7.824 | 31 | 31 |
| switch2 | ether2 | 3.823 | 7.824 | 8 | 9 |
| switch2 | ether3 | 3.823 | 7.824 | 44 | 122 |
| switch2 | ether4 | 3.823 | 7.824 | 123 | 45 |
| switch2 | access-switch | 3.823 | 7.824 | 44 | 122 |
| switch2 | host2 | 3.823 | 7.824 | 123 | 45 |
| switch2 | mgmt | 3.823 | 7.824 | 31 | 30 |
| access-switch | ether1 | 3.825 | 7.825 | 30 | 29 |
| access-switch | ether2 | 3.825 | 7.825 | 44 | 124 |
| access-switch | ether3 | 3.825 | 7.825 | 122 | 44 |
| access-switch | ether4 | 3.825 | 7.825 | 159 | 160 |
| access-switch | mgmt | 3.825 | 7.825 | 30 | 29 |
| access-switch | uplink | 3.825 | 7.825 | 166 | 168 |

**Reboot the access switch**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.824 | 42.827 | 332 | 295 |
| switch1 | ether2 | 7.824 | 42.827 | 93 | 93 |
| switch1 | ether3 | 7.824 | 42.827 | 734 | 241 |
| switch1 | ether4 | 7.824 | 42.827 | 244 | 777 |
| switch1 | access-switch | 7.824 | 42.827 | 734 | 241 |
| switch1 | host2 | 7.824 | 42.827 | 244 | 777 |
| switch1 | lo | 7.824 | 42.827 | 1 | 1 |
| switch1 | mgmt | 7.824 | 42.827 | 334 | 296 |
| switch2 | ether1 | 7.824 | 42.827 | 336 | 306 |
| switch2 | ether2 | 7.824 | 42.827 | 93 | 93 |
| switch2 | ether3 | 7.824 | 42.827 | 243 | 648 |
| switch2 | ether4 | 7.824 | 42.827 | 650 | 238 |
| switch2 | access-switch | 7.824 | 42.827 | 243 | 648 |
| switch2 | host2 | 7.824 | 42.827 | 650 | 238 |
| switch2 | lo | 7.824 | 42.827 | 1 | 1 |
| switch2 | mgmt | 7.824 | 42.827 | 338 | 307 |
| access-switch | ether1 | 7.825 | 42.839 | 350 | 309 |
| access-switch | ether2 | 7.825 | 42.839 | 229 | 679 |
| access-switch | ether3 | 7.825 | 42.839 | 622 | 230 |
| access-switch | ether4 | 7.825 | 42.839 | 795 | 1015 |
| access-switch | bridge | 7.825 | 42.839 | 6 | 0 |
| access-switch | lo | 7.825 | 42.839 | 1 | 1 |
| access-switch | mgmt | 7.825 | 42.839 | 325 | 289 |
| access-switch | uplink | 7.825 | 42.839 | 851 | 909 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 42.827 | 45.827 | 24 | 24 |
| switch1 | ether2 | 42.827 | 45.827 | 10 | 10 |
| switch1 | ether3 | 42.827 | 45.827 | 90 | 37 |
| switch1 | ether4 | 42.827 | 45.827 | 36 | 90 |
| switch1 | access-switch | 42.827 | 45.827 | 90 | 37 |
| switch1 | host2 | 42.827 | 45.827 | 36 | 90 |
| switch1 | mgmt | 42.827 | 45.827 | 24 | 24 |
| switch2 | ether1 | 42.827 | 45.828 | 21 | 18 |
| switch2 | ether2 | 42.827 | 45.828 | 10 | 10 |
| switch2 | ether3 | 42.827 | 45.828 | 33 | 96 |
| switch2 | ether4 | 42.827 | 45.828 | 95 | 33 |
| switch2 | access-switch | 42.827 | 45.828 | 33 | 96 |
| switch2 | host2 | 42.827 | 45.828 | 95 | 33 |
| switch2 | mgmt | 42.827 | 45.828 | 21 | 18 |
| access-switch | ether1 | 42.839 | 45.840 | 28 | 21 |
| access-switch | ether2 | 42.839 | 45.840 | 37 | 90 |
| access-switch | ether3 | 42.839 | 45.840 | 96 | 32 |
| access-switch | ether4 | 42.839 | 45.840 | 122 | 117 |
| access-switch | lo | 42.839 | 45.840 | 1 | 1 |
| access-switch | mgmt | 42.839 | 45.840 | 30 | 23 |
| access-switch | uplink | 42.839 | 45.840 | 133 | 122 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.087 | test | access-switch-reboot started in lab medium-mlag |
| -0.551 | state | lab state before the test, try 1: pass |
| -0.526 | access-switch log | script,info networka access-switch-reboot start |
| -0.487 | switch1 log | script,info networka access-switch-reboot start |
| -0.440 | switch2 log | script,info networka access-switch-reboot start |
| -0.438 | switch log | marker 'networka access-switch-reboot start' written on access-switch, switch1, switch2 |
| -0.178 | state | check before the steps: pass |
| -0.178 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.178 | state | All three switches run with spanning tree off. pass |
| -0.178 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.178 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.178 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.177 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.177 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.176 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.067 | capture | started at access-switch:eth1 |
| -0.067 | capture | started at access-switch:eth2 |
| -0.067 | capture | started at host1:eth1 |
| -0.067 | capture | started at host1:via-switch1 |
| -0.067 | capture | started at host1:via-switch2 |
| -0.067 | capture | started at host2:bond0 |
| -0.067 | capture | started at host2:eth1 |
| -0.067 | capture | started at host2:eth2 |
| -0.012 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.009 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.109 | quiet window | clean |
| 4.110 | step | Baseline |
| 8.110 | step | Reboot the access switch |
| 8.199 | reboot | dispatching the reboot to access-switch |
| 8.243 | reboot | access-switch command returned: accepted |
| 8.409 | host1-to-host2 | 134 pings lost at one ping every 100 ms, traffic stopped for 13.832 to 14.04 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 134, access-switch:eth2 0 of 134, host2:eth1 0 of 134, host2:eth2 0 of 134 |
| 8.417 | host2-to-host1 | 134 pings lost at one ping every 100 ms, traffic stopped for 13.832 to 14.04 s, request absent at destination; lost requests seen at access-switch:eth1 84 of 134, access-switch:eth2 0 of 134, host2:eth1 134 of 134, host2:eth2 0 of 134 |
| 8.417 | host1-via-switch1-to-host2 | 134 pings lost at one ping every 100 ms, traffic stopped for 13.832 to 14.04 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 134, access-switch:eth2 0 of 134, host2:eth1 0 of 134, host2:eth2 0 of 134 |
| 8.418 | host1-via-switch2-to-host2 | 134 pings lost at one ping every 100 ms, traffic stopped for 13.831 to 14.04 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 134, access-switch:eth2 0 of 134, host2:eth1 0 of 134, host2:eth2 0 of 134 |
| 8.825 | access-switch MLAG | unreachable: Device did not acknowledge the command |
| 14.837 | access-switch MLAG | mlag-state —, mlag-active-role — |
| 15.886 | recovery | full lab state after reboot of access-switch: fail |
| 21.443 | recovery | full lab state after reboot of access-switch: fail |
| 26.993 | recovery | full lab state after reboot of access-switch: pass |
| 42.993 | step | Reboot recovery |
| 45.994 | state | MLAG-state sampling stopped |
| 45.994 | steps | last step ended |
| 46.876 | state | check after the steps: pass |
| 46.876 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 46.876 | state | All three switches run with spanning tree off. pass |
| 46.876 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 46.876 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 46.876 | streams | measurement ended; captures wait for final replies |
| 47.390 | stopped | captures and streams stopped |
| 47.419 | access-switch log | script,info networka access-switch-reboot end |
| 47.462 | switch1 log | script,info networka access-switch-reboot end |
| 47.498 | switch2 log | script,info networka access-switch-reboot end |
| 47.498 | switch log | marker 'networka access-switch-reboot end' written on access-switch, switch1, switch2 |
