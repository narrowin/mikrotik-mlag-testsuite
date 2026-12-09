# FAIL — reboot-a-primary

Reboot switch-a1 in its checked MLAG primary role of pair A and measure both directions between the hosts.

- Step Reboot switch-a1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a1 | host1:bond0 → host2:bond0 | 5 s | 87 at one ping every 100 ms | 8.94398 to 9.152 s | fail |
| Reboot switch-a1 | host2:bond0 → host1:bond0 | 5 s | 87 at one ping every 100 ms | 8.944 to 9.15303 s | fail |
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

- Uptime before dispatch was 63 s. The switch reported 5 s at +8.14688 s.
- Full lab state was pass at +15.4907 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 39 samples, 2 unreachable, longest interval 5.02231 s.
- switch-a2 · 43 samples, 0 unreachable, longest interval 1.00013 s.
- switch-b1 · 43 samples, 0 unreachable, longest interval 1.00331 s.
- switch-b2 · 43 samples, 0 unreachable, longest interval 1.00293 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a1**: first state other than connected: none; first unreachable sample: switch-a1 at 8.825 s; traffic back: host1-to-host2 at 17.153 s, host2-to-host1 at 17.161 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b2 connected, switch-b1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.176 | 3.825 | 163 | 135 |
| switch-a1 | ether2 | -0.176 | 3.825 | 42 | 33 |
| switch-a1 | ether3 | -0.176 | 3.825 | 99 | 92 |
| switch-a1 | ether4 | -0.176 | 3.825 | 96 | 91 |
| switch-a1 | host2 | -0.176 | 3.825 | 96 | 91 |
| switch-a1 | inter-pair | -0.176 | 3.825 | 99 | 92 |
| switch-a1 | lo | -0.176 | 3.825 | 1 | 1 |
| switch-a1 | mgmt | -0.176 | 3.825 | 165 | 131 |
| switch-a2 | ether1 | -0.175 | 3.825 | 160 | 130 |
| switch-a2 | ether2 | -0.175 | 3.825 | 33 | 43 |
| switch-a2 | ether3 | -0.175 | 3.825 | 15 | 15 |
| switch-a2 | ether4 | -0.175 | 3.825 | 19 | 12 |
| switch-a2 | host2 | -0.175 | 3.825 | 19 | 12 |
| switch-a2 | inter-pair | -0.175 | 3.825 | 15 | 15 |
| switch-a2 | lo | -0.175 | 3.825 | 1 | 1 |
| switch-a2 | mgmt | -0.175 | 3.825 | 162 | 125 |
| switch-b1 | ether1 | -0.174 | 3.826 | 128 | 104 |
| switch-b1 | ether2 | -0.174 | 3.826 | 38 | 32 |
| switch-b1 | ether3 | -0.174 | 3.826 | 89 | 97 |
| switch-b1 | ether4 | -0.174 | 3.826 | 96 | 86 |
| switch-b1 | host1 | -0.174 | 3.826 | 96 | 86 |
| switch-b1 | inter-pair | -0.174 | 3.826 | 89 | 97 |
| switch-b1 | lo | -0.174 | 3.826 | 1 | 1 |
| switch-b1 | mgmt | -0.174 | 3.826 | 130 | 104 |
| switch-b2 | ether1 | -0.175 | 3.826 | 164 | 127 |
| switch-b2 | ether2 | -0.175 | 3.826 | 32 | 39 |
| switch-b2 | ether3 | -0.175 | 3.826 | 14 | 14 |
| switch-b2 | ether4 | -0.175 | 3.826 | 19 | 11 |
| switch-b2 | host1 | -0.175 | 3.826 | 19 | 11 |
| switch-b2 | inter-pair | -0.175 | 3.826 | 14 | 14 |
| switch-b2 | lo | -0.175 | 3.826 | 1 | 1 |
| switch-b2 | mgmt | -0.175 | 3.826 | 166 | 124 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.825 | 7.825 | 36 | 26 |
| switch-a1 | ether2 | 3.825 | 7.825 | 12 | 10 |
| switch-a1 | ether3 | 3.825 | 7.825 | 83 | 83 |
| switch-a1 | ether4 | 3.825 | 7.825 | 83 | 83 |
| switch-a1 | host2 | 3.825 | 7.825 | 83 | 83 |
| switch-a1 | inter-pair | 3.825 | 7.825 | 83 | 83 |
| switch-a1 | mgmt | 3.825 | 7.825 | 36 | 26 |
| switch-a2 | ether1 | 3.825 | 7.826 | 34 | 27 |
| switch-a2 | ether2 | 3.825 | 7.826 | 10 | 12 |
| switch-a2 | ether3 | 3.825 | 7.826 | 4 | 4 |
| switch-a2 | ether4 | 3.825 | 7.826 | 4 | 4 |
| switch-a2 | host2 | 3.825 | 7.826 | 4 | 4 |
| switch-a2 | inter-pair | 3.825 | 7.826 | 4 | 4 |
| switch-a2 | mgmt | 3.825 | 7.826 | 35 | 27 |
| switch-b1 | ether1 | 3.826 | 7.827 | 35 | 35 |
| switch-b1 | ether2 | 3.826 | 7.827 | 12 | 10 |
| switch-b1 | ether3 | 3.826 | 7.827 | 83 | 83 |
| switch-b1 | ether4 | 3.826 | 7.827 | 83 | 83 |
| switch-b1 | host1 | 3.826 | 7.827 | 83 | 83 |
| switch-b1 | inter-pair | 3.826 | 7.827 | 83 | 83 |
| switch-b1 | mgmt | 3.826 | 7.827 | 36 | 34 |
| switch-b2 | ether1 | 3.826 | 7.826 | 35 | 30 |
| switch-b2 | ether2 | 3.826 | 7.826 | 10 | 12 |
| switch-b2 | ether3 | 3.826 | 7.826 | 4 | 4 |
| switch-b2 | ether4 | 3.826 | 7.826 | 4 | 4 |
| switch-b2 | host1 | 3.826 | 7.826 | 4 | 4 |
| switch-b2 | inter-pair | 3.826 | 7.826 | 4 | 4 |
| switch-b2 | mgmt | 3.826 | 7.826 | 36 | 30 |

**Reboot switch-a1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.825 | 39.094 | 358 | 287 |
| switch-a1 | ether2 | 7.825 | 39.094 | 82 | 76 |
| switch-a1 | ether3 | 7.825 | 39.094 | 445 | 488 |
| switch-a1 | ether4 | 7.825 | 39.094 | 489 | 437 |
| switch-a1 | bridge | 7.825 | 39.094 | 7 | 0 |
| switch-a1 | host2 | 7.825 | 39.094 | 489 | 437 |
| switch-a1 | inter-pair | 7.825 | 39.094 | 445 | 488 |
| switch-a1 | lo | 7.825 | 39.094 | 1 | 1 |
| switch-a1 | mgmt | 7.825 | 39.094 | 332 | 269 |
| switch-a2 | ether1 | 7.826 | 38.828 | 300 | 276 |
| switch-a2 | ether2 | 7.826 | 38.828 | 89 | 86 |
| switch-a2 | ether3 | 7.826 | 38.828 | 91 | 32 |
| switch-a2 | ether4 | 7.826 | 38.828 | 37 | 88 |
| switch-a2 | bridge | 7.826 | 38.828 | 2 | 0 |
| switch-a2 | host2 | 7.826 | 38.828 | 37 | 88 |
| switch-a2 | inter-pair | 7.826 | 38.828 | 91 | 32 |
| switch-a2 | lo | 7.826 | 38.828 | 1 | 1 |
| switch-a2 | mgmt | 7.826 | 38.828 | 301 | 275 |
| switch-b1 | ether1 | 7.827 | 38.835 | 301 | 270 |
| switch-b1 | ether2 | 7.827 | 38.835 | 88 | 81 |
| switch-b1 | ether3 | 7.827 | 38.835 | 543 | 460 |
| switch-b1 | ether4 | 7.827 | 38.835 | 464 | 598 |
| switch-b1 | host1 | 7.827 | 38.835 | 464 | 598 |
| switch-b1 | inter-pair | 7.827 | 38.835 | 543 | 460 |
| switch-b1 | lo | 7.827 | 38.835 | 1 | 1 |
| switch-b1 | mgmt | 7.827 | 38.835 | 302 | 269 |
| switch-b2 | ether1 | 7.826 | 38.832 | 302 | 274 |
| switch-b2 | ether2 | 7.826 | 38.832 | 81 | 88 |
| switch-b2 | ether3 | 7.826 | 38.832 | 32 | 91 |
| switch-b2 | ether4 | 7.826 | 38.832 | 94 | 30 |
| switch-b2 | host1 | 7.826 | 38.832 | 94 | 30 |
| switch-b2 | inter-pair | 7.826 | 38.832 | 32 | 91 |
| switch-b2 | lo | 7.826 | 38.832 | 1 | 1 |
| switch-b2 | mgmt | 7.826 | 38.832 | 303 | 273 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 39.094 | 42.094 | 27 | 20 |
| switch-a1 | ether2 | 39.094 | 42.094 | 7 | 7 |
| switch-a1 | ether3 | 39.094 | 42.094 | 61 | 61 |
| switch-a1 | ether4 | 39.094 | 42.094 | 61 | 61 |
| switch-a1 | host2 | 39.094 | 42.094 | 61 | 61 |
| switch-a1 | inter-pair | 39.094 | 42.094 | 61 | 61 |
| switch-a1 | mgmt | 39.094 | 42.094 | 27 | 20 |
| switch-a2 | ether1 | 38.828 | 41.829 | 24 | 24 |
| switch-a2 | ether2 | 38.828 | 41.829 | 7 | 7 |
| switch-a2 | ether3 | 38.828 | 41.829 | 3 | 3 |
| switch-a2 | ether4 | 38.828 | 41.829 | 3 | 3 |
| switch-a2 | host2 | 38.828 | 41.829 | 3 | 3 |
| switch-a2 | inter-pair | 38.828 | 41.829 | 3 | 3 |
| switch-a2 | mgmt | 38.828 | 41.829 | 24 | 24 |
| switch-b1 | ether1 | 38.835 | 41.836 | 24 | 23 |
| switch-b1 | ether2 | 38.835 | 41.836 | 6 | 6 |
| switch-b1 | ether3 | 38.835 | 41.836 | 61 | 61 |
| switch-b1 | ether4 | 38.835 | 41.836 | 61 | 61 |
| switch-b1 | host1 | 38.835 | 41.836 | 61 | 61 |
| switch-b1 | inter-pair | 38.835 | 41.836 | 61 | 61 |
| switch-b1 | mgmt | 38.835 | 41.836 | 24 | 23 |
| switch-b2 | ether1 | 38.832 | 41.833 | 23 | 22 |
| switch-b2 | ether2 | 38.832 | 41.833 | 6 | 6 |
| switch-b2 | ether3 | 38.832 | 41.833 | 3 | 3 |
| switch-b2 | ether4 | 38.832 | 41.833 | 3 | 3 |
| switch-b2 | host1 | 38.832 | 41.833 | 3 | 3 |
| switch-b2 | inter-pair | 38.832 | 41.833 | 3 | 3 |
| switch-b2 | mgmt | 38.832 | 41.833 | 23 | 22 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 43 samples, 0 unreachable, longest interval 1.00233 s.
- host2 · 43 samples, 0 unreachable, longest interval 1.0016 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.174 | 3.827 | 80 | 79 |
| host1 | eth2 | -0.174 | 3.827 | 4 | 3 |
| host2 | eth1 | -0.173 | 3.827 | 79 | 80 |
| host2 | eth2 | -0.173 | 3.827 | 3 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.827 | 7.828 | 80 | 81 |
| host1 | eth2 | 3.827 | 7.828 | 3 | 4 |
| host2 | eth1 | 3.827 | 7.828 | 81 | 80 |
| host2 | eth2 | 3.827 | 7.828 | 4 | 4 |

**Reboot switch-a1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.828 | 38.834 | 598 | 464 |
| host1 | eth2 | 7.828 | 38.834 | 30 | 94 |
| host2 | eth1 | 7.828 | 38.833 | 483 | 505 |
| host2 | eth2 | 7.828 | 38.833 | 88 | 37 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 38.834 | 41.834 | 61 | 61 |
| host1 | eth2 | 38.834 | 41.834 | 3 | 3 |
| host2 | eth1 | 38.833 | 41.833 | 61 | 61 |
| host2 | eth2 | 38.833 | 41.833 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -7.304 | test | reboot-a-primary started in lab two-pair |
| -6.677 | state | lab state before the test, try 1: fail |
| -1.448 | state | lab state before the test, try 2: pass |
| -1.421 | switch-a1 log | script,info networka reboot-a-primary start |
| -1.381 | switch-a2 log | script,info networka reboot-a-primary start |
| -1.348 | switch-b1 log | script,info networka reboot-a-primary start |
| -1.314 | switch-b2 log | script,info networka reboot-a-primary start |
| -1.313 | switch log | marker 'networka reboot-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.176 | state | check before the steps: pass |
| -0.176 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.176 | state | All four switches run with spanning tree off. pass |
| -0.176 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.176 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.176 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.176 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.176 | state | watching host bonds on host1, host2 |
| -0.176 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.175 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.175 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.174 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.174 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:01:7f:03 |
| -0.174 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:01:7f:03 |
| -0.173 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e8:61:03 |
| -0.173 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e8:61:03 |
| -0.066 | capture | started at host1:bond0 |
| -0.066 | capture | started at host2:bond0 |
| -0.012 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.870 | quiet window | clean |
| 3.870 | step | Baseline |
| 7.871 | step | Reboot switch-a1 |
| 7.977 | reboot | dispatching the reboot to switch-a1 |
| 8.021 | reboot | switch-a1 command returned: accepted |
| 8.209 | host1-to-host2 | 87 pings lost at one ping every 100 ms, traffic stopped for 8.944 to 9.152 s, request absent at destination |
| 8.217 | host2-to-host1 | 87 pings lost at one ping every 100 ms, traffic stopped for 8.944 to 9.153 s, reply absent at source, request absent at destination |
| 8.825 | switch-a1 MLAG | unreachable: Device did not acknowledge the command |
| 11.830 | host2 eth1 | eligible yes → no |
| 14.831 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:e8:61:03 → 00:00:00:00:00:00 |
| 14.848 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 15.395 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 15.396 | switch-a2 log | bridge,warning "bridge" peer link down |
| 15.831 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:e8:61:03 |
| 16.408 | switch-a1 log | interface,info lo link up |
| 16.408 | switch-a1 log | interface,info mgmt link up |
| 16.408 | switch-a1 log | interface,info inter-pair link up |
| 16.408 | switch-a1 log | interface,info host2 link up |
| 16.408 | switch-a1 log | interface,info inter-pair link down |
| 16.408 | switch-a1 log | interface,info inter-pair link up |
| 16.408 | switch-a1 log | interface,info host2 link down |
| 16.408 | switch-a1 log | interface,info host2 link up |
| 17.332 | recovery | full lab state after reboot of switch-a1: fail |
| 17.831 | host2 eth1 | eligible no → yes |
| 23.468 | recovery | full lab state after reboot of switch-a1: pass |
| 39.468 | step | Reboot recovery |
| 42.469 | state | MLAG-state sampling stopped |
| 42.469 | state | host-bond sampling stopped |
| 42.470 | steps | last step ended |
| 44.180 | state | check after the steps: pass |
| 44.180 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 44.180 | state | All four switches run with spanning tree off. pass |
| 44.180 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 44.180 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 44.180 | state | Both cables of every host are eligible in its LACP bond. pass |
| 44.180 | streams | measurement ended; captures wait for final replies |
| 44.692 | stopped | captures and streams stopped |
| 44.715 | switch-a1 log | script,info networka reboot-a-primary end |
| 44.759 | switch-a2 log | script,info networka reboot-a-primary end |
| 44.802 | switch-b1 log | script,info networka reboot-a-primary end |
| 44.841 | switch-b2 log | script,info networka reboot-a-primary end |
| 44.848 | switch log | marker 'networka reboot-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
