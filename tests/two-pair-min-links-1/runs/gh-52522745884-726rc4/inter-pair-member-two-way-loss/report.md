# FAIL — inter-pair-member-two-way-loss

Drop every frame in both directions on the inter-pair bond member between switch-a1 and switch-b1 while carrier stays up. Measure failover to the surviving member and any outage when the impaired member returns.

- Step Inter-pair member loses frames in both directions is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair member loses frames in both directions | host1:bond0 → host2:bond0 | 4 s | 242 at one ping every 100 ms | 25.0638 to 25.272 s | fail |
| Inter-pair member loses frames in both directions | host2:bond0 → host1:bond0 | 4 s | 242 at one ping every 100 ms | 25.064 to 25.273 s | fail |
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
- host2-to-host1 requests at host1:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at switch-b1:eth2 · 38 of 38 delivered pings.
- host2-to-host1 requests at switch-a1:eth2 · 38 of 38 delivered pings.
- host2-to-host1 requests at host2:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at host1:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at switch-b1:eth2 · 38 of 38 delivered pings.
- host2-to-host1 replies at switch-a1:eth2 · 38 of 38 delivered pings.
- host2-to-host1 replies at host2:eth1 · 38 of 38 delivered pings.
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
- switch-a1:eth1 · 274 frames (137 from 52:54:00:2d:df:01, 137 from 52:54:00:42:95:01), most in 10 s: 54, from 1.38289 s (quiet window), most in 1 s: 12 · pass.
- switch-a2:eth1 · 274 frames (137 from 52:54:00:2d:df:01, 137 from 52:54:00:42:95:01), most in 10 s: 54, from 1.3829 s (quiet window), most in 1 s: 12 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 272 frames (136 from 52:54:00:51:55:01, 136 from 52:54:00:ed:8e:01), most in 10 s: 52, from 4.2145 s (Baseline), most in 1 s: 12 · pass.
- switch-b2:eth1 · 272 frames (136 from 52:54:00:51:55:01, 136 from 52:54:00:ed:8e:01), most in 10 s: 52, from 4.21448 s (Baseline), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 58 samples, 0 unreachable, longest interval 1.00016 s.
- switch-a2 · 58 samples, 0 unreachable, longest interval 1.00012 s.
- switch-b1 · 58 samples, 0 unreachable, longest interval 1.00038 s.
- switch-b2 · 58 samples, 0 unreachable, longest interval 1.00081 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.156 | 3.844 | 196 | 147 |
| switch-a1 | ether2 | -0.156 | 3.844 | 65 | 50 |
| switch-a1 | ether3 | -0.156 | 3.844 | 97 | 103 |
| switch-a1 | ether4 | -0.156 | 3.844 | 108 | 89 |
| switch-a1 | host2 | -0.156 | 3.844 | 108 | 89 |
| switch-a1 | inter-pair | -0.156 | 3.844 | 97 | 103 |
| switch-a1 | lo | -0.156 | 3.844 | 1 | 1 |
| switch-a1 | mgmt | -0.156 | 3.844 | 198 | 140 |
| switch-a2 | ether1 | -0.156 | 3.844 | 197 | 147 |
| switch-a2 | ether2 | -0.156 | 3.844 | 50 | 65 |
| switch-a2 | ether3 | -0.156 | 3.844 | 53 | 57 |
| switch-a2 | ether4 | -0.156 | 3.844 | 57 | 50 |
| switch-a2 | host2 | -0.156 | 3.844 | 57 | 50 |
| switch-a2 | inter-pair | -0.156 | 3.844 | 53 | 57 |
| switch-a2 | lo | -0.156 | 3.844 | 1 | 1 |
| switch-a2 | mgmt | -0.156 | 3.844 | 200 | 141 |
| switch-b1 | ether1 | -0.156 | 3.844 | 188 | 141 |
| switch-b1 | ether2 | -0.156 | 3.844 | 31 | 25 |
| switch-b1 | ether3 | -0.156 | 3.844 | 71 | 72 |
| switch-b1 | ether4 | -0.156 | 3.844 | 74 | 68 |
| switch-b1 | host1 | -0.156 | 3.844 | 95 | 89 |
| switch-b1 | inter-pair | -0.156 | 3.844 | 92 | 94 |
| switch-b1 | lo | -0.156 | 3.844 | 1 | 1 |
| switch-b1 | mgmt | -0.156 | 3.844 | 195 | 146 |
| switch-b2 | ether1 | -0.155 | 3.846 | 197 | 141 |
| switch-b2 | ether2 | -0.155 | 3.846 | 27 | 31 |
| switch-b2 | ether3 | -0.155 | 3.846 | 54 | 49 |
| switch-b2 | ether4 | -0.155 | 3.846 | 54 | 46 |
| switch-b2 | host1 | -0.155 | 3.846 | 54 | 46 |
| switch-b2 | inter-pair | -0.155 | 3.846 | 54 | 49 |
| switch-b2 | lo | -0.155 | 3.846 | 1 | 1 |
| switch-b2 | mgmt | -0.155 | 3.846 | 199 | 141 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.844 | 7.844 | 37 | 28 |
| switch-a1 | ether2 | 3.844 | 7.844 | 12 | 9 |
| switch-a1 | ether3 | 3.844 | 7.844 | 83 | 84 |
| switch-a1 | ether4 | 3.844 | 7.844 | 83 | 83 |
| switch-a1 | host2 | 3.844 | 7.844 | 83 | 83 |
| switch-a1 | inter-pair | 3.844 | 7.844 | 83 | 84 |
| switch-a1 | mgmt | 3.844 | 7.844 | 37 | 28 |
| switch-a2 | ether1 | 3.844 | 7.844 | 30 | 21 |
| switch-a2 | ether2 | 3.844 | 7.844 | 7 | 10 |
| switch-a2 | ether3 | 3.844 | 7.844 | 31 | 32 |
| switch-a2 | ether4 | 3.844 | 7.844 | 32 | 32 |
| switch-a2 | host2 | 3.844 | 7.844 | 43 | 43 |
| switch-a2 | inter-pair | 3.844 | 7.844 | 42 | 43 |
| switch-a2 | mgmt | 3.844 | 7.844 | 39 | 28 |
| switch-b1 | ether1 | 3.844 | 7.844 | 34 | 27 |
| switch-b1 | ether2 | 3.844 | 7.844 | 13 | 10 |
| switch-b1 | ether3 | 3.844 | 7.844 | 83 | 83 |
| switch-b1 | ether4 | 3.844 | 7.844 | 81 | 83 |
| switch-b1 | host1 | 3.844 | 7.844 | 60 | 62 |
| switch-b1 | inter-pair | 3.844 | 7.844 | 62 | 61 |
| switch-b1 | mgmt | 3.844 | 7.844 | 29 | 21 |
| switch-b2 | ether1 | 3.846 | 7.845 | 35 | 28 |
| switch-b2 | ether2 | 3.846 | 7.845 | 10 | 13 |
| switch-b2 | ether3 | 3.846 | 7.845 | 42 | 42 |
| switch-b2 | ether4 | 3.846 | 7.845 | 42 | 42 |
| switch-b2 | host1 | 3.846 | 7.845 | 42 | 42 |
| switch-b2 | inter-pair | 3.846 | 7.845 | 42 | 42 |
| switch-b2 | mgmt | 3.846 | 7.845 | 35 | 28 |

**Inter-pair member loses frames in both directions**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.844 | 32.844 | 199 | 179 |
| switch-a1 | ether2 | 7.844 | 32.844 | 63 | 66 |
| switch-a1 | ether3 | 7.844 | 32.844 | 223 | 5 |
| switch-a1 | ether4 | 7.844 | 32.844 | 33 | 268 |
| switch-a1 | host2 | 7.844 | 32.844 | 33 | 268 |
| switch-a1 | inter-pair | 7.844 | 32.844 | 223 | 5 |
| switch-a1 | lo | 7.844 | 32.844 | 1 | 1 |
| switch-a1 | mgmt | 7.844 | 32.844 | 201 | 181 |
| switch-a2 | ether1 | 7.844 | 32.844 | 202 | 175 |
| switch-a2 | ether2 | 7.844 | 32.844 | 66 | 63 |
| switch-a2 | ether3 | 7.844 | 32.844 | 268 | 269 |
| switch-a2 | ether4 | 7.844 | 32.844 | 273 | 265 |
| switch-a2 | host2 | 7.844 | 32.844 | 262 | 254 |
| switch-a2 | inter-pair | 7.844 | 32.844 | 257 | 258 |
| switch-a2 | lo | 7.844 | 32.844 | 1 | 1 |
| switch-a2 | mgmt | 7.844 | 32.844 | 194 | 169 |
| switch-b1 | ether1 | 7.844 | 32.844 | 195 | 187 |
| switch-b1 | ether2 | 7.844 | 32.844 | 63 | 64 |
| switch-b1 | ether3 | 7.844 | 32.844 | 234 | 24 |
| switch-b1 | ether4 | 7.844 | 32.844 | 51 | 278 |
| switch-b1 | host1 | 7.844 | 32.844 | 51 | 278 |
| switch-b1 | inter-pair | 7.844 | 32.844 | 234 | 24 |
| switch-b1 | lo | 7.844 | 32.844 | 1 | 1 |
| switch-b1 | mgmt | 7.844 | 32.844 | 197 | 189 |
| switch-b2 | ether1 | 7.845 | 32.845 | 196 | 183 |
| switch-b2 | ether2 | 7.845 | 32.845 | 64 | 63 |
| switch-b2 | ether3 | 7.845 | 32.845 | 268 | 267 |
| switch-b2 | ether4 | 7.845 | 32.845 | 271 | 264 |
| switch-b2 | host1 | 7.845 | 32.845 | 271 | 264 |
| switch-b2 | inter-pair | 7.845 | 32.845 | 268 | 267 |
| switch-b2 | lo | 7.845 | 32.845 | 1 | 1 |
| switch-b2 | mgmt | 7.845 | 32.845 | 198 | 184 |

**Inter-pair impairment cleared**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 32.844 | 52.844 | 1333 | 1079 |
| switch-a1 | ether2 | 32.844 | 52.844 | 49 | 48 |
| switch-a1 | ether3 | 32.844 | 52.844 | 389 | 385 |
| switch-a1 | ether4 | 32.844 | 52.844 | 396 | 403 |
| switch-a1 | host2 | 32.844 | 52.844 | 396 | 403 |
| switch-a1 | inter-pair | 32.844 | 52.844 | 389 | 385 |
| switch-a1 | mgmt | 32.844 | 52.844 | 1333 | 1079 |
| switch-a2 | ether1 | 32.844 | 52.844 | 1334 | 1079 |
| switch-a2 | ether2 | 32.844 | 52.844 | 48 | 49 |
| switch-a2 | ether3 | 32.844 | 52.844 | 211 | 210 |
| switch-a2 | ether4 | 32.844 | 52.844 | 210 | 212 |
| switch-a2 | host2 | 32.844 | 52.844 | 221 | 223 |
| switch-a2 | inter-pair | 32.844 | 52.844 | 221 | 221 |
| switch-a2 | mgmt | 32.844 | 52.844 | 1348 | 1087 |
| switch-b1 | ether1 | 32.844 | 52.844 | 1340 | 1072 |
| switch-b1 | ether2 | 32.844 | 52.844 | 48 | 47 |
| switch-b1 | ether3 | 32.844 | 52.844 | 377 | 364 |
| switch-b1 | ether4 | 32.844 | 52.844 | 377 | 391 |
| switch-b1 | host1 | 32.844 | 52.844 | 377 | 391 |
| switch-b1 | inter-pair | 32.844 | 52.844 | 377 | 364 |
| switch-b1 | mgmt | 32.844 | 52.844 | 1340 | 1072 |
| switch-b2 | ether1 | 32.845 | 52.845 | 1342 | 1078 |
| switch-b2 | ether2 | 32.845 | 52.845 | 47 | 48 |
| switch-b2 | ether3 | 32.845 | 52.845 | 211 | 211 |
| switch-b2 | ether4 | 32.845 | 52.845 | 211 | 213 |
| switch-b2 | host1 | 32.845 | 52.845 | 211 | 213 |
| switch-b2 | inter-pair | 32.845 | 52.845 | 211 | 211 |
| switch-b2 | mgmt | 32.845 | 52.845 | 1342 | 1078 |

**Inter-pair bond recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 52.844 | 56.844 | 36 | 27 |
| switch-a1 | ether2 | 52.844 | 56.844 | 15 | 10 |
| switch-a1 | ether3 | 52.844 | 56.844 | 85 | 80 |
| switch-a1 | ether4 | 52.844 | 56.844 | 86 | 79 |
| switch-a1 | host2 | 52.844 | 56.844 | 86 | 79 |
| switch-a1 | inter-pair | 52.844 | 56.844 | 85 | 80 |
| switch-a1 | lo | 52.844 | 56.844 | 1 | 1 |
| switch-a1 | mgmt | 52.844 | 56.844 | 38 | 29 |
| switch-a2 | ether1 | 52.844 | 56.844 | 39 | 29 |
| switch-a2 | ether2 | 52.844 | 56.844 | 8 | 9 |
| switch-a2 | ether3 | 52.844 | 56.844 | 42 | 42 |
| switch-a2 | ether4 | 52.844 | 56.844 | 43 | 42 |
| switch-a2 | host2 | 52.844 | 56.844 | 32 | 31 |
| switch-a2 | inter-pair | 52.844 | 56.844 | 32 | 31 |
| switch-a2 | mgmt | 52.844 | 56.844 | 25 | 21 |
| switch-b1 | ether1 | 52.844 | 56.844 | 35 | 28 |
| switch-b1 | ether2 | 52.844 | 56.844 | 11 | 10 |
| switch-b1 | ether3 | 52.844 | 56.844 | 82 | 82 |
| switch-b1 | ether4 | 52.844 | 56.844 | 82 | 82 |
| switch-b1 | host1 | 52.844 | 56.844 | 82 | 82 |
| switch-b1 | inter-pair | 52.844 | 56.844 | 82 | 82 |
| switch-b1 | mgmt | 52.844 | 56.844 | 35 | 28 |
| switch-b2 | ether1 | 52.845 | 56.845 | 27 | 22 |
| switch-b2 | ether2 | 52.845 | 56.845 | 8 | 9 |
| switch-b2 | ether3 | 52.845 | 56.845 | 31 | 32 |
| switch-b2 | ether4 | 52.845 | 56.845 | 32 | 31 |
| switch-b2 | host1 | 52.845 | 56.845 | 42 | 41 |
| switch-b2 | inter-pair | 52.845 | 56.845 | 41 | 42 |
| switch-b2 | mgmt | 52.845 | 56.845 | 38 | 30 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.607002 to 58.3611 s | must\_not ether3 link down | pass | not logged |
| Whole test | switch-b1 -0.540687 to 58.4268 s | must\_not ether3 link down | pass | not logged |
| Whole test | switch-a1 -0.607002 to 58.3611 s, switch-a2 -0.563962 to 58.3919 s, switch-b1 -0.540687 to 58.4268 s, switch-b2 -0.505222 to 58.4547 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.460 | test | inter-pair-member-two-way-loss started in lab two-pair-min-links-1 |
| -0.633 | state | lab state before the test, try 1: pass |
| -0.607 | switch-a1 log | script,info networka inter-pair-member-two-way-loss start |
| -0.564 | switch-a2 log | script,info networka inter-pair-member-two-way-loss start |
| -0.541 | switch-b1 log | script,info networka inter-pair-member-two-way-loss start |
| -0.505 | switch-b2 log | script,info networka inter-pair-member-two-way-loss start |
| -0.496 | switch log | marker 'networka inter-pair-member-two-way-loss start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.157 | state | check before the steps: pass |
| -0.157 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.157 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.157 | state | All four switches run with spanning tree off. pass |
| -0.157 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.157 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.157 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.157 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.157 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.157 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.156 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.156 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.156 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.155 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.118 | capture | started at host1:bond0 |
| -0.117 | capture | started at host1:eth1 |
| -0.117 | capture | started at host1:eth2 |
| -0.117 | capture | started at host1:via-secondaries |
| -0.117 | capture | started at host2:bond0 |
| -0.117 | capture | started at host2:eth1 |
| -0.117 | capture | started at host2:eth2 |
| -0.066 | capture | started at switch-a1:eth1 |
| -0.066 | capture | started at switch-a1:eth2 |
| -0.066 | capture | started at switch-a2:eth1 |
| -0.066 | capture | started at switch-a2:eth2 |
| -0.066 | capture | started at switch-b1:eth1 |
| -0.066 | capture | started at switch-b1:eth2 |
| -0.066 | capture | started at switch-b2:eth1 |
| -0.066 | capture | started at switch-b2:eth2 |
| -0.011 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.006 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.008 | quiet window | clean |
| 4.008 | step | Baseline |
| 8.053 | state | Baseline pass |
| 8.053 | step | Inter-pair member loses frames in both directions |
| 8.096 | fault | applying the rule for switch-a1:eth2 on switch-a1:eth2, switch-b1:eth2 |
| 8.104 | host1-to-host2 | 242 pings lost at one ping every 100 ms, traffic stopped for 25.064 to 25.272 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 242 of 242, host1:eth2 0 of 242, host2:eth1 1 of 242, host2:eth2 0 of 242, switch-a1:eth2 1 of 242, switch-a2:eth2 0 of 242, switch-b1:eth2 1 of 242, switch-b2:eth2 0 of 242; lost replies seen at host1:eth1 0 of 242, host1:eth2 0 of 242, host2:eth1 1 of 242, host2:eth2 0 of 242, switch-a1:eth2 0 of 242, switch-a2:eth2 0 of 242, switch-b1:eth2 0 of 242, switch-b2:eth2 0 of 242 |
| 8.112 | host2-to-host1 | 242 pings lost at one ping every 100 ms, traffic stopped for 25.064 to 25.273 s, request absent at destination; lost requests seen at host1:eth1 0 of 242, host1:eth2 0 of 242, host2:eth1 242 of 242, host2:eth2 0 of 242, switch-a1:eth2 0 of 242, switch-a2:eth2 0 of 242, switch-b1:eth2 0 of 242, switch-b2:eth2 0 of 242 |
| 8.113 | fault | read back the rule for switch-a1:eth2 |
| 33.209 | state | Inter-pair member loses frames in both directions pass |
| 33.209 | step | Inter-pair impairment cleared |
| 33.233 | fault | removed the rule for switch-a1:eth2, 445 packets dropped |
| 33.594 | recovery | full lab state after clearing the rule is fail |
| 34.164 | recovery | full lab state after clearing the rule is fail |
| 34.717 | recovery | full lab state after clearing the rule is fail |
| 35.254 | recovery | full lab state after clearing the rule is fail |
| 35.794 | recovery | full lab state after clearing the rule is fail |
| 36.343 | recovery | full lab state after clearing the rule is fail |
| 36.884 | recovery | full lab state after clearing the rule is fail |
| 37.441 | recovery | full lab state after clearing the rule is fail |
| 37.986 | recovery | full lab state after clearing the rule is fail |
| 38.525 | recovery | full lab state after clearing the rule is fail |
| 39.068 | recovery | full lab state after clearing the rule is fail |
| 39.608 | recovery | full lab state after clearing the rule is fail |
| 40.176 | recovery | full lab state after clearing the rule is fail |
| 40.725 | recovery | full lab state after clearing the rule is fail |
| 41.275 | recovery | full lab state after clearing the rule is fail |
| 41.830 | recovery | full lab state after clearing the rule is fail |
| 42.379 | recovery | full lab state after clearing the rule is fail |
| 42.942 | recovery | full lab state after clearing the rule is fail |
| 43.491 | recovery | full lab state after clearing the rule is fail |
| 44.047 | recovery | full lab state after clearing the rule is fail |
| 44.580 | recovery | full lab state after clearing the rule is fail |
| 45.118 | recovery | full lab state after clearing the rule is fail |
| 45.669 | recovery | full lab state after clearing the rule is fail |
| 46.225 | recovery | full lab state after clearing the rule is fail |
| 46.772 | recovery | full lab state after clearing the rule is fail |
| 47.322 | recovery | full lab state after clearing the rule is fail |
| 47.876 | recovery | full lab state after clearing the rule is pass |
| 52.876 | step | Inter-pair bond recovery |
| 56.877 | state | MLAG-state sampling stopped |
| 56.877 | steps | last step ended |
| 57.825 | state | check after the steps: pass |
| 57.825 | state | All four switches run RouterOS 7.26rc4. pass |
| 57.825 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 57.825 | state | All four switches run with spanning tree off. pass |
| 57.825 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 57.825 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 57.825 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 57.825 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 57.825 | state | Both cables of every host are eligible in its LACP bond. pass |
| 57.825 | streams | measurement ended; captures wait for final replies |
| 58.339 | stopped | captures and streams stopped |
| 58.361 | switch-a1 log | script,info networka inter-pair-member-two-way-loss end |
| 58.392 | switch-a2 log | script,info networka inter-pair-member-two-way-loss end |
| 58.427 | switch-b1 log | script,info networka inter-pair-member-two-way-loss end |
| 58.455 | switch-b2 log | script,info networka inter-pair-member-two-way-loss end |
| 58.460 | switch log | marker 'networka inter-pair-member-two-way-loss end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
