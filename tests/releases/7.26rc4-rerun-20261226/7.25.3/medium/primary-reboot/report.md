# PASS — primary-reboot

Reboot switch1 in its checked MLAG primary role and measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:eth1 → host2:bond0 | 5 s | 25 at one ping every 100 ms | 2.49605 to 2.70666 s | pass |
| Reboot switch1 | host2:bond0 → host1:eth1 | 5 s | 24 at one ping every 100 ms | 2.39201 to 2.6001 s | pass |
| Reboot switch1 | host1:via-switch1 → host2:bond0 | 5 s | 27 at one ping every 100 ms | 2.60002 to 2.808 s | pass |
| Reboot switch1 | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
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

## Reboot of switch1

Reboot switch1 · pass

- Uptime before dispatch was 45 s. The switch reported 5 s at +8.14344 s.
- Full lab state was pass at +14.198 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at access-switch:eth2 · 38 of 38 delivered pings.
- host1-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at access-switch:eth1 · 38 of 38 delivered pings.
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
- switch1:eth1 · 213 frames (115 from 52:54:00:b5:99:01, 98 from 52:54:00:bc:0a:01), most in 10 s: 70, from 15.0092 s (Reboot switch1), most in 1 s: 34 · pass.
- switch2:eth1 · 213 frames (115 from 52:54:00:b5:99:01, 98 from 52:54:00:bc:0a:01), most in 10 s: 70, from 15.0092 s (Reboot switch1), most in 1 s: 34 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 38 samples, 2 unreachable, longest interval 5.00794 s.
- switch2 · 42 samples, 0 unreachable, longest interval 1.00037 s.
- access-switch · 42 samples, 0 unreachable, longest interval 1.00139 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: access-switch None at 8.853 s; first unreachable sample: switch1 at 8.852 s; traffic back: host1-to-host2 at 10.890 s, host2-to-host1 at 10.801 s, host1-via-switch1-to-host2 at 11.010 s, host1-via-switch2-to-host2 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.149 | 3.851 | 121 | 84 |
| switch1 | ether2 | -0.149 | 3.851 | 12 | 12 |
| switch1 | ether3 | -0.149 | 3.851 | 96 | 38 |
| switch1 | ether4 | -0.149 | 3.851 | 36 | 97 |
| switch1 | access-switch | -0.149 | 3.851 | 96 | 38 |
| switch1 | host2 | -0.149 | 3.851 | 36 | 97 |
| switch1 | mgmt | -0.149 | 3.851 | 121 | 83 |
| switch2 | ether1 | -0.149 | 3.852 | 30 | 28 |
| switch2 | ether2 | -0.149 | 3.852 | 12 | 12 |
| switch2 | ether3 | -0.149 | 3.852 | 41 | 117 |
| switch2 | ether4 | -0.149 | 3.852 | 117 | 40 |
| switch2 | access-switch | -0.149 | 3.852 | 41 | 117 |
| switch2 | host2 | -0.149 | 3.852 | 117 | 40 |
| switch2 | mgmt | -0.149 | 3.852 | 30 | 27 |
| access-switch | ether1 | -0.148 | 3.852 | 109 | 86 |
| access-switch | ether2 | -0.148 | 3.852 | 37 | 93 |
| access-switch | ether3 | -0.148 | 3.852 | 96 | 32 |
| access-switch | ether4 | -0.148 | 3.852 | 122 | 119 |
| access-switch | mgmt | -0.148 | 3.852 | 110 | 87 |
| access-switch | uplink | -0.148 | 3.852 | 133 | 125 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.851 | 7.852 | 31 | 27 |
| switch1 | ether2 | 3.851 | 7.852 | 8 | 8 |
| switch1 | ether3 | 3.851 | 7.852 | 119 | 43 |
| switch1 | ether4 | 3.851 | 7.852 | 43 | 119 |
| switch1 | access-switch | 3.851 | 7.852 | 119 | 43 |
| switch1 | host2 | 3.851 | 7.852 | 43 | 119 |
| switch1 | mgmt | 3.851 | 7.852 | 31 | 27 |
| switch2 | ether1 | 3.852 | 7.852 | 31 | 29 |
| switch2 | ether2 | 3.852 | 7.852 | 8 | 8 |
| switch2 | ether3 | 3.852 | 7.852 | 44 | 122 |
| switch2 | ether4 | 3.852 | 7.852 | 122 | 44 |
| switch2 | access-switch | 3.852 | 7.852 | 44 | 122 |
| switch2 | host2 | 3.852 | 7.852 | 122 | 44 |
| switch2 | mgmt | 3.852 | 7.852 | 31 | 29 |
| access-switch | ether1 | 3.852 | 7.852 | 32 | 31 |
| access-switch | ether2 | 3.852 | 7.852 | 43 | 119 |
| access-switch | ether3 | 3.852 | 7.852 | 119 | 44 |
| access-switch | ether4 | 3.852 | 7.852 | 155 | 155 |
| access-switch | mgmt | 3.852 | 7.852 | 32 | 31 |
| access-switch | uplink | 3.852 | 7.852 | 162 | 163 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.852 | 38.073 | 301 | 257 |
| switch1 | ether2 | 7.852 | 38.073 | 73 | 71 |
| switch1 | ether3 | 7.852 | 38.073 | 620 | 222 |
| switch1 | ether4 | 7.852 | 38.073 | 225 | 614 |
| switch1 | access-switch | 7.852 | 38.073 | 620 | 222 |
| switch1 | bridge | 7.852 | 38.073 | 8 | 0 |
| switch1 | host2 | 7.852 | 38.073 | 225 | 614 |
| switch1 | mgmt | 7.852 | 38.073 | 274 | 239 |
| switch2 | ether1 | 7.852 | 37.855 | 281 | 250 |
| switch2 | ether2 | 7.852 | 37.855 | 91 | 80 |
| switch2 | ether3 | 7.852 | 37.855 | 505 | 934 |
| switch2 | ether4 | 7.852 | 37.855 | 936 | 503 |
| switch2 | access-switch | 7.852 | 37.855 | 505 | 934 |
| switch2 | bridge | 7.852 | 37.855 | 2 | 0 |
| switch2 | host2 | 7.852 | 37.855 | 936 | 503 |
| switch2 | mgmt | 7.852 | 37.855 | 282 | 250 |
| access-switch | ether1 | 7.852 | 37.856 | 269 | 245 |
| access-switch | ether2 | 7.852 | 37.856 | 260 | 645 |
| access-switch | ether3 | 7.852 | 37.856 | 937 | 505 |
| access-switch | ether4 | 7.852 | 37.856 | 1092 | 1137 |
| access-switch | mgmt | 7.852 | 37.856 | 270 | 245 |
| access-switch | uplink | 7.852 | 37.856 | 1197 | 1150 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 38.073 | 41.073 | 25 | 21 |
| switch1 | ether2 | 38.073 | 41.073 | 7 | 7 |
| switch1 | ether3 | 38.073 | 41.073 | 90 | 32 |
| switch1 | ether4 | 38.073 | 41.073 | 32 | 90 |
| switch1 | access-switch | 38.073 | 41.073 | 90 | 32 |
| switch1 | host2 | 38.073 | 41.073 | 32 | 90 |
| switch1 | mgmt | 38.073 | 41.073 | 25 | 21 |
| switch2 | ether1 | 37.855 | 40.856 | 27 | 22 |
| switch2 | ether2 | 37.855 | 40.856 | 7 | 7 |
| switch2 | ether3 | 37.855 | 40.856 | 32 | 90 |
| switch2 | ether4 | 37.855 | 40.856 | 90 | 32 |
| switch2 | access-switch | 37.855 | 40.856 | 32 | 90 |
| switch2 | host2 | 37.855 | 40.856 | 90 | 32 |
| switch2 | mgmt | 37.855 | 40.856 | 27 | 22 |
| access-switch | ether1 | 37.856 | 40.857 | 24 | 22 |
| access-switch | ether2 | 37.856 | 40.857 | 31 | 88 |
| access-switch | ether3 | 37.856 | 40.857 | 88 | 32 |
| access-switch | ether4 | 37.856 | 40.857 | 114 | 114 |
| access-switch | mgmt | 37.856 | 40.857 | 24 | 22 |
| access-switch | uplink | 37.856 | 40.857 | 119 | 120 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 42 samples, 0 unreachable, longest interval 1.00086 s.
- host2 · 42 samples, 0 unreachable, longest interval 1.00059 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.147 | 3.854 | 118 | 44 |
| host2 | eth2 | -0.147 | 3.854 | 42 | 120 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.854 | 7.854 | 122 | 44 |
| host2 | eth2 | 3.854 | 7.854 | 43 | 122 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.854 | 37.857 | 688 | 234 |
| host2 | eth2 | 7.854 | 37.857 | 503 | 936 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 37.857 | 40.858 | 90 | 32 |
| host2 | eth2 | 37.857 | 40.858 | 32 | 90 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.453936 to 42.7932 s, switch1 -0.426218 to 42.8252 s, switch2 -0.385658 to 42.8703 s | must\_not heartbeat timeout | pass | not logged |
| Whole test | access-switch -0.453936 to 42.7932 s | must\_not uplink:0  becomes | pass | not logged |
| Whole test | access-switch -0.453936 to 42.7932 s | must\_not uplink:0  discarding | pass | not logged |
| Whole test | switch2 -0.385658 to 42.8703 s | must\_not :020000210102 cistEpc: | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.001 | test | primary-reboot started in lab medium-mlag |
| -0.477 | state | lab state before the test, try 1: pass |
| -0.454 | access-switch log | script,info networka primary-reboot start |
| -0.426 | switch1 log | script,info networka primary-reboot start |
| -0.386 | switch2 log | script,info networka primary-reboot start |
| -0.381 | switch log | marker 'networka primary-reboot start' written on access-switch, switch1, switch2 |
| -0.150 | state | check before the steps: pass |
| -0.150 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.150 | state | All three switches run with spanning tree off. pass |
| -0.150 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.150 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.150 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.150 | state | watching host bonds on host1, host2 |
| -0.149 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.149 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.148 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.147 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.147 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:bc:0a:03 |
| -0.147 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:bc:0a:03 |
| -0.116 | capture | started at access-switch:eth1 |
| -0.116 | capture | started at access-switch:eth2 |
| -0.116 | capture | started at host1:eth1 |
| -0.116 | capture | started at host1:via-switch1 |
| -0.066 | capture | started at host1:via-switch2 |
| -0.066 | capture | started at host2:bond0 |
| -0.066 | capture | started at host2:eth1 |
| -0.066 | capture | started at host2:eth2 |
| -0.066 | capture | started at switch1:eth1 |
| -0.066 | capture | started at switch2:eth1 |
| -0.012 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.008 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.144 | quiet window | clean |
| 4.144 | step | Baseline |
| 8.145 | step | Reboot switch1 |
| 8.222 | reboot | dispatching the reboot to switch1 |
| 8.266 | reboot | switch1 command returned: accepted |
| 8.393 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.707 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 25, access-switch:eth2 25 of 25, host2:eth1 0 of 25, host2:eth2 25 of 25; lost replies seen at access-switch:eth1 0 of 25, access-switch:eth2 0 of 25, host2:eth1 25 of 25, host2:eth2 0 of 25 |
| 8.409 | host1-via-switch1-to-host2 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.808 s, request absent at destination; lost requests seen at access-switch:eth1 26 of 26, access-switch:eth2 0 of 26, host2:eth1 0 of 26, host2:eth2 0 of 26 |
| 8.409 | host2-to-host1 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 24, access-switch:eth2 0 of 24, host2:eth1 24 of 24, host2:eth2 0 of 24 |
| 8.852 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 11.855 | host2 eth1 | eligible yes → no; between 10.854 and 11.920 s |
| 14.855 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:bc:0a:03 → 00:00:00:00:00:00; between 13.854 and 14.920 s |
| 14.860 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 15.473 | switch2 log | bridge,warning "bridge" peer disconnected |
| 15.473 | switch2 log | bridge,warning "bridge" peer link down |
| 15.855 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:bc:0a:03; between 14.854 and 15.911 s |
| 16.898 | recovery | full lab state after reboot of switch1: fail |
| 17.249 | host1-via-switch1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1; lost replies seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1 |
| 17.855 | host2 eth1 | eligible no → yes; between 16.855 and 17.910 s |
| 22.420 | recovery | full lab state after reboot of switch1: pass |
| 38.421 | step | Reboot recovery |
| 41.421 | state | MLAG-state sampling stopped |
| 41.421 | state | host-bond sampling stopped |
| 41.422 | steps | last step ended |
| 42.257 | state | check after the steps: pass |
| 42.257 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 42.257 | state | All three switches run with spanning tree off. pass |
| 42.257 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 42.257 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 42.257 | streams | measurement ended; captures wait for final replies |
| 42.770 | stopped | captures and streams stopped |
| 42.793 | access-switch log | script,info networka primary-reboot end |
| 42.825 | switch1 log | script,info networka primary-reboot end |
| 42.870 | switch2 log | script,info networka primary-reboot end |
| 42.871 | switch log | marker 'networka primary-reboot end' written on access-switch, switch1, switch2 |
