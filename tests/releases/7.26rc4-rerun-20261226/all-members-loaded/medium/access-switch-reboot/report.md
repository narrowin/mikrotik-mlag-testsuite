# PASS — access-switch-reboot

Reboot the access switch and measure how long traffic between host1 and host2 needs to return. In the lab with the access switch as RSTP root, the MLAG pair loses its root bridge and must agree to it again before the uplink forwards.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the access switch | host1:eth1 → host2:bond0 | 20 s | 129 at one ping every 100 ms | 7.07203 to 7.28001 s | pass |
| Reboot the access switch | host2:bond0 → host1:eth1 | 20 s | 129 at one ping every 100 ms | 7.07587 to 7.28003 s | pass |
| Reboot the access switch | host1:via-switch1 → host2:bond0 | 20 s | 130 at one ping every 100 ms | 7.07204 to 7.28003 s | pass |
| Reboot the access switch | host1:via-switch2 → host2:bond0 | 20 s | 145 at one ping every 100 ms | 14.976 to 15.184 s | pass |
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

- Uptime before dispatch was 54 s. The switch reported 5 s at +8.11708 s.
- Full lab state was pass at +19.8533 s, against a 60 s limit.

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
- switch1:eth1 · 238 frames (119 from 52:54:00:b7:60:01, 119 from 52:54:00:ba:9e:01), most in 10 s: 55, from 22.8497 s (Reboot the access switch), most in 1 s: 16 · pass.
- switch2:eth1 · 238 frames (119 from 52:54:00:b7:60:01, 119 from 52:54:00:ba:9e:01), most in 10 s: 55, from 22.8497 s (Reboot the access switch), most in 1 s: 16 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 48 samples, 0 unreachable, longest interval 1.00041 s.
- switch2 · 48 samples, 0 unreachable, longest interval 1.00016 s.
- access-switch · 43 samples, 2 unreachable, longest interval 5.01758 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot the access switch**: first state other than connected: access-switch None at 14.891 s; first unreachable sample: access-switch at 8.873 s; traffic back: host1-to-host2 at 15.485 s, host2-to-host1 at 15.477 s, host1-via-switch1-to-host2 at 15.493 s, host1-via-switch2-to-host2 at 23.397 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch2 connected, switch1 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.129 | 3.872 | 122 | 94 |
| switch1 | ether2 | -0.129 | 3.872 | 29 | 28 |
| switch1 | ether3 | -0.129 | 3.872 | 126 | 51 |
| switch1 | ether4 | -0.129 | 3.872 | 55 | 122 |
| switch1 | access-switch | -0.129 | 3.872 | 126 | 51 |
| switch1 | host2 | -0.129 | 3.872 | 55 | 122 |
| switch1 | lo | -0.129 | 3.872 | 1 | 1 |
| switch1 | mgmt | -0.129 | 3.872 | 124 | 95 |
| switch2 | ether1 | -0.129 | 3.871 | 139 | 99 |
| switch2 | ether2 | -0.129 | 3.871 | 26 | 27 |
| switch2 | ether3 | -0.129 | 3.871 | 51 | 126 |
| switch2 | ether4 | -0.129 | 3.871 | 130 | 45 |
| switch2 | access-switch | -0.129 | 3.871 | 51 | 126 |
| switch2 | host2 | -0.129 | 3.871 | 130 | 45 |
| switch2 | lo | -0.129 | 3.871 | 1 | 1 |
| switch2 | mgmt | -0.129 | 3.871 | 141 | 100 |
| access-switch | ether1 | -0.128 | 3.873 | 111 | 89 |
| access-switch | ether2 | -0.128 | 3.873 | 51 | 126 |
| access-switch | ether3 | -0.128 | 3.873 | 127 | 52 |
| access-switch | ether4 | -0.128 | 3.873 | 168 | 158 |
| access-switch | lo | -0.128 | 3.873 | 1 | 1 |
| access-switch | mgmt | -0.128 | 3.873 | 113 | 90 |
| access-switch | uplink | -0.128 | 3.873 | 178 | 178 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.872 | 7.872 | 31 | 26 |
| switch1 | ether2 | 3.872 | 7.872 | 11 | 12 |
| switch1 | ether3 | 3.872 | 7.872 | 119 | 43 |
| switch1 | ether4 | 3.872 | 7.872 | 44 | 119 |
| switch1 | access-switch | 3.872 | 7.872 | 119 | 43 |
| switch1 | host2 | 3.872 | 7.872 | 44 | 119 |
| switch1 | mgmt | 3.872 | 7.872 | 31 | 26 |
| switch2 | ether1 | 3.871 | 7.872 | 31 | 29 |
| switch2 | ether2 | 3.871 | 7.872 | 12 | 11 |
| switch2 | ether3 | 3.871 | 7.872 | 46 | 121 |
| switch2 | ether4 | 3.871 | 7.872 | 122 | 44 |
| switch2 | access-switch | 3.871 | 7.872 | 46 | 121 |
| switch2 | host2 | 3.871 | 7.872 | 122 | 44 |
| switch2 | mgmt | 3.871 | 7.872 | 31 | 28 |
| access-switch | ether1 | 3.873 | 7.873 | 29 | 29 |
| access-switch | ether2 | 3.873 | 7.873 | 43 | 119 |
| access-switch | ether3 | 3.873 | 7.873 | 121 | 46 |
| access-switch | ether4 | 3.873 | 7.873 | 155 | 158 |
| access-switch | mgmt | 3.873 | 7.873 | 29 | 28 |
| access-switch | uplink | 3.873 | 7.873 | 164 | 165 |

**Reboot the access switch**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.872 | 43.876 | 344 | 310 |
| switch1 | ether2 | 7.872 | 43.876 | 101 | 95 |
| switch1 | ether3 | 7.872 | 43.876 | 790 | 306 |
| switch1 | ether4 | 7.872 | 43.876 | 310 | 819 |
| switch1 | access-switch | 7.872 | 43.876 | 790 | 306 |
| switch1 | host2 | 7.872 | 43.876 | 310 | 819 |
| switch1 | lo | 7.872 | 43.876 | 1 | 1 |
| switch1 | mgmt | 7.872 | 43.876 | 346 | 309 |
| switch2 | ether1 | 7.872 | 43.875 | 347 | 305 |
| switch2 | ether2 | 7.872 | 43.875 | 95 | 101 |
| switch2 | ether3 | 7.872 | 43.875 | 256 | 643 |
| switch2 | ether4 | 7.872 | 43.875 | 646 | 251 |
| switch2 | access-switch | 7.872 | 43.875 | 256 | 643 |
| switch2 | host2 | 7.872 | 43.875 | 646 | 251 |
| switch2 | lo | 7.872 | 43.875 | 1 | 1 |
| switch2 | mgmt | 7.872 | 43.875 | 349 | 305 |
| access-switch | ether1 | 7.873 | 43.139 | 350 | 306 |
| access-switch | ether2 | 7.873 | 43.139 | 283 | 700 |
| access-switch | ether3 | 7.873 | 43.139 | 587 | 232 |
| access-switch | ether4 | 7.873 | 43.139 | 795 | 987 |
| access-switch | bridge | 7.873 | 43.139 | 5 | 0 |
| access-switch | lo | 7.873 | 43.139 | 1 | 1 |
| access-switch | mgmt | 7.873 | 43.139 | 324 | 287 |
| access-switch | uplink | 7.873 | 43.139 | 870 | 932 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 43.876 | 46.876 | 24 | 24 |
| switch1 | ether2 | 43.876 | 46.876 | 12 | 12 |
| switch1 | ether3 | 43.876 | 46.876 | 88 | 37 |
| switch1 | ether4 | 43.876 | 46.876 | 35 | 88 |
| switch1 | access-switch | 43.876 | 46.876 | 88 | 37 |
| switch1 | host2 | 43.876 | 46.876 | 35 | 88 |
| switch1 | mgmt | 43.876 | 46.876 | 24 | 24 |
| switch2 | ether1 | 43.875 | 46.876 | 24 | 22 |
| switch2 | ether2 | 43.875 | 46.876 | 12 | 12 |
| switch2 | ether3 | 43.875 | 46.876 | 31 | 94 |
| switch2 | ether4 | 43.875 | 46.876 | 93 | 31 |
| switch2 | access-switch | 43.875 | 46.876 | 31 | 94 |
| switch2 | host2 | 43.875 | 46.876 | 93 | 31 |
| switch2 | mgmt | 43.875 | 46.876 | 24 | 22 |
| access-switch | ether1 | 43.139 | 46.139 | 28 | 20 |
| access-switch | ether2 | 43.139 | 46.139 | 38 | 91 |
| access-switch | ether3 | 43.139 | 46.139 | 95 | 31 |
| access-switch | ether4 | 43.139 | 46.139 | 122 | 117 |
| access-switch | lo | 43.139 | 46.139 | 1 | 1 |
| access-switch | mgmt | 43.139 | 46.139 | 30 | 22 |
| access-switch | uplink | 43.139 | 46.139 | 133 | 122 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.480773 to 48.4948 s, switch1 -0.440216 to 48.536 s, switch2 -0.399703 to 48.5794 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.068 | test | access-switch-reboot started in lab medium-mlag |
| -0.521 | state | lab state before the test, try 1: pass |
| -0.481 | access-switch log | script,info networka access-switch-reboot start |
| -0.440 | switch1 log | script,info networka access-switch-reboot start |
| -0.400 | switch2 log | script,info networka access-switch-reboot start |
| -0.391 | switch log | marker 'networka access-switch-reboot start' written on access-switch, switch1, switch2 |
| -0.130 | state | check before the steps: pass |
| -0.130 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.130 | state | All three switches run with spanning tree off. pass |
| -0.130 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.130 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.130 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.129 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.129 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.128 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.066 | capture | started at access-switch:eth1 |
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
| -0.006 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.115 | quiet window | clean |
| 4.115 | step | Baseline |
| 8.115 | step | Reboot the access switch |
| 8.225 | reboot | dispatching the reboot to access-switch |
| 8.253 | reboot | access-switch command returned: accepted |
| 8.401 | host2-to-host1 | 69 pings lost at one ping every 100 ms, traffic stopped for 7.076 to 7.28 s, request absent at destination; lost requests seen at access-switch:eth1 37 of 69, access-switch:eth2 0 of 69, host2:eth1 69 of 69, host2:eth2 0 of 69 |
| 8.412 | host1-to-host2 | 69 pings lost at one ping every 100 ms, traffic stopped for 7.072 to 7.28 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 69, access-switch:eth2 0 of 69, host2:eth1 0 of 69, host2:eth2 0 of 69 |
| 8.421 | host1-via-switch1-to-host2 | 69 pings lost at one ping every 100 ms, traffic stopped for 7.072 to 7.28 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 69, access-switch:eth2 0 of 69, host2:eth1 0 of 69, host2:eth2 0 of 69 |
| 8.421 | host1-via-switch2-to-host2 | 145 pings lost at one ping every 100 ms, traffic stopped for 14.976 to 15.184 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 15 of 145, access-switch:eth2 0 of 145, host2:eth1 15 of 145, host2:eth2 0 of 145; lost replies seen at access-switch:eth1 0 of 145, access-switch:eth2 15 of 145, host2:eth1 0 of 145, host2:eth2 15 of 145 |
| 8.873 | access-switch MLAG | unreachable: Device did not acknowledge the command |
| 14.891 | access-switch MLAG | mlag-state —, mlag-active-role — |
| 15.733 | access-switch log | interface,info lo link up |
| 15.733 | access-switch log | interface,info mgmt link up |
| 15.733 | access-switch log | interface,info uplink link up |
| 16.924 | recovery | full lab state after reboot of access-switch: fail |
| 17.157 | host1-via-switch1-to-host2 | 61 pings lost at one ping every 100 ms, traffic stopped for 6.24 to 6.448 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 61, access-switch:eth2 0 of 61, host2:eth1 0 of 61, host2:eth2 0 of 61 |
| 17.245 | host2-to-host1 | 60 pings lost at one ping every 100 ms, traffic stopped for 6.136 to 6.343 s, request absent at destination; lost requests seen at access-switch:eth1 60 of 60, access-switch:eth2 0 of 60, host2:eth1 60 of 60, host2:eth2 0 of 60 |
| 17.253 | host1-to-host2 | 60 pings lost at one ping every 100 ms, traffic stopped for 6.136 to 6.344 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 60, access-switch:eth2 0 of 60, host2:eth1 0 of 60, host2:eth2 0 of 60 |
| 22.499 | recovery | full lab state after reboot of access-switch: fail |
| 28.079 | recovery | full lab state after reboot of access-switch: pass |
| 44.079 | step | Reboot recovery |
| 47.080 | state | MLAG-state sampling stopped |
| 47.080 | steps | last step ended |
| 47.955 | state | check after the steps: pass |
| 47.955 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 47.955 | state | All three switches run with spanning tree off. pass |
| 47.955 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 47.955 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 47.955 | streams | measurement ended; captures wait for final replies |
| 48.471 | stopped | captures and streams stopped |
| 48.495 | access-switch log | script,info networka access-switch-reboot end |
| 48.536 | switch1 log | script,info networka access-switch-reboot end |
| 48.579 | switch2 log | script,info networka access-switch-reboot end |
| 48.585 | switch log | marker 'networka access-switch-reboot end' written on access-switch, switch1, switch2 |
