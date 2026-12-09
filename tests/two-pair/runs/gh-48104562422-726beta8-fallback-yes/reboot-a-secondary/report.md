# PASS — reboot-a-secondary

Reboot switch-a2 in its checked MLAG secondary role of pair A and measure both directions between the hosts.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a2 | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a2 | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch-a2

Reboot switch-a2 · pass

- Uptime before dispatch was 109 s. The switch reported 4 s at +7.18728 s.
- Full lab state was pass at +14.5989 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 42 samples, 0 unreachable, longest interval 1.00021 s.
- switch-a2 · 38 samples, 2 unreachable, longest interval 5.00818 s.
- switch-b1 · 42 samples, 0 unreachable, longest interval 1.00019 s.
- switch-b2 · 42 samples, 0 unreachable, longest interval 1.00046 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2**: first state other than connected: none; first unreachable sample: switch-a2 at 8.885 s; no stream had an outage; a state other than connected in the step: no; every switch connected in the last sample of the step: yes (switch-a2 connected, switch-b1 connected, switch-b2 connected, switch-a1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.115 | 2.886 | 22 | 21 |
| switch-a1 | ether2 | -0.115 | 2.886 | 8 | 8 |
| switch-a1 | ether3 | -0.115 | 2.886 | 50 | 50 |
| switch-a1 | ether4 | -0.115 | 2.886 | 50 | 50 |
| switch-a1 | host2 | -0.115 | 2.886 | 50 | 50 |
| switch-a1 | inter-pair | -0.115 | 2.886 | 50 | 50 |
| switch-a1 | mgmt | -0.115 | 2.886 | 22 | 21 |
| switch-a2 | ether1 | -0.116 | 2.884 | 24 | 22 |
| switch-a2 | ether2 | -0.116 | 2.884 | 8 | 8 |
| switch-a2 | ether3 | -0.116 | 2.884 | 3 | 3 |
| switch-a2 | ether4 | -0.116 | 2.884 | 3 | 2 |
| switch-a2 | host2 | -0.116 | 2.884 | 3 | 2 |
| switch-a2 | inter-pair | -0.116 | 2.884 | 3 | 3 |
| switch-a2 | mgmt | -0.116 | 2.884 | 23 | 21 |
| switch-b1 | ether1 | -0.116 | 2.885 | 25 | 22 |
| switch-b1 | ether2 | -0.116 | 2.885 | 8 | 8 |
| switch-b1 | ether3 | -0.116 | 2.885 | 51 | 51 |
| switch-b1 | ether4 | -0.116 | 2.885 | 51 | 50 |
| switch-b1 | host1 | -0.116 | 2.885 | 51 | 50 |
| switch-b1 | inter-pair | -0.116 | 2.885 | 51 | 51 |
| switch-b1 | mgmt | -0.116 | 2.885 | 24 | 21 |
| switch-b2 | ether1 | -0.115 | 2.885 | 22 | 20 |
| switch-b2 | ether2 | -0.115 | 2.885 | 8 | 8 |
| switch-b2 | ether3 | -0.115 | 2.885 | 3 | 3 |
| switch-b2 | ether4 | -0.115 | 2.885 | 3 | 2 |
| switch-b2 | host1 | -0.115 | 2.885 | 3 | 2 |
| switch-b2 | inter-pair | -0.115 | 2.885 | 3 | 3 |
| switch-b2 | mgmt | -0.115 | 2.885 | 21 | 19 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.886 | 6.886 | 32 | 30 |
| switch-a1 | ether2 | 2.886 | 6.886 | 11 | 10 |
| switch-a1 | ether3 | 2.886 | 6.886 | 81 | 81 |
| switch-a1 | ether4 | 2.886 | 6.886 | 82 | 81 |
| switch-a1 | host2 | 2.886 | 6.886 | 82 | 81 |
| switch-a1 | inter-pair | 2.886 | 6.886 | 81 | 81 |
| switch-a1 | mgmt | 2.886 | 6.886 | 32 | 29 |
| switch-a2 | ether1 | 2.884 | 6.885 | 28 | 28 |
| switch-a2 | ether2 | 2.884 | 6.885 | 10 | 15 |
| switch-a2 | ether3 | 2.884 | 6.885 | 4 | 3 |
| switch-a2 | ether4 | 2.884 | 6.885 | 4 | 4 |
| switch-a2 | host2 | 2.884 | 6.885 | 4 | 4 |
| switch-a2 | inter-pair | 2.884 | 6.885 | 4 | 3 |
| switch-a2 | mgmt | 2.884 | 6.885 | 28 | 28 |
| switch-b1 | ether1 | 2.885 | 6.885 | 30 | 30 |
| switch-b1 | ether2 | 2.885 | 6.885 | 15 | 10 |
| switch-b1 | ether3 | 2.885 | 6.885 | 85 | 80 |
| switch-b1 | ether4 | 2.885 | 6.885 | 85 | 81 |
| switch-b1 | host1 | 2.885 | 6.885 | 85 | 81 |
| switch-b1 | inter-pair | 2.885 | 6.885 | 85 | 80 |
| switch-b1 | lo | 2.885 | 6.885 | 1 | 1 |
| switch-b1 | mgmt | 2.885 | 6.885 | 32 | 31 |
| switch-b2 | ether1 | 2.885 | 6.885 | 30 | 30 |
| switch-b2 | ether2 | 2.885 | 6.885 | 10 | 15 |
| switch-b2 | ether3 | 2.885 | 6.885 | 3 | 4 |
| switch-b2 | ether4 | 2.885 | 6.885 | 4 | 4 |
| switch-b2 | host1 | 2.885 | 6.885 | 4 | 4 |
| switch-b2 | inter-pair | 2.885 | 6.885 | 3 | 4 |
| switch-b2 | mgmt | 2.885 | 6.885 | 30 | 30 |

**Reboot switch-a2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.886 | 37.889 | 299 | 263 |
| switch-a1 | ether2 | 6.886 | 37.889 | 95 | 84 |
| switch-a1 | ether3 | 6.886 | 37.889 | 631 | 634 |
| switch-a1 | ether4 | 6.886 | 37.889 | 638 | 626 |
| switch-a1 | bridge | 6.886 | 37.889 | 2 | 0 |
| switch-a1 | host2 | 6.886 | 37.889 | 638 | 626 |
| switch-a1 | inter-pair | 6.886 | 37.889 | 631 | 634 |
| switch-a1 | lo | 6.886 | 37.889 | 1 | 1 |
| switch-a1 | mgmt | 6.886 | 37.889 | 300 | 261 |
| switch-a2 | ether1 | 6.885 | 37.896 | 347 | 286 |
| switch-a2 | ether2 | 6.885 | 37.896 | 80 | 78 |
| switch-a2 | ether3 | 6.885 | 37.896 | 33 | 26 |
| switch-a2 | ether4 | 6.885 | 37.896 | 34 | 25 |
| switch-a2 | bridge | 6.885 | 37.896 | 7 | 0 |
| switch-a2 | host2 | 6.885 | 37.896 | 34 | 25 |
| switch-a2 | inter-pair | 6.885 | 37.896 | 33 | 26 |
| switch-a2 | lo | 6.885 | 37.896 | 2 | 2 |
| switch-a2 | mgmt | 6.885 | 37.896 | 322 | 269 |
| switch-b1 | ether1 | 6.885 | 37.888 | 304 | 249 |
| switch-b1 | ether2 | 6.885 | 37.888 | 83 | 86 |
| switch-b1 | ether3 | 6.885 | 37.888 | 631 | 632 |
| switch-b1 | ether4 | 6.885 | 37.888 | 635 | 627 |
| switch-b1 | host1 | 6.885 | 37.888 | 635 | 627 |
| switch-b1 | inter-pair | 6.885 | 37.888 | 631 | 632 |
| switch-b1 | lo | 6.885 | 37.888 | 1 | 1 |
| switch-b1 | mgmt | 6.885 | 37.888 | 306 | 248 |
| switch-b2 | ether1 | 6.885 | 37.888 | 294 | 261 |
| switch-b2 | ether2 | 6.885 | 37.888 | 86 | 83 |
| switch-b2 | ether3 | 6.885 | 37.888 | 36 | 39 |
| switch-b2 | ether4 | 6.885 | 37.888 | 41 | 30 |
| switch-b2 | host1 | 6.885 | 37.888 | 41 | 30 |
| switch-b2 | inter-pair | 6.885 | 37.888 | 36 | 39 |
| switch-b2 | lo | 6.885 | 37.888 | 1 | 1 |
| switch-b2 | mgmt | 6.885 | 37.888 | 296 | 259 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 37.889 | 40.890 | 23 | 22 |
| switch-a1 | ether2 | 37.889 | 40.890 | 8 | 8 |
| switch-a1 | ether3 | 37.889 | 40.890 | 61 | 61 |
| switch-a1 | ether4 | 37.889 | 40.890 | 61 | 61 |
| switch-a1 | host2 | 37.889 | 40.890 | 61 | 61 |
| switch-a1 | inter-pair | 37.889 | 40.890 | 61 | 61 |
| switch-a1 | mgmt | 37.889 | 40.890 | 23 | 22 |
| switch-a2 | ether1 | 37.896 | 40.896 | 28 | 19 |
| switch-a2 | ether2 | 37.896 | 40.896 | 8 | 8 |
| switch-a2 | ether3 | 37.896 | 40.896 | 3 | 2 |
| switch-a2 | ether4 | 37.896 | 40.896 | 3 | 3 |
| switch-a2 | host2 | 37.896 | 40.896 | 3 | 3 |
| switch-a2 | inter-pair | 37.896 | 40.896 | 3 | 2 |
| switch-a2 | mgmt | 37.896 | 40.896 | 28 | 19 |
| switch-b1 | ether1 | 37.888 | 40.889 | 23 | 19 |
| switch-b1 | ether2 | 37.888 | 40.889 | 8 | 8 |
| switch-b1 | ether3 | 37.888 | 40.889 | 60 | 61 |
| switch-b1 | ether4 | 37.888 | 40.889 | 61 | 61 |
| switch-b1 | host1 | 37.888 | 40.889 | 61 | 61 |
| switch-b1 | inter-pair | 37.888 | 40.889 | 60 | 61 |
| switch-b1 | mgmt | 37.888 | 40.889 | 23 | 19 |
| switch-b2 | ether1 | 37.888 | 40.889 | 23 | 21 |
| switch-b2 | ether2 | 37.888 | 40.889 | 8 | 8 |
| switch-b2 | ether3 | 37.888 | 40.889 | 2 | 3 |
| switch-b2 | ether4 | 37.888 | 40.889 | 3 | 3 |
| switch-b2 | host1 | 37.888 | 40.889 | 3 | 3 |
| switch-b2 | inter-pair | 37.888 | 40.889 | 2 | 3 |
| switch-b2 | mgmt | 37.888 | 40.889 | 23 | 21 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 42 samples, 0 unreachable, longest interval 1.00109 s.
- host2 · 42 samples, 0 unreachable, longest interval 1.00097 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.115 | 2.886 | 61 | 60 |
| host1 | eth2 | -0.115 | 2.886 | 3 | 2 |
| host2 | eth1 | -0.114 | 2.886 | 61 | 61 |
| host2 | eth2 | -0.114 | 2.886 | 3 | 2 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.886 | 6.886 | 81 | 85 |
| host1 | eth2 | 2.886 | 6.886 | 4 | 4 |
| host2 | eth1 | 2.886 | 6.887 | 80 | 84 |
| host2 | eth2 | 2.886 | 6.887 | 4 | 4 |

**Reboot switch-a2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.886 | 37.892 | 626 | 634 |
| host1 | eth2 | 6.886 | 37.892 | 30 | 41 |
| host2 | eth1 | 6.887 | 37.892 | 628 | 635 |
| host2 | eth2 | 6.887 | 37.892 | 32 | 40 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 37.892 | 40.892 | 60 | 61 |
| host1 | eth2 | 37.892 | 40.892 | 2 | 8 |
| host2 | eth1 | 37.892 | 40.892 | 60 | 60 |
| host2 | eth2 | 37.892 | 40.892 | 3 | 5 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.009 | test | reboot-a-secondary started in lab two-pair |
| -1.444 | state | lab state before the test, try 1: pass |
| -1.406 | switch-a1 log | script,info networka reboot-a-secondary start |
| -1.371 | switch-a2 log | script,info networka reboot-a-secondary start |
| -1.331 | switch-b1 log | script,info networka reboot-a-secondary start |
| -1.299 | switch-b2 log | script,info networka reboot-a-secondary start |
| -1.293 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.117 | state | check before the steps: pass |
| -0.117 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.117 | state | All four switches run with spanning tree off. pass |
| -0.117 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.117 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.117 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.117 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.117 | state | watching host bonds on host1, host2 |
| -0.116 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.116 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.115 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.115 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.115 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:d1:47:03 |
| -0.115 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:d1:47:03 |
| -0.114 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:45:25:03 |
| -0.114 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:45:25:03 |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.843 | quiet window | clean |
| 3.843 | step | Baseline |
| 7.843 | step | Reboot switch-a2 |
| 7.938 | reboot | dispatching the reboot to switch-a2 |
| 7.971 | reboot | switch-a2 command returned: accepted |
| 8.885 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 10.888 | host2 eth2 | eligible yes → no |
| 13.889 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:45:25:03 → 52:54:00:1b:0a:03 |
| 14.271 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 14.272 | switch-a1 log | bridge,warning "bridge" peer link down |
| 14.889 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:1b:0a:03 → 52:54:00:45:25:03 |
| 14.893 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 15.292 | switch-a2 log | interface,info lo link up |
| 15.292 | switch-a2 log | interface,info mgmt link up |
| 15.292 | switch-a2 log | interface,info inter-pair link up |
| 15.292 | switch-a2 log | interface,info host2 link up |
| 15.292 | switch-a2 log | interface,info inter-pair link down |
| 15.292 | switch-a2 log | interface,info inter-pair link up |
| 15.292 | switch-a2 log | interface,info host2 link down |
| 15.292 | switch-a2 log | interface,info host2 link up |
| 16.364 | recovery | full lab state after reboot of switch-a2: fail |
| 16.890 | host2 eth2 | eligible no → yes |
| 22.537 | recovery | full lab state after reboot of switch-a2: pass |
| 38.537 | step | Reboot recovery |
| 41.538 | state | MLAG-state sampling stopped |
| 41.538 | state | host-bond sampling stopped |
| 41.538 | steps | last step ended |
| 43.308 | state | check after the steps: pass |
| 43.308 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 43.308 | state | All four switches run with spanning tree off. pass |
| 43.308 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 43.308 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 43.308 | state | Both cables of every host are eligible in its LACP bond. pass |
| 43.308 | streams | measurement ended; captures wait for final replies |
| 43.819 | stopped | captures and streams stopped |
| 43.840 | switch-a1 log | script,info networka reboot-a-secondary end |
| 43.863 | switch-a2 log | script,info networka reboot-a-secondary end |
| 43.886 | switch-b1 log | script,info networka reboot-a-secondary end |
| 43.919 | switch-b2 log | script,info networka reboot-a-secondary end |
| 43.935 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
