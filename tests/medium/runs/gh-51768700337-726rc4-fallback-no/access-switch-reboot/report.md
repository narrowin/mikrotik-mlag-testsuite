# PASS — access-switch-reboot

Reboot the access switch and measure how long traffic between host1 and host2 needs to return. In the lab with the access switch as RSTP root, the MLAG pair loses its root bridge and must agree to it again before the uplink forwards.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the access switch | host1:eth1 → host2:bond0 | 20 s | 127 at one ping every 100 ms | 13.104 to 13.311 s | pass |
| Reboot the access switch | host2:bond0 → host1:eth1 | 20 s | 127 at one ping every 100 ms | 13.104 to 13.312 s | pass |
| Reboot the access switch | host1:via-switch1 → host2:bond0 | 20 s | 127 at one ping every 100 ms | 13.104 to 13.312 s | pass |
| Reboot the access switch | host1:via-switch2 → host2:bond0 | 20 s | 127 at one ping every 100 ms | 13.104 to 13.312 s | pass |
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

- Uptime before dispatch was 54 s. The switch reported 4 s at +6.11701 s.
- Full lab state was pass at +17.8022 s, against a 60 s limit.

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

- switch1 · 46 samples, 0 unreachable, longest interval 1.0001 s.
- switch2 · 46 samples, 0 unreachable, longest interval 1.00244 s.
- access-switch · 42 samples, 1 unreachable, longest interval 4.29763 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot the access switch**: first state other than connected: access-switch None at 9.831 s; first unreachable sample: access-switch at 8.830 s; traffic back: host1-to-host2 at 21.310 s, host2-to-host1 at 21.318 s, host1-via-switch1-to-host2 at 21.318 s, host1-via-switch2-to-host2 at 21.318 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, access-switch None, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.171 | 3.830 | 110 | 87 |
| switch1 | ether2 | -0.171 | 3.830 | 25 | 24 |
| switch1 | ether3 | -0.171 | 3.830 | 124 | 49 |
| switch1 | ether4 | -0.171 | 3.830 | 52 | 117 |
| switch1 | access-switch | -0.171 | 3.830 | 124 | 49 |
| switch1 | host2 | -0.171 | 3.830 | 52 | 117 |
| switch1 | lo | -0.171 | 3.830 | 1 | 1 |
| switch1 | mgmt | -0.171 | 3.830 | 112 | 87 |
| switch2 | ether1 | -0.170 | 3.830 | 119 | 90 |
| switch2 | ether2 | -0.170 | 3.830 | 26 | 27 |
| switch2 | ether3 | -0.170 | 3.830 | 48 | 124 |
| switch2 | ether4 | -0.170 | 3.830 | 128 | 45 |
| switch2 | access-switch | -0.170 | 3.830 | 48 | 124 |
| switch2 | host2 | -0.170 | 3.830 | 128 | 45 |
| switch2 | lo | -0.170 | 3.830 | 1 | 1 |
| switch2 | mgmt | -0.170 | 3.830 | 121 | 91 |
| access-switch | ether1 | -0.170 | 3.830 | 119 | 95 |
| access-switch | ether2 | -0.170 | 3.830 | 53 | 127 |
| access-switch | ether3 | -0.170 | 3.830 | 127 | 51 |
| access-switch | ether4 | -0.170 | 3.830 | 165 | 156 |
| access-switch | lo | -0.170 | 3.830 | 1 | 1 |
| access-switch | mgmt | -0.170 | 3.830 | 121 | 94 |
| access-switch | uplink | -0.170 | 3.830 | 180 | 178 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.830 | 7.830 | 31 | 25 |
| switch1 | ether2 | 3.830 | 7.830 | 11 | 11 |
| switch1 | ether3 | 3.830 | 7.830 | 124 | 44 |
| switch1 | ether4 | 3.830 | 7.830 | 45 | 122 |
| switch1 | access-switch | 3.830 | 7.830 | 124 | 44 |
| switch1 | host2 | 3.830 | 7.830 | 45 | 122 |
| switch1 | mgmt | 3.830 | 7.830 | 31 | 25 |
| switch2 | ether1 | 3.830 | 7.831 | 31 | 29 |
| switch2 | ether2 | 3.830 | 7.831 | 11 | 11 |
| switch2 | ether3 | 3.830 | 7.831 | 45 | 123 |
| switch2 | ether4 | 3.830 | 7.831 | 123 | 45 |
| switch2 | access-switch | 3.830 | 7.831 | 45 | 123 |
| switch2 | host2 | 3.830 | 7.831 | 123 | 45 |
| switch2 | mgmt | 3.830 | 7.831 | 31 | 28 |
| access-switch | ether1 | 3.830 | 7.830 | 31 | 26 |
| access-switch | ether2 | 3.830 | 7.830 | 44 | 124 |
| access-switch | ether3 | 3.830 | 7.830 | 123 | 45 |
| access-switch | ether4 | 3.830 | 7.830 | 159 | 161 |
| access-switch | mgmt | 3.830 | 7.830 | 31 | 26 |
| access-switch | uplink | 3.830 | 7.830 | 167 | 169 |

**Reboot the access switch**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.830 | 41.833 | 328 | 291 |
| switch1 | ether2 | 7.830 | 41.833 | 89 | 88 |
| switch1 | ether3 | 7.830 | 41.833 | 732 | 290 |
| switch1 | ether4 | 7.830 | 41.833 | 242 | 764 |
| switch1 | access-switch | 7.830 | 41.833 | 732 | 290 |
| switch1 | host2 | 7.830 | 41.833 | 242 | 764 |
| switch1 | lo | 7.830 | 41.833 | 1 | 1 |
| switch1 | mgmt | 7.830 | 41.833 | 330 | 291 |
| switch2 | ether1 | 7.831 | 41.836 | 323 | 291 |
| switch2 | ether2 | 7.831 | 41.836 | 88 | 89 |
| switch2 | ether3 | 7.831 | 41.836 | 240 | 642 |
| switch2 | ether4 | 7.831 | 41.836 | 644 | 236 |
| switch2 | access-switch | 7.831 | 41.836 | 240 | 642 |
| switch2 | host2 | 7.831 | 41.836 | 644 | 236 |
| switch2 | lo | 7.831 | 41.836 | 1 | 1 |
| switch2 | mgmt | 7.831 | 41.836 | 325 | 292 |
| access-switch | ether1 | 7.830 | 41.131 | 360 | 306 |
| access-switch | ether2 | 7.830 | 41.131 | 269 | 649 |
| access-switch | ether3 | 7.830 | 41.131 | 591 | 219 |
| access-switch | ether4 | 7.830 | 41.131 | 755 | 976 |
| access-switch | bridge | 7.830 | 41.131 | 6 | 0 |
| access-switch | lo | 7.830 | 41.131 | 1 | 1 |
| access-switch | mgmt | 7.830 | 41.131 | 335 | 287 |
| access-switch | uplink | 7.830 | 41.131 | 860 | 868 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 41.833 | 44.833 | 23 | 23 |
| switch1 | ether2 | 41.833 | 44.833 | 12 | 12 |
| switch1 | ether3 | 41.833 | 44.833 | 90 | 37 |
| switch1 | ether4 | 41.833 | 44.833 | 36 | 90 |
| switch1 | access-switch | 41.833 | 44.833 | 90 | 37 |
| switch1 | host2 | 41.833 | 44.833 | 36 | 90 |
| switch1 | mgmt | 41.833 | 44.833 | 23 | 23 |
| switch2 | ether1 | 41.836 | 44.836 | 24 | 24 |
| switch2 | ether2 | 41.836 | 44.836 | 12 | 12 |
| switch2 | ether3 | 41.836 | 44.836 | 32 | 95 |
| switch2 | ether4 | 41.836 | 44.836 | 94 | 32 |
| switch2 | access-switch | 41.836 | 44.836 | 32 | 95 |
| switch2 | host2 | 41.836 | 44.836 | 94 | 32 |
| switch2 | mgmt | 41.836 | 44.836 | 24 | 24 |
| access-switch | ether1 | 41.131 | 44.131 | 28 | 22 |
| access-switch | ether2 | 41.131 | 44.131 | 35 | 86 |
| access-switch | ether3 | 41.131 | 44.131 | 91 | 30 |
| access-switch | ether4 | 41.131 | 44.131 | 117 | 112 |
| access-switch | lo | 41.131 | 44.131 | 1 | 1 |
| access-switch | mgmt | 41.131 | 44.131 | 30 | 24 |
| access-switch | uplink | 41.131 | 44.131 | 126 | 116 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.011 | test | access-switch-reboot started in lab medium-mlag |
| -0.527 | state | lab state before the test, try 1: pass |
| -0.495 | access-switch log | script,info networka access-switch-reboot start |
| -0.457 | switch1 log | script,info networka access-switch-reboot start |
| -0.420 | switch2 log | script,info networka access-switch-reboot start |
| -0.419 | switch log | marker 'networka access-switch-reboot start' written on access-switch, switch1, switch2 |
| -0.171 | state | check before the steps: pass |
| -0.171 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.171 | state | All three switches run with spanning tree off. pass |
| -0.171 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.171 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.171 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.171 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.170 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.170 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.063 | capture | started at access-switch:eth1 |
| -0.062 | capture | started at access-switch:eth2 |
| -0.062 | capture | started at host1:eth1 |
| -0.062 | capture | started at host1:via-switch1 |
| -0.062 | capture | started at host1:via-switch2 |
| -0.062 | capture | started at host2:bond0 |
| -0.062 | capture | started at host2:eth1 |
| -0.062 | capture | started at host2:eth2 |
| -0.009 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.004 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.993 | quiet window | clean |
| 3.993 | step | Baseline |
| 7.993 | step | Reboot the access switch |
| 8.058 | reboot | dispatching the reboot to access-switch |
| 8.101 | reboot | access-switch command returned: accepted |
| 8.206 | host1-to-host2 | 127 pings lost at one ping every 100 ms, traffic stopped for 13.104 to 13.311 s, request absent at destination; lost requests seen at access-switch:eth1 16 of 127, access-switch:eth2 0 of 127, host2:eth1 0 of 127, host2:eth2 0 of 127 |
| 8.214 | host1-via-switch1-to-host2 | 127 pings lost at one ping every 100 ms, traffic stopped for 13.104 to 13.312 s, request absent at destination; lost requests seen at access-switch:eth1 15 of 127, access-switch:eth2 0 of 127, host2:eth1 0 of 127, host2:eth2 0 of 127 |
| 8.214 | host1-via-switch2-to-host2 | 127 pings lost at one ping every 100 ms, traffic stopped for 13.104 to 13.312 s, request absent at destination; lost requests seen at access-switch:eth1 15 of 127, access-switch:eth2 0 of 127, host2:eth1 0 of 127, host2:eth2 0 of 127 |
| 8.214 | host2-to-host1 | 127 pings lost at one ping every 100 ms, traffic stopped for 13.104 to 13.312 s, request absent at destination; lost requests seen at access-switch:eth1 90 of 127, access-switch:eth2 0 of 127, host2:eth1 127 of 127, host2:eth2 0 of 127 |
| 8.830 | access-switch MLAG | unreachable: Device did not acknowledge the command |
| 9.831 | access-switch MLAG | mlag-state —, mlag-active-role — |
| 14.732 | recovery | full lab state after reboot of access-switch: fail |
| 20.308 | recovery | full lab state after reboot of access-switch: fail |
| 25.860 | recovery | full lab state after reboot of access-switch: pass |
| 41.861 | step | Reboot recovery |
| 44.861 | state | MLAG-state sampling stopped |
| 44.861 | steps | last step ended |
| 45.721 | state | check after the steps: pass |
| 45.721 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 45.721 | state | All three switches run with spanning tree off. pass |
| 45.721 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 45.721 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 45.721 | streams | measurement ended; captures wait for final replies |
| 46.233 | stopped | captures and streams stopped |
| 46.264 | access-switch log | script,info networka access-switch-reboot end |
| 46.302 | switch1 log | script,info networka access-switch-reboot end |
| 46.343 | switch2 log | script,info networka access-switch-reboot end |
| 46.351 | switch log | marker 'networka access-switch-reboot end' written on access-switch, switch1, switch2 |
