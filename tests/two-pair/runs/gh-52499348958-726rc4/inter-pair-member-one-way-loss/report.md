# FAIL — inter-pair-member-one-way-loss

Drop every frame that switch-a1 sends to switch-b1 on their inter-pair bond member while carrier stays up. Measure failover to the surviving member and any outage when the impaired member returns.

- Step Inter-pair member loses frames from switch-a1 to switch-b1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair member loses frames from switch-a1 to switch-b1 | host1:bond0 → host2:bond0 | 4 s | 242 at one ping every 100 ms | 25.064 to 25.271 s | fail |
| Inter-pair member loses frames from switch-a1 to switch-b1 | host2:bond0 → host1:bond0 | 4 s | 241 at one ping every 100 ms | 24.96 to 25.169 s | fail |
| Inter-pair member loses frames from switch-a1 to switch-b1 | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair impairment cleared | host1:bond0 → host2:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair impairment cleared | host2:bond0 → host1:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair impairment cleared | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair bond recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair bond recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair bond recovery | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Baseline state** · pass
- The inter-pair bond member between switch-a1 and switch-b1 has carrier at both ends. · pass

**Inter-pair member loses frames from switch-a1 to switch-b1 state** · pass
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
- host2-to-host1 requests at host1:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at switch-b1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 requests at switch-a1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 requests at host2:eth1 · 39 of 39 delivered pings.
- host2-to-host1 replies at host1:eth1 · 39 of 39 delivered pings.
- host2-to-host1 replies at switch-b1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 replies at switch-a1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 replies at host2:eth1 · 39 of 39 delivered pings.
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
- switch-a1:eth1 · 280 frames (140 from 52:54:00:91:75:01, 140 from 52:54:00:b8:69:01), most in 10 s: 56, from 7.76345 s (Baseline), most in 1 s: 12 · pass.
- switch-a2:eth1 · 280 frames (140 from 52:54:00:91:75:01, 140 from 52:54:00:b8:69:01), most in 10 s: 56, from 7.76344 s (Baseline), most in 1 s: 12 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 278 frames (139 from 52:54:00:39:31:01, 139 from 52:54:00:44:eb:01), most in 10 s: 52, from 10.0551 s (Inter-pair member loses frames from switch-a1 to switch-b1), most in 1 s: 10 · pass.
- switch-b2:eth1 · 278 frames (139 from 52:54:00:39:31:01, 139 from 52:54:00:44:eb:01), most in 10 s: 52, from 10.0551 s (Inter-pair member loses frames from switch-a1 to switch-b1), most in 1 s: 10 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 57 samples, 0 unreachable, longest interval 1.00026 s.
- switch-a2 · 57 samples, 0 unreachable, longest interval 1.00126 s.
- switch-b1 · 57 samples, 0 unreachable, longest interval 1.00331 s.
- switch-b2 · 57 samples, 0 unreachable, longest interval 1.00104 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.236 | 3.764 | 57 | 53 |
| switch-a1 | ether2 | -0.236 | 3.764 | 12 | 12 |
| switch-a1 | ether3 | -0.236 | 3.764 | 58 | 58 |
| switch-a1 | ether4 | -0.236 | 3.764 | 59 | 58 |
| switch-a1 | host2 | -0.236 | 3.764 | 59 | 58 |
| switch-a1 | inter-pair | -0.236 | 3.764 | 58 | 58 |
| switch-a1 | mgmt | -0.236 | 3.764 | 57 | 52 |
| switch-a2 | ether1 | -0.236 | 3.764 | 162 | 117 |
| switch-a2 | ether2 | -0.236 | 3.764 | 13 | 13 |
| switch-a2 | ether3 | -0.236 | 3.764 | 42 | 42 |
| switch-a2 | ether4 | -0.236 | 3.764 | 41 | 42 |
| switch-a2 | host2 | -0.236 | 3.764 | 41 | 42 |
| switch-a2 | inter-pair | -0.236 | 3.764 | 42 | 42 |
| switch-a2 | mgmt | -0.236 | 3.764 | 162 | 116 |
| switch-b1 | ether1 | -0.235 | 3.765 | 60 | 54 |
| switch-b1 | ether2 | -0.235 | 3.765 | 35 | 36 |
| switch-b1 | ether3 | -0.235 | 3.765 | 80 | 80 |
| switch-b1 | ether4 | -0.235 | 3.765 | 84 | 77 |
| switch-b1 | host1 | -0.235 | 3.765 | 84 | 77 |
| switch-b1 | inter-pair | -0.235 | 3.765 | 80 | 80 |
| switch-b1 | lo | -0.235 | 3.765 | 1 | 1 |
| switch-b1 | mgmt | -0.235 | 3.765 | 62 | 55 |
| switch-b2 | ether1 | -0.235 | 3.765 | 59 | 51 |
| switch-b2 | ether2 | -0.235 | 3.765 | 36 | 35 |
| switch-b2 | ether3 | -0.235 | 3.765 | 48 | 49 |
| switch-b2 | ether4 | -0.235 | 3.765 | 53 | 45 |
| switch-b2 | host1 | -0.235 | 3.765 | 53 | 45 |
| switch-b2 | inter-pair | -0.235 | 3.765 | 48 | 49 |
| switch-b2 | lo | -0.235 | 3.765 | 1 | 1 |
| switch-b2 | mgmt | -0.235 | 3.765 | 61 | 52 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.764 | 7.764 | 33 | 29 |
| switch-a1 | ether2 | 3.764 | 7.764 | 8 | 8 |
| switch-a1 | ether3 | 3.764 | 7.764 | 82 | 82 |
| switch-a1 | ether4 | 3.764 | 7.764 | 81 | 82 |
| switch-a1 | host2 | 3.764 | 7.764 | 81 | 82 |
| switch-a1 | inter-pair | 3.764 | 7.764 | 82 | 82 |
| switch-a1 | mgmt | 3.764 | 7.764 | 32 | 28 |
| switch-a2 | ether1 | 3.764 | 7.764 | 32 | 28 |
| switch-a2 | ether2 | 3.764 | 7.764 | 11 | 11 |
| switch-a2 | ether3 | 3.764 | 7.764 | 42 | 42 |
| switch-a2 | ether4 | 3.764 | 7.764 | 42 | 42 |
| switch-a2 | host2 | 3.764 | 7.764 | 42 | 42 |
| switch-a2 | inter-pair | 3.764 | 7.764 | 42 | 42 |
| switch-a2 | mgmt | 3.764 | 7.764 | 31 | 27 |
| switch-b1 | ether1 | 3.765 | 7.765 | 32 | 28 |
| switch-b1 | ether2 | 3.765 | 7.765 | 10 | 10 |
| switch-b1 | ether3 | 3.765 | 7.765 | 79 | 79 |
| switch-b1 | ether4 | 3.765 | 7.765 | 80 | 80 |
| switch-b1 | host1 | 3.765 | 7.765 | 80 | 80 |
| switch-b1 | inter-pair | 3.765 | 7.765 | 79 | 79 |
| switch-b1 | mgmt | 3.765 | 7.765 | 31 | 27 |
| switch-b2 | ether1 | 3.765 | 7.765 | 32 | 30 |
| switch-b2 | ether2 | 3.765 | 7.765 | 10 | 10 |
| switch-b2 | ether3 | 3.765 | 7.765 | 42 | 43 |
| switch-b2 | ether4 | 3.765 | 7.765 | 43 | 43 |
| switch-b2 | host1 | 3.765 | 7.765 | 43 | 43 |
| switch-b2 | inter-pair | 3.765 | 7.765 | 42 | 43 |
| switch-b2 | mgmt | 3.765 | 7.765 | 31 | 29 |

**Inter-pair member loses frames from switch-a1 to switch-b1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.764 | 32.764 | 199 | 172 |
| switch-a1 | ether2 | 7.764 | 32.764 | 69 | 67 |
| switch-a1 | ether3 | 7.764 | 32.764 | 342 | 234 |
| switch-a1 | ether4 | 7.764 | 32.764 | 191 | 411 |
| switch-a1 | host2 | 7.764 | 32.764 | 191 | 411 |
| switch-a1 | inter-pair | 7.764 | 32.764 | 342 | 234 |
| switch-a1 | lo | 7.764 | 32.764 | 1 | 1 |
| switch-a1 | mgmt | 7.764 | 32.764 | 201 | 174 |
| switch-a2 | ether1 | 7.764 | 32.764 | 205 | 167 |
| switch-a2 | ether2 | 7.764 | 32.764 | 67 | 69 |
| switch-a2 | ether3 | 7.764 | 32.764 | 269 | 267 |
| switch-a2 | ether4 | 7.764 | 32.764 | 272 | 265 |
| switch-a2 | host2 | 7.764 | 32.764 | 272 | 265 |
| switch-a2 | inter-pair | 7.764 | 32.764 | 269 | 267 |
| switch-a2 | lo | 7.764 | 32.764 | 1 | 1 |
| switch-a2 | mgmt | 7.764 | 32.764 | 207 | 169 |
| switch-b1 | ether1 | 7.765 | 32.765 | 203 | 183 |
| switch-b1 | ether2 | 7.765 | 32.765 | 66 | 68 |
| switch-b1 | ether3 | 7.765 | 32.765 | 231 | 18 |
| switch-b1 | ether4 | 7.765 | 32.765 | 44 | 276 |
| switch-b1 | host1 | 7.765 | 32.765 | 44 | 276 |
| switch-b1 | inter-pair | 7.765 | 32.765 | 231 | 18 |
| switch-b1 | lo | 7.765 | 32.765 | 1 | 1 |
| switch-b1 | mgmt | 7.765 | 32.765 | 205 | 185 |
| switch-b2 | ether1 | 7.765 | 32.765 | 204 | 177 |
| switch-b2 | ether2 | 7.765 | 32.765 | 68 | 66 |
| switch-b2 | ether3 | 7.765 | 32.765 | 267 | 267 |
| switch-b2 | ether4 | 7.765 | 32.765 | 271 | 264 |
| switch-b2 | host1 | 7.765 | 32.765 | 271 | 264 |
| switch-b2 | inter-pair | 7.765 | 32.765 | 267 | 267 |
| switch-b2 | lo | 7.765 | 32.765 | 1 | 1 |
| switch-b2 | mgmt | 7.765 | 32.765 | 206 | 179 |

**Inter-pair impairment cleared**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 32.764 | 51.764 | 957 | 776 |
| switch-a1 | ether2 | 32.764 | 51.764 | 46 | 46 |
| switch-a1 | ether3 | 32.764 | 51.764 | 371 | 357 |
| switch-a1 | ether4 | 32.764 | 51.764 | 369 | 384 |
| switch-a1 | host2 | 32.764 | 51.764 | 369 | 384 |
| switch-a1 | inter-pair | 32.764 | 51.764 | 371 | 357 |
| switch-a1 | mgmt | 32.764 | 51.764 | 957 | 775 |
| switch-a2 | ether1 | 32.764 | 51.764 | 933 | 772 |
| switch-a2 | ether2 | 32.764 | 51.764 | 43 | 43 |
| switch-a2 | ether3 | 32.764 | 51.764 | 199 | 200 |
| switch-a2 | ether4 | 32.764 | 51.764 | 199 | 200 |
| switch-a2 | host2 | 32.764 | 51.764 | 199 | 200 |
| switch-a2 | inter-pair | 32.764 | 51.764 | 199 | 200 |
| switch-a2 | mgmt | 32.764 | 51.764 | 933 | 771 |
| switch-b1 | ether1 | 32.765 | 51.765 | 950 | 770 |
| switch-b1 | ether2 | 32.765 | 51.765 | 46 | 46 |
| switch-b1 | ether3 | 32.765 | 51.765 | 361 | 352 |
| switch-b1 | ether4 | 32.765 | 51.765 | 365 | 374 |
| switch-b1 | host1 | 32.765 | 51.765 | 365 | 374 |
| switch-b1 | inter-pair | 32.765 | 51.765 | 361 | 352 |
| switch-b1 | mgmt | 32.765 | 51.765 | 950 | 769 |
| switch-b2 | ether1 | 32.765 | 51.765 | 939 | 776 |
| switch-b2 | ether2 | 32.765 | 51.765 | 46 | 46 |
| switch-b2 | ether3 | 32.765 | 51.765 | 201 | 200 |
| switch-b2 | ether4 | 32.765 | 51.765 | 201 | 201 |
| switch-b2 | host1 | 32.765 | 51.765 | 201 | 201 |
| switch-b2 | inter-pair | 32.765 | 51.765 | 201 | 200 |
| switch-b2 | mgmt | 32.765 | 51.765 | 939 | 775 |

**Inter-pair bond recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 51.764 | 55.764 | 30 | 28 |
| switch-a1 | ether2 | 51.764 | 55.764 | 14 | 14 |
| switch-a1 | ether3 | 51.764 | 55.764 | 83 | 79 |
| switch-a1 | ether4 | 51.764 | 55.764 | 85 | 80 |
| switch-a1 | host2 | 51.764 | 55.764 | 85 | 80 |
| switch-a1 | inter-pair | 51.764 | 55.764 | 83 | 79 |
| switch-a1 | lo | 51.764 | 55.764 | 1 | 1 |
| switch-a1 | mgmt | 51.764 | 55.764 | 32 | 30 |
| switch-a2 | ether1 | 51.764 | 55.764 | 30 | 28 |
| switch-a2 | ether2 | 51.764 | 55.764 | 17 | 14 |
| switch-a2 | ether3 | 51.764 | 55.764 | 48 | 46 |
| switch-a2 | ether4 | 51.764 | 55.764 | 51 | 43 |
| switch-a2 | host2 | 51.764 | 55.764 | 51 | 43 |
| switch-a2 | inter-pair | 51.764 | 55.764 | 48 | 46 |
| switch-a2 | lo | 51.764 | 55.764 | 1 | 1 |
| switch-a2 | mgmt | 51.764 | 55.764 | 33 | 30 |
| switch-b1 | ether1 | 51.765 | 55.765 | 30 | 28 |
| switch-b1 | ether2 | 51.765 | 55.765 | 13 | 14 |
| switch-b1 | ether3 | 51.765 | 55.765 | 81 | 85 |
| switch-b1 | ether4 | 51.765 | 55.765 | 83 | 81 |
| switch-b1 | host1 | 51.765 | 55.765 | 83 | 81 |
| switch-b1 | inter-pair | 51.765 | 55.765 | 81 | 85 |
| switch-b1 | mgmt | 51.765 | 55.765 | 30 | 28 |
| switch-b2 | ether1 | 51.765 | 55.765 | 32 | 28 |
| switch-b2 | ether2 | 51.765 | 55.765 | 14 | 13 |
| switch-b2 | ether3 | 51.765 | 55.765 | 41 | 47 |
| switch-b2 | ether4 | 51.765 | 55.765 | 45 | 42 |
| switch-b2 | host1 | 51.765 | 55.765 | 45 | 42 |
| switch-b2 | inter-pair | 51.765 | 55.765 | 41 | 47 |
| switch-b2 | mgmt | 51.765 | 55.765 | 32 | 28 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.622777 to 57.9764 s | must\_not ether3 link down | pass | not logged |
| Whole test | switch-b1 -0.551288 to 58.0276 s | must\_not ether3 link down | pass | not logged |
| Whole test | switch-a1 -0.622777 to 57.9764 s, switch-a2 -0.596252 to 58.0052 s, switch-b1 -0.551288 to 58.0276 s, switch-b2 -0.507171 to 58.054 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -36.254 | test | inter-pair-member-one-way-loss started in lab two-pair |
| -0.663 | state | lab state before the test, try 1: pass |
| -0.623 | switch-a1 log | script,info networka inter-pair-member-one-way-loss start |
| -0.596 | switch-a2 log | script,info networka inter-pair-member-one-way-loss start |
| -0.551 | switch-b1 log | script,info networka inter-pair-member-one-way-loss start |
| -0.507 | switch-b2 log | script,info networka inter-pair-member-one-way-loss start |
| -0.506 | switch log | marker 'networka inter-pair-member-one-way-loss start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.237 | state | check before the steps: pass |
| -0.237 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.237 | state | All four switches run with spanning tree off. pass |
| -0.237 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.237 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.237 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.237 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.236 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.236 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.235 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.235 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.064 | capture | started at host1:bond0 |
| -0.064 | capture | started at host1:eth1 |
| -0.064 | capture | started at host1:eth2 |
| -0.064 | capture | started at host1:via-secondaries |
| -0.064 | capture | started at host2:bond0 |
| -0.064 | capture | started at host2:eth1 |
| -0.064 | capture | started at host2:eth2 |
| -0.064 | capture | started at switch-a1:eth1 |
| -0.064 | capture | started at switch-a1:eth2 |
| -0.064 | capture | started at switch-a2:eth1 |
| -0.064 | capture | started at switch-a2:eth2 |
| -0.064 | capture | started at switch-b1:eth1 |
| -0.064 | capture | started at switch-b1:eth2 |
| -0.063 | capture | started at switch-b2:eth1 |
| -0.063 | capture | started at switch-b2:eth2 |
| -0.009 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.006 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.010 | quiet window | clean |
| 4.010 | step | Baseline |
| 8.055 | state | Baseline pass |
| 8.055 | step | Inter-pair member loses frames from switch-a1 to switch-b1 |
| 8.092 | fault | applying the rule for switch-a1:eth2 on switch-a1:eth2 |
| 8.103 | fault | read back the rule for switch-a1:eth2 |
| 8.108 | host1-to-host2 | 242 pings lost at one ping every 100 ms, traffic stopped for 25.064 to 25.271 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 242 of 242, host1:eth2 0 of 242, host2:eth1 148 of 242, host2:eth2 0 of 242, switch-a1:eth2 210 of 242, switch-a2:eth2 0 of 242, switch-b1:eth2 210 of 242, switch-b2:eth2 0 of 242; lost replies seen at host1:eth1 0 of 242, host1:eth2 0 of 242, host2:eth1 148 of 242, host2:eth2 0 of 242, switch-a1:eth2 0 of 242, switch-a2:eth2 0 of 242, switch-b1:eth2 0 of 242, switch-b2:eth2 0 of 242 |
| 8.196 | host2-to-host1 | 241 pings lost at one ping every 100 ms, traffic stopped for 24.96 to 25.169 s, request absent at destination; lost requests seen at host1:eth1 0 of 241, host1:eth2 0 of 241, host2:eth1 241 of 241, host2:eth2 0 of 241, switch-a1:eth2 0 of 241, switch-a2:eth2 0 of 241, switch-b1:eth2 0 of 241, switch-b2:eth2 0 of 241 |
| 33.198 | state | Inter-pair member loses frames from switch-a1 to switch-b1 pass |
| 33.198 | step | Inter-pair impairment cleared |
| 33.210 | fault | removed the rule for switch-a1:eth2, 344 packets dropped |
| 33.492 | recovery | full lab state after clearing the rule is fail |
| 33.947 | recovery | full lab state after clearing the rule is fail |
| 34.391 | recovery | full lab state after clearing the rule is fail |
| 34.848 | recovery | full lab state after clearing the rule is fail |
| 35.304 | recovery | full lab state after clearing the rule is fail |
| 35.751 | recovery | full lab state after clearing the rule is fail |
| 36.208 | recovery | full lab state after clearing the rule is fail |
| 36.654 | recovery | full lab state after clearing the rule is fail |
| 37.111 | recovery | full lab state after clearing the rule is fail |
| 37.557 | recovery | full lab state after clearing the rule is fail |
| 38.012 | recovery | full lab state after clearing the rule is fail |
| 38.467 | recovery | full lab state after clearing the rule is fail |
| 38.923 | recovery | full lab state after clearing the rule is fail |
| 39.374 | recovery | full lab state after clearing the rule is fail |
| 39.833 | recovery | full lab state after clearing the rule is fail |
| 40.289 | recovery | full lab state after clearing the rule is fail |
| 40.746 | recovery | full lab state after clearing the rule is fail |
| 41.200 | recovery | full lab state after clearing the rule is fail |
| 41.666 | recovery | full lab state after clearing the rule is fail |
| 42.118 | recovery | full lab state after clearing the rule is fail |
| 42.573 | recovery | full lab state after clearing the rule is fail |
| 43.027 | recovery | full lab state after clearing the rule is fail |
| 43.475 | recovery | full lab state after clearing the rule is fail |
| 43.932 | recovery | full lab state after clearing the rule is fail |
| 44.389 | recovery | full lab state after clearing the rule is fail |
| 44.849 | recovery | full lab state after clearing the rule is fail |
| 45.305 | recovery | full lab state after clearing the rule is fail |
| 45.761 | recovery | full lab state after clearing the rule is fail |
| 46.218 | recovery | full lab state after clearing the rule is fail |
| 46.665 | recovery | full lab state after clearing the rule is fail |
| 47.113 | recovery | full lab state after clearing the rule is fail |
| 47.561 | recovery | full lab state after clearing the rule is pass |
| 52.561 | step | Inter-pair bond recovery |
| 56.562 | state | MLAG-state sampling stopped |
| 56.562 | steps | last step ended |
| 57.443 | state | check after the steps: pass |
| 57.443 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 57.443 | state | All four switches run with spanning tree off. pass |
| 57.443 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 57.443 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 57.443 | state | Both cables of every host are eligible in its LACP bond. pass |
| 57.443 | streams | measurement ended; captures wait for final replies |
| 57.956 | stopped | captures and streams stopped |
| 57.976 | switch-a1 log | script,info networka inter-pair-member-one-way-loss end |
| 58.005 | switch-a2 log | script,info networka inter-pair-member-one-way-loss end |
| 58.028 | switch-b1 log | script,info networka inter-pair-member-one-way-loss end |
| 58.054 | switch-b2 log | script,info networka inter-pair-member-one-way-loss end |
| 58.057 | switch log | marker 'networka inter-pair-member-one-way-loss end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
