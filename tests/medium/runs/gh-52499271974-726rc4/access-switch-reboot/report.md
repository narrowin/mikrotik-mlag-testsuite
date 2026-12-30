# PASS — access-switch-reboot

Reboot the access switch and measure how long traffic between host1 and host2 needs to return. In the lab with the access switch as RSTP root, the MLAG pair loses its root bridge and must agree to it again before the uplink forwards.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the access switch | host1:eth1 → host2:bond0 | 20 s | 135 at one ping every 100 ms | 13.935 to 14.144 s | pass |
| Reboot the access switch | host2:bond0 → host1:eth1 | 20 s | 135 at one ping every 100 ms | 13.937 to 14.144 s | pass |
| Reboot the access switch | host1:via-switch1 → host2:bond0 | 20 s | 135 at one ping every 100 ms | 13.936 to 14.144 s | pass |
| Reboot the access switch | host1:via-switch2 → host2:bond0 | 20 s | 135 at one ping every 100 ms | 13.936 to 14.145 s | pass |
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

- Uptime before dispatch was 54 s. The switch reported 5 s at +7.32548 s.
- Full lab state was pass at +19.013 s, against a 60 s limit.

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

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 232 frames (116 from 52:54:00:4a:60:01, 116 from 52:54:00:f8:cd:01), most in 10 s: 56, from 12.1001 s (Reboot the access switch), most in 1 s: 12 · pass.
- switch2:eth1 · 232 frames (116 from 52:54:00:4a:60:01, 116 from 52:54:00:f8:cd:01), most in 10 s: 56, from 12.1001 s (Reboot the access switch), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 47 samples, 0 unreachable, longest interval 1.00007 s.
- switch2 · 47 samples, 0 unreachable, longest interval 1.00028 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot the access switch**: first state other than connected: none; first unreachable sample: none; traffic back: host1-to-host2 at 22.247 s, host2-to-host1 at 22.248 s, host1-via-switch1-to-host2 at 22.255 s, host1-via-switch2-to-host2 at 22.255 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.174 | 3.826 | 120 | 92 |
| switch1 | ether2 | -0.174 | 3.826 | 25 | 24 |
| switch1 | ether3 | -0.174 | 3.826 | 123 | 49 |
| switch1 | ether4 | -0.174 | 3.826 | 54 | 119 |
| switch1 | access-switch | -0.174 | 3.826 | 123 | 49 |
| switch1 | host2 | -0.174 | 3.826 | 54 | 119 |
| switch1 | lo | -0.174 | 3.826 | 1 | 1 |
| switch1 | mgmt | -0.174 | 3.826 | 122 | 93 |
| switch2 | ether1 | -0.174 | 3.826 | 130 | 94 |
| switch2 | ether2 | -0.174 | 3.826 | 22 | 23 |
| switch2 | ether3 | -0.174 | 3.826 | 50 | 122 |
| switch2 | ether4 | -0.174 | 3.826 | 127 | 44 |
| switch2 | access-switch | -0.174 | 3.826 | 50 | 122 |
| switch2 | host2 | -0.174 | 3.826 | 127 | 44 |
| switch2 | lo | -0.174 | 3.826 | 1 | 1 |
| switch2 | mgmt | -0.174 | 3.826 | 132 | 95 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.826 | 7.826 | 33 | 30 |
| switch1 | ether2 | 3.826 | 7.826 | 10 | 11 |
| switch1 | ether3 | 3.826 | 7.826 | 121 | 44 |
| switch1 | ether4 | 3.826 | 7.826 | 43 | 121 |
| switch1 | access-switch | 3.826 | 7.826 | 121 | 44 |
| switch1 | host2 | 3.826 | 7.826 | 43 | 121 |
| switch1 | mgmt | 3.826 | 7.826 | 33 | 30 |
| switch2 | ether1 | 3.826 | 7.826 | 35 | 36 |
| switch2 | ether2 | 3.826 | 7.826 | 11 | 10 |
| switch2 | ether3 | 3.826 | 7.826 | 47 | 124 |
| switch2 | ether4 | 3.826 | 7.826 | 123 | 44 |
| switch2 | access-switch | 3.826 | 7.826 | 47 | 124 |
| switch2 | host2 | 3.826 | 7.826 | 123 | 44 |
| switch2 | mgmt | 3.826 | 7.826 | 35 | 36 |

**Reboot the access switch**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.826 | 42.826 | 332 | 301 |
| switch1 | ether2 | 7.826 | 42.826 | 94 | 93 |
| switch1 | ether3 | 7.826 | 42.826 | 734 | 293 |
| switch1 | ether4 | 7.826 | 42.826 | 244 | 776 |
| switch1 | access-switch | 7.826 | 42.826 | 734 | 293 |
| switch1 | host2 | 7.826 | 42.826 | 244 | 776 |
| switch1 | lo | 7.826 | 42.826 | 1 | 1 |
| switch1 | mgmt | 7.826 | 42.826 | 334 | 301 |
| switch2 | ether1 | 7.826 | 42.826 | 333 | 300 |
| switch2 | ether2 | 7.826 | 42.826 | 93 | 94 |
| switch2 | ether3 | 7.826 | 42.826 | 245 | 646 |
| switch2 | ether4 | 7.826 | 42.826 | 649 | 239 |
| switch2 | access-switch | 7.826 | 42.826 | 245 | 646 |
| switch2 | host2 | 7.826 | 42.826 | 649 | 239 |
| switch2 | lo | 7.826 | 42.826 | 1 | 1 |
| switch2 | mgmt | 7.826 | 42.826 | 335 | 300 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 42.826 | 45.826 | 24 | 22 |
| switch1 | ether2 | 42.826 | 45.826 | 10 | 10 |
| switch1 | ether3 | 42.826 | 45.826 | 90 | 37 |
| switch1 | ether4 | 42.826 | 45.826 | 36 | 90 |
| switch1 | access-switch | 42.826 | 45.826 | 90 | 37 |
| switch1 | host2 | 42.826 | 45.826 | 36 | 90 |
| switch1 | mgmt | 42.826 | 45.826 | 24 | 22 |
| switch2 | ether1 | 42.826 | 45.826 | 24 | 23 |
| switch2 | ether2 | 42.826 | 45.826 | 10 | 10 |
| switch2 | ether3 | 42.826 | 45.826 | 32 | 95 |
| switch2 | ether4 | 42.826 | 45.826 | 94 | 32 |
| switch2 | access-switch | 42.826 | 45.826 | 32 | 95 |
| switch2 | host2 | 42.826 | 45.826 | 94 | 32 |
| switch2 | mgmt | 42.826 | 45.826 | 24 | 23 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.51654 to 47.558 s, switch1 -0.471408 to 47.5831 s, switch2 -0.430328 to 47.63 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.084 | test | access-switch-reboot started in lab medium-mlag |
| -0.554 | state | lab state before the test, try 1: pass |
| -0.517 | access-switch log | script,info networka access-switch-reboot start |
| -0.471 | switch1 log | script,info networka access-switch-reboot start |
| -0.430 | switch2 log | script,info networka access-switch-reboot start |
| -0.425 | switch log | marker 'networka access-switch-reboot start' written on access-switch, switch1, switch2 |
| -0.175 | state | check before the steps: pass |
| -0.175 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.175 | state | All three switches run with spanning tree off. pass |
| -0.175 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.175 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.174 | state | watching MLAG state on switch1, switch2 |
| -0.174 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.174 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.065 | capture | started at access-switch:eth1 |
| -0.065 | capture | started at access-switch:eth2 |
| -0.065 | capture | started at host1:eth1 |
| -0.065 | capture | started at host1:via-switch1 |
| -0.065 | capture | started at host1:via-switch2 |
| -0.064 | capture | started at host2:bond0 |
| -0.064 | capture | started at host2:eth1 |
| -0.064 | capture | started at host2:eth2 |
| -0.064 | capture | started at switch1:eth1 |
| -0.064 | capture | started at switch2:eth1 |
| -0.011 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.008 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.036 | quiet window | clean |
| 4.036 | step | Baseline |
| 8.037 | step | Reboot the access switch |
| 8.124 | reboot | dispatching the reboot to access-switch |
| 8.158 | reboot | access-switch command returned: accepted |
| 8.311 | host2-to-host1 | 135 pings lost at one ping every 100 ms, traffic stopped for 13.937 to 14.144 s, request absent at destination; lost requests seen at access-switch:eth1 88 of 135, access-switch:eth2 0 of 135, host2:eth1 135 of 135, host2:eth2 0 of 135 |
| 8.312 | host1-to-host2 | 135 pings lost at one ping every 100 ms, traffic stopped for 13.935 to 14.144 s, request absent at destination; lost requests seen at access-switch:eth1 16 of 135, access-switch:eth2 0 of 135, host2:eth1 0 of 135, host2:eth2 0 of 135 |
| 8.319 | host1-via-switch1-to-host2 | 135 pings lost at one ping every 100 ms, traffic stopped for 13.936 to 14.144 s, request absent at destination; lost requests seen at access-switch:eth1 16 of 135, access-switch:eth2 0 of 135, host2:eth1 0 of 135, host2:eth2 0 of 135 |
| 8.319 | host1-via-switch2-to-host2 | 135 pings lost at one ping every 100 ms, traffic stopped for 13.936 to 14.145 s, request absent at destination; lost requests seen at access-switch:eth1 16 of 135, access-switch:eth2 0 of 135, host2:eth1 0 of 135, host2:eth2 0 of 135 |
| 16.007 | recovery | full lab state after reboot of access-switch: fail |
| 21.572 | recovery | full lab state after reboot of access-switch: fail |
| 27.137 | recovery | full lab state after reboot of access-switch: pass |
| 43.138 | step | Reboot recovery |
| 46.138 | state | MLAG-state sampling stopped |
| 46.138 | steps | last step ended |
| 47.020 | state | check after the steps: pass |
| 47.020 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 47.020 | state | All three switches run with spanning tree off. pass |
| 47.020 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 47.020 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 47.021 | streams | measurement ended; captures wait for final replies |
| 47.531 | stopped | captures and streams stopped |
| 47.558 | access-switch log | script,info networka access-switch-reboot end |
| 47.583 | switch1 log | script,info networka access-switch-reboot end |
| 47.630 | switch2 log | script,info networka access-switch-reboot end |
| 47.634 | switch log | marker 'networka access-switch-reboot end' written on access-switch, switch1, switch2 |
