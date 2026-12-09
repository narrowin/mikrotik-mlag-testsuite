# FAIL — reboot-a-primary

Reboot switch-a1 in its checked MLAG primary role of pair A and measure both directions between the hosts.

- Step Reboot switch-a1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a1 | host1:bond0 → host2:bond0 | 5 s | 137 at one ping every 100 ms | 14.112 to 14.321 s | fail |
| Reboot switch-a1 | host2:bond0 → host1:bond0 | 5 s | 139 at one ping every 100 ms | 14.112 to 14.32 s | fail |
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

- Uptime before dispatch was 60 s. The switch reported 4 s at +7.18683 s.
- Full lab state was pass at +20.648 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 44 samples, 2 unreachable, longest interval 5.01463 s.
- switch-a2 · 48 samples, 0 unreachable, longest interval 1.00019 s.
- switch-b1 · 48 samples, 0 unreachable, longest interval 1.0035 s.
- switch-b2 · 48 samples, 0 unreachable, longest interval 1.00405 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a1**: first state other than connected: switch-a2 connecting at 8.873 s; first unreachable sample: switch-a1 at 8.873 s; traffic back: host1-to-host2 at 22.221 s, host2-to-host1 at 22.221 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b2 connected, switch-b1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.128 | 2.872 | 122 | 97 |
| switch-a1 | ether2 | -0.128 | 2.872 | 34 | 30 |
| switch-a1 | ether3 | -0.128 | 2.872 | 71 | 75 |
| switch-a1 | ether4 | -0.128 | 2.872 | 75 | 68 |
| switch-a1 | host2 | -0.128 | 2.872 | 75 | 68 |
| switch-a1 | inter-pair | -0.128 | 2.872 | 71 | 75 |
| switch-a1 | lo | -0.128 | 2.872 | 1 | 1 |
| switch-a1 | mgmt | -0.128 | 2.872 | 124 | 97 |
| switch-a2 | ether1 | -0.128 | 2.872 | 79 | 63 |
| switch-a2 | ether2 | -0.128 | 2.872 | 24 | 27 |
| switch-a2 | ether3 | -0.128 | 2.872 | 16 | 11 |
| switch-a2 | ether4 | -0.128 | 2.872 | 15 | 8 |
| switch-a2 | host2 | -0.128 | 2.872 | 15 | 8 |
| switch-a2 | inter-pair | -0.128 | 2.872 | 16 | 11 |
| switch-a2 | lo | -0.128 | 2.872 | 1 | 1 |
| switch-a2 | mgmt | -0.128 | 2.872 | 81 | 64 |
| switch-b1 | ether1 | -0.127 | 2.873 | 177 | 120 |
| switch-b1 | ether2 | -0.127 | 2.873 | 36 | 32 |
| switch-b1 | ether3 | -0.127 | 2.873 | 75 | 73 |
| switch-b1 | ether4 | -0.127 | 2.873 | 77 | 67 |
| switch-b1 | host1 | -0.127 | 2.873 | 77 | 67 |
| switch-b1 | inter-pair | -0.127 | 2.873 | 75 | 73 |
| switch-b1 | lo | -0.127 | 2.873 | 1 | 1 |
| switch-b1 | mgmt | -0.127 | 2.873 | 179 | 117 |
| switch-b2 | ether1 | -0.127 | 2.873 | 118 | 92 |
| switch-b2 | ether2 | -0.127 | 2.873 | 32 | 36 |
| switch-b2 | ether3 | -0.127 | 2.873 | 13 | 18 |
| switch-b2 | ether4 | -0.127 | 2.873 | 18 | 10 |
| switch-b2 | host1 | -0.127 | 2.873 | 18 | 10 |
| switch-b2 | inter-pair | -0.127 | 2.873 | 13 | 18 |
| switch-b2 | lo | -0.127 | 2.873 | 1 | 1 |
| switch-b2 | mgmt | -0.127 | 2.873 | 120 | 92 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.872 | 6.873 | 32 | 29 |
| switch-a1 | ether2 | 2.872 | 6.873 | 9 | 8 |
| switch-a1 | ether3 | 2.872 | 6.873 | 82 | 82 |
| switch-a1 | ether4 | 2.872 | 6.873 | 82 | 83 |
| switch-a1 | host2 | 2.872 | 6.873 | 82 | 83 |
| switch-a1 | inter-pair | 2.872 | 6.873 | 82 | 82 |
| switch-a1 | mgmt | 2.872 | 6.873 | 32 | 28 |
| switch-a2 | ether1 | 2.872 | 6.873 | 24 | 24 |
| switch-a2 | ether2 | 2.872 | 6.873 | 10 | 11 |
| switch-a2 | ether3 | 2.872 | 6.873 | 3 | 4 |
| switch-a2 | ether4 | 2.872 | 6.873 | 4 | 4 |
| switch-a2 | host2 | 2.872 | 6.873 | 5 | 5 |
| switch-a2 | inter-pair | 2.872 | 6.873 | 4 | 5 |
| switch-a2 | mgmt | 2.872 | 6.873 | 35 | 31 |
| switch-b1 | ether1 | 2.873 | 6.874 | 32 | 30 |
| switch-b1 | ether2 | 2.873 | 6.874 | 9 | 8 |
| switch-b1 | ether3 | 2.873 | 6.874 | 82 | 82 |
| switch-b1 | ether4 | 2.873 | 6.874 | 83 | 82 |
| switch-b1 | host1 | 2.873 | 6.874 | 83 | 82 |
| switch-b1 | inter-pair | 2.873 | 6.874 | 82 | 82 |
| switch-b1 | mgmt | 2.873 | 6.874 | 32 | 30 |
| switch-b2 | ether1 | 2.873 | 6.873 | 27 | 26 |
| switch-b2 | ether2 | 2.873 | 6.873 | 8 | 9 |
| switch-b2 | ether3 | 2.873 | 6.873 | 4 | 3 |
| switch-b2 | ether4 | 2.873 | 6.873 | 4 | 4 |
| switch-b2 | host1 | 2.873 | 6.873 | 4 | 4 |
| switch-b2 | inter-pair | 2.873 | 6.873 | 4 | 3 |
| switch-b2 | mgmt | 2.873 | 6.873 | 27 | 25 |

**Reboot switch-a1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.873 | 43.890 | 420 | 348 |
| switch-a1 | ether2 | 6.873 | 43.890 | 88 | 72 |
| switch-a1 | ether3 | 6.873 | 43.890 | 470 | 521 |
| switch-a1 | ether4 | 6.873 | 43.890 | 471 | 517 |
| switch-a1 | bridge | 6.873 | 43.890 | 11 | 0 |
| switch-a1 | host2 | 6.873 | 43.890 | 471 | 517 |
| switch-a1 | inter-pair | 6.873 | 43.890 | 470 | 521 |
| switch-a1 | lo | 6.873 | 43.890 | 2 | 2 |
| switch-a1 | mgmt | 6.873 | 43.890 | 395 | 330 |
| switch-a2 | ether1 | 6.873 | 43.876 | 379 | 347 |
| switch-a2 | ether2 | 6.873 | 43.876 | 77 | 96 |
| switch-a2 | ether3 | 6.873 | 43.876 | 44 | 39 |
| switch-a2 | ether4 | 6.873 | 43.876 | 47 | 39 |
| switch-a2 | bridge | 6.873 | 43.876 | 4 | 0 |
| switch-a2 | host2 | 6.873 | 43.876 | 46 | 38 |
| switch-a2 | inter-pair | 6.873 | 43.876 | 43 | 38 |
| switch-a2 | lo | 6.873 | 43.876 | 1 | 1 |
| switch-a2 | mgmt | 6.873 | 43.876 | 370 | 339 |
| switch-b1 | ether1 | 6.874 | 43.881 | 381 | 329 |
| switch-b1 | ether2 | 6.874 | 43.881 | 104 | 99 |
| switch-b1 | ether3 | 6.874 | 43.881 | 571 | 487 |
| switch-b1 | ether4 | 6.874 | 43.881 | 484 | 613 |
| switch-b1 | host1 | 6.874 | 43.881 | 484 | 613 |
| switch-b1 | inter-pair | 6.874 | 43.881 | 571 | 487 |
| switch-b1 | lo | 6.874 | 43.881 | 1 | 1 |
| switch-b1 | mgmt | 6.874 | 43.881 | 383 | 328 |
| switch-b2 | ether1 | 6.873 | 43.881 | 376 | 334 |
| switch-b2 | ether2 | 6.873 | 43.881 | 99 | 104 |
| switch-b2 | ether3 | 6.873 | 43.881 | 38 | 43 |
| switch-b2 | ether4 | 6.873 | 43.881 | 45 | 36 |
| switch-b2 | host1 | 6.873 | 43.881 | 45 | 36 |
| switch-b2 | inter-pair | 6.873 | 43.881 | 38 | 43 |
| switch-b2 | lo | 6.873 | 43.881 | 1 | 1 |
| switch-b2 | mgmt | 6.873 | 43.881 | 378 | 333 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 43.890 | 46.890 | 24 | 23 |
| switch-a1 | ether2 | 43.890 | 46.890 | 6 | 6 |
| switch-a1 | ether3 | 43.890 | 46.890 | 60 | 61 |
| switch-a1 | ether4 | 43.890 | 46.890 | 60 | 61 |
| switch-a1 | host2 | 43.890 | 46.890 | 60 | 61 |
| switch-a1 | inter-pair | 43.890 | 46.890 | 60 | 61 |
| switch-a1 | mgmt | 43.890 | 46.890 | 24 | 23 |
| switch-a2 | ether1 | 43.876 | 46.877 | 26 | 21 |
| switch-a2 | ether2 | 43.876 | 46.877 | 6 | 6 |
| switch-a2 | ether3 | 43.876 | 46.877 | 3 | 2 |
| switch-a2 | ether4 | 43.876 | 46.877 | 2 | 3 |
| switch-a2 | host2 | 43.876 | 46.877 | 2 | 3 |
| switch-a2 | inter-pair | 43.876 | 46.877 | 3 | 2 |
| switch-a2 | mgmt | 43.876 | 46.877 | 26 | 21 |
| switch-b1 | ether1 | 43.881 | 46.881 | 25 | 24 |
| switch-b1 | ether2 | 43.881 | 46.881 | 6 | 6 |
| switch-b1 | ether3 | 43.881 | 46.881 | 60 | 61 |
| switch-b1 | ether4 | 43.881 | 46.881 | 60 | 61 |
| switch-b1 | host1 | 43.881 | 46.881 | 60 | 61 |
| switch-b1 | inter-pair | 43.881 | 46.881 | 60 | 61 |
| switch-b1 | mgmt | 43.881 | 46.881 | 25 | 24 |
| switch-b2 | ether1 | 43.881 | 46.882 | 24 | 22 |
| switch-b2 | ether2 | 43.881 | 46.882 | 6 | 6 |
| switch-b2 | ether3 | 43.881 | 46.882 | 2 | 3 |
| switch-b2 | ether4 | 43.881 | 46.882 | 2 | 3 |
| switch-b2 | host1 | 43.881 | 46.882 | 2 | 3 |
| switch-b2 | inter-pair | 43.881 | 46.882 | 2 | 3 |
| switch-b2 | mgmt | 43.881 | 46.882 | 24 | 22 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 48 samples, 0 unreachable, longest interval 1.00859 s.
- host2 · 48 samples, 0 unreachable, longest interval 1.00355 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.126 | 2.874 | 61 | 60 |
| host1 | eth2 | -0.126 | 2.874 | 3 | 2 |
| host2 | eth1 | -0.127 | 2.874 | 61 | 60 |
| host2 | eth2 | -0.127 | 2.874 | 3 | 2 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.874 | 6.875 | 80 | 81 |
| host1 | eth2 | 2.874 | 6.875 | 4 | 4 |
| host2 | eth1 | 2.874 | 6.874 | 81 | 80 |
| host2 | eth2 | 2.874 | 6.874 | 4 | 4 |

**Reboot switch-a1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.875 | 43.887 | 613 | 484 |
| host1 | eth2 | 6.875 | 43.887 | 36 | 45 |
| host2 | eth1 | 6.874 | 43.882 | 565 | 489 |
| host2 | eth2 | 6.874 | 43.882 | 38 | 46 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 43.887 | 46.887 | 61 | 60 |
| host1 | eth2 | 43.887 | 46.887 | 3 | 2 |
| host2 | eth1 | 43.882 | 46.882 | 61 | 61 |
| host2 | eth2 | 43.882 | 46.882 | 3 | 2 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -7.215 | test | reboot-a-primary started in lab two-pair |
| -6.632 | state | lab state before the test, try 1: fail |
| -1.388 | state | lab state before the test, try 2: pass |
| -1.357 | switch-a1 log | script,info networka reboot-a-primary start |
| -1.321 | switch-a2 log | script,info networka reboot-a-primary start |
| -1.289 | switch-b1 log | script,info networka reboot-a-primary start |
| -1.255 | switch-b2 log | script,info networka reboot-a-primary start |
| -1.245 | switch log | marker 'networka reboot-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.129 | state | check before the steps: pass |
| -0.129 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.129 | state | All four switches run with spanning tree off. pass |
| -0.129 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.129 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.129 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.129 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.128 | state | watching host bonds on host1, host2 |
| -0.128 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.128 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.127 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.127 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.127 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:00:61:03 |
| -0.127 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:00:61:03 |
| -0.126 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:41:a4:03 |
| -0.126 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:41:a4:03 |
| -0.066 | capture | started at host1:bond0 |
| -0.066 | capture | started at host2:bond0 |
| -0.013 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.010 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.826 | quiet window | clean |
| 3.826 | step | Baseline |
| 7.826 | step | Reboot switch-a1 |
| 7.922 | reboot | dispatching the reboot to switch-a1 |
| 7.954 | switch-a2 log | bridge,warning "bridge" peer rebooted |
| 7.955 | switch-a2 log | bridge,warning "bridge" peer link down |
| 7.955 | reboot | switch-a1 command returned: accepted |
| 7.956 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 7.957 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.109 | host1-to-host2 | 136 pings lost at one ping every 100 ms, traffic stopped for 14.112 to 14.321 s, request absent at destination |
| 8.109 | host2-to-host1 | 138 pings lost at one ping every 100 ms, traffic stopped for 14.112 to 14.32 s, request absent at destination |
| 8.873 | switch-a1 MLAG | unreachable: Device did not acknowledge the command |
| 8.873 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.874 | host2 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:00:61:03 → 52:54:00:dc:f0:03 |
| 11.879 | host2 eth1 | eligible yes → no |
| 14.531 | switch-a1 log | interface,info lo link up |
| 14.531 | switch-a1 log | interface,info mgmt link up |
| 14.531 | switch-a1 log | interface,info inter-pair link up |
| 14.531 | switch-a1 log | interface,info host2 link up |
| 14.887 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 16.306 | recovery | full lab state after reboot of switch-a1: fail |
| 19.271 | switch-a1 log | bridge,warning "bridge" peer link down |
| 22.440 | recovery | full lab state after reboot of switch-a1: fail |
| 22.880 | host2 eth1 | eligible no → yes |
| 22.950 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 22.950 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination |
| 22.953 | switch-a1 log | interface,info inter-pair link down |
| 22.953 | switch-a1 log | interface,info inter-pair link up |
| 22.958 | switch-a1 log | interface,info host2 link down |
| 22.960 | switch-a1 log | interface,info host2 link up |
| 23.875 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.880 | host2 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:dc:f0:03 → 52:54:00:00:61:03 |
| 23.888 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 28.570 | recovery | full lab state after reboot of switch-a1: pass |
| 44.570 | step | Reboot recovery |
| 47.571 | state | MLAG-state sampling stopped |
| 47.571 | state | host-bond sampling stopped |
| 47.572 | steps | last step ended |
| 49.312 | state | check after the steps: pass |
| 49.312 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 49.312 | state | All four switches run with spanning tree off. pass |
| 49.312 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 49.312 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 49.312 | state | Both cables of every host are eligible in its LACP bond. pass |
| 49.313 | streams | measurement ended; captures wait for final replies |
| 49.824 | stopped | captures and streams stopped |
| 49.853 | switch-a1 log | script,info networka reboot-a-primary end |
| 49.877 | switch-a2 log | script,info networka reboot-a-primary end |
| 49.902 | switch-b1 log | script,info networka reboot-a-primary end |
| 49.945 | switch-b2 log | script,info networka reboot-a-primary end |
| 49.947 | switch log | marker 'networka reboot-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
