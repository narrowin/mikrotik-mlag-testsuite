# FAIL — inter-pair-member-two-way-loss

Drop every frame in both directions on the inter-pair bond member between switch-a1 and switch-b1 while carrier stays up. Measure failover to the surviving member and any outage when the impaired member returns.

- Step Inter-pair member loses frames in both directions is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair member loses frames in both directions | host1:bond0 → host2:bond0 | 4 s | 242 at one ping every 100 ms | 25.0649 to 25.272 s | fail |
| Inter-pair member loses frames in both directions | host2:bond0 → host1:bond0 | 4 s | 242 at one ping every 100 ms | 25.0636 to 25.272 s | fail |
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
- switch-a1:eth1 · 280 frames (140 from 52:54:00:71:7d:01, 140 from 52:54:00:d2:c4:01), most in 10 s: 52, from 0.136265 s (quiet window), most in 1 s: 10 · pass.
- switch-a2:eth1 · 280 frames (140 from 52:54:00:71:7d:01, 140 from 52:54:00:d2:c4:01), most in 10 s: 52, from 0.136257 s (quiet window), most in 1 s: 10 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 274 frames (137 from 52:54:00:39:9d:01, 137 from 52:54:00:b5:34:01), most in 10 s: 52, from 0.726588 s (quiet window), most in 1 s: 12 · pass.
- switch-b2:eth1 · 274 frames (137 from 52:54:00:39:9d:01, 137 from 52:54:00:b5:34:01), most in 10 s: 52, from 0.726582 s (quiet window), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 57 samples, 0 unreachable, longest interval 1.0016 s.
- switch-a2 · 57 samples, 0 unreachable, longest interval 1.00173 s.
- switch-b1 · 57 samples, 0 unreachable, longest interval 1.00119 s.
- switch-b2 · 57 samples, 0 unreachable, longest interval 1.00077 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.233 | 3.767 | 186 | 138 |
| switch-a1 | ether2 | -0.233 | 3.767 | 32 | 25 |
| switch-a1 | ether3 | -0.233 | 3.767 | 87 | 91 |
| switch-a1 | ether4 | -0.233 | 3.767 | 95 | 85 |
| switch-a1 | host2 | -0.233 | 3.767 | 95 | 85 |
| switch-a1 | inter-pair | -0.233 | 3.767 | 87 | 91 |
| switch-a1 | lo | -0.233 | 3.767 | 1 | 1 |
| switch-a1 | mgmt | -0.233 | 3.767 | 188 | 137 |
| switch-a2 | ether1 | -0.232 | 3.768 | 176 | 133 |
| switch-a2 | ether2 | -0.232 | 3.768 | 25 | 31 |
| switch-a2 | ether3 | -0.232 | 3.768 | 51 | 48 |
| switch-a2 | ether4 | -0.232 | 3.768 | 52 | 45 |
| switch-a2 | host2 | -0.232 | 3.768 | 52 | 45 |
| switch-a2 | inter-pair | -0.232 | 3.768 | 51 | 48 |
| switch-a2 | lo | -0.232 | 3.768 | 1 | 1 |
| switch-a2 | mgmt | -0.232 | 3.768 | 178 | 133 |
| switch-b1 | ether1 | -0.232 | 3.769 | 170 | 129 |
| switch-b1 | ether2 | -0.232 | 3.769 | 25 | 23 |
| switch-b1 | ether3 | -0.232 | 3.769 | 87 | 85 |
| switch-b1 | ether4 | -0.232 | 3.769 | 90 | 83 |
| switch-b1 | host1 | -0.232 | 3.769 | 90 | 83 |
| switch-b1 | inter-pair | -0.232 | 3.769 | 87 | 85 |
| switch-b1 | lo | -0.232 | 3.769 | 1 | 1 |
| switch-b1 | mgmt | -0.232 | 3.769 | 172 | 129 |
| switch-b2 | ether1 | -0.232 | 3.769 | 182 | 139 |
| switch-b2 | ether2 | -0.232 | 3.769 | 25 | 27 |
| switch-b2 | ether3 | -0.232 | 3.769 | 48 | 51 |
| switch-b2 | ether4 | -0.232 | 3.769 | 53 | 45 |
| switch-b2 | host1 | -0.232 | 3.769 | 53 | 45 |
| switch-b2 | inter-pair | -0.232 | 3.769 | 48 | 51 |
| switch-b2 | lo | -0.232 | 3.769 | 1 | 1 |
| switch-b2 | mgmt | -0.232 | 3.769 | 185 | 139 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.767 | 7.767 | 36 | 26 |
| switch-a1 | ether2 | 3.767 | 7.767 | 12 | 10 |
| switch-a1 | ether3 | 3.767 | 7.767 | 81 | 80 |
| switch-a1 | ether4 | 3.767 | 7.767 | 80 | 80 |
| switch-a1 | host2 | 3.767 | 7.767 | 80 | 80 |
| switch-a1 | inter-pair | 3.767 | 7.767 | 81 | 80 |
| switch-a1 | mgmt | 3.767 | 7.767 | 36 | 26 |
| switch-a2 | ether1 | 3.768 | 7.768 | 36 | 28 |
| switch-a2 | ether2 | 3.768 | 7.768 | 10 | 12 |
| switch-a2 | ether3 | 3.768 | 7.768 | 44 | 41 |
| switch-a2 | ether4 | 3.768 | 7.768 | 41 | 41 |
| switch-a2 | host2 | 3.768 | 7.768 | 41 | 41 |
| switch-a2 | inter-pair | 3.768 | 7.768 | 44 | 41 |
| switch-a2 | mgmt | 3.768 | 7.768 | 36 | 28 |
| switch-b1 | ether1 | 3.769 | 7.768 | 35 | 27 |
| switch-b1 | ether2 | 3.769 | 7.768 | 12 | 10 |
| switch-b1 | ether3 | 3.769 | 7.768 | 80 | 81 |
| switch-b1 | ether4 | 3.769 | 7.768 | 80 | 80 |
| switch-b1 | host1 | 3.769 | 7.768 | 80 | 80 |
| switch-b1 | inter-pair | 3.769 | 7.768 | 80 | 81 |
| switch-b1 | mgmt | 3.769 | 7.768 | 35 | 26 |
| switch-b2 | ether1 | 3.769 | 7.769 | 37 | 29 |
| switch-b2 | ether2 | 3.769 | 7.769 | 10 | 12 |
| switch-b2 | ether3 | 3.769 | 7.769 | 41 | 44 |
| switch-b2 | ether4 | 3.769 | 7.769 | 41 | 41 |
| switch-b2 | host1 | 3.769 | 7.769 | 41 | 41 |
| switch-b2 | inter-pair | 3.769 | 7.769 | 41 | 44 |
| switch-b2 | mgmt | 3.769 | 7.769 | 36 | 28 |

**Inter-pair member loses frames in both directions**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.767 | 32.767 | 202 | 190 |
| switch-a1 | ether2 | 7.767 | 32.767 | 65 | 67 |
| switch-a1 | ether3 | 7.767 | 32.767 | 225 | 8 |
| switch-a1 | ether4 | 7.767 | 32.767 | 35 | 271 |
| switch-a1 | host2 | 7.767 | 32.767 | 35 | 271 |
| switch-a1 | inter-pair | 7.767 | 32.767 | 225 | 8 |
| switch-a1 | lo | 7.767 | 32.767 | 1 | 1 |
| switch-a1 | mgmt | 7.767 | 32.767 | 204 | 192 |
| switch-a2 | ether1 | 7.768 | 32.768 | 202 | 182 |
| switch-a2 | ether2 | 7.768 | 32.768 | 67 | 65 |
| switch-a2 | ether3 | 7.768 | 32.768 | 268 | 268 |
| switch-a2 | ether4 | 7.768 | 32.768 | 271 | 265 |
| switch-a2 | host2 | 7.768 | 32.768 | 271 | 265 |
| switch-a2 | inter-pair | 7.768 | 32.768 | 268 | 268 |
| switch-a2 | lo | 7.768 | 32.768 | 1 | 1 |
| switch-a2 | mgmt | 7.768 | 32.768 | 204 | 183 |
| switch-b1 | ether1 | 7.768 | 32.768 | 205 | 193 |
| switch-b1 | ether2 | 7.768 | 32.768 | 66 | 67 |
| switch-b1 | ether3 | 7.768 | 32.768 | 227 | 6 |
| switch-b1 | ether4 | 7.768 | 32.768 | 34 | 272 |
| switch-b1 | host1 | 7.768 | 32.768 | 34 | 272 |
| switch-b1 | inter-pair | 7.768 | 32.768 | 227 | 6 |
| switch-b1 | lo | 7.768 | 32.768 | 1 | 1 |
| switch-b1 | mgmt | 7.768 | 32.768 | 207 | 195 |
| switch-b2 | ether1 | 7.769 | 32.769 | 201 | 185 |
| switch-b2 | ether2 | 7.769 | 32.769 | 67 | 66 |
| switch-b2 | ether3 | 7.769 | 32.769 | 268 | 269 |
| switch-b2 | ether4 | 7.769 | 32.769 | 273 | 266 |
| switch-b2 | host1 | 7.769 | 32.769 | 273 | 266 |
| switch-b2 | inter-pair | 7.769 | 32.769 | 268 | 269 |
| switch-b2 | lo | 7.769 | 32.769 | 1 | 1 |
| switch-b2 | mgmt | 7.769 | 32.769 | 203 | 187 |

**Inter-pair impairment cleared**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 32.767 | 51.767 | 1291 | 1022 |
| switch-a1 | ether2 | 32.767 | 51.767 | 48 | 46 |
| switch-a1 | ether3 | 32.767 | 51.767 | 368 | 364 |
| switch-a1 | ether4 | 32.767 | 51.767 | 375 | 380 |
| switch-a1 | host2 | 32.767 | 51.767 | 375 | 380 |
| switch-a1 | inter-pair | 32.767 | 51.767 | 368 | 364 |
| switch-a1 | mgmt | 32.767 | 51.767 | 1291 | 1022 |
| switch-a2 | ether1 | 32.768 | 51.768 | 1291 | 1020 |
| switch-a2 | ether2 | 32.768 | 51.768 | 46 | 48 |
| switch-a2 | ether3 | 32.768 | 51.768 | 200 | 199 |
| switch-a2 | ether4 | 32.768 | 51.768 | 200 | 201 |
| switch-a2 | host2 | 32.768 | 51.768 | 200 | 201 |
| switch-a2 | inter-pair | 32.768 | 51.768 | 200 | 199 |
| switch-a2 | mgmt | 32.768 | 51.768 | 1291 | 1020 |
| switch-b1 | ether1 | 32.768 | 51.769 | 1293 | 1023 |
| switch-b1 | ether2 | 32.768 | 51.769 | 47 | 45 |
| switch-b1 | ether3 | 32.768 | 51.769 | 368 | 364 |
| switch-b1 | ether4 | 32.768 | 51.769 | 375 | 380 |
| switch-b1 | host1 | 32.768 | 51.769 | 375 | 380 |
| switch-b1 | inter-pair | 32.768 | 51.769 | 368 | 364 |
| switch-b1 | mgmt | 32.768 | 51.769 | 1293 | 1023 |
| switch-b2 | ether1 | 32.769 | 51.769 | 1291 | 1032 |
| switch-b2 | ether2 | 32.769 | 51.769 | 45 | 47 |
| switch-b2 | ether3 | 32.769 | 51.769 | 199 | 199 |
| switch-b2 | ether4 | 32.769 | 51.769 | 199 | 200 |
| switch-b2 | host1 | 32.769 | 51.769 | 199 | 200 |
| switch-b2 | inter-pair | 32.769 | 51.769 | 199 | 199 |
| switch-b2 | mgmt | 32.769 | 51.769 | 1291 | 1032 |

**Inter-pair bond recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 51.767 | 55.767 | 32 | 28 |
| switch-a1 | ether2 | 51.767 | 55.767 | 10 | 10 |
| switch-a1 | ether3 | 51.767 | 55.767 | 80 | 80 |
| switch-a1 | ether4 | 51.767 | 55.767 | 81 | 81 |
| switch-a1 | host2 | 51.767 | 55.767 | 81 | 81 |
| switch-a1 | inter-pair | 51.767 | 55.767 | 80 | 80 |
| switch-a1 | mgmt | 51.767 | 55.767 | 32 | 28 |
| switch-a2 | ether1 | 51.768 | 55.768 | 31 | 29 |
| switch-a2 | ether2 | 51.768 | 55.768 | 10 | 10 |
| switch-a2 | ether3 | 51.768 | 55.768 | 43 | 43 |
| switch-a2 | ether4 | 51.768 | 55.768 | 43 | 43 |
| switch-a2 | host2 | 51.768 | 55.768 | 43 | 43 |
| switch-a2 | inter-pair | 51.768 | 55.768 | 43 | 43 |
| switch-a2 | mgmt | 51.768 | 55.768 | 32 | 29 |
| switch-b1 | ether1 | 51.769 | 55.769 | 31 | 28 |
| switch-b1 | ether2 | 51.769 | 55.769 | 10 | 10 |
| switch-b1 | ether3 | 51.769 | 55.769 | 80 | 80 |
| switch-b1 | ether4 | 51.769 | 55.769 | 81 | 81 |
| switch-b1 | host1 | 51.769 | 55.769 | 81 | 81 |
| switch-b1 | inter-pair | 51.769 | 55.769 | 80 | 80 |
| switch-b1 | mgmt | 51.769 | 55.769 | 31 | 28 |
| switch-b2 | ether1 | 51.769 | 55.769 | 31 | 30 |
| switch-b2 | ether2 | 51.769 | 55.769 | 10 | 10 |
| switch-b2 | ether3 | 51.769 | 55.769 | 43 | 43 |
| switch-b2 | ether4 | 51.769 | 55.769 | 43 | 43 |
| switch-b2 | host1 | 51.769 | 55.769 | 43 | 43 |
| switch-b2 | inter-pair | 51.769 | 55.769 | 43 | 43 |
| switch-b2 | mgmt | 51.769 | 55.769 | 31 | 30 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.697812 to 57.849 s | must\_not ether3 link down | pass | not logged |
| Whole test | switch-b1 -0.630005 to 57.923 s | must\_not ether3 link down | pass | not logged |
| Whole test | switch-a1 -0.697812 to 57.849 s, switch-a2 -0.659722 to 57.8845 s, switch-b1 -0.630005 to 57.923 s, switch-b2 -0.590309 to 57.9696 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.553 | test | inter-pair-member-two-way-loss started in lab two-pair-strict |
| -0.732 | state | lab state before the test, try 1: pass |
| -0.698 | switch-a1 log | script,info networka inter-pair-member-two-way-loss start |
| -0.660 | switch-a2 log | script,info networka inter-pair-member-two-way-loss start |
| -0.630 | switch-b1 log | script,info networka inter-pair-member-two-way-loss start |
| -0.590 | switch-b2 log | script,info networka inter-pair-member-two-way-loss start |
| -0.580 | switch log | marker 'networka inter-pair-member-two-way-loss start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.233 | state | check before the steps: pass |
| -0.233 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.233 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.233 | state | All four switches run with spanning tree off. pass |
| -0.233 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.233 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.233 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.233 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.233 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.233 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.233 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.232 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.232 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.232 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.063 | capture | started at host1:bond0 |
| -0.063 | capture | started at host1:eth1 |
| -0.063 | capture | started at host1:eth2 |
| -0.063 | capture | started at host1:via-secondaries |
| -0.063 | capture | started at host2:bond0 |
| -0.062 | capture | started at host2:eth1 |
| -0.062 | capture | started at host2:eth2 |
| -0.062 | capture | started at switch-a1:eth1 |
| -0.062 | capture | started at switch-a1:eth2 |
| -0.062 | capture | started at switch-a2:eth1 |
| -0.062 | capture | started at switch-a2:eth2 |
| -0.062 | capture | started at switch-b1:eth1 |
| -0.062 | capture | started at switch-b1:eth2 |
| -0.062 | capture | started at switch-b2:eth1 |
| -0.062 | capture | started at switch-b2:eth2 |
| -0.008 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.005 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.972 | quiet window | clean |
| 3.972 | step | Baseline |
| 8.017 | state | Baseline pass |
| 8.017 | step | Inter-pair member loses frames in both directions |
| 8.099 | fault | applying the rule for switch-a1:eth2 on switch-a1:eth2, switch-b1:eth2 |
| 8.106 | host1-to-host2 | 242 pings lost at one ping every 100 ms, traffic stopped for 25.065 to 25.272 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 242 of 242, host1:eth2 0 of 242, host2:eth1 1 of 242, host2:eth2 0 of 242, switch-a1:eth2 1 of 242, switch-a2:eth2 0 of 242, switch-b1:eth2 1 of 242, switch-b2:eth2 0 of 242; lost replies seen at host1:eth1 0 of 242, host1:eth2 0 of 242, host2:eth1 1 of 242, host2:eth2 0 of 242, switch-a1:eth2 0 of 242, switch-a2:eth2 0 of 242, switch-b1:eth2 0 of 242, switch-b2:eth2 0 of 242 |
| 8.108 | host2-to-host1 | 242 pings lost at one ping every 100 ms, traffic stopped for 25.064 to 25.272 s, request absent at destination; lost requests seen at host1:eth1 0 of 242, host1:eth2 0 of 242, host2:eth1 242 of 242, host2:eth2 0 of 242, switch-a1:eth2 0 of 242, switch-a2:eth2 0 of 242, switch-b1:eth2 0 of 242, switch-b2:eth2 0 of 242 |
| 8.112 | fault | read back the rule for switch-a1:eth2 |
| 33.208 | state | Inter-pair member loses frames in both directions pass |
| 33.208 | step | Inter-pair impairment cleared |
| 33.225 | fault | removed the rule for switch-a1:eth2, 446 packets dropped |
| 33.563 | recovery | full lab state after clearing the rule is fail |
| 34.128 | recovery | full lab state after clearing the rule is fail |
| 34.677 | recovery | full lab state after clearing the rule is fail |
| 35.223 | recovery | full lab state after clearing the rule is fail |
| 35.764 | recovery | full lab state after clearing the rule is fail |
| 36.313 | recovery | full lab state after clearing the rule is fail |
| 36.866 | recovery | full lab state after clearing the rule is fail |
| 37.416 | recovery | full lab state after clearing the rule is fail |
| 37.960 | recovery | full lab state after clearing the rule is fail |
| 38.508 | recovery | full lab state after clearing the rule is fail |
| 39.057 | recovery | full lab state after clearing the rule is fail |
| 39.608 | recovery | full lab state after clearing the rule is fail |
| 40.156 | recovery | full lab state after clearing the rule is fail |
| 40.713 | recovery | full lab state after clearing the rule is fail |
| 41.270 | recovery | full lab state after clearing the rule is fail |
| 41.828 | recovery | full lab state after clearing the rule is fail |
| 42.378 | recovery | full lab state after clearing the rule is fail |
| 42.932 | recovery | full lab state after clearing the rule is fail |
| 43.479 | recovery | full lab state after clearing the rule is fail |
| 44.032 | recovery | full lab state after clearing the rule is fail |
| 44.590 | recovery | full lab state after clearing the rule is fail |
| 45.130 | recovery | full lab state after clearing the rule is fail |
| 45.689 | recovery | full lab state after clearing the rule is fail |
| 46.246 | recovery | full lab state after clearing the rule is fail |
| 46.798 | recovery | full lab state after clearing the rule is fail |
| 47.348 | recovery | full lab state after clearing the rule is pass |
| 52.348 | step | Inter-pair bond recovery |
| 56.349 | state | MLAG-state sampling stopped |
| 56.350 | steps | last step ended |
| 57.297 | state | check after the steps: pass |
| 57.297 | state | All four switches run RouterOS 7.26rc4. pass |
| 57.297 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 57.297 | state | All four switches run with spanning tree off. pass |
| 57.297 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 57.297 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 57.297 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 57.297 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 57.297 | state | Both cables of every host are eligible in its LACP bond. pass |
| 57.297 | streams | measurement ended; captures wait for final replies |
| 57.814 | stopped | captures and streams stopped |
| 57.849 | switch-a1 log | script,info networka inter-pair-member-two-way-loss end |
| 57.885 | switch-a2 log | script,info networka inter-pair-member-two-way-loss end |
| 57.923 | switch-b1 log | script,info networka inter-pair-member-two-way-loss end |
| 57.970 | switch-b2 log | script,info networka inter-pair-member-two-way-loss end |
| 57.975 | switch log | marker 'networka inter-pair-member-two-way-loss end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
