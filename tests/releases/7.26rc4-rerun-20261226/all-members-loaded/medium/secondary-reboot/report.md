# FAIL — secondary-reboot

Reboot switch2 in its checked MLAG secondary role and measure both directions between host1 and host2, plus one stream that crosses switch2 and one that crosses switch1 only, with their paths proven first.

- Flood check: 10.110.0.255 A frame was seen more than once across the sender's bond members.; 10.110.0.99 A frame was seen more than once across the sender's bond members.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:eth1 → host2:bond0 | 5 s | 28 at one ping every 100 ms | 2.49503 to 2.70405 s | pass |
| Reboot switch2 | host2:bond0 → host1:eth1 | 5 s | 28 at one ping every 100 ms | 2.496 to 2.70502 s | pass |
| Reboot switch2 | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:via-switch2 → host2:bond0 | 5 s | 28 at one ping every 100 ms | 2.49604 to 2.70402 s | pass |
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

## Reboot of switch2

Reboot switch2 · pass

- Uptime before dispatch was 43 s. The switch reported 5 s at +8.35471 s.
- Full lab state was pass at +19.9091 s, against a 60 s limit.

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
- switch1:eth1 · 202 frames (99 from 52:54:00:b7:60:01, 103 from 52:54:00:ba:9e:01), most in 10 s: 67, from 22.8846 s (Reboot switch2), most in 1 s: 31 · pass.
- switch2:eth1 · 202 frames (99 from 52:54:00:b7:60:01, 103 from 52:54:00:ba:9e:01), most in 10 s: 67, from 22.8846 s (Reboot switch2), most in 1 s: 31 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 48 samples, 0 unreachable, longest interval 1.00015 s.
- switch2 · 43 samples, 2 unreachable, longest interval 5.00872 s.
- access-switch · 48 samples, 0 unreachable, longest interval 1.00052 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch2**: first state other than connected: switch1 connecting at 8.852 s; first unreachable sample: switch2 at 8.852 s; traffic back: host1-to-host2 at 11.415 s, host2-to-host1 at 11.431 s, host1-via-switch1-to-host2 no outage, host1-via-switch2-to-host2 at 11.439 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch2 connected, switch1 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.149 | 3.851 | 153 | 116 |
| switch1 | ether2 | -0.149 | 3.851 | 106 | 35 |
| switch1 | ether3 | -0.149 | 3.851 | 261 | 70 |
| switch1 | ether4 | -0.149 | 3.851 | 69 | 262 |
| switch1 | access-switch | -0.149 | 3.851 | 261 | 70 |
| switch1 | host2 | -0.149 | 3.851 | 69 | 262 |
| switch1 | mgmt | -0.149 | 3.851 | 153 | 115 |
| switch2 | ether1 | -0.149 | 3.851 | 134 | 106 |
| switch2 | ether2 | -0.149 | 3.851 | 33 | 104 |
| switch2 | ether3 | -0.149 | 3.851 | 73 | 180 |
| switch2 | ether4 | -0.149 | 3.851 | 185 | 69 |
| switch2 | access-switch | -0.149 | 3.851 | 73 | 180 |
| switch2 | host2 | -0.149 | 3.851 | 185 | 69 |
| switch2 | lo | -0.149 | 3.851 | 1 | 1 |
| switch2 | mgmt | -0.149 | 3.851 | 136 | 107 |
| access-switch | ether1 | -0.149 | 3.852 | 111 | 88 |
| access-switch | ether2 | -0.149 | 3.852 | 48 | 199 |
| access-switch | ether3 | -0.149 | 3.852 | 124 | 53 |
| access-switch | ether4 | -0.149 | 3.852 | 233 | 153 |
| access-switch | mgmt | -0.149 | 3.852 | 110 | 87 |
| access-switch | uplink | -0.149 | 3.852 | 172 | 252 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.851 | 7.852 | 34 | 30 |
| switch1 | ether2 | 3.851 | 7.852 | 90 | 14 |
| switch1 | ether3 | 3.851 | 7.852 | 194 | 47 |
| switch1 | ether4 | 3.851 | 7.852 | 46 | 195 |
| switch1 | access-switch | 3.851 | 7.852 | 194 | 47 |
| switch1 | host2 | 3.851 | 7.852 | 46 | 195 |
| switch1 | mgmt | 3.851 | 7.852 | 33 | 29 |
| switch2 | ether1 | 3.851 | 7.852 | 30 | 27 |
| switch2 | ether2 | 3.851 | 7.852 | 14 | 90 |
| switch2 | ether3 | 3.851 | 7.852 | 42 | 123 |
| switch2 | ether4 | 3.851 | 7.852 | 122 | 42 |
| switch2 | access-switch | 3.851 | 7.852 | 42 | 123 |
| switch2 | host2 | 3.851 | 7.852 | 122 | 42 |
| switch2 | mgmt | 3.851 | 7.852 | 31 | 27 |
| access-switch | ether1 | 3.852 | 7.852 | 31 | 29 |
| access-switch | ether2 | 3.852 | 7.852 | 47 | 194 |
| access-switch | ether3 | 3.852 | 7.852 | 123 | 42 |
| access-switch | ether4 | 3.852 | 7.852 | 234 | 153 |
| access-switch | lo | 3.852 | 7.852 | 1 | 1 |
| access-switch | mgmt | 3.852 | 7.852 | 33 | 31 |
| access-switch | uplink | 3.852 | 7.852 | 170 | 236 |

**Reboot switch2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.852 | 43.855 | 348 | 304 |
| switch1 | ether2 | 7.852 | 43.855 | 768 | 80 |
| switch1 | ether3 | 7.852 | 43.855 | 1872 | 751 |
| switch1 | ether4 | 7.852 | 43.855 | 761 | 1863 |
| switch1 | access-switch | 7.852 | 43.855 | 1872 | 751 |
| switch1 | bridge | 7.852 | 43.855 | 4 | 0 |
| switch1 | host2 | 7.852 | 43.855 | 761 | 1863 |
| switch1 | lo | 7.852 | 43.855 | 2 | 2 |
| switch1 | mgmt | 7.852 | 43.855 | 352 | 306 |
| switch2 | ether1 | 7.852 | 44.127 | 363 | 313 |
| switch2 | ether2 | 7.852 | 44.127 | 67 | 590 |
| switch2 | ether3 | 7.852 | 44.127 | 253 | 587 |
| switch2 | ether4 | 7.852 | 44.127 | 618 | 210 |
| switch2 | access-switch | 7.852 | 44.127 | 253 | 587 |
| switch2 | bridge | 7.852 | 44.127 | 10 | 0 |
| switch2 | host2 | 7.852 | 44.127 | 618 | 210 |
| switch2 | lo | 7.852 | 44.127 | 1 | 1 |
| switch2 | mgmt | 7.852 | 44.127 | 337 | 289 |
| access-switch | ether1 | 7.852 | 43.857 | 328 | 304 |
| access-switch | ether2 | 7.852 | 43.857 | 751 | 1872 |
| access-switch | ether3 | 7.852 | 43.857 | 717 | 277 |
| access-switch | ether4 | 7.852 | 43.857 | 2044 | 1391 |
| access-switch | lo | 7.852 | 43.857 | 1 | 1 |
| access-switch | mgmt | 7.852 | 43.857 | 330 | 303 |
| access-switch | uplink | 7.852 | 43.857 | 1468 | 2149 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 43.855 | 46.856 | 24 | 24 |
| switch1 | ether2 | 43.855 | 46.856 | 64 | 14 |
| switch1 | ether3 | 43.855 | 46.856 | 147 | 32 |
| switch1 | ether4 | 43.855 | 46.856 | 32 | 147 |
| switch1 | access-switch | 43.855 | 46.856 | 147 | 32 |
| switch1 | host2 | 43.855 | 46.856 | 32 | 147 |
| switch1 | mgmt | 43.855 | 46.856 | 24 | 24 |
| switch2 | ether1 | 44.127 | 47.127 | 22 | 22 |
| switch2 | ether2 | 44.127 | 47.127 | 16 | 71 |
| switch2 | ether3 | 44.127 | 47.127 | 37 | 89 |
| switch2 | ether4 | 44.127 | 47.127 | 95 | 32 |
| switch2 | access-switch | 44.127 | 47.127 | 37 | 89 |
| switch2 | host2 | 44.127 | 47.127 | 95 | 32 |
| switch2 | lo | 44.127 | 47.127 | 1 | 1 |
| switch2 | mgmt | 44.127 | 47.127 | 24 | 24 |
| access-switch | ether1 | 43.857 | 46.857 | 21 | 20 |
| access-switch | ether2 | 43.857 | 46.857 | 32 | 147 |
| access-switch | ether3 | 43.857 | 46.857 | 89 | 36 |
| access-switch | ether4 | 43.857 | 46.857 | 177 | 115 |
| access-switch | mgmt | 43.857 | 46.857 | 21 | 20 |
| access-switch | uplink | 43.857 | 46.857 | 121 | 183 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 48 samples, 0 unreachable, longest interval 1.00142 s.
- host2 · 48 samples, 0 unreachable, longest interval 1.0005 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.141 | 3.859 | 194 | 42 |
| host2 | eth2 | -0.141 | 3.859 | 42 | 117 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.859 | 7.860 | 200 | 47 |
| host2 | eth2 | 3.859 | 7.860 | 43 | 125 |

**Reboot switch2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.860 | 43.864 | 1862 | 761 |
| host2 | eth2 | 7.860 | 43.864 | 233 | 672 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 43.864 | 46.864 | 148 | 32 |
| host2 | eth2 | 43.864 | 46.864 | 32 | 94 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 466 frames at one every 100 ms, 18 returned to the sender, 44 reached the witness host1:eth1 once.
- host2:bond0 → 10.110.0.99 · 466 frames at one every 100 ms, 18 returned to the sender, 44 reached the witness host1:eth1 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.494261 to 49.0467 s, switch1 -0.454968 to 49.0923 s, switch2 -0.412652 to 49.1293 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.044 | test | secondary-reboot started in lab medium-mlag |
| -0.521 | state | lab state before the test, try 1: pass |
| -0.494 | access-switch log | script,info networka secondary-reboot start |
| -0.455 | switch1 log | script,info networka secondary-reboot start |
| -0.413 | switch2 log | script,info networka secondary-reboot start |
| -0.402 | switch log | marker 'networka secondary-reboot start' written on access-switch, switch1, switch2 |
| -0.162 | state | check before the steps: pass |
| -0.162 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.162 | state | All three switches run with spanning tree off. pass |
| -0.162 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.162 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.150 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.150 | state | watching host bonds on host1, host2 |
| -0.149 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.149 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.149 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.148 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.141 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:b7:60:03 |
| -0.141 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:b7:60:03 |
| -0.117 | capture | started at access-switch:eth1 |
| -0.117 | capture | started at access-switch:eth2 |
| -0.117 | capture | started at host1:eth1 |
| -0.117 | capture | started at host1:via-switch1 |
| -0.067 | capture | started at host1:via-switch2 |
| -0.066 | capture | started at host2:bond0 |
| -0.066 | capture | started at host2:eth1 |
| -0.066 | capture | started at host2:eth2 |
| -0.066 | capture | started at switch1:eth1 |
| -0.066 | capture | started at switch2:eth1 |
| -0.013 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.009 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.006 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.003 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.659 | quiet window | clean |
| 4.659 | step | Baseline |
| 8.659 | step | Reboot switch2 |
| 8.757 | reboot | dispatching the reboot to switch2 |
| 8.791 | reboot | switch2 command returned: accepted |
| 8.792 | switch1 log | bridge,warning "bridge" peer rebooted |
| 8.792 | switch1 log | bridge,warning "bridge" peer link down |
| 8.793 | switch2 log | bridge,warning "bridge" peer disconnected |
| 8.793 | switch2 log | bridge,warning "bridge" peer link down |
| 8.852 | switch2 MLAG | unreachable: Device did not acknowledge the command |
| 8.852 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.920 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.495 to 2.704 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 25, access-switch:eth2 25 of 25, host2:eth1 0 of 25, host2:eth2 0 of 25 |
| 8.935 | host2-to-host1 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.705 s, reply absent at source; lost requests seen at access-switch:eth1 25 of 25, access-switch:eth2 0 of 25, host2:eth1 25 of 25, host2:eth2 0 of 25; lost replies seen at access-switch:eth1 0 of 25, access-switch:eth2 25 of 25, host2:eth1 0 of 25, host2:eth2 0 of 25 |
| 8.943 | host1-via-switch2-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 25, access-switch:eth2 25 of 25, host2:eth1 0 of 25, host2:eth2 0 of 25 |
| 11.861 | host2 eth2 | eligible yes → no; between 10.860 and 11.907 s |
| 14.860 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 14.861 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:b7:60:03 → 00:00:00:00:00:00; between 13.860 and 14.926 s |
| 15.861 | host2 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:ba:9e:03; between 14.860 and 15.926 s |
| 17.624 | recovery | full lab state after reboot of switch2: fail |
| 20.879 | switch2 log | bridge,warning "bridge" peer link down |
| 23.144 | recovery | full lab state after reboot of switch2: fail |
| 23.795 | switch2 log | interface,info access-switch link down |
| 23.796 | switch2 log | interface,info access-switch link up |
| 23.802 | switch2 log | interface,info host2 link down |
| 23.805 | switch2 log | interface,info host2 link up |
| 23.853 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.103 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.417 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 24.111 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, reply absent at source; lost requests seen at access-switch:eth1 3 of 3, access-switch:eth2 0 of 3, host2:eth1 3 of 3, host2:eth2 0 of 3; lost replies seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 24.125 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.127 | host1-via-switch2-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.209 to 0.417 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 24.862 | host2 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:ba:9e:03 → 52:54:00:b7:60:03; between 23.861 and 24.916 s |
| 28.666 | recovery | full lab state after reboot of switch2: pass |
| 44.666 | step | Reboot recovery |
| 47.667 | state | MLAG-state sampling stopped |
| 47.667 | state | host-bond sampling stopped |
| 47.668 | steps | last step ended |
| 48.498 | state | check after the steps: pass |
| 48.498 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 48.498 | state | All three switches run with spanning tree off. pass |
| 48.498 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 48.498 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 48.498 | streams | measurement ended; captures wait for final replies |
| 49.013 | stopped | captures and streams stopped |
| 49.047 | access-switch log | script,info networka secondary-reboot end |
| 49.092 | switch1 log | script,info networka secondary-reboot end |
| 49.129 | switch2 log | script,info networka secondary-reboot end |
| 49.132 | switch log | marker 'networka secondary-reboot end' written on access-switch, switch1, switch2 |
