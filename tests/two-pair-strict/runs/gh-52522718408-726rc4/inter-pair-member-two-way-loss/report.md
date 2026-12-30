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
| Inter-pair member loses frames in both directions | host2:bond0 → host1:bond0 | 4 s | 242 at one ping every 100 ms | 25.064 to 25.272 s | fail |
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
- switch-a1:eth1 · 280 frames (140 from 52:54:00:51:9f:01, 140 from 52:54:00:a6:f9:01), most in 10 s: 56, from 6.97501 s (Baseline), most in 1 s: 12 · pass.
- switch-a2:eth1 · 280 frames (140 from 52:54:00:51:9f:01, 140 from 52:54:00:a6:f9:01), most in 10 s: 56, from 6.97501 s (Baseline), most in 1 s: 12 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 278 frames (139 from 52:54:00:65:3b:01, 139 from 52:54:00:93:ad:01), most in 10 s: 56, from 11.4453 s (Inter-pair member loses frames in both directions), most in 1 s: 12 · pass.
- switch-b2:eth1 · 278 frames (139 from 52:54:00:65:3b:01, 139 from 52:54:00:93:ad:01), most in 10 s: 56, from 11.4453 s (Inter-pair member loses frames in both directions), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 57 samples, 0 unreachable, longest interval 1.00031 s.
- switch-a2 · 57 samples, 0 unreachable, longest interval 1.00009 s.
- switch-b1 · 57 samples, 0 unreachable, longest interval 1.00053 s.
- switch-b2 · 57 samples, 0 unreachable, longest interval 1.00046 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.139 | 3.861 | 181 | 137 |
| switch-a1 | ether2 | -0.139 | 3.861 | 23 | 21 |
| switch-a1 | ether3 | -0.139 | 3.861 | 87 | 87 |
| switch-a1 | ether4 | -0.139 | 3.861 | 91 | 82 |
| switch-a1 | host2 | -0.139 | 3.861 | 91 | 82 |
| switch-a1 | inter-pair | -0.139 | 3.861 | 87 | 87 |
| switch-a1 | lo | -0.139 | 3.861 | 1 | 1 |
| switch-a1 | mgmt | -0.139 | 3.861 | 183 | 137 |
| switch-a2 | ether1 | -0.140 | 3.860 | 195 | 139 |
| switch-a2 | ether2 | -0.140 | 3.860 | 21 | 23 |
| switch-a2 | ether3 | -0.140 | 3.860 | 49 | 49 |
| switch-a2 | ether4 | -0.140 | 3.860 | 53 | 44 |
| switch-a2 | host2 | -0.140 | 3.860 | 53 | 44 |
| switch-a2 | inter-pair | -0.140 | 3.860 | 49 | 49 |
| switch-a2 | lo | -0.140 | 3.860 | 1 | 1 |
| switch-a2 | mgmt | -0.140 | 3.860 | 197 | 139 |
| switch-b1 | ether1 | -0.139 | 3.861 | 173 | 136 |
| switch-b1 | ether2 | -0.139 | 3.861 | 26 | 24 |
| switch-b1 | ether3 | -0.139 | 3.861 | 88 | 87 |
| switch-b1 | ether4 | -0.139 | 3.861 | 91 | 84 |
| switch-b1 | host1 | -0.139 | 3.861 | 91 | 84 |
| switch-b1 | inter-pair | -0.139 | 3.861 | 88 | 87 |
| switch-b1 | lo | -0.139 | 3.861 | 1 | 1 |
| switch-b1 | mgmt | -0.139 | 3.861 | 175 | 136 |
| switch-b2 | ether1 | -0.139 | 3.861 | 186 | 132 |
| switch-b2 | ether2 | -0.139 | 3.861 | 22 | 24 |
| switch-b2 | ether3 | -0.139 | 3.861 | 48 | 49 |
| switch-b2 | ether4 | -0.139 | 3.861 | 52 | 43 |
| switch-b2 | host1 | -0.139 | 3.861 | 52 | 43 |
| switch-b2 | inter-pair | -0.139 | 3.861 | 48 | 49 |
| switch-b2 | lo | -0.139 | 3.861 | 1 | 1 |
| switch-b2 | mgmt | -0.139 | 3.861 | 188 | 132 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.861 | 7.861 | 32 | 22 |
| switch-a1 | ether2 | 3.861 | 7.861 | 13 | 10 |
| switch-a1 | ether3 | 3.861 | 7.861 | 80 | 82 |
| switch-a1 | ether4 | 3.861 | 7.861 | 82 | 81 |
| switch-a1 | host2 | 3.861 | 7.861 | 82 | 81 |
| switch-a1 | inter-pair | 3.861 | 7.861 | 80 | 82 |
| switch-a1 | mgmt | 3.861 | 7.861 | 32 | 21 |
| switch-a2 | ether1 | 3.860 | 7.860 | 37 | 28 |
| switch-a2 | ether2 | 3.860 | 7.860 | 10 | 13 |
| switch-a2 | ether3 | 3.860 | 7.860 | 41 | 42 |
| switch-a2 | ether4 | 3.860 | 7.860 | 41 | 42 |
| switch-a2 | host2 | 3.860 | 7.860 | 41 | 42 |
| switch-a2 | inter-pair | 3.860 | 7.860 | 41 | 42 |
| switch-a2 | mgmt | 3.860 | 7.860 | 37 | 27 |
| switch-b1 | ether1 | 3.861 | 7.861 | 36 | 26 |
| switch-b1 | ether2 | 3.861 | 7.861 | 13 | 10 |
| switch-b1 | ether3 | 3.861 | 7.861 | 82 | 80 |
| switch-b1 | ether4 | 3.861 | 7.861 | 80 | 82 |
| switch-b1 | host1 | 3.861 | 7.861 | 80 | 82 |
| switch-b1 | inter-pair | 3.861 | 7.861 | 82 | 80 |
| switch-b1 | mgmt | 3.861 | 7.861 | 36 | 25 |
| switch-b2 | ether1 | 3.861 | 7.861 | 37 | 28 |
| switch-b2 | ether2 | 3.861 | 7.861 | 10 | 13 |
| switch-b2 | ether3 | 3.861 | 7.861 | 42 | 41 |
| switch-b2 | ether4 | 3.861 | 7.861 | 42 | 42 |
| switch-b2 | host1 | 3.861 | 7.861 | 42 | 42 |
| switch-b2 | inter-pair | 3.861 | 7.861 | 42 | 41 |
| switch-b2 | mgmt | 3.861 | 7.861 | 37 | 28 |

**Inter-pair member loses frames in both directions**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.861 | 32.861 | 197 | 184 |
| switch-a1 | ether2 | 7.861 | 32.861 | 61 | 64 |
| switch-a1 | ether3 | 7.861 | 32.861 | 219 | 4 |
| switch-a1 | ether4 | 7.861 | 32.861 | 27 | 267 |
| switch-a1 | host2 | 7.861 | 32.861 | 27 | 267 |
| switch-a1 | inter-pair | 7.861 | 32.861 | 219 | 4 |
| switch-a1 | mgmt | 7.861 | 32.861 | 197 | 184 |
| switch-a2 | ether1 | 7.860 | 32.860 | 197 | 170 |
| switch-a2 | ether2 | 7.860 | 32.860 | 64 | 61 |
| switch-a2 | ether3 | 7.860 | 32.860 | 269 | 264 |
| switch-a2 | ether4 | 7.860 | 32.860 | 269 | 265 |
| switch-a2 | host2 | 7.860 | 32.860 | 269 | 265 |
| switch-a2 | inter-pair | 7.860 | 32.860 | 269 | 264 |
| switch-a2 | lo | 7.860 | 32.860 | 1 | 1 |
| switch-a2 | mgmt | 7.860 | 32.860 | 199 | 172 |
| switch-b1 | ether1 | 7.861 | 32.861 | 194 | 175 |
| switch-b1 | ether2 | 7.861 | 32.861 | 66 | 64 |
| switch-b1 | ether3 | 7.861 | 32.861 | 224 | 5 |
| switch-b1 | ether4 | 7.861 | 32.861 | 32 | 269 |
| switch-b1 | host1 | 7.861 | 32.861 | 32 | 269 |
| switch-b1 | inter-pair | 7.861 | 32.861 | 224 | 5 |
| switch-b1 | lo | 7.861 | 32.861 | 1 | 1 |
| switch-b1 | mgmt | 7.861 | 32.861 | 196 | 177 |
| switch-b2 | ether1 | 7.861 | 32.861 | 190 | 168 |
| switch-b2 | ether2 | 7.861 | 32.861 | 64 | 66 |
| switch-b2 | ether3 | 7.861 | 32.861 | 264 | 269 |
| switch-b2 | ether4 | 7.861 | 32.861 | 268 | 265 |
| switch-b2 | host1 | 7.861 | 32.861 | 268 | 265 |
| switch-b2 | inter-pair | 7.861 | 32.861 | 264 | 269 |
| switch-b2 | mgmt | 7.861 | 32.861 | 190 | 167 |

**Inter-pair impairment cleared**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 32.861 | 51.861 | 1314 | 1040 |
| switch-a1 | ether2 | 32.861 | 51.861 | 47 | 47 |
| switch-a1 | ether3 | 32.861 | 51.861 | 372 | 364 |
| switch-a1 | ether4 | 32.861 | 51.861 | 380 | 381 |
| switch-a1 | host2 | 32.861 | 51.861 | 380 | 381 |
| switch-a1 | inter-pair | 32.861 | 51.861 | 372 | 364 |
| switch-a1 | lo | 32.861 | 51.861 | 1 | 1 |
| switch-a1 | mgmt | 32.861 | 51.861 | 1316 | 1042 |
| switch-a2 | ether1 | 32.860 | 51.860 | 1327 | 1052 |
| switch-a2 | ether2 | 32.860 | 51.860 | 47 | 47 |
| switch-a2 | ether3 | 32.860 | 51.860 | 199 | 204 |
| switch-a2 | ether4 | 32.860 | 51.860 | 203 | 201 |
| switch-a2 | host2 | 32.860 | 51.860 | 203 | 201 |
| switch-a2 | inter-pair | 32.860 | 51.860 | 199 | 204 |
| switch-a2 | mgmt | 32.860 | 51.860 | 1327 | 1052 |
| switch-b1 | ether1 | 32.861 | 51.861 | 1335 | 1052 |
| switch-b1 | ether2 | 32.861 | 51.861 | 45 | 49 |
| switch-b1 | ether3 | 32.861 | 51.861 | 367 | 364 |
| switch-b1 | ether4 | 32.861 | 51.861 | 375 | 380 |
| switch-b1 | host1 | 32.861 | 51.861 | 375 | 380 |
| switch-b1 | inter-pair | 32.861 | 51.861 | 367 | 364 |
| switch-b1 | mgmt | 32.861 | 51.861 | 1335 | 1052 |
| switch-b2 | ether1 | 32.861 | 51.861 | 1330 | 1047 |
| switch-b2 | ether2 | 32.861 | 51.861 | 49 | 45 |
| switch-b2 | ether3 | 32.861 | 51.861 | 204 | 199 |
| switch-b2 | ether4 | 32.861 | 51.861 | 204 | 201 |
| switch-b2 | host1 | 32.861 | 51.861 | 204 | 201 |
| switch-b2 | inter-pair | 32.861 | 51.861 | 204 | 199 |
| switch-b2 | lo | 32.861 | 51.861 | 1 | 1 |
| switch-b2 | mgmt | 32.861 | 51.861 | 1332 | 1049 |

**Inter-pair bond recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 51.861 | 55.861 | 30 | 25 |
| switch-a1 | ether2 | 51.861 | 55.861 | 11 | 10 |
| switch-a1 | ether3 | 51.861 | 55.861 | 81 | 83 |
| switch-a1 | ether4 | 51.861 | 55.861 | 83 | 81 |
| switch-a1 | host2 | 51.861 | 55.861 | 83 | 81 |
| switch-a1 | inter-pair | 51.861 | 55.861 | 81 | 83 |
| switch-a1 | mgmt | 51.861 | 55.861 | 30 | 25 |
| switch-a2 | ether1 | 51.860 | 55.860 | 33 | 25 |
| switch-a2 | ether2 | 51.860 | 55.860 | 10 | 11 |
| switch-a2 | ether3 | 51.860 | 55.860 | 43 | 43 |
| switch-a2 | ether4 | 51.860 | 55.860 | 43 | 42 |
| switch-a2 | host2 | 51.860 | 55.860 | 43 | 42 |
| switch-a2 | inter-pair | 51.860 | 55.860 | 43 | 43 |
| switch-a2 | mgmt | 51.860 | 55.860 | 33 | 25 |
| switch-b1 | ether1 | 51.861 | 55.861 | 31 | 28 |
| switch-b1 | ether2 | 51.861 | 55.861 | 9 | 8 |
| switch-b1 | ether3 | 51.861 | 55.861 | 83 | 81 |
| switch-b1 | ether4 | 51.861 | 55.861 | 82 | 82 |
| switch-b1 | host1 | 51.861 | 55.861 | 82 | 82 |
| switch-b1 | inter-pair | 51.861 | 55.861 | 83 | 81 |
| switch-b1 | mgmt | 51.861 | 55.861 | 31 | 28 |
| switch-b2 | ether1 | 51.861 | 55.861 | 31 | 22 |
| switch-b2 | ether2 | 51.861 | 55.861 | 8 | 9 |
| switch-b2 | ether3 | 51.861 | 55.861 | 43 | 43 |
| switch-b2 | ether4 | 51.861 | 55.861 | 43 | 42 |
| switch-b2 | host1 | 51.861 | 55.861 | 43 | 42 |
| switch-b2 | inter-pair | 51.861 | 55.861 | 43 | 43 |
| switch-b2 | mgmt | 51.861 | 55.861 | 31 | 22 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.584769 to 58.1467 s | must\_not ether3 link down | pass | not logged |
| Whole test | switch-b1 -0.527262 to 58.2184 s | must\_not ether3 link down | pass | not logged |
| Whole test | switch-a1 -0.584769 to 58.1467 s, switch-a2 -0.558912 to 58.1783 s, switch-b1 -0.527262 to 58.2184 s, switch-b2 -0.494746 to 58.2567 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.345 | test | inter-pair-member-two-way-loss started in lab two-pair-strict |
| -0.623 | state | lab state before the test, try 1: pass |
| -0.585 | switch-a1 log | script,info networka inter-pair-member-two-way-loss start |
| -0.559 | switch-a2 log | script,info networka inter-pair-member-two-way-loss start |
| -0.527 | switch-b1 log | script,info networka inter-pair-member-two-way-loss start |
| -0.495 | switch-b2 log | script,info networka inter-pair-member-two-way-loss start |
| -0.493 | switch log | marker 'networka inter-pair-member-two-way-loss start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.140 | state | check before the steps: pass |
| -0.140 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.140 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.140 | state | All four switches run with spanning tree off. pass |
| -0.140 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.140 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.140 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.140 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.140 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.140 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.140 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.139 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.139 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.139 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.113 | capture | started at host1:bond0 |
| -0.113 | capture | started at host1:eth1 |
| -0.113 | capture | started at host1:eth2 |
| -0.113 | capture | started at host1:via-secondaries |
| -0.113 | capture | started at host2:bond0 |
| -0.113 | capture | started at host2:eth1 |
| -0.113 | capture | started at host2:eth2 |
| -0.112 | capture | started at switch-a1:eth2 |
| -0.062 | capture | started at switch-a1:eth1 |
| -0.062 | capture | started at switch-a2:eth1 |
| -0.062 | capture | started at switch-a2:eth2 |
| -0.062 | capture | started at switch-b1:eth1 |
| -0.062 | capture | started at switch-b1:eth2 |
| -0.062 | capture | started at switch-b2:eth1 |
| -0.062 | capture | started at switch-b2:eth2 |
| -0.009 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.006 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.003 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.970 | quiet window | clean |
| 3.970 | step | Baseline |
| 8.014 | state | Baseline pass |
| 8.014 | step | Inter-pair member loses frames in both directions |
| 8.072 | fault | applying the rule for switch-a1:eth2 on switch-a1:eth2, switch-b1:eth2 |
| 8.085 | fault | read back the rule for switch-a1:eth2 |
| 8.109 | host2-to-host1 | 242 pings lost at one ping every 100 ms, traffic stopped for 25.064 to 25.272 s, request absent at destination; lost requests seen at host1:eth1 0 of 242, host1:eth2 0 of 242, host2:eth1 242 of 242, host2:eth2 0 of 242, switch-a1:eth2 0 of 242, switch-a2:eth2 0 of 242, switch-b1:eth2 0 of 242, switch-b2:eth2 0 of 242 |
| 8.110 | host1-to-host2 | 242 pings lost at one ping every 100 ms, traffic stopped for 25.063 to 25.272 s, request absent at destination; lost requests seen at host1:eth1 242 of 242, host1:eth2 0 of 242, host2:eth1 0 of 242, host2:eth2 0 of 242, switch-a1:eth2 0 of 242, switch-a2:eth2 0 of 242, switch-b1:eth2 0 of 242, switch-b2:eth2 0 of 242 |
| 33.178 | state | Inter-pair member loses frames in both directions pass |
| 33.178 | step | Inter-pair impairment cleared |
| 33.196 | fault | removed the rule for switch-a1:eth2, 445 packets dropped |
| 33.548 | recovery | full lab state after clearing the rule is fail |
| 34.095 | recovery | full lab state after clearing the rule is fail |
| 34.644 | recovery | full lab state after clearing the rule is fail |
| 35.197 | recovery | full lab state after clearing the rule is fail |
| 35.748 | recovery | full lab state after clearing the rule is fail |
| 36.289 | recovery | full lab state after clearing the rule is fail |
| 36.828 | recovery | full lab state after clearing the rule is fail |
| 37.370 | recovery | full lab state after clearing the rule is fail |
| 37.901 | recovery | full lab state after clearing the rule is fail |
| 38.445 | recovery | full lab state after clearing the rule is fail |
| 39.000 | recovery | full lab state after clearing the rule is fail |
| 39.552 | recovery | full lab state after clearing the rule is fail |
| 40.093 | recovery | full lab state after clearing the rule is fail |
| 40.624 | recovery | full lab state after clearing the rule is fail |
| 41.159 | recovery | full lab state after clearing the rule is fail |
| 41.684 | recovery | full lab state after clearing the rule is fail |
| 42.218 | recovery | full lab state after clearing the rule is fail |
| 42.766 | recovery | full lab state after clearing the rule is fail |
| 43.316 | recovery | full lab state after clearing the rule is fail |
| 43.856 | recovery | full lab state after clearing the rule is fail |
| 44.406 | recovery | full lab state after clearing the rule is fail |
| 44.946 | recovery | full lab state after clearing the rule is fail |
| 45.487 | recovery | full lab state after clearing the rule is fail |
| 46.034 | recovery | full lab state after clearing the rule is fail |
| 46.574 | recovery | full lab state after clearing the rule is fail |
| 47.120 | recovery | full lab state after clearing the rule is fail |
| 47.666 | recovery | full lab state after clearing the rule is pass |
| 52.666 | step | Inter-pair bond recovery |
| 56.667 | state | MLAG-state sampling stopped |
| 56.667 | steps | last step ended |
| 57.592 | state | check after the steps: pass |
| 57.592 | state | All four switches run RouterOS 7.26rc4. pass |
| 57.592 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 57.592 | state | All four switches run with spanning tree off. pass |
| 57.592 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 57.592 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 57.592 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 57.592 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 57.592 | state | Both cables of every host are eligible in its LACP bond. pass |
| 57.592 | streams | measurement ended; captures wait for final replies |
| 58.107 | stopped | captures and streams stopped |
| 58.147 | switch-a1 log | script,info networka inter-pair-member-two-way-loss end |
| 58.178 | switch-a2 log | script,info networka inter-pair-member-two-way-loss end |
| 58.218 | switch-b1 log | script,info networka inter-pair-member-two-way-loss end |
| 58.257 | switch-b2 log | script,info networka inter-pair-member-two-way-loss end |
| 58.258 | switch log | marker 'networka inter-pair-member-two-way-loss end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
