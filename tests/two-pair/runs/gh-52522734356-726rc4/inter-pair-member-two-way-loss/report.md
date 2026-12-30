# FAIL — inter-pair-member-two-way-loss

Drop every frame in both directions on the inter-pair bond member between switch-a1 and switch-b1 while carrier stays up. Measure failover to the surviving member and any outage when the impaired member returns.

- Step Inter-pair member loses frames in both directions is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair member loses frames in both directions | host1:bond0 → host2:bond0 | 4 s | 242 at one ping every 100 ms | 25.063 to 25.272 s | fail |
| Inter-pair member loses frames in both directions | host2:bond0 → host1:bond0 | 4 s | 242 at one ping every 100 ms | 25.065 to 25.272 s | fail |
| Inter-pair member loses frames in both directions | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair impairment cleared | host1:bond0 → host2:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair impairment cleared | host2:bond0 → host1:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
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

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 276 frames (138 from 52:54:00:98:9b:01, 138 from 52:54:00:b7:f9:01), most in 10 s: 52, from 6.97977 s (Baseline), most in 1 s: 12 · pass.
- switch-a2:eth1 · 276 frames (138 from 52:54:00:98:9b:01, 138 from 52:54:00:b7:f9:01), most in 10 s: 52, from 6.97977 s (Baseline), most in 1 s: 12 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 280 frames (140 from 52:54:00:b6:65:01, 140 from 52:54:00:c9:2f:01), most in 10 s: 56, from 8.05085 s (Inter-pair member loses frames in both directions), most in 1 s: 12 · pass.
- switch-b2:eth1 · 280 frames (140 from 52:54:00:b6:65:01, 140 from 52:54:00:c9:2f:01), most in 10 s: 56, from 8.05086 s (Inter-pair member loses frames in both directions), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 58 samples, 0 unreachable, longest interval 1.00011 s.
- switch-a2 · 58 samples, 0 unreachable, longest interval 1.00009 s.
- switch-b1 · 58 samples, 0 unreachable, longest interval 1.00028 s.
- switch-b2 · 58 samples, 0 unreachable, longest interval 1.00056 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.146 | 3.854 | 165 | 124 |
| switch-a1 | ether2 | -0.146 | 3.854 | 24 | 22 |
| switch-a1 | ether3 | -0.146 | 3.854 | 87 | 88 |
| switch-a1 | ether4 | -0.146 | 3.854 | 92 | 83 |
| switch-a1 | host2 | -0.146 | 3.854 | 92 | 83 |
| switch-a1 | inter-pair | -0.146 | 3.854 | 87 | 88 |
| switch-a1 | lo | -0.146 | 3.854 | 1 | 1 |
| switch-a1 | mgmt | -0.146 | 3.854 | 167 | 123 |
| switch-a2 | ether1 | -0.147 | 3.853 | 179 | 129 |
| switch-a2 | ether2 | -0.147 | 3.853 | 22 | 24 |
| switch-a2 | ether3 | -0.147 | 3.853 | 48 | 48 |
| switch-a2 | ether4 | -0.147 | 3.853 | 52 | 43 |
| switch-a2 | host2 | -0.147 | 3.853 | 52 | 43 |
| switch-a2 | inter-pair | -0.147 | 3.853 | 48 | 48 |
| switch-a2 | lo | -0.147 | 3.853 | 1 | 1 |
| switch-a2 | mgmt | -0.147 | 3.853 | 181 | 129 |
| switch-b1 | ether1 | -0.146 | 3.854 | 162 | 122 |
| switch-b1 | ether2 | -0.146 | 3.854 | 12 | 16 |
| switch-b1 | ether3 | -0.146 | 3.854 | 61 | 64 |
| switch-b1 | ether4 | -0.146 | 3.854 | 63 | 61 |
| switch-b1 | host1 | -0.146 | 3.854 | 63 | 61 |
| switch-b1 | inter-pair | -0.146 | 3.854 | 61 | 64 |
| switch-b1 | mgmt | -0.146 | 3.854 | 162 | 120 |
| switch-b2 | ether1 | -0.146 | 3.855 | 85 | 66 |
| switch-b2 | ether2 | -0.146 | 3.855 | 17 | 16 |
| switch-b2 | ether3 | -0.146 | 3.855 | 47 | 47 |
| switch-b2 | ether4 | -0.146 | 3.855 | 51 | 43 |
| switch-b2 | host1 | -0.146 | 3.855 | 51 | 43 |
| switch-b2 | inter-pair | -0.146 | 3.855 | 47 | 47 |
| switch-b2 | lo | -0.146 | 3.855 | 1 | 1 |
| switch-b2 | mgmt | -0.146 | 3.855 | 87 | 68 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.854 | 7.854 | 36 | 27 |
| switch-a1 | ether2 | 3.854 | 7.854 | 13 | 10 |
| switch-a1 | ether3 | 3.854 | 7.854 | 80 | 81 |
| switch-a1 | ether4 | 3.854 | 7.854 | 81 | 81 |
| switch-a1 | host2 | 3.854 | 7.854 | 81 | 81 |
| switch-a1 | inter-pair | 3.854 | 7.854 | 80 | 81 |
| switch-a1 | mgmt | 3.854 | 7.854 | 36 | 27 |
| switch-a2 | ether1 | 3.853 | 7.853 | 38 | 31 |
| switch-a2 | ether2 | 3.853 | 7.853 | 10 | 13 |
| switch-a2 | ether3 | 3.853 | 7.853 | 42 | 42 |
| switch-a2 | ether4 | 3.853 | 7.853 | 42 | 43 |
| switch-a2 | host2 | 3.853 | 7.853 | 42 | 43 |
| switch-a2 | inter-pair | 3.853 | 7.853 | 42 | 42 |
| switch-a2 | mgmt | 3.853 | 7.853 | 38 | 31 |
| switch-b1 | ether1 | 3.854 | 7.854 | 32 | 26 |
| switch-b1 | ether2 | 3.854 | 7.854 | 15 | 9 |
| switch-b1 | ether3 | 3.854 | 7.854 | 86 | 82 |
| switch-b1 | ether4 | 3.854 | 7.854 | 88 | 83 |
| switch-b1 | host1 | 3.854 | 7.854 | 88 | 83 |
| switch-b1 | inter-pair | 3.854 | 7.854 | 86 | 82 |
| switch-b1 | lo | 3.854 | 7.854 | 1 | 1 |
| switch-b1 | mgmt | 3.854 | 7.854 | 34 | 28 |
| switch-b2 | ether1 | 3.855 | 7.855 | 37 | 29 |
| switch-b2 | ether2 | 3.855 | 7.855 | 8 | 11 |
| switch-b2 | ether3 | 3.855 | 7.855 | 41 | 41 |
| switch-b2 | ether4 | 3.855 | 7.855 | 42 | 42 |
| switch-b2 | host1 | 3.855 | 7.855 | 42 | 42 |
| switch-b2 | inter-pair | 3.855 | 7.855 | 41 | 41 |
| switch-b2 | mgmt | 3.855 | 7.855 | 37 | 29 |

**Inter-pair member loses frames in both directions**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.854 | 32.854 | 191 | 178 |
| switch-a1 | ether2 | 7.854 | 32.854 | 63 | 66 |
| switch-a1 | ether3 | 7.854 | 32.854 | 222 | 5 |
| switch-a1 | ether4 | 7.854 | 32.854 | 32 | 267 |
| switch-a1 | host2 | 7.854 | 32.854 | 32 | 267 |
| switch-a1 | inter-pair | 7.854 | 32.854 | 222 | 5 |
| switch-a1 | lo | 7.854 | 32.854 | 1 | 1 |
| switch-a1 | mgmt | 7.854 | 32.854 | 193 | 179 |
| switch-a2 | ether1 | 7.853 | 32.853 | 198 | 174 |
| switch-a2 | ether2 | 7.853 | 32.853 | 66 | 63 |
| switch-a2 | ether3 | 7.853 | 32.853 | 268 | 268 |
| switch-a2 | ether4 | 7.853 | 32.853 | 272 | 264 |
| switch-a2 | host2 | 7.853 | 32.853 | 272 | 264 |
| switch-a2 | inter-pair | 7.853 | 32.853 | 268 | 268 |
| switch-a2 | lo | 7.853 | 32.853 | 1 | 1 |
| switch-a2 | mgmt | 7.853 | 32.853 | 200 | 175 |
| switch-b1 | ether1 | 7.854 | 32.854 | 194 | 180 |
| switch-b1 | ether2 | 7.854 | 32.854 | 63 | 60 |
| switch-b1 | ether3 | 7.854 | 32.854 | 231 | 24 |
| switch-b1 | ether4 | 7.854 | 32.854 | 44 | 278 |
| switch-b1 | host1 | 7.854 | 32.854 | 44 | 278 |
| switch-b1 | inter-pair | 7.854 | 32.854 | 231 | 24 |
| switch-b1 | mgmt | 7.854 | 32.854 | 194 | 179 |
| switch-b2 | ether1 | 7.855 | 32.855 | 198 | 183 |
| switch-b2 | ether2 | 7.855 | 32.855 | 68 | 62 |
| switch-b2 | ether3 | 7.855 | 32.855 | 269 | 268 |
| switch-b2 | ether4 | 7.855 | 32.855 | 271 | 265 |
| switch-b2 | host1 | 7.855 | 32.855 | 271 | 265 |
| switch-b2 | inter-pair | 7.855 | 32.855 | 269 | 268 |
| switch-b2 | lo | 7.855 | 32.855 | 1 | 1 |
| switch-b2 | mgmt | 7.855 | 32.855 | 200 | 184 |

**Inter-pair impairment cleared**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 32.854 | 52.854 | 1340 | 1080 |
| switch-a1 | ether2 | 32.854 | 52.854 | 47 | 46 |
| switch-a1 | ether3 | 32.854 | 52.854 | 389 | 384 |
| switch-a1 | ether4 | 32.854 | 52.854 | 396 | 402 |
| switch-a1 | host2 | 32.854 | 52.854 | 396 | 402 |
| switch-a1 | inter-pair | 32.854 | 52.854 | 389 | 384 |
| switch-a1 | mgmt | 32.854 | 52.854 | 1340 | 1080 |
| switch-a2 | ether1 | 32.853 | 52.853 | 1341 | 1058 |
| switch-a2 | ether2 | 32.853 | 52.853 | 46 | 47 |
| switch-a2 | ether3 | 32.853 | 52.853 | 211 | 211 |
| switch-a2 | ether4 | 32.853 | 52.853 | 211 | 212 |
| switch-a2 | host2 | 32.853 | 52.853 | 211 | 212 |
| switch-a2 | inter-pair | 32.853 | 52.853 | 211 | 211 |
| switch-a2 | mgmt | 32.853 | 52.853 | 1341 | 1058 |
| switch-b1 | ether1 | 32.854 | 52.854 | 1340 | 1084 |
| switch-b1 | ether2 | 32.854 | 52.854 | 52 | 56 |
| switch-b1 | ether3 | 32.854 | 52.854 | 381 | 363 |
| switch-b1 | ether4 | 32.854 | 52.854 | 382 | 390 |
| switch-b1 | host1 | 32.854 | 52.854 | 382 | 390 |
| switch-b1 | inter-pair | 32.854 | 52.854 | 381 | 363 |
| switch-b1 | lo | 32.854 | 52.854 | 1 | 1 |
| switch-b1 | mgmt | 32.854 | 52.854 | 1342 | 1086 |
| switch-b2 | ether1 | 32.855 | 52.855 | 1342 | 1079 |
| switch-b2 | ether2 | 32.855 | 52.855 | 48 | 53 |
| switch-b2 | ether3 | 32.855 | 52.855 | 210 | 211 |
| switch-b2 | ether4 | 32.855 | 52.855 | 211 | 211 |
| switch-b2 | host1 | 32.855 | 52.855 | 211 | 211 |
| switch-b2 | inter-pair | 32.855 | 52.855 | 210 | 211 |
| switch-b2 | mgmt | 32.855 | 52.855 | 1343 | 1079 |

**Inter-pair bond recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 52.854 | 56.854 | 30 | 26 |
| switch-a1 | ether2 | 52.854 | 56.854 | 9 | 8 |
| switch-a1 | ether3 | 52.854 | 56.854 | 80 | 81 |
| switch-a1 | ether4 | 52.854 | 56.854 | 81 | 80 |
| switch-a1 | host2 | 52.854 | 56.854 | 81 | 80 |
| switch-a1 | inter-pair | 52.854 | 56.854 | 80 | 81 |
| switch-a1 | mgmt | 52.854 | 56.854 | 30 | 26 |
| switch-a2 | ether1 | 52.853 | 56.853 | 30 | 26 |
| switch-a2 | ether2 | 52.853 | 56.853 | 8 | 9 |
| switch-a2 | ether3 | 52.853 | 56.853 | 42 | 42 |
| switch-a2 | ether4 | 52.853 | 56.853 | 42 | 42 |
| switch-a2 | host2 | 52.853 | 56.853 | 42 | 42 |
| switch-a2 | inter-pair | 52.853 | 56.853 | 42 | 42 |
| switch-a2 | mgmt | 52.853 | 56.853 | 30 | 26 |
| switch-b1 | ether1 | 52.854 | 56.854 | 29 | 26 |
| switch-b1 | ether2 | 52.854 | 56.854 | 11 | 9 |
| switch-b1 | ether3 | 52.854 | 56.854 | 82 | 83 |
| switch-b1 | ether4 | 52.854 | 56.854 | 82 | 83 |
| switch-b1 | host1 | 52.854 | 56.854 | 82 | 83 |
| switch-b1 | inter-pair | 52.854 | 56.854 | 82 | 83 |
| switch-b1 | mgmt | 52.854 | 56.854 | 29 | 26 |
| switch-b2 | ether1 | 52.855 | 56.855 | 31 | 29 |
| switch-b2 | ether2 | 52.855 | 56.855 | 9 | 10 |
| switch-b2 | ether3 | 52.855 | 56.855 | 42 | 42 |
| switch-b2 | ether4 | 52.855 | 56.855 | 42 | 42 |
| switch-b2 | host1 | 52.855 | 56.855 | 42 | 42 |
| switch-b2 | inter-pair | 52.855 | 56.855 | 42 | 42 |
| switch-b2 | mgmt | 52.855 | 56.855 | 30 | 29 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.57067 to 58.7592 s | must\_not ether3 link down | pass | not logged |
| Whole test | switch-b1 -0.503396 to 58.8295 s | must\_not ether3 link down | pass | not logged |
| Whole test | switch-a1 -0.57067 to 58.7592 s, switch-a2 -0.536941 to 58.791 s, switch-b1 -0.503396 to 58.8295 s, switch-b2 -0.459898 to 58.8594 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.305 | test | inter-pair-member-two-way-loss started in lab two-pair |
| -0.593 | state | lab state before the test, try 1: pass |
| -0.571 | switch-a1 log | script,info networka inter-pair-member-two-way-loss start |
| -0.537 | switch-a2 log | script,info networka inter-pair-member-two-way-loss start |
| -0.503 | switch-b1 log | script,info networka inter-pair-member-two-way-loss start |
| -0.460 | switch-b2 log | script,info networka inter-pair-member-two-way-loss start |
| -0.451 | switch log | marker 'networka inter-pair-member-two-way-loss start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.147 | state | check before the steps: pass |
| -0.147 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.147 | state | All four switches run with spanning tree off. pass |
| -0.147 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.147 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.147 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.147 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.147 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.147 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.147 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.146 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.146 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.146 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.112 | capture | started at host1:bond0 |
| -0.112 | capture | started at host1:eth1 |
| -0.112 | capture | started at host1:eth2 |
| -0.112 | capture | started at host1:via-secondaries |
| -0.112 | capture | started at host2:bond0 |
| -0.111 | capture | started at host2:eth1 |
| -0.111 | capture | started at host2:eth2 |
| -0.111 | capture | started at switch-a1:eth2 |
| -0.061 | capture | started at switch-a1:eth1 |
| -0.061 | capture | started at switch-a2:eth1 |
| -0.061 | capture | started at switch-a2:eth2 |
| -0.060 | capture | started at switch-b1:eth1 |
| -0.060 | capture | started at switch-b1:eth2 |
| -0.060 | capture | started at switch-b2:eth1 |
| -0.060 | capture | started at switch-b2:eth2 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.004 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.936 | quiet window | clean |
| 3.936 | step | Baseline |
| 7.982 | state | Baseline pass |
| 7.982 | step | Inter-pair member loses frames in both directions |
| 8.066 | fault | applying the rule for switch-a1:eth2 on switch-a1:eth2, switch-b1:eth2 |
| 8.079 | fault | read back the rule for switch-a1:eth2 |
| 8.106 | host2-to-host1 | 242 pings lost at one ping every 100 ms, traffic stopped for 25.065 to 25.272 s, request absent at destination; lost requests seen at host1:eth1 0 of 242, host1:eth2 0 of 242, host2:eth1 242 of 242, host2:eth2 0 of 242, switch-a1:eth2 0 of 242, switch-a2:eth2 0 of 242, switch-b1:eth2 0 of 242, switch-b2:eth2 0 of 242 |
| 8.107 | host1-to-host2 | 242 pings lost at one ping every 100 ms, traffic stopped for 25.063 to 25.272 s, request absent at destination; lost requests seen at host1:eth1 242 of 242, host1:eth2 0 of 242, host2:eth1 0 of 242, host2:eth2 0 of 242, switch-a1:eth2 0 of 242, switch-a2:eth2 0 of 242, switch-b1:eth2 0 of 242, switch-b2:eth2 0 of 242 |
| 33.173 | state | Inter-pair member loses frames in both directions pass |
| 33.173 | step | Inter-pair impairment cleared |
| 33.188 | fault | removed the rule for switch-a1:eth2, 444 packets dropped |
| 33.501 | recovery | full lab state after clearing the rule is fail |
| 34.011 | recovery | full lab state after clearing the rule is fail |
| 34.515 | recovery | full lab state after clearing the rule is fail |
| 35.024 | recovery | full lab state after clearing the rule is fail |
| 35.530 | recovery | full lab state after clearing the rule is fail |
| 36.040 | recovery | full lab state after clearing the rule is fail |
| 36.555 | recovery | full lab state after clearing the rule is fail |
| 37.073 | recovery | full lab state after clearing the rule is fail |
| 37.582 | recovery | full lab state after clearing the rule is fail |
| 38.103 | recovery | full lab state after clearing the rule is fail |
| 38.616 | recovery | full lab state after clearing the rule is fail |
| 39.129 | recovery | full lab state after clearing the rule is fail |
| 39.644 | recovery | full lab state after clearing the rule is fail |
| 40.157 | recovery | full lab state after clearing the rule is fail |
| 40.671 | recovery | full lab state after clearing the rule is fail |
| 41.186 | recovery | full lab state after clearing the rule is fail |
| 41.700 | recovery | full lab state after clearing the rule is fail |
| 42.214 | recovery | full lab state after clearing the rule is fail |
| 42.718 | recovery | full lab state after clearing the rule is fail |
| 43.224 | recovery | full lab state after clearing the rule is fail |
| 43.737 | recovery | full lab state after clearing the rule is fail |
| 44.253 | recovery | full lab state after clearing the rule is fail |
| 44.769 | recovery | full lab state after clearing the rule is fail |
| 45.274 | recovery | full lab state after clearing the rule is fail |
| 45.770 | recovery | full lab state after clearing the rule is fail |
| 46.284 | recovery | full lab state after clearing the rule is fail |
| 46.790 | recovery | full lab state after clearing the rule is fail |
| 47.285 | recovery | full lab state after clearing the rule is fail |
| 47.799 | recovery | full lab state after clearing the rule is fail |
| 48.303 | recovery | full lab state after clearing the rule is pass |
| 53.304 | step | Inter-pair bond recovery |
| 57.304 | state | MLAG-state sampling stopped |
| 57.305 | steps | last step ended |
| 58.221 | state | check after the steps: pass |
| 58.221 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 58.221 | state | All four switches run with spanning tree off. pass |
| 58.221 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 58.221 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 58.221 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 58.221 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 58.221 | state | Both cables of every host are eligible in its LACP bond. pass |
| 58.221 | streams | measurement ended; captures wait for final replies |
| 58.733 | stopped | captures and streams stopped |
| 58.759 | switch-a1 log | script,info networka inter-pair-member-two-way-loss end |
| 58.791 | switch-a2 log | script,info networka inter-pair-member-two-way-loss end |
| 58.830 | switch-b1 log | script,info networka inter-pair-member-two-way-loss end |
| 58.859 | switch-b2 log | script,info networka inter-pair-member-two-way-loss end |
| 58.861 | switch log | marker 'networka inter-pair-member-two-way-loss end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
