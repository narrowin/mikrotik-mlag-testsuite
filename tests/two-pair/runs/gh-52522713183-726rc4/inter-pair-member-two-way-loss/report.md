# FAIL — inter-pair-member-two-way-loss

Drop every frame in both directions on the inter-pair bond member between switch-a1 and switch-b1 while carrier stays up. Measure failover to the surviving member and any outage when the impaired member returns.

- Step Inter-pair member loses frames in both directions is fail.
- Step Inter-pair impairment cleared is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair member loses frames in both directions | host1:bond0 → host2:bond0 | 4 s | 242 at one ping every 100 ms | 25.0639 to 25.2731 s | fail |
| Inter-pair member loses frames in both directions | host2:bond0 → host1:bond0 | 4 s | 241 at one ping every 100 ms | 24.96 to 25.167 s | fail |
| Inter-pair member loses frames in both directions | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair impairment cleared | host1:bond0 → host2:bond0 | 4 s | 242 at one ping every 100 ms | 25.0639 to 25.2731 s | fail |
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
- switch-a1:eth1 · 276 frames (138 from 52:54:00:16:9a:01, 138 from 52:54:00:e5:b4:01), most in 10 s: 52, from 36.3213 s (Inter-pair impairment cleared), most in 1 s: 12 · pass.
- switch-a2:eth1 · 277 frames (138 from 52:54:00:16:9a:01, 139 from 52:54:00:e5:b4:01), most in 10 s: 52, from 36.3213 s (Inter-pair impairment cleared), most in 1 s: 12 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 280 frames (140 from 52:54:00:44:db:01, 140 from 52:54:00:e9:74:01), most in 10 s: 52, from 4.1283 s (Baseline), most in 1 s: 10 · pass.
- switch-b2:eth1 · 280 frames (140 from 52:54:00:44:db:01, 140 from 52:54:00:e9:74:01), most in 10 s: 52, from 4.12831 s (Baseline), most in 1 s: 10 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 58 samples, 0 unreachable, longest interval 1.0002 s.
- switch-a2 · 58 samples, 0 unreachable, longest interval 1.00022 s.
- switch-b1 · 58 samples, 0 unreachable, longest interval 1.00142 s.
- switch-b2 · 58 samples, 0 unreachable, longest interval 1.00033 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.153 | 3.847 | 178 | 138 |
| switch-a1 | ether2 | -0.153 | 3.847 | 39 | 31 |
| switch-a1 | ether3 | -0.153 | 3.847 | 96 | 92 |
| switch-a1 | ether4 | -0.153 | 3.847 | 96 | 92 |
| switch-a1 | host2 | -0.153 | 3.847 | 96 | 92 |
| switch-a1 | inter-pair | -0.153 | 3.847 | 96 | 92 |
| switch-a1 | lo | -0.153 | 3.847 | 1 | 1 |
| switch-a1 | mgmt | -0.153 | 3.847 | 180 | 134 |
| switch-a2 | ether1 | -0.153 | 3.847 | 175 | 140 |
| switch-a2 | ether2 | -0.153 | 3.847 | 47 | 61 |
| switch-a2 | ether3 | -0.153 | 3.847 | 53 | 53 |
| switch-a2 | ether4 | -0.153 | 3.847 | 57 | 51 |
| switch-a2 | host2 | -0.153 | 3.847 | 57 | 51 |
| switch-a2 | inter-pair | -0.153 | 3.847 | 53 | 53 |
| switch-a2 | lo | -0.153 | 3.847 | 1 | 1 |
| switch-a2 | mgmt | -0.153 | 3.847 | 177 | 135 |
| switch-b1 | ether1 | -0.152 | 3.848 | 161 | 127 |
| switch-b1 | ether2 | -0.152 | 3.848 | 29 | 25 |
| switch-b1 | ether3 | -0.152 | 3.848 | 71 | 69 |
| switch-b1 | ether4 | -0.152 | 3.848 | 73 | 67 |
| switch-b1 | host1 | -0.152 | 3.848 | 73 | 67 |
| switch-b1 | inter-pair | -0.152 | 3.848 | 71 | 69 |
| switch-b1 | lo | -0.152 | 3.848 | 1 | 1 |
| switch-b1 | mgmt | -0.152 | 3.848 | 163 | 125 |
| switch-b2 | ether1 | -0.152 | 3.848 | 169 | 125 |
| switch-b2 | ether2 | -0.152 | 3.848 | 27 | 31 |
| switch-b2 | ether3 | -0.152 | 3.848 | 50 | 51 |
| switch-b2 | ether4 | -0.152 | 3.848 | 54 | 48 |
| switch-b2 | host1 | -0.152 | 3.848 | 54 | 48 |
| switch-b2 | inter-pair | -0.152 | 3.848 | 50 | 51 |
| switch-b2 | lo | -0.152 | 3.848 | 1 | 1 |
| switch-b2 | mgmt | -0.152 | 3.848 | 171 | 123 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.847 | 7.847 | 34 | 25 |
| switch-a1 | ether2 | 3.847 | 7.847 | 13 | 10 |
| switch-a1 | ether3 | 3.847 | 7.847 | 81 | 82 |
| switch-a1 | ether4 | 3.847 | 7.847 | 82 | 81 |
| switch-a1 | host2 | 3.847 | 7.847 | 82 | 81 |
| switch-a1 | inter-pair | 3.847 | 7.847 | 81 | 82 |
| switch-a1 | mgmt | 3.847 | 7.847 | 33 | 24 |
| switch-a2 | ether1 | 3.847 | 7.847 | 27 | 22 |
| switch-a2 | ether2 | 3.847 | 7.847 | 6 | 7 |
| switch-a2 | ether3 | 3.847 | 7.847 | 32 | 32 |
| switch-a2 | ether4 | 3.847 | 7.847 | 32 | 32 |
| switch-a2 | host2 | 3.847 | 7.847 | 42 | 42 |
| switch-a2 | inter-pair | 3.847 | 7.847 | 42 | 42 |
| switch-a2 | mgmt | 3.847 | 7.847 | 37 | 28 |
| switch-b1 | ether1 | 3.848 | 7.848 | 35 | 31 |
| switch-b1 | ether2 | 3.848 | 7.848 | 11 | 10 |
| switch-b1 | ether3 | 3.848 | 7.848 | 82 | 82 |
| switch-b1 | ether4 | 3.848 | 7.848 | 82 | 83 |
| switch-b1 | host1 | 3.848 | 7.848 | 82 | 83 |
| switch-b1 | inter-pair | 3.848 | 7.848 | 82 | 82 |
| switch-b1 | mgmt | 3.848 | 7.848 | 34 | 30 |
| switch-b2 | ether1 | 3.848 | 7.848 | 32 | 33 |
| switch-b2 | ether2 | 3.848 | 7.848 | 10 | 13 |
| switch-b2 | ether3 | 3.848 | 7.848 | 42 | 42 |
| switch-b2 | ether4 | 3.848 | 7.848 | 42 | 42 |
| switch-b2 | host1 | 3.848 | 7.848 | 42 | 42 |
| switch-b2 | inter-pair | 3.848 | 7.848 | 42 | 42 |
| switch-b2 | mgmt | 3.848 | 7.848 | 32 | 32 |

**Inter-pair member loses frames in both directions**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.847 | 32.847 | 195 | 181 |
| switch-a1 | ether2 | 7.847 | 32.847 | 63 | 65 |
| switch-a1 | ether3 | 7.847 | 32.847 | 223 | 6 |
| switch-a1 | ether4 | 7.847 | 32.847 | 34 | 268 |
| switch-a1 | host2 | 7.847 | 32.847 | 34 | 268 |
| switch-a1 | inter-pair | 7.847 | 32.847 | 223 | 6 |
| switch-a1 | lo | 7.847 | 32.847 | 1 | 1 |
| switch-a1 | mgmt | 7.847 | 32.847 | 197 | 182 |
| switch-a2 | ether1 | 7.847 | 32.847 | 202 | 174 |
| switch-a2 | ether2 | 7.847 | 32.847 | 69 | 69 |
| switch-a2 | ether3 | 7.847 | 32.847 | 277 | 278 |
| switch-a2 | ether4 | 7.847 | 32.847 | 281 | 275 |
| switch-a2 | host2 | 7.847 | 32.847 | 271 | 265 |
| switch-a2 | inter-pair | 7.847 | 32.847 | 267 | 268 |
| switch-a2 | lo | 7.847 | 32.847 | 1 | 1 |
| switch-a2 | mgmt | 7.847 | 32.847 | 193 | 169 |
| switch-b1 | ether1 | 7.848 | 32.848 | 199 | 189 |
| switch-b1 | ether2 | 7.848 | 32.848 | 68 | 67 |
| switch-b1 | ether3 | 7.848 | 32.848 | 236 | 26 |
| switch-b1 | ether4 | 7.848 | 32.848 | 53 | 279 |
| switch-b1 | host1 | 7.848 | 32.848 | 53 | 279 |
| switch-b1 | inter-pair | 7.848 | 32.848 | 236 | 26 |
| switch-b1 | lo | 7.848 | 32.848 | 1 | 1 |
| switch-b1 | mgmt | 7.848 | 32.848 | 201 | 190 |
| switch-b2 | ether1 | 7.848 | 32.848 | 207 | 185 |
| switch-b2 | ether2 | 7.848 | 32.848 | 67 | 66 |
| switch-b2 | ether3 | 7.848 | 32.848 | 268 | 267 |
| switch-b2 | ether4 | 7.848 | 32.848 | 272 | 265 |
| switch-b2 | host1 | 7.848 | 32.848 | 272 | 265 |
| switch-b2 | inter-pair | 7.848 | 32.848 | 268 | 267 |
| switch-b2 | lo | 7.848 | 32.848 | 1 | 1 |
| switch-b2 | mgmt | 7.848 | 32.848 | 209 | 187 |

**Inter-pair impairment cleared**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 32.847 | 52.847 | 1290 | 1041 |
| switch-a1 | ether2 | 32.847 | 52.847 | 48 | 48 |
| switch-a1 | ether3 | 32.847 | 52.847 | 388 | 384 |
| switch-a1 | ether4 | 32.847 | 52.847 | 395 | 400 |
| switch-a1 | host2 | 32.847 | 52.847 | 395 | 400 |
| switch-a1 | inter-pair | 32.847 | 52.847 | 388 | 384 |
| switch-a1 | mgmt | 32.847 | 52.847 | 1290 | 1041 |
| switch-a2 | ether1 | 32.847 | 52.847 | 1304 | 1043 |
| switch-a2 | ether2 | 32.847 | 52.847 | 48 | 48 |
| switch-a2 | ether3 | 32.847 | 52.847 | 211 | 210 |
| switch-a2 | ether4 | 32.847 | 52.847 | 211 | 211 |
| switch-a2 | host2 | 32.847 | 52.847 | 211 | 211 |
| switch-a2 | inter-pair | 32.847 | 52.847 | 211 | 210 |
| switch-a2 | mgmt | 32.847 | 52.847 | 1304 | 1043 |
| switch-b1 | ether1 | 32.848 | 52.848 | 1287 | 1027 |
| switch-b1 | ether2 | 32.848 | 52.848 | 48 | 48 |
| switch-b1 | ether3 | 32.848 | 52.848 | 378 | 364 |
| switch-b1 | ether4 | 32.848 | 52.848 | 376 | 391 |
| switch-b1 | host1 | 32.848 | 52.848 | 376 | 391 |
| switch-b1 | inter-pair | 32.848 | 52.848 | 378 | 364 |
| switch-b1 | mgmt | 32.848 | 52.848 | 1287 | 1027 |
| switch-b2 | ether1 | 32.848 | 52.848 | 1294 | 1031 |
| switch-b2 | ether2 | 32.848 | 52.848 | 48 | 48 |
| switch-b2 | ether3 | 32.848 | 52.848 | 210 | 211 |
| switch-b2 | ether4 | 32.848 | 52.848 | 210 | 211 |
| switch-b2 | host1 | 32.848 | 52.848 | 210 | 211 |
| switch-b2 | inter-pair | 32.848 | 52.848 | 210 | 211 |
| switch-b2 | mgmt | 32.848 | 52.848 | 1294 | 1031 |

**Inter-pair bond recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 52.847 | 56.847 | 36 | 27 |
| switch-a1 | ether2 | 52.847 | 56.847 | 9 | 8 |
| switch-a1 | ether3 | 52.847 | 56.847 | 80 | 81 |
| switch-a1 | ether4 | 52.847 | 56.847 | 81 | 81 |
| switch-a1 | host2 | 52.847 | 56.847 | 81 | 81 |
| switch-a1 | inter-pair | 52.847 | 56.847 | 80 | 81 |
| switch-a1 | mgmt | 52.847 | 56.847 | 36 | 27 |
| switch-a2 | ether1 | 52.847 | 56.847 | 26 | 22 |
| switch-a2 | ether2 | 52.847 | 56.847 | 6 | 7 |
| switch-a2 | ether3 | 52.847 | 56.847 | 31 | 32 |
| switch-a2 | ether4 | 52.847 | 56.847 | 31 | 32 |
| switch-a2 | host2 | 52.847 | 56.847 | 42 | 43 |
| switch-a2 | inter-pair | 52.847 | 56.847 | 42 | 43 |
| switch-a2 | mgmt | 52.847 | 56.847 | 37 | 31 |
| switch-b1 | ether1 | 52.848 | 56.848 | 37 | 28 |
| switch-b1 | ether2 | 52.848 | 56.848 | 11 | 10 |
| switch-b1 | ether3 | 52.848 | 56.848 | 81 | 80 |
| switch-b1 | ether4 | 52.848 | 56.848 | 80 | 82 |
| switch-b1 | host1 | 52.848 | 56.848 | 80 | 82 |
| switch-b1 | inter-pair | 52.848 | 56.848 | 81 | 80 |
| switch-b1 | mgmt | 52.848 | 56.848 | 37 | 28 |
| switch-b2 | ether1 | 52.848 | 56.848 | 36 | 31 |
| switch-b2 | ether2 | 52.848 | 56.848 | 10 | 11 |
| switch-b2 | ether3 | 52.848 | 56.848 | 43 | 42 |
| switch-b2 | ether4 | 52.848 | 56.848 | 43 | 43 |
| switch-b2 | host1 | 52.848 | 56.848 | 43 | 43 |
| switch-b2 | inter-pair | 52.848 | 56.848 | 43 | 42 |
| switch-b2 | mgmt | 52.848 | 56.848 | 36 | 31 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.597551 to 58.369 s | must\_not ether3 link down | pass | not logged |
| Whole test | switch-b1 -0.510194 to 58.4347 s | must\_not ether3 link down | pass | not logged |
| Whole test | switch-a1 -0.597551 to 58.369 s, switch-a2 -0.556532 to 58.4014 s, switch-b1 -0.510194 to 58.4347 s, switch-b2 -0.471062 to 58.478 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.417 | test | inter-pair-member-two-way-loss started in lab two-pair |
| -0.637 | state | lab state before the test, try 1: pass |
| -0.598 | switch-a1 log | script,info networka inter-pair-member-two-way-loss start |
| -0.557 | switch-a2 log | script,info networka inter-pair-member-two-way-loss start |
| -0.510 | switch-b1 log | script,info networka inter-pair-member-two-way-loss start |
| -0.471 | switch-b2 log | script,info networka inter-pair-member-two-way-loss start |
| -0.464 | switch log | marker 'networka inter-pair-member-two-way-loss start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.154 | state | check before the steps: pass |
| -0.154 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.154 | state | All four switches run with spanning tree off. pass |
| -0.154 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.154 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.154 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.154 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.154 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.154 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.153 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.153 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.152 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.152 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.117 | capture | started at host1:bond0 |
| -0.116 | capture | started at host1:eth1 |
| -0.116 | capture | started at host1:eth2 |
| -0.116 | capture | started at host1:via-secondaries |
| -0.116 | capture | started at host2:bond0 |
| -0.116 | capture | started at host2:eth1 |
| -0.116 | capture | started at host2:eth2 |
| -0.116 | capture | started at switch-a1:eth2 |
| -0.065 | capture | started at switch-a1:eth1 |
| -0.065 | capture | started at switch-a2:eth1 |
| -0.065 | capture | started at switch-a2:eth2 |
| -0.065 | capture | started at switch-b1:eth1 |
| -0.065 | capture | started at switch-b1:eth2 |
| -0.065 | capture | started at switch-b2:eth1 |
| -0.065 | capture | started at switch-b2:eth2 |
| -0.010 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.006 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.048 | quiet window | clean |
| 4.048 | step | Baseline |
| 8.094 | state | Baseline pass |
| 8.094 | step | Inter-pair member loses frames in both directions |
| 8.125 | fault | applying the rule for switch-a1:eth2 on switch-a1:eth2, switch-b1:eth2 |
| 8.142 | fault | read back the rule for switch-a1:eth2 |
| 8.182 | host1-to-host2 | 242 pings lost at one ping every 100 ms, traffic stopped for 25.064 to 25.273 s, request absent at destination; lost requests seen at host1:eth1 242 of 242, host1:eth2 0 of 242, host2:eth1 0 of 242, host2:eth2 0 of 242, switch-a1:eth2 0 of 242, switch-a2:eth2 0 of 242, switch-b1:eth2 0 of 242, switch-b2:eth2 0 of 242 |
| 8.214 | host2-to-host1 | 241 pings lost at one ping every 100 ms, traffic stopped for 24.96 to 25.167 s, request absent at destination; lost requests seen at host1:eth1 0 of 241, host1:eth2 0 of 241, host2:eth1 241 of 241, host2:eth2 0 of 241, switch-a1:eth2 0 of 241, switch-a2:eth2 0 of 241, switch-b1:eth2 0 of 241, switch-b2:eth2 0 of 241 |
| 33.233 | state | Inter-pair member loses frames in both directions pass |
| 33.233 | step | Inter-pair impairment cleared |
| 33.256 | fault | removed the rule for switch-a1:eth2, 444 packets dropped |
| 33.569 | recovery | full lab state after clearing the rule is fail |
| 34.085 | recovery | full lab state after clearing the rule is fail |
| 34.595 | recovery | full lab state after clearing the rule is fail |
| 35.107 | recovery | full lab state after clearing the rule is fail |
| 35.609 | recovery | full lab state after clearing the rule is fail |
| 36.117 | recovery | full lab state after clearing the rule is fail |
| 36.635 | recovery | full lab state after clearing the rule is fail |
| 37.155 | recovery | full lab state after clearing the rule is fail |
| 37.657 | recovery | full lab state after clearing the rule is fail |
| 38.147 | recovery | full lab state after clearing the rule is fail |
| 38.655 | recovery | full lab state after clearing the rule is fail |
| 39.165 | recovery | full lab state after clearing the rule is fail |
| 39.685 | recovery | full lab state after clearing the rule is fail |
| 40.197 | recovery | full lab state after clearing the rule is fail |
| 40.707 | recovery | full lab state after clearing the rule is fail |
| 41.217 | recovery | full lab state after clearing the rule is fail |
| 41.728 | recovery | full lab state after clearing the rule is fail |
| 42.240 | recovery | full lab state after clearing the rule is fail |
| 42.759 | recovery | full lab state after clearing the rule is fail |
| 43.271 | recovery | full lab state after clearing the rule is fail |
| 43.783 | recovery | full lab state after clearing the rule is fail |
| 44.303 | recovery | full lab state after clearing the rule is fail |
| 44.814 | recovery | full lab state after clearing the rule is fail |
| 45.327 | recovery | full lab state after clearing the rule is fail |
| 45.846 | recovery | full lab state after clearing the rule is fail |
| 46.357 | recovery | full lab state after clearing the rule is fail |
| 46.873 | recovery | full lab state after clearing the rule is fail |
| 47.384 | recovery | full lab state after clearing the rule is fail |
| 47.915 | recovery | full lab state after clearing the rule is pass |
| 52.916 | step | Inter-pair bond recovery |
| 56.916 | state | MLAG-state sampling stopped |
| 56.917 | steps | last step ended |
| 57.817 | state | check after the steps: pass |
| 57.817 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 57.817 | state | All four switches run with spanning tree off. pass |
| 57.817 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 57.817 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 57.817 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 57.817 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 57.817 | state | Both cables of every host are eligible in its LACP bond. pass |
| 57.817 | streams | measurement ended; captures wait for final replies |
| 58.331 | stopped | captures and streams stopped |
| 58.369 | switch-a1 log | script,info networka inter-pair-member-two-way-loss end |
| 58.401 | switch-a2 log | script,info networka inter-pair-member-two-way-loss end |
| 58.435 | switch-b1 log | script,info networka inter-pair-member-two-way-loss end |
| 58.478 | switch-b2 log | script,info networka inter-pair-member-two-way-loss end |
| 58.483 | switch log | marker 'networka inter-pair-member-two-way-loss end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
