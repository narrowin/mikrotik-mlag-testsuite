# FAIL — reboot-a-primary

Reboot switch-a1 in its checked MLAG primary role of pair A and measure both directions between the hosts.

- Step Reboot switch-a1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a1 | host1:bond0 → host2:bond0 | 5 s | 73 at one ping every 100 ms | 7.48803 to 7.69699 s | fail |
| Reboot switch-a1 | host2:bond0 → host1:bond0 | 5 s | 73 at one ping every 100 ms | 7.48804 to 7.69504 s | fail |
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

- Uptime before dispatch was 55 s. The switch reported 4 s at +6.32081 s.
- Full lab state was pass at +13.6488 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 37 samples, 2 unreachable, longest interval 5.01509 s.
- switch-a2 · 41 samples, 0 unreachable, longest interval 1.00011 s.
- switch-b1 · 41 samples, 0 unreachable, longest interval 1.00191 s.
- switch-b2 · 41 samples, 0 unreachable, longest interval 1.00037 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a1**: first state other than connected: none; first unreachable sample: switch-a1 at 8.771 s; traffic back: host1-to-host2 at 15.598 s, host2-to-host1 at 15.598 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch-a2 connected, switch-a1 connected, switch-b2 connected, switch-b1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.230 | 3.771 | 87 | 76 |
| switch-a1 | ether2 | -0.230 | 3.771 | 25 | 23 |
| switch-a1 | ether3 | -0.230 | 3.771 | 86 | 85 |
| switch-a1 | ether4 | -0.230 | 3.771 | 89 | 82 |
| switch-a1 | host2 | -0.230 | 3.771 | 89 | 82 |
| switch-a1 | inter-pair | -0.230 | 3.771 | 86 | 85 |
| switch-a1 | lo | -0.230 | 3.771 | 1 | 1 |
| switch-a1 | mgmt | -0.230 | 3.771 | 89 | 77 |
| switch-a2 | ether1 | -0.230 | 3.770 | 86 | 73 |
| switch-a2 | ether2 | -0.230 | 3.770 | 23 | 25 |
| switch-a2 | ether3 | -0.230 | 3.770 | 11 | 10 |
| switch-a2 | ether4 | -0.230 | 3.770 | 14 | 7 |
| switch-a2 | host2 | -0.230 | 3.770 | 14 | 7 |
| switch-a2 | inter-pair | -0.230 | 3.770 | 11 | 10 |
| switch-a2 | lo | -0.230 | 3.770 | 1 | 1 |
| switch-a2 | mgmt | -0.230 | 3.770 | 88 | 75 |
| switch-b1 | ether1 | -0.229 | 3.772 | 84 | 77 |
| switch-b1 | ether2 | -0.229 | 3.772 | 29 | 27 |
| switch-b1 | ether3 | -0.229 | 3.772 | 86 | 87 |
| switch-b1 | ether4 | -0.229 | 3.772 | 90 | 83 |
| switch-b1 | host1 | -0.229 | 3.772 | 90 | 83 |
| switch-b1 | inter-pair | -0.229 | 3.772 | 86 | 87 |
| switch-b1 | lo | -0.229 | 3.772 | 1 | 1 |
| switch-b1 | mgmt | -0.229 | 3.772 | 87 | 79 |
| switch-b2 | ether1 | -0.229 | 3.771 | 82 | 67 |
| switch-b2 | ether2 | -0.229 | 3.771 | 25 | 27 |
| switch-b2 | ether3 | -0.229 | 3.771 | 11 | 11 |
| switch-b2 | ether4 | -0.229 | 3.771 | 14 | 7 |
| switch-b2 | host1 | -0.229 | 3.771 | 14 | 7 |
| switch-b2 | inter-pair | -0.229 | 3.771 | 11 | 11 |
| switch-b2 | lo | -0.229 | 3.771 | 1 | 1 |
| switch-b2 | mgmt | -0.229 | 3.771 | 84 | 69 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.771 | 7.771 | 33 | 22 |
| switch-a1 | ether2 | 3.771 | 7.771 | 12 | 10 |
| switch-a1 | ether3 | 3.771 | 7.771 | 80 | 81 |
| switch-a1 | ether4 | 3.771 | 7.771 | 81 | 81 |
| switch-a1 | host2 | 3.771 | 7.771 | 81 | 81 |
| switch-a1 | inter-pair | 3.771 | 7.771 | 80 | 81 |
| switch-a1 | mgmt | 3.771 | 7.771 | 33 | 22 |
| switch-a2 | ether1 | 3.770 | 7.771 | 35 | 29 |
| switch-a2 | ether2 | 3.770 | 7.771 | 10 | 12 |
| switch-a2 | ether3 | 3.770 | 7.771 | 3 | 4 |
| switch-a2 | ether4 | 3.770 | 7.771 | 4 | 4 |
| switch-a2 | host2 | 3.770 | 7.771 | 4 | 4 |
| switch-a2 | inter-pair | 3.770 | 7.771 | 3 | 4 |
| switch-a2 | mgmt | 3.770 | 7.771 | 35 | 28 |
| switch-b1 | ether1 | 3.772 | 7.772 | 35 | 27 |
| switch-b1 | ether2 | 3.772 | 7.772 | 10 | 8 |
| switch-b1 | ether3 | 3.772 | 7.772 | 81 | 80 |
| switch-b1 | ether4 | 3.772 | 7.772 | 81 | 81 |
| switch-b1 | host1 | 3.772 | 7.772 | 81 | 81 |
| switch-b1 | inter-pair | 3.772 | 7.772 | 81 | 80 |
| switch-b1 | mgmt | 3.772 | 7.772 | 34 | 27 |
| switch-b2 | ether1 | 3.771 | 7.771 | 33 | 29 |
| switch-b2 | ether2 | 3.771 | 7.771 | 8 | 9 |
| switch-b2 | ether3 | 3.771 | 7.771 | 3 | 4 |
| switch-b2 | ether4 | 3.771 | 7.771 | 4 | 4 |
| switch-b2 | host1 | 3.771 | 7.771 | 4 | 4 |
| switch-b2 | inter-pair | 3.771 | 7.771 | 3 | 4 |
| switch-b2 | mgmt | 3.771 | 7.771 | 33 | 29 |

**Reboot switch-a1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.771 | 36.788 | 341 | 279 |
| switch-a1 | ether2 | 7.771 | 36.788 | 80 | 75 |
| switch-a1 | ether3 | 7.771 | 36.788 | 422 | 420 |
| switch-a1 | ether4 | 7.771 | 36.788 | 423 | 415 |
| switch-a1 | bridge | 7.771 | 36.788 | 9 | 0 |
| switch-a1 | host2 | 7.771 | 36.788 | 423 | 415 |
| switch-a1 | inter-pair | 7.771 | 36.788 | 422 | 420 |
| switch-a1 | lo | 7.771 | 36.788 | 1 | 1 |
| switch-a1 | mgmt | 7.771 | 36.788 | 313 | 260 |
| switch-a2 | ether1 | 7.771 | 36.774 | 280 | 244 |
| switch-a2 | ether2 | 7.771 | 36.774 | 85 | 86 |
| switch-a2 | ether3 | 7.771 | 36.774 | 78 | 30 |
| switch-a2 | ether4 | 7.771 | 36.774 | 35 | 74 |
| switch-a2 | bridge | 7.771 | 36.774 | 2 | 0 |
| switch-a2 | host2 | 7.771 | 36.774 | 35 | 74 |
| switch-a2 | inter-pair | 7.771 | 36.774 | 78 | 30 |
| switch-a2 | lo | 7.771 | 36.774 | 1 | 1 |
| switch-a2 | mgmt | 7.771 | 36.774 | 282 | 243 |
| switch-b1 | ether1 | 7.772 | 36.777 | 279 | 255 |
| switch-b1 | ether2 | 7.772 | 36.777 | 75 | 73 |
| switch-b1 | ether3 | 7.772 | 36.777 | 467 | 449 |
| switch-b1 | ether4 | 7.772 | 36.777 | 447 | 560 |
| switch-b1 | host1 | 7.772 | 36.777 | 447 | 560 |
| switch-b1 | inter-pair | 7.772 | 36.777 | 467 | 449 |
| switch-b1 | lo | 7.772 | 36.777 | 1 | 1 |
| switch-b1 | mgmt | 7.772 | 36.777 | 281 | 253 |
| switch-b2 | ether1 | 7.771 | 36.774 | 280 | 246 |
| switch-b2 | ether2 | 7.771 | 36.774 | 73 | 76 |
| switch-b2 | ether3 | 7.771 | 36.774 | 31 | 77 |
| switch-b2 | ether4 | 7.771 | 36.774 | 80 | 28 |
| switch-b2 | host1 | 7.771 | 36.774 | 81 | 29 |
| switch-b2 | inter-pair | 7.771 | 36.774 | 31 | 78 |
| switch-b2 | lo | 7.771 | 36.774 | 1 | 1 |
| switch-b2 | mgmt | 7.771 | 36.774 | 290 | 251 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 36.788 | 39.789 | 26 | 22 |
| switch-a1 | ether2 | 36.788 | 39.789 | 8 | 8 |
| switch-a1 | ether3 | 36.788 | 39.789 | 61 | 60 |
| switch-a1 | ether4 | 36.788 | 39.789 | 61 | 61 |
| switch-a1 | host2 | 36.788 | 39.789 | 61 | 61 |
| switch-a1 | inter-pair | 36.788 | 39.789 | 61 | 60 |
| switch-a1 | mgmt | 36.788 | 39.789 | 26 | 22 |
| switch-a2 | ether1 | 36.774 | 39.774 | 23 | 22 |
| switch-a2 | ether2 | 36.774 | 39.774 | 8 | 8 |
| switch-a2 | ether3 | 36.774 | 39.774 | 3 | 3 |
| switch-a2 | ether4 | 36.774 | 39.774 | 3 | 3 |
| switch-a2 | host2 | 36.774 | 39.774 | 3 | 3 |
| switch-a2 | inter-pair | 36.774 | 39.774 | 3 | 3 |
| switch-a2 | mgmt | 36.774 | 39.774 | 23 | 22 |
| switch-b1 | ether1 | 36.777 | 39.778 | 23 | 22 |
| switch-b1 | ether2 | 36.777 | 39.778 | 6 | 6 |
| switch-b1 | ether3 | 36.777 | 39.778 | 61 | 61 |
| switch-b1 | ether4 | 36.777 | 39.778 | 61 | 61 |
| switch-b1 | host1 | 36.777 | 39.778 | 61 | 61 |
| switch-b1 | inter-pair | 36.777 | 39.778 | 61 | 61 |
| switch-b1 | mgmt | 36.777 | 39.778 | 23 | 22 |
| switch-b2 | ether1 | 36.774 | 39.774 | 30 | 28 |
| switch-b2 | ether2 | 36.774 | 39.774 | 8 | 8 |
| switch-b2 | ether3 | 36.774 | 39.774 | 3 | 4 |
| switch-b2 | ether4 | 36.774 | 39.774 | 4 | 4 |
| switch-b2 | host1 | 36.774 | 39.774 | 3 | 3 |
| switch-b2 | inter-pair | 36.774 | 39.774 | 3 | 3 |
| switch-b2 | mgmt | 36.774 | 39.774 | 22 | 21 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 41 samples, 0 unreachable, longest interval 1.00214 s.
- host2 · 41 samples, 0 unreachable, longest interval 1.00175 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.229 | 3.772 | 78 | 86 |
| host1 | eth2 | -0.229 | 3.772 | 4 | 12 |
| host2 | eth1 | -0.228 | 3.772 | 78 | 86 |
| host2 | eth2 | -0.228 | 3.772 | 4 | 12 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.772 | 7.772 | 83 | 83 |
| host1 | eth2 | 3.772 | 7.772 | 4 | 4 |
| host2 | eth1 | 3.772 | 7.773 | 83 | 83 |
| host2 | eth2 | 3.772 | 7.773 | 4 | 4 |

**Reboot switch-a1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.772 | 36.779 | 560 | 447 |
| host1 | eth2 | 7.772 | 36.779 | 28 | 80 |
| host2 | eth1 | 7.773 | 36.779 | 471 | 451 |
| host2 | eth2 | 7.773 | 36.779 | 74 | 35 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 36.779 | 39.780 | 59 | 59 |
| host1 | eth2 | 36.779 | 39.780 | 3 | 3 |
| host2 | eth1 | 36.779 | 39.779 | 59 | 59 |
| host2 | eth2 | 36.779 | 39.779 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -7.322 | test | reboot-a-primary started in lab two-pair |
| -6.775 | state | lab state before the test, try 1: fail |
| -1.524 | state | lab state before the test, try 2: pass |
| -1.499 | switch-a1 log | script,info networka reboot-a-primary start |
| -1.465 | switch-a2 log | script,info networka reboot-a-primary start |
| -1.419 | switch-b1 log | script,info networka reboot-a-primary start |
| -1.387 | switch-b2 log | script,info networka reboot-a-primary start |
| -1.385 | switch log | marker 'networka reboot-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.231 | state | check before the steps: pass |
| -0.231 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.231 | state | All four switches run with spanning tree off. pass |
| -0.231 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.231 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.231 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.230 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.230 | state | watching host bonds on host1, host2 |
| -0.230 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.230 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.229 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.229 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:8f:85:03 |
| -0.229 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:8f:85:03 |
| -0.229 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.228 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:96:3e:03 |
| -0.228 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:96:3e:03 |
| -0.066 | capture | started at host1:bond0 |
| -0.066 | capture | started at host2:bond0 |
| -0.012 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.009 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.823 | quiet window | clean |
| 3.824 | step | Baseline |
| 7.824 | step | Reboot switch-a1 |
| 7.893 | reboot | dispatching the reboot to switch-a1 |
| 7.936 | reboot | switch-a1 command returned: accepted |
| 8.110 | host2-to-host1 | 73 pings lost at one ping every 100 ms, traffic stopped for 7.488 to 7.695 s, reply absent at source, request absent at destination |
| 8.110 | host1-to-host2 | 73 pings lost at one ping every 100 ms, traffic stopped for 7.488 to 7.697 s, request absent at destination |
| 8.771 | switch-a1 MLAG | unreachable: Device did not acknowledge the command |
| 11.775 | host2 eth1 | eligible yes → no |
| 13.784 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 13.785 | switch-a2 log | bridge,warning "bridge" peer link down |
| 14.786 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 14.798 | switch-a1 log | interface,info lo link up |
| 14.798 | switch-a1 log | interface,info mgmt link up |
| 14.798 | switch-a1 log | interface,info inter-pair link up |
| 14.798 | switch-a1 log | interface,info host2 link up |
| 14.798 | switch-a1 log | interface,info inter-pair link down |
| 14.798 | switch-a1 log | interface,info inter-pair link up |
| 14.798 | switch-a1 log | interface,info host2 link down |
| 14.798 | switch-a1 log | interface,info host2 link up |
| 15.367 | recovery | full lab state after reboot of switch-a1: fail |
| 15.775 | host2 eth1 | eligible no → yes |
| 21.541 | recovery | full lab state after reboot of switch-a1: pass |
| 37.542 | step | Reboot recovery |
| 40.542 | state | MLAG-state sampling stopped |
| 40.543 | state | host-bond sampling stopped |
| 40.543 | steps | last step ended |
| 42.285 | state | check after the steps: pass |
| 42.285 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 42.285 | state | All four switches run with spanning tree off. pass |
| 42.285 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 42.285 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 42.285 | state | Both cables of every host are eligible in its LACP bond. pass |
| 42.285 | streams | measurement ended; captures wait for final replies |
| 42.795 | stopped | captures and streams stopped |
| 42.815 | switch-a1 log | script,info networka reboot-a-primary end |
| 42.843 | switch-a2 log | script,info networka reboot-a-primary end |
| 42.868 | switch-b1 log | script,info networka reboot-a-primary end |
| 42.893 | switch-b2 log | script,info networka reboot-a-primary end |
| 42.896 | switch log | marker 'networka reboot-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
