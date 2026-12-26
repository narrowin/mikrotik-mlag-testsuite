# PASS — access-switch-reboot

Reboot the access switch and measure how long traffic between host1 and host2 needs to return. In the lab with the access switch as RSTP root, the MLAG pair loses its root bridge and must agree to it again before the uplink forwards.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the access switch | host1:eth1 → host2:bond0 | 20 s | 132 at one ping every 100 ms | 7.2836 to 7.48802 s | pass |
| Reboot the access switch | host2:bond0 → host1:eth1 | 20 s | 131 at one ping every 100 ms | 7.28377 to 7.48799 s | pass |
| Reboot the access switch | host1:via-switch1 → host2:bond0 | 20 s | 131 at one ping every 100 ms | 7.27999 to 7.48799 s | pass |
| Reboot the access switch | host1:via-switch2 → host2:bond0 | 20 s | 147 at one ping every 100 ms | 15.184 to 15.392 s | pass |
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

- Uptime before dispatch was 55 s. The switch reported 5 s at +8.35456 s.
- Full lab state was pass at +20.0329 s, against a 60 s limit.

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

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 234 frames (117 from 52:54:00:56:ee:01, 117 from 52:54:00:a0:f0:01), most in 10 s: 52, from 0.522403 s (quiet window), most in 1 s: 12 · pass.
- switch2:eth1 · 234 frames (117 from 52:54:00:56:ee:01, 117 from 52:54:00:a0:f0:01), most in 10 s: 52, from 0.522412 s (quiet window), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 48 samples, 0 unreachable, longest interval 1.00072 s.
- switch2 · 48 samples, 0 unreachable, longest interval 1.00013 s.
- access-switch · 43 samples, 2 unreachable, longest interval 5.02448 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot the access switch**: first state other than connected: access-switch None at 14.792 s; first unreachable sample: access-switch at 8.768 s; traffic back: host1-to-host2 at 15.793 s, host2-to-host1 at 15.801 s, host1-via-switch1-to-host2 at 15.801 s, host1-via-switch2-to-host2 at 23.705 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch2 connected, switch1 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.234 | 3.767 | 134 | 97 |
| switch1 | ether2 | -0.234 | 3.767 | 27 | 26 |
| switch1 | ether3 | -0.234 | 3.767 | 123 | 50 |
| switch1 | ether4 | -0.234 | 3.767 | 54 | 119 |
| switch1 | access-switch | -0.234 | 3.767 | 123 | 50 |
| switch1 | host2 | -0.234 | 3.767 | 54 | 119 |
| switch1 | lo | -0.234 | 3.767 | 1 | 1 |
| switch1 | mgmt | -0.234 | 3.767 | 136 | 98 |
| switch2 | ether1 | -0.234 | 3.767 | 134 | 89 |
| switch2 | ether2 | -0.234 | 3.767 | 24 | 25 |
| switch2 | ether3 | -0.234 | 3.767 | 49 | 124 |
| switch2 | ether4 | -0.234 | 3.767 | 128 | 45 |
| switch2 | access-switch | -0.234 | 3.767 | 49 | 124 |
| switch2 | host2 | -0.234 | 3.767 | 128 | 45 |
| switch2 | lo | -0.234 | 3.767 | 1 | 1 |
| switch2 | mgmt | -0.234 | 3.767 | 136 | 90 |
| access-switch | ether1 | -0.233 | 3.767 | 133 | 94 |
| access-switch | ether2 | -0.233 | 3.767 | 50 | 123 |
| access-switch | ether3 | -0.233 | 3.767 | 124 | 50 |
| access-switch | ether4 | -0.233 | 3.767 | 164 | 154 |
| access-switch | lo | -0.233 | 3.767 | 1 | 1 |
| access-switch | mgmt | -0.233 | 3.767 | 135 | 94 |
| access-switch | uplink | -0.233 | 3.767 | 174 | 173 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.767 | 7.767 | 31 | 28 |
| switch1 | ether2 | 3.767 | 7.767 | 11 | 11 |
| switch1 | ether3 | 3.767 | 7.767 | 119 | 44 |
| switch1 | ether4 | 3.767 | 7.767 | 44 | 119 |
| switch1 | access-switch | 3.767 | 7.767 | 119 | 44 |
| switch1 | host2 | 3.767 | 7.767 | 44 | 119 |
| switch1 | mgmt | 3.767 | 7.767 | 31 | 27 |
| switch2 | ether1 | 3.767 | 7.767 | 32 | 32 |
| switch2 | ether2 | 3.767 | 7.767 | 11 | 11 |
| switch2 | ether3 | 3.767 | 7.767 | 48 | 121 |
| switch2 | ether4 | 3.767 | 7.767 | 121 | 44 |
| switch2 | access-switch | 3.767 | 7.767 | 48 | 121 |
| switch2 | host2 | 3.767 | 7.767 | 121 | 44 |
| switch2 | mgmt | 3.767 | 7.767 | 32 | 31 |
| access-switch | ether1 | 3.767 | 7.768 | 32 | 26 |
| access-switch | ether2 | 3.767 | 7.768 | 44 | 119 |
| access-switch | ether3 | 3.767 | 7.768 | 121 | 48 |
| access-switch | ether4 | 3.767 | 7.768 | 155 | 157 |
| access-switch | mgmt | 3.767 | 7.768 | 32 | 26 |
| access-switch | uplink | 3.767 | 7.768 | 165 | 167 |

**Reboot the access switch**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.767 | 43.771 | 344 | 303 |
| switch1 | ether2 | 7.767 | 43.771 | 98 | 93 |
| switch1 | ether3 | 7.767 | 43.771 | 786 | 305 |
| switch1 | ether4 | 7.767 | 43.771 | 309 | 814 |
| switch1 | access-switch | 7.767 | 43.771 | 786 | 305 |
| switch1 | host2 | 7.767 | 43.771 | 309 | 814 |
| switch1 | lo | 7.767 | 43.771 | 1 | 1 |
| switch1 | mgmt | 7.767 | 43.771 | 346 | 303 |
| switch2 | ether1 | 7.767 | 43.770 | 345 | 304 |
| switch2 | ether2 | 7.767 | 43.770 | 93 | 98 |
| switch2 | ether3 | 7.767 | 43.770 | 257 | 637 |
| switch2 | ether4 | 7.767 | 43.770 | 641 | 253 |
| switch2 | access-switch | 7.767 | 43.770 | 257 | 637 |
| switch2 | host2 | 7.767 | 43.770 | 641 | 253 |
| switch2 | lo | 7.767 | 43.770 | 1 | 1 |
| switch2 | mgmt | 7.767 | 43.770 | 347 | 304 |
| access-switch | ether1 | 7.768 | 43.867 | 360 | 311 |
| access-switch | ether2 | 7.768 | 43.867 | 287 | 704 |
| access-switch | ether3 | 7.768 | 43.867 | 593 | 236 |
| access-switch | ether4 | 7.768 | 43.867 | 807 | 997 |
| access-switch | bridge | 7.768 | 43.867 | 6 | 0 |
| access-switch | lo | 7.768 | 43.867 | 1 | 1 |
| access-switch | mgmt | 7.768 | 43.867 | 335 | 290 |
| access-switch | uplink | 7.768 | 43.867 | 880 | 940 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 43.771 | 46.771 | 24 | 22 |
| switch1 | ether2 | 43.771 | 46.771 | 12 | 12 |
| switch1 | ether3 | 43.771 | 46.771 | 89 | 36 |
| switch1 | ether4 | 43.771 | 46.771 | 36 | 89 |
| switch1 | access-switch | 43.771 | 46.771 | 89 | 36 |
| switch1 | host2 | 43.771 | 46.771 | 36 | 89 |
| switch1 | mgmt | 43.771 | 46.771 | 24 | 22 |
| switch2 | ether1 | 43.770 | 46.771 | 24 | 22 |
| switch2 | ether2 | 43.770 | 46.771 | 12 | 12 |
| switch2 | ether3 | 43.770 | 46.771 | 32 | 94 |
| switch2 | ether4 | 43.770 | 46.771 | 94 | 32 |
| switch2 | access-switch | 43.770 | 46.771 | 32 | 94 |
| switch2 | host2 | 43.770 | 46.771 | 94 | 32 |
| switch2 | mgmt | 43.770 | 46.771 | 24 | 22 |
| access-switch | ether1 | 43.867 | 46.867 | 28 | 22 |
| access-switch | ether2 | 43.867 | 46.867 | 36 | 88 |
| access-switch | ether3 | 43.867 | 46.867 | 93 | 31 |
| access-switch | ether4 | 43.867 | 46.867 | 118 | 113 |
| access-switch | lo | 43.867 | 46.867 | 1 | 1 |
| access-switch | mgmt | 43.867 | 46.867 | 30 | 24 |
| access-switch | uplink | 43.867 | 46.867 | 129 | 119 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.553109 to 48.7132 s, switch1 -0.523856 to 48.7483 s, switch2 -0.481979 to 48.796 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.109 | test | access-switch-reboot started in lab medium-mlag |
| -0.577 | state | lab state before the test, try 1: pass |
| -0.553 | access-switch log | script,info networka access-switch-reboot start |
| -0.524 | switch1 log | script,info networka access-switch-reboot start |
| -0.482 | switch2 log | script,info networka access-switch-reboot start |
| -0.476 | switch log | marker 'networka access-switch-reboot start' written on access-switch, switch1, switch2 |
| -0.235 | state | check before the steps: pass |
| -0.235 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.235 | state | All three switches run with spanning tree off. pass |
| -0.235 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.235 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.234 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.234 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.234 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.233 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.069 | capture | started at access-switch:eth1 |
| -0.069 | capture | started at access-switch:eth2 |
| -0.069 | capture | started at host1:eth1 |
| -0.069 | capture | started at host1:via-switch1 |
| -0.069 | capture | started at host1:via-switch2 |
| -0.069 | capture | started at host2:bond0 |
| -0.069 | capture | started at host2:eth1 |
| -0.069 | capture | started at host2:eth2 |
| -0.069 | capture | started at switch1:eth1 |
| -0.069 | capture | started at switch2:eth1 |
| -0.014 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.011 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.007 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.004 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.185 | quiet window | clean |
| 4.185 | step | Baseline |
| 8.185 | step | Reboot the access switch |
| 8.264 | reboot | dispatching the reboot to access-switch |
| 8.307 | reboot | access-switch command returned: accepted |
| 8.509 | host1-to-host2 | 71 pings lost at one ping every 100 ms, traffic stopped for 7.284 to 7.488 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 71, access-switch:eth2 0 of 71, host2:eth1 0 of 71, host2:eth2 0 of 71 |
| 8.517 | host2-to-host1 | 71 pings lost at one ping every 100 ms, traffic stopped for 7.284 to 7.488 s, request absent at destination; lost requests seen at access-switch:eth1 40 of 71, access-switch:eth2 0 of 71, host2:eth1 71 of 71, host2:eth2 0 of 71 |
| 8.521 | host1-via-switch2-to-host2 | 147 pings lost at one ping every 100 ms, traffic stopped for 15.184 to 15.392 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 16 of 147, access-switch:eth2 0 of 147, host2:eth1 16 of 147, host2:eth2 0 of 147; lost replies seen at access-switch:eth1 0 of 147, access-switch:eth2 16 of 147, host2:eth1 0 of 147, host2:eth2 16 of 147 |
| 8.521 | host1-via-switch1-to-host2 | 71 pings lost at one ping every 100 ms, traffic stopped for 7.28 to 7.488 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 71, access-switch:eth2 0 of 71, host2:eth1 0 of 71, host2:eth2 0 of 71 |
| 8.768 | access-switch MLAG | unreachable: Device did not acknowledge the command |
| 14.792 | access-switch MLAG | mlag-state —, mlag-active-role — |
| 16.120 | access-switch log | interface,info lo link up |
| 16.120 | access-switch log | interface,info mgmt link up |
| 16.120 | access-switch log | interface,info uplink link up |
| 17.166 | recovery | full lab state after reboot of access-switch: fail |
| 17.562 | host1-to-host2 | 61 pings lost at one ping every 100 ms, traffic stopped for 6.239 to 6.448 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 61, access-switch:eth2 0 of 61, host2:eth1 0 of 61, host2:eth2 0 of 61 |
| 17.569 | host1-via-switch1-to-host2 | 60 pings lost at one ping every 100 ms, traffic stopped for 6.136 to 6.344 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 60, access-switch:eth2 0 of 60, host2:eth1 0 of 60, host2:eth2 0 of 60 |
| 17.569 | host2-to-host1 | 60 pings lost at one ping every 100 ms, traffic stopped for 6.136 to 6.345 s, request absent at destination; lost requests seen at access-switch:eth1 60 of 60, access-switch:eth2 0 of 60, host2:eth1 60 of 60, host2:eth2 0 of 60 |
| 22.734 | recovery | full lab state after reboot of access-switch: fail |
| 28.297 | recovery | full lab state after reboot of access-switch: pass |
| 44.297 | step | Reboot recovery |
| 47.298 | state | MLAG-state sampling stopped |
| 47.298 | steps | last step ended |
| 48.174 | state | check after the steps: pass |
| 48.174 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 48.174 | state | All three switches run with spanning tree off. pass |
| 48.174 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 48.174 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 48.174 | streams | measurement ended; captures wait for final replies |
| 48.687 | stopped | captures and streams stopped |
| 48.713 | access-switch log | script,info networka access-switch-reboot end |
| 48.748 | switch1 log | script,info networka access-switch-reboot end |
| 48.796 | switch2 log | script,info networka access-switch-reboot end |
| 48.801 | switch log | marker 'networka access-switch-reboot end' written on access-switch, switch1, switch2 |
