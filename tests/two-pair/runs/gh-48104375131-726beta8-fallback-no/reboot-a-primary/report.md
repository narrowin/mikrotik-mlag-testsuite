# FAIL — reboot-a-primary

Reboot switch-a1 in its checked MLAG primary role of pair A and measure both directions between the hosts.

- Step Reboot switch-a1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a1 | host1:bond0 → host2:bond0 | 5 s | 78 at one ping every 100 ms | 8.00802 to 8.21605 s | fail |
| Reboot switch-a1 | host2:bond0 → host1:bond0 | 5 s | 78 at one ping every 100 ms | 8.009 to 8.21602 s | fail |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch-a1

Reboot switch-a1 · pass

- Uptime before dispatch was 61 s. The switch reported 4 s at +7.14456 s.
- Full lab state was pass at +14.4625 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 38 samples, 2 unreachable, longest interval 5.02178 s.
- switch-a2 · 42 samples, 0 unreachable, longest interval 1.00016 s.
- switch-b1 · 42 samples, 0 unreachable, longest interval 1.00305 s.
- switch-b2 · 42 samples, 0 unreachable, longest interval 1.00161 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a1**: first state other than connected: none; first unreachable sample: switch-a1 at 8.675 s; traffic back: host1-to-host2 at 16.116 s, host2-to-host1 at 16.117 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.326 | 3.674 | 87 | 74 |
| switch-a1 | ether2 | -0.326 | 3.674 | 37 | 31 |
| switch-a1 | ether3 | -0.326 | 3.674 | 90 | 88 |
| switch-a1 | ether4 | -0.326 | 3.674 | 91 | 87 |
| switch-a1 | host2 | -0.326 | 3.674 | 91 | 87 |
| switch-a1 | inter-pair | -0.326 | 3.674 | 90 | 88 |
| switch-a1 | lo | -0.326 | 3.674 | 1 | 1 |
| switch-a1 | mgmt | -0.326 | 3.674 | 89 | 73 |
| switch-a2 | ether1 | -0.326 | 3.674 | 177 | 137 |
| switch-a2 | ether2 | -0.326 | 3.674 | 33 | 42 |
| switch-a2 | ether3 | -0.326 | 3.674 | 14 | 14 |
| switch-a2 | ether4 | -0.326 | 3.674 | 18 | 11 |
| switch-a2 | host2 | -0.326 | 3.674 | 18 | 11 |
| switch-a2 | inter-pair | -0.326 | 3.674 | 14 | 14 |
| switch-a2 | lo | -0.326 | 3.674 | 1 | 1 |
| switch-a2 | mgmt | -0.326 | 3.674 | 179 | 134 |
| switch-b1 | ether1 | -0.326 | 3.675 | 166 | 128 |
| switch-b1 | ether2 | -0.326 | 3.675 | 42 | 33 |
| switch-b1 | ether3 | -0.326 | 3.675 | 91 | 91 |
| switch-b1 | ether4 | -0.326 | 3.675 | 95 | 88 |
| switch-b1 | host1 | -0.326 | 3.675 | 95 | 88 |
| switch-b1 | inter-pair | -0.326 | 3.675 | 91 | 91 |
| switch-b1 | lo | -0.326 | 3.675 | 1 | 1 |
| switch-b1 | mgmt | -0.326 | 3.675 | 168 | 125 |
| switch-b2 | ether1 | -0.325 | 3.676 | 169 | 135 |
| switch-b2 | ether2 | -0.325 | 3.676 | 33 | 44 |
| switch-b2 | ether3 | -0.325 | 3.676 | 15 | 15 |
| switch-b2 | ether4 | -0.325 | 3.676 | 18 | 12 |
| switch-b2 | host1 | -0.325 | 3.676 | 18 | 12 |
| switch-b2 | inter-pair | -0.325 | 3.676 | 15 | 15 |
| switch-b2 | lo | -0.325 | 3.676 | 1 | 1 |
| switch-b2 | mgmt | -0.325 | 3.676 | 171 | 131 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.674 | 7.675 | 36 | 29 |
| switch-a1 | ether2 | 3.674 | 7.675 | 12 | 10 |
| switch-a1 | ether3 | 3.674 | 7.675 | 81 | 81 |
| switch-a1 | ether4 | 3.674 | 7.675 | 81 | 81 |
| switch-a1 | host2 | 3.674 | 7.675 | 81 | 81 |
| switch-a1 | inter-pair | 3.674 | 7.675 | 81 | 81 |
| switch-a1 | mgmt | 3.674 | 7.675 | 36 | 29 |
| switch-a2 | ether1 | 3.674 | 7.675 | 30 | 28 |
| switch-a2 | ether2 | 3.674 | 7.675 | 10 | 12 |
| switch-a2 | ether3 | 3.674 | 7.675 | 4 | 4 |
| switch-a2 | ether4 | 3.674 | 7.675 | 4 | 4 |
| switch-a2 | host2 | 3.674 | 7.675 | 4 | 4 |
| switch-a2 | inter-pair | 3.674 | 7.675 | 4 | 4 |
| switch-a2 | mgmt | 3.674 | 7.675 | 30 | 28 |
| switch-b1 | ether1 | 3.675 | 7.675 | 38 | 29 |
| switch-b1 | ether2 | 3.675 | 7.675 | 12 | 10 |
| switch-b1 | ether3 | 3.675 | 7.675 | 81 | 81 |
| switch-b1 | ether4 | 3.675 | 7.675 | 81 | 81 |
| switch-b1 | host1 | 3.675 | 7.675 | 81 | 81 |
| switch-b1 | inter-pair | 3.675 | 7.675 | 81 | 81 |
| switch-b1 | mgmt | 3.675 | 7.675 | 38 | 29 |
| switch-b2 | ether1 | 3.676 | 7.676 | 30 | 26 |
| switch-b2 | ether2 | 3.676 | 7.676 | 10 | 12 |
| switch-b2 | ether3 | 3.676 | 7.676 | 4 | 4 |
| switch-b2 | ether4 | 3.676 | 7.676 | 4 | 4 |
| switch-b2 | host1 | 3.676 | 7.676 | 4 | 4 |
| switch-b2 | inter-pair | 3.676 | 7.676 | 4 | 4 |
| switch-b2 | mgmt | 3.676 | 7.676 | 30 | 26 |

**Reboot switch-a1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.675 | 37.698 | 347 | 275 |
| switch-a1 | ether2 | 7.675 | 37.698 | 82 | 76 |
| switch-a1 | ether3 | 7.675 | 37.698 | 443 | 442 |
| switch-a1 | ether4 | 7.675 | 37.698 | 445 | 435 |
| switch-a1 | bridge | 7.675 | 37.698 | 6 | 0 |
| switch-a1 | host2 | 7.675 | 37.698 | 445 | 435 |
| switch-a1 | inter-pair | 7.675 | 37.698 | 443 | 442 |
| switch-a1 | lo | 7.675 | 37.698 | 1 | 1 |
| switch-a1 | mgmt | 7.675 | 37.698 | 320 | 257 |
| switch-a2 | ether1 | 7.675 | 37.678 | 292 | 261 |
| switch-a2 | ether2 | 7.675 | 37.678 | 86 | 86 |
| switch-a2 | ether3 | 7.675 | 37.678 | 88 | 31 |
| switch-a2 | ether4 | 7.675 | 37.678 | 36 | 85 |
| switch-a2 | bridge | 7.675 | 37.678 | 2 | 0 |
| switch-a2 | host2 | 7.675 | 37.678 | 36 | 85 |
| switch-a2 | inter-pair | 7.675 | 37.678 | 88 | 31 |
| switch-a2 | lo | 7.675 | 37.678 | 1 | 1 |
| switch-a2 | mgmt | 7.675 | 37.678 | 293 | 259 |
| switch-b1 | ether1 | 7.675 | 37.681 | 289 | 257 |
| switch-b1 | ether2 | 7.675 | 37.681 | 82 | 79 |
| switch-b1 | ether3 | 7.675 | 37.681 | 489 | 460 |
| switch-b1 | ether4 | 7.675 | 37.681 | 459 | 586 |
| switch-b1 | host1 | 7.675 | 37.681 | 459 | 586 |
| switch-b1 | inter-pair | 7.675 | 37.681 | 489 | 460 |
| switch-b1 | lo | 7.675 | 37.681 | 1 | 1 |
| switch-b1 | mgmt | 7.675 | 37.681 | 291 | 256 |
| switch-b2 | ether1 | 7.676 | 37.681 | 293 | 263 |
| switch-b2 | ether2 | 7.676 | 37.681 | 79 | 82 |
| switch-b2 | ether3 | 7.676 | 37.681 | 31 | 88 |
| switch-b2 | ether4 | 7.676 | 37.681 | 91 | 29 |
| switch-b2 | host1 | 7.676 | 37.681 | 91 | 29 |
| switch-b2 | inter-pair | 7.676 | 37.681 | 31 | 88 |
| switch-b2 | lo | 7.676 | 37.681 | 1 | 1 |
| switch-b2 | mgmt | 7.676 | 37.681 | 295 | 261 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 37.698 | 40.698 | 28 | 21 |
| switch-a1 | ether2 | 37.698 | 40.698 | 8 | 8 |
| switch-a1 | ether3 | 37.698 | 40.698 | 61 | 60 |
| switch-a1 | ether4 | 37.698 | 40.698 | 61 | 61 |
| switch-a1 | host2 | 37.698 | 40.698 | 61 | 61 |
| switch-a1 | inter-pair | 37.698 | 40.698 | 61 | 60 |
| switch-a1 | mgmt | 37.698 | 40.698 | 28 | 21 |
| switch-a2 | ether1 | 37.678 | 40.678 | 24 | 22 |
| switch-a2 | ether2 | 37.678 | 40.678 | 8 | 8 |
| switch-a2 | ether3 | 37.678 | 40.678 | 3 | 3 |
| switch-a2 | ether4 | 37.678 | 40.678 | 3 | 3 |
| switch-a2 | host2 | 37.678 | 40.678 | 3 | 3 |
| switch-a2 | inter-pair | 37.678 | 40.678 | 3 | 3 |
| switch-a2 | mgmt | 37.678 | 40.678 | 24 | 22 |
| switch-b1 | ether1 | 37.681 | 40.681 | 24 | 21 |
| switch-b1 | ether2 | 37.681 | 40.681 | 6 | 6 |
| switch-b1 | ether3 | 37.681 | 40.681 | 61 | 61 |
| switch-b1 | ether4 | 37.681 | 40.681 | 61 | 61 |
| switch-b1 | host1 | 37.681 | 40.681 | 61 | 61 |
| switch-b1 | inter-pair | 37.681 | 40.681 | 61 | 61 |
| switch-b1 | mgmt | 37.681 | 40.681 | 24 | 21 |
| switch-b2 | ether1 | 37.681 | 40.681 | 24 | 23 |
| switch-b2 | ether2 | 37.681 | 40.681 | 6 | 6 |
| switch-b2 | ether3 | 37.681 | 40.681 | 3 | 3 |
| switch-b2 | ether4 | 37.681 | 40.681 | 3 | 3 |
| switch-b2 | host1 | 37.681 | 40.681 | 3 | 3 |
| switch-b2 | inter-pair | 37.681 | 40.681 | 3 | 3 |
| switch-b2 | mgmt | 37.681 | 40.681 | 24 | 23 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 42 samples, 0 unreachable, longest interval 1.00303 s.
- host2 · 42 samples, 0 unreachable, longest interval 1.00276 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.325 | 3.675 | 76 | 75 |
| host1 | eth2 | -0.325 | 3.675 | 4 | 3 |
| host2 | eth1 | -0.324 | 3.677 | 76 | 75 |
| host2 | eth2 | -0.324 | 3.677 | 4 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.675 | 7.676 | 83 | 83 |
| host1 | eth2 | 3.675 | 7.676 | 4 | 4 |
| host2 | eth1 | 3.677 | 7.677 | 83 | 83 |
| host2 | eth2 | 3.677 | 7.677 | 4 | 4 |

**Reboot switch-a1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.676 | 37.684 | 584 | 457 |
| host1 | eth2 | 7.676 | 37.684 | 29 | 91 |
| host2 | eth1 | 7.677 | 37.684 | 474 | 460 |
| host2 | eth2 | 7.677 | 37.684 | 85 | 36 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 37.684 | 40.684 | 61 | 61 |
| host1 | eth2 | 37.684 | 40.684 | 3 | 3 |
| host2 | eth1 | 37.684 | 40.684 | 61 | 61 |
| host2 | eth2 | 37.684 | 40.684 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -7.429 | test | reboot-a-primary started in lab two-pair |
| -6.854 | state | lab state before the test, try 1: fail |
| -1.620 | state | lab state before the test, try 2: pass |
| -1.580 | switch-a1 log | script,info networka reboot-a-primary start |
| -1.537 | switch-a2 log | script,info networka reboot-a-primary start |
| -1.499 | switch-b1 log | script,info networka reboot-a-primary start |
| -1.463 | switch-b2 log | script,info networka reboot-a-primary start |
| -1.458 | switch log | marker 'networka reboot-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.327 | state | check before the steps: pass |
| -0.327 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.327 | state | All four switches run with spanning tree off. pass |
| -0.327 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.327 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.327 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.327 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.327 | state | watching host bonds on host1, host2 |
| -0.326 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.326 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.326 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.325 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c0:52:03 |
| -0.325 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c0:52:03 |
| -0.325 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.324 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:0f:3b:03 |
| -0.324 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:0f:3b:03 |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.853 | quiet window | clean |
| 3.853 | step | Baseline |
| 7.853 | step | Reboot switch-a1 |
| 7.936 | reboot | dispatching the reboot to switch-a1 |
| 7.979 | reboot | switch-a1 command returned: accepted |
| 8.108 | host1-to-host2 | 78 pings lost at one ping every 100 ms, traffic stopped for 8.008 to 8.216 s, request absent at destination |
| 8.108 | host2-to-host1 | 78 pings lost at one ping every 100 ms, traffic stopped for 8.009 to 8.216 s, reply absent at source, request absent at destination |
| 8.675 | switch-a1 MLAG | unreachable: Device did not acknowledge the command |
| 10.680 | host2 eth1 | eligible yes → no |
| 13.681 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:0f:3b:03 → 00:00:00:00:00:00 |
| 14.268 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 14.268 | switch-a2 log | bridge,warning "bridge" peer link down |
| 14.681 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:0f:3b:03 |
| 14.696 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 15.282 | switch-a1 log | interface,info lo link up |
| 15.282 | switch-a1 log | interface,info mgmt link up |
| 15.282 | switch-a1 log | interface,info inter-pair link up |
| 15.282 | switch-a1 log | interface,info host2 link up |
| 15.282 | switch-a1 log | interface,info inter-pair link down |
| 15.282 | switch-a1 log | interface,info inter-pair link up |
| 15.282 | switch-a1 log | interface,info host2 link down |
| 15.282 | switch-a1 log | interface,info host2 link up |
| 16.249 | recovery | full lab state after reboot of switch-a1: fail |
| 16.682 | host2 eth1 | eligible no → yes |
| 22.398 | recovery | full lab state after reboot of switch-a1: pass |
| 38.398 | step | Reboot recovery |
| 41.399 | state | MLAG-state sampling stopped |
| 41.399 | state | host-bond sampling stopped |
| 41.400 | steps | last step ended |
| 43.135 | state | check after the steps: pass |
| 43.135 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 43.135 | state | All four switches run with spanning tree off. pass |
| 43.135 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 43.135 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 43.135 | state | Both cables of every host are eligible in its LACP bond. pass |
| 43.135 | streams | measurement ended; captures wait for final replies |
| 43.646 | stopped | captures and streams stopped |
| 43.684 | switch-a1 log | script,info networka reboot-a-primary end |
| 43.726 | switch-a2 log | script,info networka reboot-a-primary end |
| 43.763 | switch-b1 log | script,info networka reboot-a-primary end |
| 43.794 | switch-b2 log | script,info networka reboot-a-primary end |
| 43.797 | switch log | marker 'networka reboot-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
