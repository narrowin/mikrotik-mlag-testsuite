# PASS — inter-pair-member-two-way-loss

Drop every frame in both directions on the inter-pair bond member between switch-a1 and switch-b1 while carrier stays up. Measure failover to the surviving member and any outage when the impaired member returns.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair member loses frames in both directions | host1:bond0 → host2:bond0 | 4 s | 29 at one ping every 100 ms | 2.91533 to 3.12001 s | pass |
| Inter-pair member loses frames in both directions | host2:bond0 → host1:bond0 | 4 s | 29 at one ping every 100 ms | 2.91202 to 3.12102 s | pass |
| Inter-pair member loses frames in both directions | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair impairment cleared | host1:bond0 → host2:bond0 | 4 s | 3 at one ping every 100 ms | 0.209036 to 0.416033 s | pass |
| Inter-pair impairment cleared | host2:bond0 → host1:bond0 | 4 s | 3 at one ping every 100 ms | 0.211031 to 0.415916 s | pass |
| Inter-pair impairment cleared | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair bond recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair bond recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair bond recovery | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Baseline state** · pass
- The inter-pair bond member between switch-a1 and switch-b1 has carrier at both ends. · pass

**Inter-pair member loses frames in both directions state** · pass
- The inter-pair bond member between switch-a1 and switch-b1 has carrier at both ends. · pass
- Both MLAG pairs remain connected and the surviving inter-pair bond member is in use at both ends. · pass

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-secondaries → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-secondaries → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Path check · Baseline

**pass**
- host1-to-host2 requests at host1:eth1 · 39 of 39 delivered pings.
- host1-to-host2 requests at switch-b1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at switch-a1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at host2:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at host1:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at switch-b1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at switch-a1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at host1:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at switch-b1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 requests at switch-a1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 requests at host2:eth1 · 39 of 39 delivered pings.
- host2-to-host1 replies at host1:eth1 · 39 of 39 delivered pings.
- host2-to-host1 replies at switch-b1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 replies at switch-a1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at host1:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at switch-b2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at switch-a2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at host1:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at switch-b2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at switch-a2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.

## Path check · Inter-pair bond recovery

**pass**
- host1-to-host2 requests at host1:eth1 · 39 of 39 delivered pings.
- host1-to-host2 requests at switch-b1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at switch-a1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at host2:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at host1:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at switch-b1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at switch-a1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at host1:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at switch-b1:eth2 · 38 of 38 delivered pings.
- host2-to-host1 requests at switch-a1:eth2 · 38 of 38 delivered pings.
- host2-to-host1 requests at host2:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at host1:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at switch-b1:eth2 · 38 of 38 delivered pings.
- host2-to-host1 replies at switch-a1:eth2 · 38 of 38 delivered pings.
- host2-to-host1 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at host1:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at switch-b2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at switch-a2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at host1:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at switch-b2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at switch-a2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at host2:eth2 · 38 of 38 delivered pings.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 280 frames (140 from 52:54:00:10:9c:01, 140 from 52:54:00:2f:b9:01), most in 10 s: 56, from 33.7208 s (Inter-pair impairment cleared), most in 1 s: 12 · pass.
- switch-a2:eth1 · 280 frames (140 from 52:54:00:10:9c:01, 140 from 52:54:00:2f:b9:01), most in 10 s: 56, from 33.7208 s (Inter-pair impairment cleared), most in 1 s: 12 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 276 frames (138 from 52:54:00:75:12:01, 138 from 52:54:00:8d:84:01), most in 10 s: 56, from 46.3314 s (Inter-pair impairment cleared), most in 1 s: 12 · pass.
- switch-b2:eth1 · 276 frames (138 from 52:54:00:75:12:01, 138 from 52:54:00:8d:84:01), most in 10 s: 56, from 46.3314 s (Inter-pair impairment cleared), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 58 samples, 0 unreachable, longest interval 1.00032 s.
- switch-a2 · 58 samples, 0 unreachable, longest interval 1.00077 s.
- switch-b1 · 58 samples, 0 unreachable, longest interval 1.0004 s.
- switch-b2 · 58 samples, 0 unreachable, longest interval 1.00112 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.158 | 3.843 | 182 | 139 |
| switch-a1 | ether2 | -0.158 | 3.843 | 40 | 31 |
| switch-a1 | ether3 | -0.158 | 3.843 | 91 | 97 |
| switch-a1 | ether4 | -0.158 | 3.843 | 101 | 89 |
| switch-a1 | host2 | -0.158 | 3.843 | 101 | 89 |
| switch-a1 | inter-pair | -0.158 | 3.843 | 91 | 97 |
| switch-a1 | lo | -0.158 | 3.843 | 1 | 1 |
| switch-a1 | mgmt | -0.158 | 3.843 | 184 | 137 |
| switch-a2 | ether1 | -0.157 | 3.843 | 193 | 150 |
| switch-a2 | ether2 | -0.157 | 3.843 | 31 | 38 |
| switch-a2 | ether3 | -0.157 | 3.843 | 54 | 55 |
| switch-a2 | ether4 | -0.157 | 3.843 | 55 | 48 |
| switch-a2 | host2 | -0.157 | 3.843 | 55 | 48 |
| switch-a2 | inter-pair | -0.157 | 3.843 | 54 | 55 |
| switch-a2 | lo | -0.157 | 3.843 | 1 | 1 |
| switch-a2 | mgmt | -0.157 | 3.843 | 197 | 147 |
| switch-b1 | ether1 | -0.157 | 3.843 | 160 | 132 |
| switch-b1 | ether2 | -0.157 | 3.843 | 71 | 50 |
| switch-b1 | ether3 | -0.157 | 3.843 | 106 | 100 |
| switch-b1 | ether4 | -0.157 | 3.843 | 103 | 104 |
| switch-b1 | host1 | -0.157 | 3.843 | 103 | 104 |
| switch-b1 | inter-pair | -0.157 | 3.843 | 106 | 100 |
| switch-b1 | lo | -0.157 | 3.843 | 1 | 1 |
| switch-b1 | mgmt | -0.157 | 3.843 | 162 | 125 |
| switch-b2 | ether1 | -0.156 | 3.845 | 181 | 146 |
| switch-b2 | ether2 | -0.156 | 3.845 | 50 | 71 |
| switch-b2 | ether3 | -0.156 | 3.845 | 59 | 58 |
| switch-b2 | ether4 | -0.156 | 3.845 | 59 | 52 |
| switch-b2 | host1 | -0.156 | 3.845 | 59 | 52 |
| switch-b2 | inter-pair | -0.156 | 3.845 | 59 | 58 |
| switch-b2 | lo | -0.156 | 3.845 | 1 | 1 |
| switch-b2 | mgmt | -0.156 | 3.845 | 183 | 139 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.843 | 7.843 | 37 | 29 |
| switch-a1 | ether2 | 3.843 | 7.843 | 11 | 8 |
| switch-a1 | ether3 | 3.843 | 7.843 | 80 | 82 |
| switch-a1 | ether4 | 3.843 | 7.843 | 81 | 80 |
| switch-a1 | host2 | 3.843 | 7.843 | 81 | 80 |
| switch-a1 | inter-pair | 3.843 | 7.843 | 80 | 82 |
| switch-a1 | mgmt | 3.843 | 7.843 | 37 | 29 |
| switch-a2 | ether1 | 3.843 | 7.843 | 34 | 26 |
| switch-a2 | ether2 | 3.843 | 7.843 | 8 | 11 |
| switch-a2 | ether3 | 3.843 | 7.843 | 42 | 43 |
| switch-a2 | ether4 | 3.843 | 7.843 | 42 | 42 |
| switch-a2 | host2 | 3.843 | 7.843 | 42 | 42 |
| switch-a2 | inter-pair | 3.843 | 7.843 | 42 | 43 |
| switch-a2 | mgmt | 3.843 | 7.843 | 32 | 26 |
| switch-b1 | ether1 | 3.843 | 7.843 | 37 | 28 |
| switch-b1 | ether2 | 3.843 | 7.843 | 12 | 9 |
| switch-b1 | ether3 | 3.843 | 7.843 | 82 | 80 |
| switch-b1 | ether4 | 3.843 | 7.843 | 81 | 81 |
| switch-b1 | host1 | 3.843 | 7.843 | 81 | 81 |
| switch-b1 | inter-pair | 3.843 | 7.843 | 82 | 80 |
| switch-b1 | mgmt | 3.843 | 7.843 | 37 | 28 |
| switch-b2 | ether1 | 3.845 | 7.844 | 37 | 28 |
| switch-b2 | ether2 | 3.845 | 7.844 | 9 | 12 |
| switch-b2 | ether3 | 3.845 | 7.844 | 42 | 41 |
| switch-b2 | ether4 | 3.845 | 7.844 | 41 | 41 |
| switch-b2 | host1 | 3.845 | 7.844 | 41 | 41 |
| switch-b2 | inter-pair | 3.845 | 7.844 | 42 | 41 |
| switch-b2 | mgmt | 3.845 | 7.844 | 37 | 28 |

**Inter-pair member loses frames in both directions**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.843 | 32.843 | 204 | 186 |
| switch-a1 | ether2 | 7.843 | 32.843 | 489 | 70 |
| switch-a1 | ether3 | 7.843 | 32.843 | 44 | 6 |
| switch-a1 | ether4 | 7.843 | 32.843 | 34 | 483 |
| switch-a1 | host2 | 7.843 | 32.843 | 34 | 483 |
| switch-a1 | inter-pair | 7.843 | 32.843 | 44 | 6 |
| switch-a1 | lo | 7.843 | 32.843 | 1 | 1 |
| switch-a1 | mgmt | 7.843 | 32.843 | 206 | 187 |
| switch-a2 | ether1 | 7.843 | 32.843 | 190 | 170 |
| switch-a2 | ether2 | 7.843 | 32.843 | 68 | 468 |
| switch-a2 | ether3 | 7.843 | 32.843 | 664 | 662 |
| switch-a2 | ether4 | 7.843 | 32.843 | 667 | 254 |
| switch-a2 | host2 | 7.843 | 32.843 | 697 | 264 |
| switch-a2 | inter-pair | 7.843 | 32.843 | 693 | 692 |
| switch-a2 | lo | 7.843 | 32.843 | 1 | 1 |
| switch-a2 | mgmt | 7.843 | 32.843 | 203 | 181 |
| switch-b1 | ether1 | 7.843 | 32.843 | 202 | 183 |
| switch-b1 | ether2 | 7.843 | 32.843 | 488 | 68 |
| switch-b1 | ether3 | 7.843 | 32.843 | 46 | 7 |
| switch-b1 | ether4 | 7.843 | 32.843 | 34 | 485 |
| switch-b1 | host1 | 7.843 | 32.843 | 34 | 485 |
| switch-b1 | inter-pair | 7.843 | 32.843 | 46 | 7 |
| switch-b1 | lo | 7.843 | 32.843 | 1 | 1 |
| switch-b1 | mgmt | 7.843 | 32.843 | 203 | 184 |
| switch-b2 | ether1 | 7.844 | 32.844 | 198 | 183 |
| switch-b2 | ether2 | 7.844 | 32.844 | 68 | 488 |
| switch-b2 | ether3 | 7.844 | 32.844 | 692 | 693 |
| switch-b2 | ether4 | 7.844 | 32.844 | 697 | 264 |
| switch-b2 | host1 | 7.844 | 32.844 | 697 | 264 |
| switch-b2 | inter-pair | 7.844 | 32.844 | 692 | 693 |
| switch-b2 | lo | 7.844 | 32.844 | 1 | 1 |
| switch-b2 | mgmt | 7.844 | 32.844 | 200 | 185 |

**Inter-pair impairment cleared**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 32.843 | 52.843 | 1379 | 1099 |
| switch-a1 | ether2 | 32.843 | 52.843 | 342 | 47 |
| switch-a1 | ether3 | 32.843 | 52.843 | 102 | 108 |
| switch-a1 | ether4 | 32.843 | 52.843 | 114 | 411 |
| switch-a1 | host2 | 32.843 | 52.843 | 114 | 411 |
| switch-a1 | inter-pair | 32.843 | 52.843 | 102 | 108 |
| switch-a1 | mgmt | 32.843 | 52.843 | 1379 | 1099 |
| switch-a2 | ether1 | 32.843 | 52.843 | 1398 | 1122 |
| switch-a2 | ether2 | 32.843 | 52.843 | 47 | 361 |
| switch-a2 | ether3 | 32.843 | 52.843 | 524 | 521 |
| switch-a2 | ether4 | 32.843 | 52.843 | 521 | 212 |
| switch-a2 | host2 | 32.843 | 52.843 | 502 | 213 |
| switch-a2 | inter-pair | 32.843 | 52.843 | 506 | 502 |
| switch-a2 | mgmt | 32.843 | 52.843 | 1396 | 1120 |
| switch-b1 | ether1 | 32.843 | 52.843 | 1386 | 1103 |
| switch-b1 | ether2 | 32.843 | 52.843 | 339 | 49 |
| switch-b1 | ether3 | 32.843 | 52.843 | 108 | 102 |
| switch-b1 | ether4 | 32.843 | 52.843 | 114 | 413 |
| switch-b1 | host1 | 32.843 | 52.843 | 114 | 413 |
| switch-b1 | inter-pair | 32.843 | 52.843 | 108 | 102 |
| switch-b1 | mgmt | 32.843 | 52.843 | 1385 | 1102 |
| switch-b2 | ether1 | 32.844 | 52.844 | 1389 | 1120 |
| switch-b2 | ether2 | 32.844 | 52.844 | 47 | 337 |
| switch-b2 | ether3 | 32.844 | 52.844 | 491 | 495 |
| switch-b2 | ether4 | 32.844 | 52.844 | 495 | 202 |
| switch-b2 | host1 | 32.844 | 52.844 | 495 | 202 |
| switch-b2 | inter-pair | 32.844 | 52.844 | 491 | 495 |
| switch-b2 | mgmt | 32.844 | 52.844 | 1389 | 1120 |

**Inter-pair bond recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 52.843 | 56.843 | 34 | 31 |
| switch-a1 | ether2 | 52.843 | 56.843 | 11 | 14 |
| switch-a1 | ether3 | 52.843 | 56.843 | 81 | 82 |
| switch-a1 | ether4 | 52.843 | 56.843 | 82 | 80 |
| switch-a1 | host2 | 52.843 | 56.843 | 82 | 80 |
| switch-a1 | inter-pair | 52.843 | 56.843 | 81 | 82 |
| switch-a1 | mgmt | 52.843 | 56.843 | 33 | 30 |
| switch-a2 | ether1 | 52.843 | 56.843 | 37 | 33 |
| switch-a2 | ether2 | 52.843 | 56.843 | 16 | 13 |
| switch-a2 | ether3 | 52.843 | 56.843 | 53 | 58 |
| switch-a2 | ether4 | 52.843 | 56.843 | 57 | 52 |
| switch-a2 | host2 | 52.843 | 56.843 | 46 | 41 |
| switch-a2 | inter-pair | 52.843 | 56.843 | 42 | 47 |
| switch-a2 | mgmt | 52.843 | 56.843 | 28 | 26 |
| switch-b1 | ether1 | 52.843 | 56.843 | 32 | 25 |
| switch-b1 | ether2 | 52.843 | 56.843 | 11 | 14 |
| switch-b1 | ether3 | 52.843 | 56.843 | 82 | 81 |
| switch-b1 | ether4 | 52.843 | 56.843 | 81 | 81 |
| switch-b1 | host1 | 52.843 | 56.843 | 81 | 81 |
| switch-b1 | inter-pair | 52.843 | 56.843 | 82 | 81 |
| switch-b1 | mgmt | 52.843 | 56.843 | 32 | 25 |
| switch-b2 | ether1 | 52.844 | 56.844 | 37 | 36 |
| switch-b2 | ether2 | 52.844 | 56.844 | 16 | 13 |
| switch-b2 | ether3 | 52.844 | 56.844 | 58 | 53 |
| switch-b2 | ether4 | 52.844 | 56.844 | 58 | 52 |
| switch-b2 | host1 | 52.844 | 56.844 | 58 | 52 |
| switch-b2 | inter-pair | 52.844 | 56.844 | 58 | 53 |
| switch-b2 | lo | 52.844 | 56.844 | 1 | 1 |
| switch-b2 | mgmt | 52.844 | 56.844 | 39 | 38 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.589614 to 58.8907 s | must\_not ether3 link down | pass | not logged |
| Whole test | switch-b1 -0.534754 to 58.9824 s | must\_not ether3 link down | pass | not logged |
| Whole test | switch-a1 -0.589614 to 58.8907 s, switch-a2 -0.560541 to 58.9325 s, switch-b1 -0.534754 to 58.9824 s, switch-b2 -0.498998 to 59.0263 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.479 | test | inter-pair-member-two-way-loss started in lab two-pair-strict-min-links-1 |
| -0.629 | state | lab state before the test, try 1: pass |
| -0.590 | switch-a1 log | script,info networka inter-pair-member-two-way-loss start |
| -0.561 | switch-a2 log | script,info networka inter-pair-member-two-way-loss start |
| -0.535 | switch-b1 log | script,info networka inter-pair-member-two-way-loss start |
| -0.499 | switch-b2 log | script,info networka inter-pair-member-two-way-loss start |
| -0.498 | switch log | marker 'networka inter-pair-member-two-way-loss start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.158 | state | check before the steps: pass |
| -0.158 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.158 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.158 | state | All four switches run with spanning tree off. pass |
| -0.158 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.158 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.158 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.158 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.158 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.158 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.158 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.157 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.157 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.156 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.116 | capture | started at host1:bond0 |
| -0.116 | capture | started at host1:eth1 |
| -0.116 | capture | started at host1:eth2 |
| -0.116 | capture | started at host1:via-secondaries |
| -0.116 | capture | started at host2:bond0 |
| -0.115 | capture | started at host2:eth1 |
| -0.115 | capture | started at host2:eth2 |
| -0.115 | capture | started at switch-a1:eth2 |
| -0.065 | capture | started at switch-a1:eth1 |
| -0.064 | capture | started at switch-a2:eth1 |
| -0.064 | capture | started at switch-a2:eth2 |
| -0.064 | capture | started at switch-b1:eth1 |
| -0.064 | capture | started at switch-b1:eth2 |
| -0.064 | capture | started at switch-b2:eth1 |
| -0.064 | capture | started at switch-b2:eth2 |
| -0.010 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.006 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.013 | quiet window | clean |
| 4.014 | step | Baseline |
| 8.058 | state | Baseline pass |
| 8.059 | step | Inter-pair member loses frames in both directions |
| 8.103 | fault | applying the rule for switch-a1:eth2 on switch-a1:eth2, switch-b1:eth2 |
| 8.121 | fault | read back the rule for switch-a1:eth2 |
| 8.200 | host1-to-host2 | 29 pings lost at one ping every 100 ms, traffic stopped for 2.915 to 3.12 s, request absent at destination; lost requests seen at host1:eth1 29 of 29, host1:eth2 0 of 29, host2:eth1 0 of 29, host2:eth2 0 of 29, switch-a1:eth2 0 of 29, switch-a2:eth2 0 of 29, switch-b1:eth2 0 of 29, switch-b2:eth2 0 of 29 |
| 8.212 | host2-to-host1 | 29 pings lost at one ping every 100 ms, traffic stopped for 2.912 to 3.121 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 0 of 29, host1:eth2 1 of 29, host2:eth1 29 of 29, host2:eth2 0 of 29, switch-a1:eth2 0 of 29, switch-a2:eth2 1 of 29, switch-b1:eth2 0 of 29, switch-b2:eth2 1 of 29; lost replies seen at host1:eth1 1 of 29, host1:eth2 0 of 29, host2:eth1 0 of 29, host2:eth2 0 of 29, switch-a1:eth2 0 of 29, switch-a2:eth2 0 of 29, switch-b1:eth2 0 of 29, switch-b2:eth2 0 of 29 |
| 11.107 | switch-a1 log | interface,info inter-pair link down |
| 11.141 | switch-b1 log | interface,info inter-pair link down |
| 33.216 | state | Inter-pair member loses frames in both directions pass |
| 33.216 | step | Inter-pair impairment cleared |
| 33.240 | fault | removed the rule for switch-a1:eth2, 77 packets dropped |
| 33.590 | recovery | full lab state after clearing the rule is fail |
| 34.151 | recovery | full lab state after clearing the rule is fail |
| 34.691 | recovery | full lab state after clearing the rule is fail |
| 35.242 | recovery | full lab state after clearing the rule is fail |
| 35.772 | recovery | full lab state after clearing the rule is fail |
| 36.334 | recovery | full lab state after clearing the rule is fail |
| 36.878 | recovery | full lab state after clearing the rule is fail |
| 37.430 | recovery | full lab state after clearing the rule is fail |
| 37.978 | recovery | full lab state after clearing the rule is fail |
| 38.512 | recovery | full lab state after clearing the rule is fail |
| 39.069 | recovery | full lab state after clearing the rule is fail |
| 39.609 | recovery | full lab state after clearing the rule is fail |
| 40.168 | recovery | full lab state after clearing the rule is fail |
| 40.718 | recovery | full lab state after clearing the rule is fail |
| 41.258 | recovery | full lab state after clearing the rule is fail |
| 41.809 | recovery | full lab state after clearing the rule is fail |
| 42.359 | recovery | full lab state after clearing the rule is fail |
| 42.902 | recovery | full lab state after clearing the rule is fail |
| 43.455 | recovery | full lab state after clearing the rule is fail |
| 44.010 | recovery | full lab state after clearing the rule is fail |
| 44.570 | recovery | full lab state after clearing the rule is fail |
| 45.126 | recovery | full lab state after clearing the rule is fail |
| 45.673 | recovery | full lab state after clearing the rule is fail |
| 46.203 | recovery | full lab state after clearing the rule is fail |
| 46.742 | recovery | full lab state after clearing the rule is fail |
| 47.280 | recovery | full lab state after clearing the rule is fail |
| 47.552 | switch-b1 log | interface,info inter-pair link up |
| 47.572 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.209 to 0.416 s, request absent at destination; lost requests seen at host1:eth1 3 of 3, host1:eth2 0 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch-a1:eth2 3 of 3, switch-a2:eth2 0 of 3, switch-b1:eth2 3 of 3, switch-b2:eth2 0 of 3 |
| 47.617 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.211 to 0.416 s, reply absent at source; lost requests seen at host1:eth1 0 of 3, host1:eth2 3 of 3, host2:eth1 3 of 3, host2:eth2 0 of 3, switch-a1:eth2 0 of 3, switch-a2:eth2 3 of 3, switch-b1:eth2 0 of 3, switch-b2:eth2 3 of 3; lost replies seen at host1:eth1 3 of 3, host1:eth2 0 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch-a1:eth2 3 of 3, switch-a2:eth2 0 of 3, switch-b1:eth2 3 of 3, switch-b2:eth2 0 of 3 |
| 47.829 | recovery | full lab state after clearing the rule is fail |
| 47.847 | switch-a1 log | interface,info inter-pair link up |
| 48.390 | recovery | full lab state after clearing the rule is pass |
| 53.390 | step | Inter-pair bond recovery |
| 57.391 | state | MLAG-state sampling stopped |
| 57.391 | steps | last step ended |
| 58.340 | state | check after the steps: pass |
| 58.340 | state | All four switches run RouterOS 7.26rc4. pass |
| 58.340 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 58.340 | state | All four switches run with spanning tree off. pass |
| 58.340 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 58.340 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 58.340 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 58.340 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 58.340 | state | Both cables of every host are eligible in its LACP bond. pass |
| 58.341 | streams | measurement ended; captures wait for final replies |
| 58.855 | stopped | captures and streams stopped |
| 58.891 | switch-a1 log | script,info networka inter-pair-member-two-way-loss end |
| 58.933 | switch-a2 log | script,info networka inter-pair-member-two-way-loss end |
| 58.982 | switch-b1 log | script,info networka inter-pair-member-two-way-loss end |
| 59.026 | switch-b2 log | script,info networka inter-pair-member-two-way-loss end |
| 59.027 | switch log | marker 'networka inter-pair-member-two-way-loss end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
