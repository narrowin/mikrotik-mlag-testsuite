# PASS — inter-pair-member-two-way-loss

Drop every frame in both directions on the inter-pair bond member between switch-a1 and switch-b1 while carrier stays up. Measure failover to the surviving member and any outage when the impaired member returns.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair member loses frames in both directions | host1:bond0 → host2:bond0 | 4 s | 27 at one ping every 100 ms | 2.70404 to 2.91103 s | pass |
| Inter-pair member loses frames in both directions | host2:bond0 → host1:bond0 | 4 s | 27 at one ping every 100 ms | 2.7042 to 2.91101 s | pass |
| Inter-pair member loses frames in both directions | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair impairment cleared | host1:bond0 → host2:bond0 | 4 s | 1 at one ping every 100 ms | 0 to 0.211909 s | pass |
| Inter-pair impairment cleared | host2:bond0 → host1:bond0 | 4 s | 1 at one ping every 100 ms | 0 to 0.21174 s | pass |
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
- host1-to-host2 requests at host1:eth1 · 38 of 38 delivered pings.
- host1-to-host2 requests at switch-b1:eth2 · 38 of 38 delivered pings.
- host1-to-host2 requests at switch-a1:eth2 · 38 of 38 delivered pings.
- host1-to-host2 requests at host2:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at host1:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at switch-b1:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at switch-a1:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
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
- switch-a1:eth1 · 276 frames (138 from 52:54:00:39:cf:01, 138 from 52:54:00:cb:a5:01), most in 10 s: 56, from 21.7195 s (Inter-pair member loses frames in both directions), most in 1 s: 12 · pass.
- switch-a2:eth1 · 276 frames (138 from 52:54:00:39:cf:01, 138 from 52:54:00:cb:a5:01), most in 10 s: 56, from 21.7195 s (Inter-pair member loses frames in both directions), most in 1 s: 12 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 276 frames (138 from 52:54:00:05:fc:01, 138 from 52:54:00:ce:5e:01), most in 10 s: 56, from 42.3594 s (Inter-pair impairment cleared), most in 1 s: 11 · pass.
- switch-b2:eth1 · 276 frames (138 from 52:54:00:05:fc:01, 138 from 52:54:00:ce:5e:01), most in 10 s: 56, from 42.3594 s (Inter-pair impairment cleared), most in 1 s: 11 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 57 samples, 0 unreachable, longest interval 1.00009 s.
- switch-a2 · 57 samples, 0 unreachable, longest interval 1.00058 s.
- switch-b1 · 57 samples, 0 unreachable, longest interval 1.0001 s.
- switch-b2 · 57 samples, 0 unreachable, longest interval 1.0005 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.139 | 3.862 | 169 | 125 |
| switch-a1 | ether2 | -0.139 | 3.862 | 21 | 18 |
| switch-a1 | ether3 | -0.139 | 3.862 | 66 | 62 |
| switch-a1 | ether4 | -0.139 | 3.862 | 68 | 63 |
| switch-a1 | host2 | -0.139 | 3.862 | 68 | 63 |
| switch-a1 | inter-pair | -0.139 | 3.862 | 66 | 62 |
| switch-a1 | lo | -0.139 | 3.862 | 1 | 1 |
| switch-a1 | mgmt | -0.139 | 3.862 | 171 | 125 |
| switch-a2 | ether1 | -0.138 | 3.862 | 178 | 131 |
| switch-a2 | ether2 | -0.138 | 3.862 | 23 | 27 |
| switch-a2 | ether3 | -0.138 | 3.862 | 49 | 47 |
| switch-a2 | ether4 | -0.138 | 3.862 | 52 | 45 |
| switch-a2 | host2 | -0.138 | 3.862 | 52 | 45 |
| switch-a2 | inter-pair | -0.138 | 3.862 | 49 | 47 |
| switch-a2 | lo | -0.138 | 3.862 | 1 | 1 |
| switch-a2 | mgmt | -0.138 | 3.862 | 181 | 131 |
| switch-b1 | ether1 | -0.138 | 3.862 | 154 | 111 |
| switch-b1 | ether2 | -0.138 | 3.862 | 20 | 20 |
| switch-b1 | ether3 | -0.138 | 3.862 | 86 | 85 |
| switch-b1 | ether4 | -0.138 | 3.862 | 89 | 82 |
| switch-b1 | host1 | -0.138 | 3.862 | 89 | 82 |
| switch-b1 | inter-pair | -0.138 | 3.862 | 86 | 85 |
| switch-b1 | lo | -0.138 | 3.862 | 1 | 1 |
| switch-b1 | mgmt | -0.138 | 3.862 | 156 | 113 |
| switch-b2 | ether1 | -0.138 | 3.862 | 168 | 131 |
| switch-b2 | ether2 | -0.138 | 3.862 | 22 | 23 |
| switch-b2 | ether3 | -0.138 | 3.862 | 47 | 48 |
| switch-b2 | ether4 | -0.138 | 3.862 | 52 | 44 |
| switch-b2 | host1 | -0.138 | 3.862 | 52 | 44 |
| switch-b2 | inter-pair | -0.138 | 3.862 | 47 | 48 |
| switch-b2 | lo | -0.138 | 3.862 | 1 | 1 |
| switch-b2 | mgmt | -0.138 | 3.862 | 170 | 131 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.862 | 7.862 | 35 | 27 |
| switch-a1 | ether2 | 3.862 | 7.862 | 16 | 13 |
| switch-a1 | ether3 | 3.862 | 7.862 | 83 | 91 |
| switch-a1 | ether4 | 3.862 | 7.862 | 86 | 83 |
| switch-a1 | host2 | 3.862 | 7.862 | 86 | 83 |
| switch-a1 | inter-pair | 3.862 | 7.862 | 83 | 91 |
| switch-a1 | mgmt | 3.862 | 7.862 | 35 | 26 |
| switch-a2 | ether1 | 3.862 | 7.862 | 37 | 29 |
| switch-a2 | ether2 | 3.862 | 7.862 | 10 | 13 |
| switch-a2 | ether3 | 3.862 | 7.862 | 42 | 42 |
| switch-a2 | ether4 | 3.862 | 7.862 | 41 | 41 |
| switch-a2 | host2 | 3.862 | 7.862 | 41 | 41 |
| switch-a2 | inter-pair | 3.862 | 7.862 | 42 | 42 |
| switch-a2 | mgmt | 3.862 | 7.862 | 36 | 28 |
| switch-b1 | ether1 | 3.862 | 7.862 | 33 | 21 |
| switch-b1 | ether2 | 3.862 | 7.862 | 11 | 8 |
| switch-b1 | ether3 | 3.862 | 7.862 | 85 | 81 |
| switch-b1 | ether4 | 3.862 | 7.862 | 80 | 81 |
| switch-b1 | host1 | 3.862 | 7.862 | 80 | 81 |
| switch-b1 | inter-pair | 3.862 | 7.862 | 85 | 81 |
| switch-b1 | mgmt | 3.862 | 7.862 | 33 | 21 |
| switch-b2 | ether1 | 3.862 | 7.862 | 26 | 17 |
| switch-b2 | ether2 | 3.862 | 7.862 | 6 | 8 |
| switch-b2 | ether3 | 3.862 | 7.862 | 32 | 31 |
| switch-b2 | ether4 | 3.862 | 7.862 | 30 | 32 |
| switch-b2 | host1 | 3.862 | 7.862 | 30 | 32 |
| switch-b2 | inter-pair | 3.862 | 7.862 | 32 | 31 |
| switch-b2 | mgmt | 3.862 | 7.862 | 28 | 17 |

**Inter-pair member loses frames in both directions**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.862 | 32.862 | 192 | 169 |
| switch-a1 | ether2 | 7.862 | 32.862 | 469 | 65 |
| switch-a1 | ether3 | 7.862 | 32.862 | 52 | 24 |
| switch-a1 | ether4 | 7.862 | 32.862 | 46 | 478 |
| switch-a1 | host2 | 7.862 | 32.862 | 46 | 478 |
| switch-a1 | inter-pair | 7.862 | 32.862 | 52 | 24 |
| switch-a1 | mgmt | 7.862 | 32.862 | 192 | 169 |
| switch-a2 | ether1 | 7.862 | 32.862 | 192 | 173 |
| switch-a2 | ether2 | 7.862 | 32.862 | 65 | 492 |
| switch-a2 | ether3 | 7.862 | 32.862 | 696 | 688 |
| switch-a2 | ether4 | 7.862 | 32.862 | 693 | 265 |
| switch-a2 | host2 | 7.862 | 32.862 | 693 | 265 |
| switch-a2 | inter-pair | 7.862 | 32.862 | 696 | 688 |
| switch-a2 | lo | 7.862 | 32.862 | 1 | 1 |
| switch-a2 | mgmt | 7.862 | 32.862 | 195 | 175 |
| switch-b1 | ether1 | 7.862 | 32.862 | 199 | 175 |
| switch-b1 | ether2 | 7.862 | 32.862 | 486 | 65 |
| switch-b1 | ether3 | 7.862 | 32.862 | 42 | 4 |
| switch-b1 | ether4 | 7.862 | 32.862 | 27 | 486 |
| switch-b1 | host1 | 7.862 | 32.862 | 27 | 486 |
| switch-b1 | inter-pair | 7.862 | 32.862 | 42 | 4 |
| switch-b1 | mgmt | 7.862 | 32.862 | 199 | 174 |
| switch-b2 | ether1 | 7.862 | 32.862 | 203 | 177 |
| switch-b2 | ether2 | 7.862 | 32.862 | 63 | 465 |
| switch-b2 | ether3 | 7.862 | 32.862 | 669 | 678 |
| switch-b2 | ether4 | 7.862 | 32.862 | 677 | 264 |
| switch-b2 | host1 | 7.862 | 32.862 | 707 | 275 |
| switch-b2 | inter-pair | 7.862 | 32.862 | 700 | 707 |
| switch-b2 | mgmt | 7.862 | 32.862 | 207 | 180 |

**Inter-pair impairment cleared**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 32.862 | 51.862 | 1243 | 978 |
| switch-a1 | ether2 | 32.862 | 51.862 | 344 | 46 |
| switch-a1 | ether3 | 32.862 | 51.862 | 80 | 73 |
| switch-a1 | ether4 | 32.862 | 51.862 | 91 | 385 |
| switch-a1 | host2 | 32.862 | 51.862 | 91 | 385 |
| switch-a1 | inter-pair | 32.862 | 51.862 | 80 | 73 |
| switch-a1 | lo | 32.862 | 51.862 | 1 | 1 |
| switch-a1 | mgmt | 32.862 | 51.862 | 1245 | 980 |
| switch-a2 | ether1 | 32.862 | 51.862 | 1272 | 986 |
| switch-a2 | ether2 | 32.862 | 51.862 | 48 | 322 |
| switch-a2 | ether3 | 32.862 | 51.862 | 477 | 482 |
| switch-a2 | ether4 | 32.862 | 51.862 | 481 | 201 |
| switch-a2 | host2 | 32.862 | 51.862 | 481 | 201 |
| switch-a2 | inter-pair | 32.862 | 51.862 | 477 | 482 |
| switch-a2 | mgmt | 32.862 | 51.862 | 1271 | 986 |
| switch-b1 | ether1 | 32.862 | 51.862 | 1254 | 977 |
| switch-b1 | ether2 | 32.862 | 51.862 | 326 | 48 |
| switch-b1 | ether3 | 32.862 | 51.862 | 97 | 95 |
| switch-b1 | ether4 | 32.862 | 51.862 | 109 | 381 |
| switch-b1 | host1 | 32.862 | 51.862 | 109 | 381 |
| switch-b1 | inter-pair | 32.862 | 51.862 | 97 | 95 |
| switch-b1 | lo | 32.862 | 51.862 | 1 | 1 |
| switch-b1 | mgmt | 32.862 | 51.862 | 1256 | 979 |
| switch-b2 | ether1 | 32.862 | 51.862 | 1249 | 955 |
| switch-b2 | ether2 | 32.862 | 51.862 | 50 | 348 |
| switch-b2 | ether3 | 32.862 | 51.862 | 501 | 496 |
| switch-b2 | ether4 | 32.862 | 51.862 | 502 | 201 |
| switch-b2 | host1 | 32.862 | 51.862 | 472 | 190 |
| switch-b2 | inter-pair | 32.862 | 51.862 | 470 | 467 |
| switch-b2 | lo | 32.862 | 51.862 | 1 | 1 |
| switch-b2 | mgmt | 32.862 | 51.862 | 1245 | 953 |

**Inter-pair bond recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 51.862 | 55.862 | 32 | 30 |
| switch-a1 | ether2 | 51.862 | 55.862 | 11 | 10 |
| switch-a1 | ether3 | 51.862 | 55.862 | 79 | 81 |
| switch-a1 | ether4 | 51.862 | 55.862 | 80 | 80 |
| switch-a1 | host2 | 51.862 | 55.862 | 80 | 80 |
| switch-a1 | inter-pair | 51.862 | 55.862 | 79 | 81 |
| switch-a1 | mgmt | 51.862 | 55.862 | 31 | 29 |
| switch-a2 | ether1 | 51.862 | 55.862 | 35 | 27 |
| switch-a2 | ether2 | 51.862 | 55.862 | 8 | 9 |
| switch-a2 | ether3 | 51.862 | 55.862 | 42 | 43 |
| switch-a2 | ether4 | 51.862 | 55.862 | 43 | 43 |
| switch-a2 | host2 | 51.862 | 55.862 | 43 | 43 |
| switch-a2 | inter-pair | 51.862 | 55.862 | 42 | 43 |
| switch-a2 | mgmt | 51.862 | 55.862 | 35 | 27 |
| switch-b1 | ether1 | 51.862 | 55.862 | 30 | 23 |
| switch-b1 | ether2 | 51.862 | 55.862 | 11 | 10 |
| switch-b1 | ether3 | 51.862 | 55.862 | 83 | 81 |
| switch-b1 | ether4 | 51.862 | 55.862 | 82 | 83 |
| switch-b1 | host1 | 51.862 | 55.862 | 82 | 83 |
| switch-b1 | inter-pair | 51.862 | 55.862 | 83 | 81 |
| switch-b1 | mgmt | 51.862 | 55.862 | 29 | 22 |
| switch-b2 | ether1 | 51.862 | 55.862 | 35 | 27 |
| switch-b2 | ether2 | 51.862 | 55.862 | 10 | 11 |
| switch-b2 | ether3 | 51.862 | 55.862 | 42 | 41 |
| switch-b2 | ether4 | 51.862 | 55.862 | 41 | 42 |
| switch-b2 | host1 | 51.862 | 55.862 | 41 | 42 |
| switch-b2 | inter-pair | 51.862 | 55.862 | 42 | 41 |
| switch-b2 | mgmt | 51.862 | 55.862 | 35 | 27 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.612839 to 58.1601 s | must\_not ether3 link down | pass | not logged |
| Whole test | switch-b1 -0.530548 to 58.2455 s | must\_not ether3 link down | pass | not logged |
| Whole test | switch-a1 -0.612839 to 58.1601 s, switch-a2 -0.570037 to 58.2 s, switch-b1 -0.530548 to 58.2455 s, switch-b2 -0.494201 to 58.2842 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.369 | test | inter-pair-member-two-way-loss started in lab two-pair-strict-min-links-1 |
| -0.640 | state | lab state before the test, try 1: pass |
| -0.613 | switch-a1 log | script,info networka inter-pair-member-two-way-loss start |
| -0.570 | switch-a2 log | script,info networka inter-pair-member-two-way-loss start |
| -0.531 | switch-b1 log | script,info networka inter-pair-member-two-way-loss start |
| -0.494 | switch-b2 log | script,info networka inter-pair-member-two-way-loss start |
| -0.489 | switch log | marker 'networka inter-pair-member-two-way-loss start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.139 | state | check before the steps: pass |
| -0.139 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.139 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.139 | state | All four switches run with spanning tree off. pass |
| -0.139 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.139 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.139 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.139 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.139 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.139 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.139 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.138 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.138 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.138 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.113 | capture | started at host1:bond0 |
| -0.113 | capture | started at host1:eth1 |
| -0.113 | capture | started at host1:eth2 |
| -0.113 | capture | started at host1:via-secondaries |
| -0.113 | capture | started at host2:bond0 |
| -0.113 | capture | started at host2:eth1 |
| -0.113 | capture | started at host2:eth2 |
| -0.062 | capture | started at switch-a1:eth1 |
| -0.062 | capture | started at switch-a1:eth2 |
| -0.062 | capture | started at switch-a2:eth1 |
| -0.062 | capture | started at switch-a2:eth2 |
| -0.062 | capture | started at switch-b1:eth1 |
| -0.062 | capture | started at switch-b1:eth2 |
| -0.062 | capture | started at switch-b2:eth1 |
| -0.062 | capture | started at switch-b2:eth2 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.005 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.932 | quiet window | clean |
| 3.933 | step | Baseline |
| 7.977 | state | Baseline pass |
| 7.977 | step | Inter-pair member loses frames in both directions |
| 8.022 | fault | applying the rule for switch-a1:eth2 on switch-a1:eth2, switch-b1:eth2 |
| 8.037 | fault | read back the rule for switch-a1:eth2 |
| 8.104 | host1-to-host2 | 27 pings lost at one ping every 100 ms, traffic stopped for 2.704 to 2.911 s, request absent at destination; lost requests seen at host1:eth1 27 of 27, host1:eth2 0 of 27, host2:eth1 0 of 27, host2:eth2 0 of 27, switch-a1:eth2 0 of 27, switch-a2:eth2 0 of 27, switch-b1:eth2 0 of 27, switch-b2:eth2 0 of 27 |
| 8.112 | host2-to-host1 | 27 pings lost at one ping every 100 ms, traffic stopped for 2.704 to 2.911 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 0 of 27, host1:eth2 4 of 27, host2:eth1 27 of 27, host2:eth2 0 of 27, switch-a1:eth2 0 of 27, switch-a2:eth2 4 of 27, switch-b1:eth2 0 of 27, switch-b2:eth2 4 of 27; lost replies seen at host1:eth1 4 of 27, host1:eth2 0 of 27, host2:eth1 0 of 27, host2:eth2 0 of 27, switch-a1:eth2 0 of 27, switch-a2:eth2 0 of 27, switch-b1:eth2 0 of 27, switch-b2:eth2 0 of 27 |
| 10.478 | switch-a1 log | interface,info inter-pair link down |
| 10.898 | switch-b1 log | interface,info inter-pair link down |
| 33.130 | state | Inter-pair member loses frames in both directions pass |
| 33.130 | step | Inter-pair impairment cleared |
| 33.151 | fault | removed the rule for switch-a1:eth2, 76 packets dropped |
| 33.493 | recovery | full lab state after clearing the rule is fail |
| 34.044 | recovery | full lab state after clearing the rule is fail |
| 34.585 | recovery | full lab state after clearing the rule is fail |
| 35.139 | recovery | full lab state after clearing the rule is fail |
| 35.680 | recovery | full lab state after clearing the rule is fail |
| 36.221 | recovery | full lab state after clearing the rule is fail |
| 36.762 | recovery | full lab state after clearing the rule is fail |
| 37.316 | recovery | full lab state after clearing the rule is fail |
| 37.859 | recovery | full lab state after clearing the rule is fail |
| 38.389 | recovery | full lab state after clearing the rule is fail |
| 38.946 | recovery | full lab state after clearing the rule is fail |
| 39.487 | recovery | full lab state after clearing the rule is fail |
| 40.043 | recovery | full lab state after clearing the rule is fail |
| 40.584 | recovery | full lab state after clearing the rule is fail |
| 41.152 | recovery | full lab state after clearing the rule is fail |
| 41.692 | recovery | full lab state after clearing the rule is fail |
| 42.224 | recovery | full lab state after clearing the rule is fail |
| 42.776 | recovery | full lab state after clearing the rule is fail |
| 43.305 | recovery | full lab state after clearing the rule is fail |
| 43.847 | recovery | full lab state after clearing the rule is fail |
| 44.392 | recovery | full lab state after clearing the rule is fail |
| 44.933 | recovery | full lab state after clearing the rule is fail |
| 45.465 | recovery | full lab state after clearing the rule is fail |
| 46.011 | recovery | full lab state after clearing the rule is fail |
| 46.565 | recovery | full lab state after clearing the rule is fail |
| 47.113 | recovery | full lab state after clearing the rule is fail |
| 47.219 | switch-a1 log | interface,info inter-pair link up |
| 47.304 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.212 s, request absent at destination; lost requests seen at host1:eth1 0 of 1, host1:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch-a1:eth2 1 of 1, switch-a2:eth2 0 of 1, switch-b1:eth2 1 of 1, switch-b2:eth2 0 of 1 |
| 47.304 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.212 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1, switch-a1:eth2 0 of 1, switch-a2:eth2 1 of 1, switch-b1:eth2 0 of 1, switch-b2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host1:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch-a1:eth2 1 of 1, switch-a2:eth2 0 of 1, switch-b1:eth2 1 of 1, switch-b2:eth2 0 of 1 |
| 47.309 | switch-b1 log | interface,info inter-pair link up |
| 47.650 | recovery | full lab state after clearing the rule is pass |
| 52.651 | step | Inter-pair bond recovery |
| 56.651 | state | MLAG-state sampling stopped |
| 56.652 | steps | last step ended |
| 57.606 | state | check after the steps: pass |
| 57.606 | state | All four switches run RouterOS 7.26rc4. pass |
| 57.606 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 57.606 | state | All four switches run with spanning tree off. pass |
| 57.606 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 57.606 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 57.606 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 57.606 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 57.606 | state | Both cables of every host are eligible in its LACP bond. pass |
| 57.606 | streams | measurement ended; captures wait for final replies |
| 58.120 | stopped | captures and streams stopped |
| 58.160 | switch-a1 log | script,info networka inter-pair-member-two-way-loss end |
| 58.200 | switch-a2 log | script,info networka inter-pair-member-two-way-loss end |
| 58.246 | switch-b1 log | script,info networka inter-pair-member-two-way-loss end |
| 58.284 | switch-b2 log | script,info networka inter-pair-member-two-way-loss end |
| 58.291 | switch log | marker 'networka inter-pair-member-two-way-loss end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
