# FAIL — inter-pair-member-two-way-loss

Drop every frame in both directions on the inter-pair bond member between switch-a1 and switch-b1 while carrier stays up. Measure failover to the surviving member and any outage when the impaired member returns.

- Step Inter-pair member loses frames in both directions is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair member loses frames in both directions | host1:bond0 → host2:bond0 | 4 s | 241 at one ping every 100 ms | 24.9599 to 25.168 s | fail |
| Inter-pair member loses frames in both directions | host2:bond0 → host1:bond0 | 4 s | 241 at one ping every 100 ms | 24.96 to 25.168 s | fail |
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
- switch-a1:eth1 · 286 frames (143 from 52:54:00:2e:a9:01, 143 from 52:54:00:48:7a:01), most in 10 s: 56, from 48.4937 s (Inter-pair impairment cleared), most in 1 s: 12 · pass.
- switch-a2:eth1 · 286 frames (143 from 52:54:00:2e:a9:01, 143 from 52:54:00:48:7a:01), most in 10 s: 56, from 48.4937 s (Inter-pair impairment cleared), most in 1 s: 12 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 282 frames (141 from 52:54:00:32:0d:01, 141 from 52:54:00:b4:d0:01), most in 10 s: 56, from 15.4974 s (Inter-pair member loses frames in both directions), most in 1 s: 12 · pass.
- switch-b2:eth1 · 282 frames (141 from 52:54:00:32:0d:01, 141 from 52:54:00:b4:d0:01), most in 10 s: 56, from 15.4975 s (Inter-pair member loses frames in both directions), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 58 samples, 0 unreachable, longest interval 1.00011 s.
- switch-a2 · 58 samples, 0 unreachable, longest interval 1.00011 s.
- switch-b1 · 58 samples, 0 unreachable, longest interval 1.00029 s.
- switch-b2 · 58 samples, 0 unreachable, longest interval 1.0005 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.281 | 3.719 | 173 | 131 |
| switch-a1 | ether2 | -0.281 | 3.719 | 45 | 31 |
| switch-a1 | ether3 | -0.281 | 3.719 | 90 | 94 |
| switch-a1 | ether4 | -0.281 | 3.719 | 97 | 87 |
| switch-a1 | host2 | -0.281 | 3.719 | 97 | 87 |
| switch-a1 | inter-pair | -0.281 | 3.719 | 90 | 94 |
| switch-a1 | lo | -0.281 | 3.719 | 1 | 1 |
| switch-a1 | mgmt | -0.281 | 3.719 | 175 | 126 |
| switch-a2 | ether1 | -0.281 | 3.719 | 173 | 125 |
| switch-a2 | ether2 | -0.281 | 3.719 | 29 | 39 |
| switch-a2 | ether3 | -0.281 | 3.719 | 52 | 48 |
| switch-a2 | ether4 | -0.281 | 3.719 | 53 | 45 |
| switch-a2 | host2 | -0.281 | 3.719 | 53 | 45 |
| switch-a2 | inter-pair | -0.281 | 3.719 | 52 | 48 |
| switch-a2 | lo | -0.281 | 3.719 | 1 | 1 |
| switch-a2 | mgmt | -0.281 | 3.719 | 175 | 123 |
| switch-b1 | ether1 | -0.280 | 3.720 | 185 | 132 |
| switch-b1 | ether2 | -0.280 | 3.720 | 29 | 26 |
| switch-b1 | ether3 | -0.280 | 3.720 | 86 | 84 |
| switch-b1 | ether4 | -0.280 | 3.720 | 88 | 83 |
| switch-b1 | host1 | -0.280 | 3.720 | 88 | 83 |
| switch-b1 | inter-pair | -0.280 | 3.720 | 86 | 84 |
| switch-b1 | lo | -0.280 | 3.720 | 1 | 1 |
| switch-b1 | mgmt | -0.280 | 3.720 | 187 | 131 |
| switch-b2 | ether1 | -0.281 | 3.720 | 154 | 119 |
| switch-b2 | ether2 | -0.281 | 3.720 | 24 | 26 |
| switch-b2 | ether3 | -0.281 | 3.720 | 37 | 40 |
| switch-b2 | ether4 | -0.281 | 3.720 | 42 | 33 |
| switch-b2 | host1 | -0.281 | 3.720 | 52 | 43 |
| switch-b2 | inter-pair | -0.281 | 3.720 | 47 | 51 |
| switch-b2 | lo | -0.281 | 3.720 | 1 | 1 |
| switch-b2 | mgmt | -0.281 | 3.720 | 165 | 127 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.719 | 7.719 | 33 | 26 |
| switch-a1 | ether2 | 3.719 | 7.719 | 9 | 8 |
| switch-a1 | ether3 | 3.719 | 7.719 | 82 | 83 |
| switch-a1 | ether4 | 3.719 | 7.719 | 83 | 82 |
| switch-a1 | host2 | 3.719 | 7.719 | 83 | 82 |
| switch-a1 | inter-pair | 3.719 | 7.719 | 82 | 83 |
| switch-a1 | mgmt | 3.719 | 7.719 | 32 | 25 |
| switch-a2 | ether1 | 3.719 | 7.719 | 35 | 28 |
| switch-a2 | ether2 | 3.719 | 7.719 | 8 | 9 |
| switch-a2 | ether3 | 3.719 | 7.719 | 44 | 43 |
| switch-a2 | ether4 | 3.719 | 7.719 | 43 | 43 |
| switch-a2 | host2 | 3.719 | 7.719 | 43 | 43 |
| switch-a2 | inter-pair | 3.719 | 7.719 | 44 | 43 |
| switch-a2 | mgmt | 3.719 | 7.719 | 34 | 27 |
| switch-b1 | ether1 | 3.720 | 7.720 | 29 | 29 |
| switch-b1 | ether2 | 3.720 | 7.720 | 11 | 10 |
| switch-b1 | ether3 | 3.720 | 7.720 | 83 | 82 |
| switch-b1 | ether4 | 3.720 | 7.720 | 82 | 83 |
| switch-b1 | host1 | 3.720 | 7.720 | 82 | 83 |
| switch-b1 | inter-pair | 3.720 | 7.720 | 83 | 82 |
| switch-b1 | mgmt | 3.720 | 7.720 | 29 | 29 |
| switch-b2 | ether1 | 3.720 | 7.720 | 37 | 36 |
| switch-b2 | ether2 | 3.720 | 7.720 | 12 | 13 |
| switch-b2 | ether3 | 3.720 | 7.720 | 53 | 55 |
| switch-b2 | ether4 | 3.720 | 7.720 | 53 | 53 |
| switch-b2 | host1 | 3.720 | 7.720 | 43 | 43 |
| switch-b2 | inter-pair | 3.720 | 7.720 | 43 | 44 |
| switch-b2 | mgmt | 3.720 | 7.720 | 27 | 27 |

**Inter-pair member loses frames in both directions**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.719 | 32.719 | 194 | 181 |
| switch-a1 | ether2 | 7.719 | 32.719 | 66 | 66 |
| switch-a1 | ether3 | 7.719 | 32.719 | 223 | 7 |
| switch-a1 | ether4 | 7.719 | 32.719 | 34 | 269 |
| switch-a1 | host2 | 7.719 | 32.719 | 34 | 269 |
| switch-a1 | inter-pair | 7.719 | 32.719 | 223 | 7 |
| switch-a1 | lo | 7.719 | 32.719 | 1 | 1 |
| switch-a1 | mgmt | 7.719 | 32.719 | 196 | 183 |
| switch-a2 | ether1 | 7.719 | 32.719 | 192 | 168 |
| switch-a2 | ether2 | 7.719 | 32.719 | 66 | 66 |
| switch-a2 | ether3 | 7.719 | 32.719 | 267 | 266 |
| switch-a2 | ether4 | 7.719 | 32.719 | 270 | 264 |
| switch-a2 | host2 | 7.719 | 32.719 | 270 | 264 |
| switch-a2 | inter-pair | 7.719 | 32.719 | 267 | 266 |
| switch-a2 | lo | 7.719 | 32.719 | 1 | 1 |
| switch-a2 | mgmt | 7.719 | 32.719 | 194 | 169 |
| switch-b1 | ether1 | 7.720 | 32.720 | 193 | 184 |
| switch-b1 | ether2 | 7.720 | 32.720 | 67 | 68 |
| switch-b1 | ether3 | 7.720 | 32.720 | 224 | 6 |
| switch-b1 | ether4 | 7.720 | 32.720 | 33 | 270 |
| switch-b1 | host1 | 7.720 | 32.720 | 33 | 270 |
| switch-b1 | inter-pair | 7.720 | 32.720 | 224 | 6 |
| switch-b1 | lo | 7.720 | 32.720 | 1 | 1 |
| switch-b1 | mgmt | 7.720 | 32.720 | 195 | 186 |
| switch-b2 | ether1 | 7.720 | 32.720 | 195 | 167 |
| switch-b2 | ether2 | 7.720 | 32.720 | 66 | 65 |
| switch-b2 | ether3 | 7.720 | 32.720 | 256 | 257 |
| switch-b2 | ether4 | 7.720 | 32.720 | 262 | 254 |
| switch-b2 | host1 | 7.720 | 32.720 | 272 | 264 |
| switch-b2 | inter-pair | 7.720 | 32.720 | 266 | 267 |
| switch-b2 | lo | 7.720 | 32.720 | 1 | 1 |
| switch-b2 | mgmt | 7.720 | 32.720 | 202 | 172 |

**Inter-pair impairment cleared**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 32.719 | 52.719 | 1328 | 1085 |
| switch-a1 | ether2 | 32.719 | 52.719 | 49 | 48 |
| switch-a1 | ether3 | 32.719 | 52.719 | 388 | 385 |
| switch-a1 | ether4 | 32.719 | 52.719 | 398 | 401 |
| switch-a1 | host2 | 32.719 | 52.719 | 398 | 401 |
| switch-a1 | inter-pair | 32.719 | 52.719 | 388 | 385 |
| switch-a1 | mgmt | 32.719 | 52.719 | 1329 | 1085 |
| switch-a2 | ether1 | 32.719 | 52.719 | 1345 | 1083 |
| switch-a2 | ether2 | 32.719 | 52.719 | 48 | 49 |
| switch-a2 | ether3 | 32.719 | 52.719 | 210 | 211 |
| switch-a2 | ether4 | 32.719 | 52.719 | 211 | 211 |
| switch-a2 | host2 | 32.719 | 52.719 | 211 | 211 |
| switch-a2 | inter-pair | 32.719 | 52.719 | 210 | 211 |
| switch-a2 | mgmt | 32.719 | 52.719 | 1345 | 1083 |
| switch-b1 | ether1 | 32.720 | 52.720 | 1334 | 1091 |
| switch-b1 | ether2 | 32.720 | 52.720 | 48 | 47 |
| switch-b1 | ether3 | 32.720 | 52.720 | 389 | 384 |
| switch-b1 | ether4 | 32.720 | 52.720 | 397 | 402 |
| switch-b1 | host1 | 32.720 | 52.720 | 397 | 402 |
| switch-b1 | inter-pair | 32.720 | 52.720 | 389 | 384 |
| switch-b1 | mgmt | 32.720 | 52.720 | 1334 | 1091 |
| switch-b2 | ether1 | 32.720 | 52.720 | 1325 | 1079 |
| switch-b2 | ether2 | 32.720 | 52.720 | 47 | 48 |
| switch-b2 | ether3 | 32.720 | 52.720 | 211 | 210 |
| switch-b2 | ether4 | 32.720 | 52.720 | 210 | 211 |
| switch-b2 | host1 | 32.720 | 52.720 | 200 | 201 |
| switch-b2 | inter-pair | 32.720 | 52.720 | 201 | 200 |
| switch-b2 | mgmt | 32.720 | 52.720 | 1320 | 1075 |

**Inter-pair bond recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 52.719 | 56.719 | 30 | 26 |
| switch-a1 | ether2 | 52.719 | 56.719 | 10 | 10 |
| switch-a1 | ether3 | 52.719 | 56.719 | 80 | 80 |
| switch-a1 | ether4 | 52.719 | 56.719 | 79 | 80 |
| switch-a1 | host2 | 52.719 | 56.719 | 79 | 80 |
| switch-a1 | inter-pair | 52.719 | 56.719 | 80 | 80 |
| switch-a1 | mgmt | 52.719 | 56.719 | 29 | 26 |
| switch-a2 | ether1 | 52.719 | 56.719 | 28 | 23 |
| switch-a2 | ether2 | 52.719 | 56.719 | 10 | 10 |
| switch-a2 | ether3 | 52.719 | 56.719 | 43 | 42 |
| switch-a2 | ether4 | 52.719 | 56.719 | 42 | 43 |
| switch-a2 | host2 | 52.719 | 56.719 | 42 | 43 |
| switch-a2 | inter-pair | 52.719 | 56.719 | 43 | 42 |
| switch-a2 | mgmt | 52.719 | 56.719 | 28 | 23 |
| switch-b1 | ether1 | 52.720 | 56.720 | 31 | 31 |
| switch-b1 | ether2 | 52.720 | 56.720 | 10 | 10 |
| switch-b1 | ether3 | 52.720 | 56.720 | 80 | 80 |
| switch-b1 | ether4 | 52.720 | 56.720 | 79 | 80 |
| switch-b1 | host1 | 52.720 | 56.720 | 79 | 80 |
| switch-b1 | inter-pair | 52.720 | 56.720 | 80 | 80 |
| switch-b1 | mgmt | 52.720 | 56.720 | 31 | 31 |
| switch-b2 | ether1 | 52.720 | 56.720 | 32 | 28 |
| switch-b2 | ether2 | 52.720 | 56.720 | 10 | 10 |
| switch-b2 | ether3 | 52.720 | 56.720 | 41 | 42 |
| switch-b2 | ether4 | 52.720 | 56.720 | 42 | 42 |
| switch-b2 | host1 | 52.720 | 56.720 | 42 | 42 |
| switch-b2 | inter-pair | 52.720 | 56.720 | 41 | 42 |
| switch-b2 | mgmt | 52.720 | 56.720 | 32 | 28 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.682606 to 58.5744 s | must\_not ether3 link down | pass | not logged |
| Whole test | switch-b1 -0.611483 to 58.6438 s | must\_not ether3 link down | pass | not logged |
| Whole test | switch-a1 -0.682606 to 58.5744 s, switch-a2 -0.635938 to 58.615 s, switch-b1 -0.611483 to 58.6438 s, switch-b2 -0.579179 to 58.6829 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.430 | test | inter-pair-member-two-way-loss started in lab two-pair |
| -0.710 | state | lab state before the test, try 1: pass |
| -0.683 | switch-a1 log | script,info networka inter-pair-member-two-way-loss start |
| -0.636 | switch-a2 log | script,info networka inter-pair-member-two-way-loss start |
| -0.611 | switch-b1 log | script,info networka inter-pair-member-two-way-loss start |
| -0.579 | switch-b2 log | script,info networka inter-pair-member-two-way-loss start |
| -0.574 | switch log | marker 'networka inter-pair-member-two-way-loss start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.282 | state | check before the steps: pass |
| -0.282 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.282 | state | All four switches run with spanning tree off. pass |
| -0.282 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.282 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.282 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.282 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.282 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.282 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.281 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.281 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.281 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.280 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.115 | capture | started at host1:bond0 |
| -0.115 | capture | started at host1:eth1 |
| -0.115 | capture | started at host1:eth2 |
| -0.115 | capture | started at host1:via-secondaries |
| -0.115 | capture | started at host2:bond0 |
| -0.115 | capture | started at host2:eth1 |
| -0.115 | capture | started at host2:eth2 |
| -0.112 | capture | started at switch-a1:eth2 |
| -0.111 | capture | started at switch-a2:eth2 |
| -0.111 | capture | started at switch-b1:eth2 |
| -0.111 | capture | started at switch-b2:eth2 |
| -0.061 | capture | started at switch-a1:eth1 |
| -0.061 | capture | started at switch-a2:eth1 |
| -0.061 | capture | started at switch-b1:eth1 |
| -0.061 | capture | started at switch-b2:eth1 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.004 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.929 | quiet window | clean |
| 3.929 | step | Baseline |
| 7.974 | state | Baseline pass |
| 7.974 | step | Inter-pair member loses frames in both directions |
| 8.017 | fault | applying the rule for switch-a1:eth2 on switch-a1:eth2, switch-b1:eth2 |
| 8.028 | fault | read back the rule for switch-a1:eth2 |
| 8.102 | host1-to-host2 | 241 pings lost at one ping every 100 ms, traffic stopped for 24.96 to 25.168 s, request absent at destination; lost requests seen at host1:eth1 241 of 241, host1:eth2 0 of 241, host2:eth1 0 of 241, host2:eth2 0 of 241, switch-a1:eth2 0 of 241, switch-a2:eth2 0 of 241, switch-b1:eth2 0 of 241, switch-b2:eth2 0 of 241 |
| 8.109 | host2-to-host1 | 241 pings lost at one ping every 100 ms, traffic stopped for 24.96 to 25.168 s, request absent at destination; lost requests seen at host1:eth1 0 of 241, host1:eth2 0 of 241, host2:eth1 241 of 241, host2:eth2 0 of 241, switch-a1:eth2 0 of 241, switch-a2:eth2 0 of 241, switch-b1:eth2 0 of 241, switch-b2:eth2 0 of 241 |
| 33.121 | state | Inter-pair member loses frames in both directions pass |
| 33.121 | step | Inter-pair impairment cleared |
| 33.135 | fault | removed the rule for switch-a1:eth2, 442 packets dropped |
| 33.437 | recovery | full lab state after clearing the rule is fail |
| 33.945 | recovery | full lab state after clearing the rule is fail |
| 34.456 | recovery | full lab state after clearing the rule is fail |
| 34.965 | recovery | full lab state after clearing the rule is fail |
| 35.457 | recovery | full lab state after clearing the rule is fail |
| 35.975 | recovery | full lab state after clearing the rule is fail |
| 36.468 | recovery | full lab state after clearing the rule is fail |
| 36.987 | recovery | full lab state after clearing the rule is fail |
| 37.500 | recovery | full lab state after clearing the rule is fail |
| 38.001 | recovery | full lab state after clearing the rule is fail |
| 38.505 | recovery | full lab state after clearing the rule is fail |
| 39.024 | recovery | full lab state after clearing the rule is fail |
| 39.528 | recovery | full lab state after clearing the rule is fail |
| 40.042 | recovery | full lab state after clearing the rule is fail |
| 40.545 | recovery | full lab state after clearing the rule is fail |
| 41.058 | recovery | full lab state after clearing the rule is fail |
| 41.563 | recovery | full lab state after clearing the rule is fail |
| 42.075 | recovery | full lab state after clearing the rule is fail |
| 42.577 | recovery | full lab state after clearing the rule is fail |
| 43.089 | recovery | full lab state after clearing the rule is fail |
| 43.593 | recovery | full lab state after clearing the rule is fail |
| 44.097 | recovery | full lab state after clearing the rule is fail |
| 44.599 | recovery | full lab state after clearing the rule is fail |
| 45.112 | recovery | full lab state after clearing the rule is fail |
| 45.616 | recovery | full lab state after clearing the rule is fail |
| 46.119 | recovery | full lab state after clearing the rule is fail |
| 46.621 | recovery | full lab state after clearing the rule is fail |
| 47.125 | recovery | full lab state after clearing the rule is fail |
| 47.628 | recovery | full lab state after clearing the rule is fail |
| 48.132 | recovery | full lab state after clearing the rule is pass |
| 53.132 | step | Inter-pair bond recovery |
| 57.133 | state | MLAG-state sampling stopped |
| 57.133 | steps | last step ended |
| 58.038 | state | check after the steps: pass |
| 58.038 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 58.038 | state | All four switches run with spanning tree off. pass |
| 58.038 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 58.038 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 58.038 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 58.038 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 58.038 | state | Both cables of every host are eligible in its LACP bond. pass |
| 58.038 | streams | measurement ended; captures wait for final replies |
| 58.554 | stopped | captures and streams stopped |
| 58.574 | switch-a1 log | script,info networka inter-pair-member-two-way-loss end |
| 58.615 | switch-a2 log | script,info networka inter-pair-member-two-way-loss end |
| 58.644 | switch-b1 log | script,info networka inter-pair-member-two-way-loss end |
| 58.683 | switch-b2 log | script,info networka inter-pair-member-two-way-loss end |
| 58.688 | switch log | marker 'networka inter-pair-member-two-way-loss end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
