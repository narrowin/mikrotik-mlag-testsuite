# PASS — secondary-reboot

Reboot switch2 in its checked MLAG secondary role and measure both directions between host1 and host2, plus one stream that crosses switch2 and one that crosses switch1 only, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:eth1 → host2:bond0 | 5 s | 30 at one ping every 100 ms | 3.01603 to 3.22502 s | pass |
| Reboot switch2 | host2:bond0 → host1:eth1 | 5 s | 31 at one ping every 100 ms | 3.12101 to 3.33145 s | pass |
| Reboot switch2 | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:via-switch2 → host2:bond0 | 5 s | 31 at one ping every 100 ms | 3.121 to 3.33111 s | pass |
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

- Uptime before dispatch was 43 s. The switch reported 5 s at +8.34233 s.
- Full lab state was pass at +14.4372 s, against a 60 s limit.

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
- switch1:eth1 · 209 frames (97 from 52:54:00:b5:99:01, 112 from 52:54:00:bc:0a:01), most in 10 s: 70, from 15.3321 s (Reboot switch2), most in 1 s: 34 · pass.
- switch2:eth1 · 209 frames (97 from 52:54:00:b5:99:01, 112 from 52:54:00:bc:0a:01), most in 10 s: 70, from 15.3321 s (Reboot switch2), most in 1 s: 34 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 43 samples, 0 unreachable, longest interval 1.00014 s.
- switch2 · 38 samples, 2 unreachable, longest interval 5.00773 s.
- access-switch · 43 samples, 0 unreachable, longest interval 1.00015 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch2**: first state other than connected: access-switch None at 8.853 s; first unreachable sample: switch2 at 8.853 s; traffic back: host1-to-host2 at 12.040 s, host2-to-host1 at 12.057 s, host1-via-switch1-to-host2 no outage, host1-via-switch2-to-host2 at 12.057 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.149 | 3.852 | 126 | 98 |
| switch1 | ether2 | -0.149 | 3.852 | 98 | 35 |
| switch1 | ether3 | -0.149 | 3.852 | 265 | 75 |
| switch1 | ether4 | -0.149 | 3.852 | 75 | 266 |
| switch1 | access-switch | -0.149 | 3.852 | 265 | 75 |
| switch1 | host2 | -0.149 | 3.852 | 75 | 266 |
| switch1 | mgmt | -0.149 | 3.852 | 126 | 98 |
| switch2 | ether1 | -0.148 | 3.852 | 152 | 113 |
| switch2 | ether2 | -0.148 | 3.852 | 34 | 107 |
| switch2 | ether3 | -0.148 | 3.852 | 75 | 188 |
| switch2 | ether4 | -0.148 | 3.852 | 191 | 72 |
| switch2 | access-switch | -0.148 | 3.852 | 75 | 188 |
| switch2 | host2 | -0.148 | 3.852 | 191 | 72 |
| switch2 | mgmt | -0.148 | 3.852 | 153 | 114 |
| access-switch | ether1 | -0.148 | 3.853 | 125 | 97 |
| access-switch | ether2 | -0.148 | 3.853 | 49 | 200 |
| access-switch | ether3 | -0.148 | 3.853 | 126 | 53 |
| access-switch | ether4 | -0.148 | 3.853 | 233 | 155 |
| access-switch | mgmt | -0.148 | 3.853 | 124 | 96 |
| access-switch | uplink | -0.148 | 3.853 | 175 | 253 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.852 | 7.852 | 32 | 29 |
| switch1 | ether2 | 3.852 | 7.852 | 88 | 12 |
| switch1 | ether3 | 3.852 | 7.852 | 194 | 46 |
| switch1 | ether4 | 3.852 | 7.852 | 44 | 195 |
| switch1 | access-switch | 3.852 | 7.852 | 194 | 46 |
| switch1 | host2 | 3.852 | 7.852 | 44 | 195 |
| switch1 | mgmt | 3.852 | 7.852 | 32 | 29 |
| switch2 | ether1 | 3.852 | 7.853 | 27 | 24 |
| switch2 | ether2 | 3.852 | 7.853 | 10 | 68 |
| switch2 | ether3 | 3.852 | 7.853 | 32 | 92 |
| switch2 | ether4 | 3.852 | 7.853 | 92 | 32 |
| switch2 | access-switch | 3.852 | 7.853 | 32 | 92 |
| switch2 | host2 | 3.852 | 7.853 | 92 | 32 |
| switch2 | mgmt | 3.852 | 7.853 | 27 | 24 |
| access-switch | ether1 | 3.853 | 7.853 | 31 | 30 |
| access-switch | ether2 | 3.853 | 7.853 | 45 | 195 |
| access-switch | ether3 | 3.853 | 7.853 | 120 | 42 |
| access-switch | ether4 | 3.853 | 7.853 | 232 | 153 |
| access-switch | mgmt | 3.853 | 7.853 | 32 | 32 |
| access-switch | uplink | 3.853 | 7.853 | 165 | 237 |

**Reboot switch2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.852 | 38.855 | 288 | 247 |
| switch1 | ether2 | 7.852 | 38.855 | 682 | 77 |
| switch1 | ether3 | 7.852 | 38.855 | 1551 | 502 |
| switch1 | ether4 | 7.852 | 38.855 | 504 | 1550 |
| switch1 | access-switch | 7.852 | 38.855 | 1551 | 502 |
| switch1 | bridge | 7.852 | 38.855 | 2 | 0 |
| switch1 | host2 | 7.852 | 38.855 | 504 | 1550 |
| switch1 | mgmt | 7.852 | 38.855 | 288 | 245 |
| switch2 | ether1 | 7.853 | 39.131 | 312 | 262 |
| switch2 | ether2 | 7.853 | 39.131 | 72 | 496 |
| switch2 | ether3 | 7.853 | 39.131 | 228 | 615 |
| switch2 | ether4 | 7.853 | 39.131 | 618 | 223 |
| switch2 | access-switch | 7.853 | 39.131 | 228 | 615 |
| switch2 | bridge | 7.853 | 39.131 | 8 | 0 |
| switch2 | host2 | 7.853 | 39.131 | 618 | 223 |
| switch2 | mgmt | 7.853 | 39.131 | 286 | 245 |
| access-switch | ether1 | 7.853 | 38.856 | 267 | 241 |
| access-switch | ether2 | 7.853 | 38.856 | 503 | 1551 |
| access-switch | ether3 | 7.853 | 38.856 | 759 | 247 |
| access-switch | ether4 | 7.853 | 38.856 | 1740 | 1198 |
| access-switch | mgmt | 7.853 | 38.856 | 268 | 241 |
| access-switch | uplink | 7.853 | 38.856 | 1262 | 1798 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 38.855 | 41.856 | 25 | 23 |
| switch1 | ether2 | 38.855 | 41.856 | 66 | 8 |
| switch1 | ether3 | 38.855 | 41.856 | 147 | 32 |
| switch1 | ether4 | 38.855 | 41.856 | 32 | 146 |
| switch1 | access-switch | 38.855 | 41.856 | 147 | 32 |
| switch1 | host2 | 38.855 | 41.856 | 32 | 146 |
| switch1 | mgmt | 38.855 | 41.856 | 25 | 23 |
| switch2 | ether1 | 39.131 | 42.131 | 27 | 22 |
| switch2 | ether2 | 39.131 | 42.131 | 8 | 66 |
| switch2 | ether3 | 39.131 | 42.131 | 32 | 90 |
| switch2 | ether4 | 39.131 | 42.131 | 90 | 32 |
| switch2 | access-switch | 39.131 | 42.131 | 32 | 90 |
| switch2 | host2 | 39.131 | 42.131 | 90 | 32 |
| switch2 | mgmt | 39.131 | 42.131 | 27 | 22 |
| access-switch | ether1 | 38.856 | 41.856 | 24 | 24 |
| access-switch | ether2 | 38.856 | 41.856 | 31 | 147 |
| access-switch | ether3 | 38.856 | 41.856 | 89 | 31 |
| access-switch | ether4 | 38.856 | 41.856 | 173 | 115 |
| access-switch | mgmt | 38.856 | 41.856 | 24 | 24 |
| access-switch | uplink | 38.856 | 41.856 | 120 | 178 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 43 samples, 0 unreachable, longest interval 1.00097 s.
- host2 · 43 samples, 0 unreachable, longest interval 1.00099 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.147 | 3.853 | 193 | 41 |
| host2 | eth2 | -0.147 | 3.853 | 42 | 118 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.853 | 7.854 | 198 | 46 |
| host2 | eth2 | 3.853 | 7.854 | 42 | 123 |

**Reboot switch2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.854 | 38.859 | 1551 | 504 |
| host2 | eth2 | 7.854 | 38.859 | 246 | 666 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 38.859 | 41.860 | 146 | 32 |
| host2 | eth2 | 38.859 | 41.860 | 32 | 89 |

## Flood check

**pass**
- host2:bond0 → 10.110.0.255 · 414 frames at one every 100 ms, 0 returned to the sender, 45 reached the witness host1:eth1 once.
- host2:bond0 → 10.110.0.99 · 415 frames at one every 100 ms, 0 returned to the sender, 46 reached the witness host1:eth1 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.486627 to 43.6277 s, switch1 -0.444783 to 43.6562 s, switch2 -0.409897 to 43.6794 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.073 | test | secondary-reboot started in lab medium-mlag |
| -0.515 | state | lab state before the test, try 1: pass |
| -0.487 | access-switch log | script,info networka secondary-reboot start |
| -0.445 | switch1 log | script,info networka secondary-reboot start |
| -0.410 | switch2 log | script,info networka secondary-reboot start |
| -0.406 | switch log | marker 'networka secondary-reboot start' written on access-switch, switch1, switch2 |
| -0.161 | state | check before the steps: pass |
| -0.161 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.161 | state | All three switches run with spanning tree off. pass |
| -0.161 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.161 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.149 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.149 | state | watching host bonds on host1, host2 |
| -0.149 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.148 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.148 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.147 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:bc:0a:03 |
| -0.147 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:bc:0a:03 |
| -0.147 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.118 | capture | started at access-switch:eth1 |
| -0.118 | capture | started at access-switch:eth2 |
| -0.118 | capture | started at host1:eth1 |
| -0.117 | capture | started at host1:via-switch2 |
| -0.117 | capture | started at host2:bond0 |
| -0.067 | capture | started at host1:via-switch1 |
| -0.067 | capture | started at host2:eth1 |
| -0.067 | capture | started at host2:eth2 |
| -0.067 | capture | started at switch1:eth1 |
| -0.067 | capture | started at switch2:eth1 |
| -0.013 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.010 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.006 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.003 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.682 | quiet window | clean |
| 4.682 | step | Baseline |
| 8.682 | step | Reboot switch2 |
| 8.778 | reboot | dispatching the reboot to switch2 |
| 8.811 | reboot | switch2 command returned: accepted |
| 8.853 | switch2 MLAG | unreachable: Device did not acknowledge the command |
| 8.936 | host1-via-switch2-to-host2 | 31 pings lost at one ping every 100 ms, traffic stopped for 3.121 to 3.331 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 31, access-switch:eth2 31 of 31, host2:eth1 0 of 31, host2:eth2 0 of 31 |
| 8.936 | host2-to-host1 | 31 pings lost at one ping every 100 ms, traffic stopped for 3.121 to 3.331 s, reply absent at source; lost requests seen at access-switch:eth1 31 of 31, access-switch:eth2 0 of 31, host2:eth1 31 of 31, host2:eth2 0 of 31; lost replies seen at access-switch:eth1 0 of 31, access-switch:eth2 31 of 31, host2:eth1 0 of 31, host2:eth2 0 of 31 |
| 9.024 | host1-to-host2 | 30 pings lost at one ping every 100 ms, traffic stopped for 3.016 to 3.225 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 30, access-switch:eth2 30 of 30, host2:eth1 0 of 30, host2:eth2 0 of 30 |
| 11.855 | host2 eth2 | eligible yes → no; between 10.855 and 11.902 s |
| 14.861 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 15.856 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:bc:0a:03 → 52:54:00:b5:99:03; between 14.855 and 15.921 s |
| 16.233 | switch1 log | bridge,warning "bridge" peer disconnected |
| 16.233 | switch1 log | bridge,warning "bridge" peer link down |
| 16.856 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:b5:99:03 → 52:54:00:bc:0a:03; between 15.855 and 16.902 s |
| 17.682 | recovery | full lab state after reboot of switch2: fail |
| 18.856 | host2 eth2 | eligible no → yes; between 17.856 and 18.911 s |
| 23.215 | recovery | full lab state after reboot of switch2: pass |
| 39.216 | step | Reboot recovery |
| 42.217 | state | MLAG-state sampling stopped |
| 42.217 | state | host-bond sampling stopped |
| 42.217 | steps | last step ended |
| 43.071 | state | check after the steps: pass |
| 43.071 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 43.071 | state | All three switches run with spanning tree off. pass |
| 43.071 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 43.071 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 43.071 | streams | measurement ended; captures wait for final replies |
| 43.587 | stopped | captures and streams stopped |
| 43.628 | access-switch log | script,info networka secondary-reboot end |
| 43.656 | switch1 log | script,info networka secondary-reboot end |
| 43.679 | switch2 log | script,info networka secondary-reboot end |
| 43.681 | switch log | marker 'networka secondary-reboot end' written on access-switch, switch1, switch2 |
