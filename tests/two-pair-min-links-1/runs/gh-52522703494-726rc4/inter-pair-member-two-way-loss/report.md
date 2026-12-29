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
| Inter-pair member loses frames in both directions | host1:bond0 → host2:bond0 | 4 s | 242 at one ping every 100 ms | 25.065 to 25.273 s | fail |
| Inter-pair member loses frames in both directions | host2:bond0 → host1:bond0 | 4 s | 242 at one ping every 100 ms | 25.064 to 25.272 s | fail |
| Inter-pair member loses frames in both directions | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair impairment cleared | host1:bond0 → host2:bond0 | 4 s | 242 at one ping every 100 ms | 25.065 to 25.273 s | fail |
| Inter-pair impairment cleared | host2:bond0 → host1:bond0 | 4 s | 242 at one ping every 100 ms | 25.064 to 25.272 s | fail |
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
- switch-a1:eth1 · 274 frames (137 from 52:54:00:2e:f3:01, 137 from 52:54:00:82:95:01), most in 10 s: 56, from 12.8362 s (Inter-pair member loses frames in both directions), most in 1 s: 12 · pass.
- switch-a2:eth1 · 274 frames (137 from 52:54:00:2e:f3:01, 137 from 52:54:00:82:95:01), most in 10 s: 56, from 12.8362 s (Inter-pair member loses frames in both directions), most in 1 s: 12 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 278 frames (139 from 52:54:00:1e:99:01, 139 from 52:54:00:d1:47:01), most in 10 s: 56, from 12.9063 s (Inter-pair member loses frames in both directions), most in 1 s: 12 · pass.
- switch-b2:eth1 · 278 frames (139 from 52:54:00:1e:99:01, 139 from 52:54:00:d1:47:01), most in 10 s: 56, from 12.9064 s (Inter-pair member loses frames in both directions), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 57 samples, 0 unreachable, longest interval 1.0002 s.
- switch-a2 · 57 samples, 0 unreachable, longest interval 1.00009 s.
- switch-b1 · 57 samples, 0 unreachable, longest interval 1.00044 s.
- switch-b2 · 57 samples, 0 unreachable, longest interval 1.00026 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.149 | 3.851 | 175 | 132 |
| switch-a1 | ether2 | -0.149 | 3.851 | 23 | 21 |
| switch-a1 | ether3 | -0.149 | 3.851 | 87 | 87 |
| switch-a1 | ether4 | -0.149 | 3.851 | 91 | 82 |
| switch-a1 | host2 | -0.149 | 3.851 | 91 | 82 |
| switch-a1 | inter-pair | -0.149 | 3.851 | 87 | 87 |
| switch-a1 | lo | -0.149 | 3.851 | 1 | 1 |
| switch-a1 | mgmt | -0.149 | 3.851 | 177 | 132 |
| switch-a2 | ether1 | -0.149 | 3.851 | 198 | 142 |
| switch-a2 | ether2 | -0.149 | 3.851 | 21 | 23 |
| switch-a2 | ether3 | -0.149 | 3.851 | 47 | 48 |
| switch-a2 | ether4 | -0.149 | 3.851 | 52 | 43 |
| switch-a2 | host2 | -0.149 | 3.851 | 52 | 43 |
| switch-a2 | inter-pair | -0.149 | 3.851 | 47 | 48 |
| switch-a2 | lo | -0.149 | 3.851 | 1 | 1 |
| switch-a2 | mgmt | -0.149 | 3.851 | 201 | 142 |
| switch-b1 | ether1 | -0.148 | 3.852 | 191 | 131 |
| switch-b1 | ether2 | -0.148 | 3.852 | 25 | 21 |
| switch-b1 | ether3 | -0.148 | 3.852 | 87 | 87 |
| switch-b1 | ether4 | -0.148 | 3.852 | 90 | 83 |
| switch-b1 | host1 | -0.148 | 3.852 | 90 | 83 |
| switch-b1 | inter-pair | -0.148 | 3.852 | 87 | 87 |
| switch-b1 | lo | -0.148 | 3.852 | 1 | 1 |
| switch-b1 | mgmt | -0.148 | 3.852 | 193 | 131 |
| switch-b2 | ether1 | -0.148 | 3.852 | 89 | 73 |
| switch-b2 | ether2 | -0.148 | 3.852 | 19 | 22 |
| switch-b2 | ether3 | -0.148 | 3.852 | 47 | 46 |
| switch-b2 | ether4 | -0.148 | 3.852 | 51 | 42 |
| switch-b2 | host1 | -0.148 | 3.852 | 51 | 42 |
| switch-b2 | inter-pair | -0.148 | 3.852 | 47 | 46 |
| switch-b2 | lo | -0.148 | 3.852 | 1 | 1 |
| switch-b2 | mgmt | -0.148 | 3.852 | 91 | 75 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.851 | 7.851 | 37 | 28 |
| switch-a1 | ether2 | 3.851 | 7.851 | 10 | 10 |
| switch-a1 | ether3 | 3.851 | 7.851 | 84 | 80 |
| switch-a1 | ether4 | 3.851 | 7.851 | 79 | 80 |
| switch-a1 | host2 | 3.851 | 7.851 | 79 | 80 |
| switch-a1 | inter-pair | 3.851 | 7.851 | 84 | 80 |
| switch-a1 | mgmt | 3.851 | 7.851 | 37 | 28 |
| switch-a2 | ether1 | 3.851 | 7.851 | 37 | 26 |
| switch-a2 | ether2 | 3.851 | 7.851 | 10 | 10 |
| switch-a2 | ether3 | 3.851 | 7.851 | 42 | 45 |
| switch-a2 | ether4 | 3.851 | 7.851 | 41 | 42 |
| switch-a2 | host2 | 3.851 | 7.851 | 41 | 42 |
| switch-a2 | inter-pair | 3.851 | 7.851 | 42 | 45 |
| switch-a2 | mgmt | 3.851 | 7.851 | 36 | 25 |
| switch-b1 | ether1 | 3.852 | 7.852 | 36 | 24 |
| switch-b1 | ether2 | 3.852 | 7.852 | 8 | 8 |
| switch-b1 | ether3 | 3.852 | 7.852 | 80 | 84 |
| switch-b1 | ether4 | 3.852 | 7.852 | 80 | 80 |
| switch-b1 | host1 | 3.852 | 7.852 | 80 | 80 |
| switch-b1 | inter-pair | 3.852 | 7.852 | 80 | 84 |
| switch-b1 | mgmt | 3.852 | 7.852 | 36 | 24 |
| switch-b2 | ether1 | 3.852 | 7.852 | 34 | 28 |
| switch-b2 | ether2 | 3.852 | 7.852 | 8 | 8 |
| switch-b2 | ether3 | 3.852 | 7.852 | 45 | 42 |
| switch-b2 | ether4 | 3.852 | 7.852 | 41 | 42 |
| switch-b2 | host1 | 3.852 | 7.852 | 41 | 42 |
| switch-b2 | inter-pair | 3.852 | 7.852 | 45 | 42 |
| switch-b2 | mgmt | 3.852 | 7.852 | 34 | 27 |

**Inter-pair member loses frames in both directions**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.851 | 32.851 | 199 | 185 |
| switch-a1 | ether2 | 7.851 | 32.851 | 67 | 64 |
| switch-a1 | ether3 | 7.851 | 32.851 | 225 | 5 |
| switch-a1 | ether4 | 7.851 | 32.851 | 33 | 268 |
| switch-a1 | host2 | 7.851 | 32.851 | 33 | 268 |
| switch-a1 | inter-pair | 7.851 | 32.851 | 225 | 5 |
| switch-a1 | lo | 7.851 | 32.851 | 1 | 1 |
| switch-a1 | mgmt | 7.851 | 32.851 | 201 | 186 |
| switch-a2 | ether1 | 7.851 | 32.851 | 195 | 177 |
| switch-a2 | ether2 | 7.851 | 32.851 | 64 | 67 |
| switch-a2 | ether3 | 7.851 | 32.851 | 262 | 268 |
| switch-a2 | ether4 | 7.851 | 32.851 | 267 | 264 |
| switch-a2 | host2 | 7.851 | 32.851 | 267 | 264 |
| switch-a2 | inter-pair | 7.851 | 32.851 | 262 | 268 |
| switch-a2 | mgmt | 7.851 | 32.851 | 195 | 177 |
| switch-b1 | ether1 | 7.852 | 32.852 | 188 | 172 |
| switch-b1 | ether2 | 7.852 | 32.852 | 62 | 62 |
| switch-b1 | ether3 | 7.852 | 32.852 | 219 | 4 |
| switch-b1 | ether4 | 7.852 | 32.852 | 27 | 270 |
| switch-b1 | host1 | 7.852 | 32.852 | 27 | 270 |
| switch-b1 | inter-pair | 7.852 | 32.852 | 219 | 4 |
| switch-b1 | mgmt | 7.852 | 32.852 | 188 | 171 |
| switch-b2 | ether1 | 7.852 | 32.852 | 198 | 181 |
| switch-b2 | ether2 | 7.852 | 32.852 | 62 | 62 |
| switch-b2 | ether3 | 7.852 | 32.852 | 268 | 262 |
| switch-b2 | ether4 | 7.852 | 32.852 | 268 | 264 |
| switch-b2 | host1 | 7.852 | 32.852 | 268 | 264 |
| switch-b2 | inter-pair | 7.852 | 32.852 | 268 | 262 |
| switch-b2 | lo | 7.852 | 32.852 | 1 | 1 |
| switch-b2 | mgmt | 7.852 | 32.852 | 200 | 183 |

**Inter-pair impairment cleared**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 32.851 | 51.851 | 1328 | 1047 |
| switch-a1 | ether2 | 32.851 | 51.851 | 46 | 47 |
| switch-a1 | ether3 | 32.851 | 51.851 | 368 | 368 |
| switch-a1 | ether4 | 32.851 | 51.851 | 378 | 381 |
| switch-a1 | host2 | 32.851 | 51.851 | 378 | 381 |
| switch-a1 | inter-pair | 32.851 | 51.851 | 368 | 368 |
| switch-a1 | mgmt | 32.851 | 51.851 | 1329 | 1047 |
| switch-a2 | ether1 | 32.851 | 51.851 | 1328 | 1045 |
| switch-a2 | ether2 | 32.851 | 51.851 | 47 | 46 |
| switch-a2 | ether3 | 32.851 | 51.851 | 205 | 201 |
| switch-a2 | ether4 | 32.851 | 51.851 | 205 | 202 |
| switch-a2 | host2 | 32.851 | 51.851 | 205 | 202 |
| switch-a2 | inter-pair | 32.851 | 51.851 | 205 | 201 |
| switch-a2 | lo | 32.851 | 51.851 | 1 | 1 |
| switch-a2 | mgmt | 32.851 | 51.851 | 1330 | 1047 |
| switch-b1 | ether1 | 32.852 | 51.852 | 1339 | 1060 |
| switch-b1 | ether2 | 32.852 | 51.852 | 49 | 48 |
| switch-b1 | ether3 | 32.852 | 51.852 | 372 | 364 |
| switch-b1 | ether4 | 32.852 | 51.852 | 380 | 381 |
| switch-b1 | host1 | 32.852 | 51.852 | 380 | 381 |
| switch-b1 | inter-pair | 32.852 | 51.852 | 372 | 364 |
| switch-b1 | lo | 32.852 | 51.852 | 1 | 1 |
| switch-b1 | mgmt | 32.852 | 51.852 | 1341 | 1062 |
| switch-b2 | ether1 | 32.852 | 51.852 | 1334 | 1068 |
| switch-b2 | ether2 | 32.852 | 51.852 | 48 | 49 |
| switch-b2 | ether3 | 32.852 | 51.852 | 201 | 205 |
| switch-b2 | ether4 | 32.852 | 51.852 | 203 | 202 |
| switch-b2 | host1 | 32.852 | 51.852 | 203 | 202 |
| switch-b2 | inter-pair | 32.852 | 51.852 | 201 | 205 |
| switch-b2 | mgmt | 32.852 | 51.852 | 1334 | 1068 |

**Inter-pair bond recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 51.851 | 55.851 | 35 | 26 |
| switch-a1 | ether2 | 51.851 | 55.851 | 9 | 9 |
| switch-a1 | ether3 | 51.851 | 55.851 | 81 | 81 |
| switch-a1 | ether4 | 51.851 | 55.851 | 82 | 81 |
| switch-a1 | host2 | 51.851 | 55.851 | 82 | 81 |
| switch-a1 | inter-pair | 51.851 | 55.851 | 81 | 81 |
| switch-a1 | mgmt | 51.851 | 55.851 | 34 | 26 |
| switch-a2 | ether1 | 51.851 | 55.851 | 37 | 26 |
| switch-a2 | ether2 | 51.851 | 55.851 | 9 | 9 |
| switch-a2 | ether3 | 51.851 | 55.851 | 42 | 42 |
| switch-a2 | ether4 | 51.851 | 55.851 | 43 | 42 |
| switch-a2 | host2 | 51.851 | 55.851 | 43 | 42 |
| switch-a2 | inter-pair | 51.851 | 55.851 | 42 | 42 |
| switch-a2 | mgmt | 51.851 | 55.851 | 37 | 26 |
| switch-b1 | ether1 | 51.852 | 55.852 | 32 | 23 |
| switch-b1 | ether2 | 51.852 | 55.852 | 10 | 10 |
| switch-b1 | ether3 | 51.852 | 55.852 | 81 | 81 |
| switch-b1 | ether4 | 51.852 | 55.852 | 82 | 81 |
| switch-b1 | host1 | 51.852 | 55.852 | 82 | 81 |
| switch-b1 | inter-pair | 51.852 | 55.852 | 81 | 81 |
| switch-b1 | mgmt | 51.852 | 55.852 | 32 | 23 |
| switch-b2 | ether1 | 51.852 | 55.852 | 37 | 24 |
| switch-b2 | ether2 | 51.852 | 55.852 | 10 | 10 |
| switch-b2 | ether3 | 51.852 | 55.852 | 42 | 42 |
| switch-b2 | ether4 | 51.852 | 55.852 | 43 | 42 |
| switch-b2 | host1 | 51.852 | 55.852 | 43 | 42 |
| switch-b2 | inter-pair | 51.852 | 55.852 | 42 | 42 |
| switch-b2 | mgmt | 51.852 | 55.852 | 37 | 24 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.595036 to 58.1232 s | must\_not ether3 link down | pass | not logged |
| Whole test | switch-b1 -0.530567 to 58.1968 s | must\_not ether3 link down | pass | not logged |
| Whole test | switch-a1 -0.595036 to 58.1232 s, switch-a2 -0.566969 to 58.1547 s, switch-b1 -0.530567 to 58.1968 s, switch-b2 -0.493672 to 58.2265 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.366 | test | inter-pair-member-two-way-loss started in lab two-pair-min-links-1 |
| -0.625 | state | lab state before the test, try 1: pass |
| -0.595 | switch-a1 log | script,info networka inter-pair-member-two-way-loss start |
| -0.567 | switch-a2 log | script,info networka inter-pair-member-two-way-loss start |
| -0.531 | switch-b1 log | script,info networka inter-pair-member-two-way-loss start |
| -0.494 | switch-b2 log | script,info networka inter-pair-member-two-way-loss start |
| -0.490 | switch log | marker 'networka inter-pair-member-two-way-loss start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.150 | state | check before the steps: pass |
| -0.150 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.150 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.150 | state | All four switches run with spanning tree off. pass |
| -0.150 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.150 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.150 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.150 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.150 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.149 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.149 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.149 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.148 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.148 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.116 | capture | started at host1:bond0 |
| -0.116 | capture | started at host1:eth1 |
| -0.116 | capture | started at host1:eth2 |
| -0.116 | capture | started at host1:via-secondaries |
| -0.116 | capture | started at host2:bond0 |
| -0.116 | capture | started at host2:eth1 |
| -0.115 | capture | started at host2:eth2 |
| -0.112 | capture | started at switch-a1:eth2 |
| -0.062 | capture | started at switch-a1:eth1 |
| -0.062 | capture | started at switch-a2:eth1 |
| -0.062 | capture | started at switch-a2:eth2 |
| -0.061 | capture | started at switch-b1:eth1 |
| -0.061 | capture | started at switch-b1:eth2 |
| -0.061 | capture | started at switch-b2:eth1 |
| -0.061 | capture | started at switch-b2:eth2 |
| -0.008 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.005 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.941 | quiet window | clean |
| 3.941 | step | Baseline |
| 7.986 | state | Baseline pass |
| 7.986 | step | Inter-pair member loses frames in both directions |
| 8.060 | fault | applying the rule for switch-a1:eth2 on switch-a1:eth2, switch-b1:eth2 |
| 8.074 | fault | read back the rule for switch-a1:eth2 |
| 8.104 | host2-to-host1 | 242 pings lost at one ping every 100 ms, traffic stopped for 25.064 to 25.272 s, request absent at destination; lost requests seen at host1:eth1 0 of 242, host1:eth2 0 of 242, host2:eth1 242 of 242, host2:eth2 0 of 242, switch-a1:eth2 0 of 242, switch-a2:eth2 0 of 242, switch-b1:eth2 0 of 242, switch-b2:eth2 0 of 242 |
| 8.104 | host1-to-host2 | 242 pings lost at one ping every 100 ms, traffic stopped for 25.065 to 25.273 s, request absent at destination; lost requests seen at host1:eth1 242 of 242, host1:eth2 0 of 242, host2:eth1 0 of 242, host2:eth2 0 of 242, switch-a1:eth2 0 of 242, switch-a2:eth2 0 of 242, switch-b1:eth2 0 of 242, switch-b2:eth2 0 of 242 |
| 33.167 | state | Inter-pair member loses frames in both directions pass |
| 33.167 | step | Inter-pair impairment cleared |
| 33.185 | fault | removed the rule for switch-a1:eth2, 443 packets dropped |
| 33.519 | recovery | full lab state after clearing the rule is fail |
| 34.066 | recovery | full lab state after clearing the rule is fail |
| 34.608 | recovery | full lab state after clearing the rule is fail |
| 35.153 | recovery | full lab state after clearing the rule is fail |
| 35.685 | recovery | full lab state after clearing the rule is fail |
| 36.227 | recovery | full lab state after clearing the rule is fail |
| 36.759 | recovery | full lab state after clearing the rule is fail |
| 37.311 | recovery | full lab state after clearing the rule is fail |
| 37.844 | recovery | full lab state after clearing the rule is fail |
| 38.378 | recovery | full lab state after clearing the rule is fail |
| 38.919 | recovery | full lab state after clearing the rule is fail |
| 39.472 | recovery | full lab state after clearing the rule is fail |
| 40.018 | recovery | full lab state after clearing the rule is fail |
| 40.559 | recovery | full lab state after clearing the rule is fail |
| 41.108 | recovery | full lab state after clearing the rule is fail |
| 41.652 | recovery | full lab state after clearing the rule is fail |
| 42.198 | recovery | full lab state after clearing the rule is fail |
| 42.739 | recovery | full lab state after clearing the rule is fail |
| 43.283 | recovery | full lab state after clearing the rule is fail |
| 43.836 | recovery | full lab state after clearing the rule is fail |
| 44.367 | recovery | full lab state after clearing the rule is fail |
| 44.915 | recovery | full lab state after clearing the rule is fail |
| 45.448 | recovery | full lab state after clearing the rule is fail |
| 45.993 | recovery | full lab state after clearing the rule is fail |
| 46.535 | recovery | full lab state after clearing the rule is fail |
| 47.082 | recovery | full lab state after clearing the rule is fail |
| 47.638 | recovery | full lab state after clearing the rule is pass |
| 52.639 | step | Inter-pair bond recovery |
| 56.639 | state | MLAG-state sampling stopped |
| 56.640 | steps | last step ended |
| 57.585 | state | check after the steps: pass |
| 57.585 | state | All four switches run RouterOS 7.26rc4. pass |
| 57.585 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 57.585 | state | All four switches run with spanning tree off. pass |
| 57.585 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 57.585 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 57.585 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 57.585 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 57.585 | state | Both cables of every host are eligible in its LACP bond. pass |
| 57.585 | streams | measurement ended; captures wait for final replies |
| 58.101 | stopped | captures and streams stopped |
| 58.123 | switch-a1 log | script,info networka inter-pair-member-two-way-loss end |
| 58.155 | switch-a2 log | script,info networka inter-pair-member-two-way-loss end |
| 58.197 | switch-b1 log | script,info networka inter-pair-member-two-way-loss end |
| 58.227 | switch-b2 log | script,info networka inter-pair-member-two-way-loss end |
| 58.233 | switch log | marker 'networka inter-pair-member-two-way-loss end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
