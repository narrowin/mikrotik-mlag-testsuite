# FAIL — access-switch-reboot

Reboot the access switch and measure how long traffic between host1 and host2 needs to return. In the lab with the access switch as RSTP root, the MLAG pair loses its root bridge and must agree to it again before the uplink forwards.

- Step Reboot the access switch is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the access switch | host1:eth1 → host2:bond0 | 20 s | 218 at one ping every 100 ms | 16.225 to 16.432 s | pass |
| Reboot the access switch | host2:bond0 → host1:eth1 | 20 s | 218 at one ping every 100 ms | 16.225 to 16.4359 s | pass |
| Reboot the access switch | host1:via-switch1 → host2:bond0 | 20 s | 216 at one ping every 100 ms | 16.224 to 16.432 s | pass |
| Reboot the access switch | host1:via-switch2 → host2:bond0 | 20 s | 241 at one ping every 100 ms | 24.96 to 25.168 s | fail |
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

- Uptime before dispatch was 54 s. The switch reported 14 s at +17.3168 s.
- Full lab state was pass at +29.0574 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at access-switch:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at host2:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at access-switch:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at access-switch:eth2 · 38 of 38 delivered pings.
- host2-to-host1 replies at host2:eth2 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 requests at access-switch:eth1 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 requests at host2:eth1 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 replies at access-switch:eth1 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 requests at access-switch:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 replies at access-switch:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 replies at host2:eth2 · 38 of 38 delivered pings.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 280 frames (140 from 52:54:00:b5:99:01, 140 from 52:54:00:bc:0a:01), most in 10 s: 56, from 1.42741 s (quiet window), most in 1 s: 12 · pass.
- switch2:eth1 · 280 frames (140 from 52:54:00:b5:99:01, 140 from 52:54:00:bc:0a:01), most in 10 s: 56, from 1.42741 s (quiet window), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 57 samples, 0 unreachable, longest interval 1.00015 s.
- switch2 · 57 samples, 0 unreachable, longest interval 1.00015 s.
- access-switch · 45 samples, 4 unreachable, longest interval 5.01735 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot the access switch**: first state other than connected: access-switch None at 24.799 s; first unreachable sample: access-switch at 8.772 s; traffic back: host1-to-host2 at 24.637 s, host2-to-host1 at 24.629 s, host1-via-switch1-to-host2 at 24.645 s, host1-via-switch2-to-host2 at 33.364 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.230 | 3.771 | 134 | 103 |
| switch1 | ether2 | -0.230 | 3.771 | 29 | 28 |
| switch1 | ether3 | -0.230 | 3.771 | 122 | 49 |
| switch1 | ether4 | -0.230 | 3.771 | 51 | 120 |
| switch1 | access-switch | -0.230 | 3.771 | 122 | 49 |
| switch1 | host2 | -0.230 | 3.771 | 51 | 120 |
| switch1 | mgmt | -0.230 | 3.771 | 135 | 104 |
| switch2 | ether1 | -0.229 | 3.771 | 129 | 93 |
| switch2 | ether2 | -0.229 | 3.771 | 28 | 29 |
| switch2 | ether3 | -0.229 | 3.771 | 48 | 123 |
| switch2 | ether4 | -0.229 | 3.771 | 125 | 46 |
| switch2 | access-switch | -0.229 | 3.771 | 48 | 123 |
| switch2 | host2 | -0.229 | 3.771 | 125 | 46 |
| switch2 | mgmt | -0.229 | 3.771 | 130 | 94 |
| access-switch | ether1 | -0.229 | 3.771 | 132 | 95 |
| access-switch | ether2 | -0.229 | 3.771 | 49 | 121 |
| access-switch | ether3 | -0.229 | 3.771 | 123 | 47 |
| access-switch | ether4 | -0.229 | 3.771 | 159 | 154 |
| access-switch | mgmt | -0.229 | 3.771 | 133 | 96 |
| access-switch | uplink | -0.229 | 3.771 | 172 | 168 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.771 | 7.771 | 32 | 31 |
| switch1 | ether2 | 3.771 | 7.771 | 9 | 8 |
| switch1 | ether3 | 3.771 | 7.771 | 119 | 44 |
| switch1 | ether4 | 3.771 | 7.771 | 43 | 119 |
| switch1 | access-switch | 3.771 | 7.771 | 119 | 44 |
| switch1 | host2 | 3.771 | 7.771 | 43 | 119 |
| switch1 | mgmt | 3.771 | 7.771 | 32 | 30 |
| switch2 | ether1 | 3.771 | 7.771 | 31 | 31 |
| switch2 | ether2 | 3.771 | 7.771 | 8 | 9 |
| switch2 | ether3 | 3.771 | 7.771 | 44 | 120 |
| switch2 | ether4 | 3.771 | 7.771 | 120 | 44 |
| switch2 | access-switch | 3.771 | 7.771 | 44 | 120 |
| switch2 | host2 | 3.771 | 7.771 | 120 | 44 |
| switch2 | mgmt | 3.771 | 7.771 | 31 | 30 |
| access-switch | ether1 | 3.771 | 7.772 | 34 | 34 |
| access-switch | ether2 | 3.771 | 7.772 | 44 | 119 |
| access-switch | ether3 | 3.771 | 7.772 | 120 | 44 |
| access-switch | ether4 | 3.771 | 7.772 | 155 | 156 |
| access-switch | mgmt | 3.771 | 7.772 | 34 | 33 |
| access-switch | uplink | 3.771 | 7.772 | 164 | 163 |

**Reboot the access switch**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.771 | 52.776 | 422 | 370 |
| switch1 | ether2 | 7.771 | 52.776 | 118 | 114 |
| switch1 | ether3 | 7.771 | 52.776 | 868 | 322 |
| switch1 | ether4 | 7.771 | 52.776 | 335 | 908 |
| switch1 | access-switch | 7.771 | 52.776 | 868 | 322 |
| switch1 | host2 | 7.771 | 52.776 | 335 | 908 |
| switch1 | mgmt | 7.771 | 52.776 | 423 | 369 |
| switch2 | ether1 | 7.771 | 52.776 | 423 | 373 |
| switch2 | ether2 | 7.771 | 52.776 | 114 | 118 |
| switch2 | ether3 | 7.771 | 52.776 | 258 | 617 |
| switch2 | ether4 | 7.771 | 52.776 | 628 | 264 |
| switch2 | access-switch | 7.771 | 52.776 | 258 | 617 |
| switch2 | host2 | 7.771 | 52.776 | 628 | 264 |
| switch2 | mgmt | 7.771 | 52.776 | 424 | 372 |
| access-switch | ether1 | 7.772 | 52.852 | 367 | 320 |
| access-switch | ether2 | 7.772 | 52.852 | 311 | 715 |
| access-switch | ether3 | 7.772 | 52.852 | 593 | 244 |
| access-switch | ether4 | 7.772 | 52.852 | 818 | 1022 |
| access-switch | mgmt | 7.772 | 52.852 | 340 | 303 |
| access-switch | uplink | 7.772 | 52.852 | 904 | 959 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 52.776 | 55.776 | 25 | 23 |
| switch1 | ether2 | 52.776 | 55.776 | 6 | 6 |
| switch1 | ether3 | 52.776 | 55.776 | 89 | 31 |
| switch1 | ether4 | 52.776 | 55.776 | 30 | 89 |
| switch1 | access-switch | 52.776 | 55.776 | 89 | 31 |
| switch1 | host2 | 52.776 | 55.776 | 30 | 89 |
| switch1 | mgmt | 52.776 | 55.776 | 25 | 23 |
| switch2 | ether1 | 52.776 | 55.776 | 24 | 23 |
| switch2 | ether2 | 52.776 | 55.776 | 6 | 6 |
| switch2 | ether3 | 52.776 | 55.776 | 31 | 90 |
| switch2 | ether4 | 52.776 | 55.776 | 90 | 32 |
| switch2 | access-switch | 52.776 | 55.776 | 31 | 90 |
| switch2 | host2 | 52.776 | 55.776 | 90 | 32 |
| switch2 | mgmt | 52.776 | 55.776 | 24 | 23 |
| access-switch | ether1 | 52.852 | 55.853 | 29 | 23 |
| access-switch | ether2 | 52.852 | 55.853 | 32 | 89 |
| access-switch | ether3 | 52.852 | 55.853 | 90 | 31 |
| access-switch | ether4 | 52.852 | 55.853 | 116 | 116 |
| access-switch | mgmt | 52.852 | 55.853 | 29 | 23 |
| access-switch | uplink | 52.852 | 55.853 | 122 | 120 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.55455 to 57.7162 s, switch1 -0.52352 to 57.7576 s, switch2 -0.483152 to 57.8026 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.119 | test | access-switch-reboot started in lab medium-mlag |
| -0.585 | state | lab state before the test, try 1: pass |
| -0.555 | access-switch log | script,info networka access-switch-reboot start |
| -0.524 | switch1 log | script,info networka access-switch-reboot start |
| -0.483 | switch2 log | script,info networka access-switch-reboot start |
| -0.476 | switch log | marker 'networka access-switch-reboot start' written on access-switch, switch1, switch2 |
| -0.230 | state | check before the steps: pass |
| -0.230 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.230 | state | All three switches run with spanning tree off. pass |
| -0.230 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.230 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.230 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.230 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.229 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.229 | access-switch MLAG | mlag-state —, mlag-active-role — |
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
| -0.003 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.142 | quiet window | clean |
| 4.142 | step | Baseline |
| 8.142 | step | Reboot the access switch |
| 8.238 | reboot | dispatching the reboot to access-switch |
| 8.281 | reboot | access-switch command returned: accepted |
| 8.404 | host2-to-host1 | 157 pings lost at one ping every 100 ms, traffic stopped for 16.225 to 16.436 s, request absent at destination; lost requests seen at access-switch:eth1 125 of 157, access-switch:eth2 0 of 157, host2:eth1 157 of 157, host2:eth2 0 of 157 |
| 8.404 | host1-via-switch2-to-host2 | 241 pings lost at one ping every 100 ms, traffic stopped for 24.96 to 25.168 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 23 of 241, access-switch:eth2 0 of 241, host2:eth1 23 of 241, host2:eth2 0 of 241; lost replies seen at access-switch:eth1 0 of 241, access-switch:eth2 23 of 241, host2:eth1 0 of 241, host2:eth2 23 of 241 |
| 8.412 | host1-to-host2 | 157 pings lost at one ping every 100 ms, traffic stopped for 16.225 to 16.432 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 157, access-switch:eth2 0 of 157, host2:eth1 0 of 157, host2:eth2 0 of 157 |
| 8.421 | host1-via-switch1-to-host2 | 157 pings lost at one ping every 100 ms, traffic stopped for 16.224 to 16.432 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 157, access-switch:eth2 0 of 157, host2:eth1 0 of 157, host2:eth2 0 of 157 |
| 8.772 | access-switch MLAG | unreachable: Device did not acknowledge the command |
| 24.799 | access-switch MLAG | mlag-state —, mlag-active-role — |
| 25.653 | access-switch log | interface,info lo link up |
| 25.653 | access-switch log | interface,info mgmt link up |
| 25.653 | access-switch log | interface,info uplink link up |
| 25.653 | access-switch log | script,error collector logging could not find the active management route |
| 26.114 | recovery | full lab state after reboot of access-switch: fail |
| 27.125 | host2-to-host1 | 61 pings lost at one ping every 100 ms, traffic stopped for 6.239 to 6.448 s, request absent at destination; lost requests seen at access-switch:eth1 61 of 61, access-switch:eth2 0 of 61, host2:eth1 61 of 61, host2:eth2 0 of 61 |
| 27.132 | host1-to-host2 | 61 pings lost at one ping every 100 ms, traffic stopped for 6.24 to 6.448 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 61, access-switch:eth2 0 of 61, host2:eth1 0 of 61, host2:eth2 0 of 61 |
| 27.140 | host1-via-switch1-to-host2 | 59 pings lost at one ping every 100 ms, traffic stopped for 6.032 to 7.249 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 59, access-switch:eth2 0 of 59, host2:eth1 0 of 59, host2:eth2 0 of 59 |
| 31.714 | recovery | full lab state after reboot of access-switch: fail |
| 37.295 | recovery | full lab state after reboot of access-switch: pass |
| 53.295 | step | Reboot recovery |
| 56.296 | state | MLAG-state sampling stopped |
| 56.297 | steps | last step ended |
| 57.168 | state | check after the steps: pass |
| 57.168 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 57.168 | state | All three switches run with spanning tree off. pass |
| 57.168 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 57.168 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 57.168 | streams | measurement ended; captures wait for final replies |
| 57.680 | stopped | captures and streams stopped |
| 57.716 | access-switch log | script,info networka access-switch-reboot end |
| 57.758 | switch1 log | script,info networka access-switch-reboot end |
| 57.803 | switch2 log | script,info networka access-switch-reboot end |
| 57.809 | switch log | marker 'networka access-switch-reboot end' written on access-switch, switch1, switch2 |
