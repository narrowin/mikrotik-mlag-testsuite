# FAIL — inter-pair-member-two-way-loss

Drop every frame in both directions on the inter-pair bond member between switch-a1 and switch-b1 while carrier stays up. Measure failover to the surviving member and any outage when the impaired member returns.

- Step Inter-pair member loses frames in both directions is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair member loses frames in both directions | host1:bond0 → host2:bond0 | 4 s | 242 at one ping every 100 ms | 25.064 to 25.272 s | fail |
| Inter-pair member loses frames in both directions | host2:bond0 → host1:bond0 | 4 s | 242 at one ping every 100 ms | 25.063 to 25.2767 s | fail |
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
- switch-a1:eth1 · 272 frames (136 from 52:54:00:90:51:01, 136 from 52:54:00:9c:9e:01), most in 10 s: 56, from 29.0411 s (Inter-pair member loses frames in both directions), most in 1 s: 12 · pass.
- switch-a2:eth1 · 272 frames (136 from 52:54:00:90:51:01, 136 from 52:54:00:9c:9e:01), most in 10 s: 56, from 29.0411 s (Inter-pair member loses frames in both directions), most in 1 s: 12 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 272 frames (136 from 52:54:00:84:df:01, 136 from 52:54:00:91:37:01), most in 10 s: 56, from 46.802 s (Inter-pair impairment cleared), most in 1 s: 12 · pass.
- switch-b2:eth1 · 272 frames (136 from 52:54:00:84:df:01, 136 from 52:54:00:91:37:01), most in 10 s: 56, from 46.802 s (Inter-pair impairment cleared), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 57 samples, 0 unreachable, longest interval 1.00012 s.
- switch-a2 · 57 samples, 0 unreachable, longest interval 1.00005 s.
- switch-b1 · 57 samples, 0 unreachable, longest interval 1.00016 s.
- switch-b2 · 57 samples, 0 unreachable, longest interval 1.00056 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.148 | 3.852 | 171 | 127 |
| switch-a1 | ether2 | -0.148 | 3.852 | 31 | 27 |
| switch-a1 | ether3 | -0.148 | 3.852 | 90 | 92 |
| switch-a1 | ether4 | -0.148 | 3.852 | 95 | 85 |
| switch-a1 | host2 | -0.148 | 3.852 | 95 | 85 |
| switch-a1 | inter-pair | -0.148 | 3.852 | 90 | 92 |
| switch-a1 | lo | -0.148 | 3.852 | 1 | 1 |
| switch-a1 | mgmt | -0.148 | 3.852 | 173 | 127 |
| switch-a2 | ether1 | -0.147 | 3.853 | 180 | 134 |
| switch-a2 | ether2 | -0.147 | 3.853 | 26 | 29 |
| switch-a2 | ether3 | -0.147 | 3.853 | 40 | 40 |
| switch-a2 | ether4 | -0.147 | 3.853 | 44 | 39 |
| switch-a2 | host2 | -0.147 | 3.853 | 44 | 39 |
| switch-a2 | inter-pair | -0.147 | 3.853 | 40 | 40 |
| switch-a2 | lo | -0.147 | 3.853 | 1 | 1 |
| switch-a2 | mgmt | -0.147 | 3.853 | 182 | 133 |
| switch-b1 | ether1 | -0.147 | 3.853 | 204 | 155 |
| switch-b1 | ether2 | -0.147 | 3.853 | 42 | 34 |
| switch-b1 | ether3 | -0.147 | 3.853 | 95 | 96 |
| switch-b1 | ether4 | -0.147 | 3.853 | 102 | 90 |
| switch-b1 | host1 | -0.147 | 3.853 | 102 | 90 |
| switch-b1 | inter-pair | -0.147 | 3.853 | 95 | 96 |
| switch-b1 | lo | -0.147 | 3.853 | 1 | 1 |
| switch-b1 | mgmt | -0.147 | 3.853 | 206 | 151 |
| switch-b2 | ether1 | -0.146 | 3.854 | 198 | 149 |
| switch-b2 | ether2 | -0.146 | 3.854 | 50 | 62 |
| switch-b2 | ether3 | -0.146 | 3.854 | 53 | 54 |
| switch-b2 | ether4 | -0.146 | 3.854 | 59 | 51 |
| switch-b2 | host1 | -0.146 | 3.854 | 59 | 51 |
| switch-b2 | inter-pair | -0.146 | 3.854 | 53 | 54 |
| switch-b2 | lo | -0.146 | 3.854 | 1 | 1 |
| switch-b2 | mgmt | -0.146 | 3.854 | 200 | 142 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.852 | 7.852 | 35 | 29 |
| switch-a1 | ether2 | 3.852 | 7.852 | 13 | 10 |
| switch-a1 | ether3 | 3.852 | 7.852 | 81 | 81 |
| switch-a1 | ether4 | 3.852 | 7.852 | 82 | 81 |
| switch-a1 | host2 | 3.852 | 7.852 | 82 | 81 |
| switch-a1 | inter-pair | 3.852 | 7.852 | 81 | 81 |
| switch-a1 | mgmt | 3.852 | 7.852 | 35 | 28 |
| switch-a2 | ether1 | 3.853 | 7.853 | 36 | 29 |
| switch-a2 | ether2 | 3.853 | 7.853 | 10 | 13 |
| switch-a2 | ether3 | 3.853 | 7.853 | 43 | 42 |
| switch-a2 | ether4 | 3.853 | 7.853 | 42 | 42 |
| switch-a2 | host2 | 3.853 | 7.853 | 42 | 42 |
| switch-a2 | inter-pair | 3.853 | 7.853 | 43 | 42 |
| switch-a2 | mgmt | 3.853 | 7.853 | 36 | 29 |
| switch-b1 | ether1 | 3.853 | 7.853 | 27 | 19 |
| switch-b1 | ether2 | 3.853 | 7.853 | 11 | 8 |
| switch-b1 | ether3 | 3.853 | 7.853 | 60 | 60 |
| switch-b1 | ether4 | 3.853 | 7.853 | 59 | 61 |
| switch-b1 | host1 | 3.853 | 7.853 | 80 | 82 |
| switch-b1 | inter-pair | 3.853 | 7.853 | 81 | 81 |
| switch-b1 | mgmt | 3.853 | 7.853 | 39 | 27 |
| switch-b2 | ether1 | 3.854 | 7.854 | 37 | 28 |
| switch-b2 | ether2 | 3.854 | 7.854 | 10 | 13 |
| switch-b2 | ether3 | 3.854 | 7.854 | 42 | 42 |
| switch-b2 | ether4 | 3.854 | 7.854 | 41 | 42 |
| switch-b2 | host1 | 3.854 | 7.854 | 41 | 42 |
| switch-b2 | inter-pair | 3.854 | 7.854 | 42 | 42 |
| switch-b2 | mgmt | 3.854 | 7.854 | 36 | 27 |

**Inter-pair member loses frames in both directions**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.852 | 32.852 | 199 | 182 |
| switch-a1 | ether2 | 7.852 | 32.852 | 65 | 67 |
| switch-a1 | ether3 | 7.852 | 32.852 | 221 | 4 |
| switch-a1 | ether4 | 7.852 | 32.852 | 32 | 267 |
| switch-a1 | host2 | 7.852 | 32.852 | 32 | 267 |
| switch-a1 | inter-pair | 7.852 | 32.852 | 221 | 4 |
| switch-a1 | lo | 7.852 | 32.852 | 1 | 1 |
| switch-a1 | mgmt | 7.852 | 32.852 | 201 | 184 |
| switch-a2 | ether1 | 7.853 | 32.853 | 200 | 183 |
| switch-a2 | ether2 | 7.853 | 32.853 | 67 | 65 |
| switch-a2 | ether3 | 7.853 | 32.853 | 267 | 267 |
| switch-a2 | ether4 | 7.853 | 32.853 | 271 | 264 |
| switch-a2 | host2 | 7.853 | 32.853 | 271 | 264 |
| switch-a2 | inter-pair | 7.853 | 32.853 | 267 | 267 |
| switch-a2 | lo | 7.853 | 32.853 | 1 | 1 |
| switch-a2 | mgmt | 7.853 | 32.853 | 202 | 185 |
| switch-b1 | ether1 | 7.853 | 32.853 | 210 | 196 |
| switch-b1 | ether2 | 7.853 | 32.853 | 68 | 69 |
| switch-b1 | ether3 | 7.853 | 32.853 | 246 | 25 |
| switch-b1 | ether4 | 7.853 | 32.853 | 53 | 289 |
| switch-b1 | host1 | 7.853 | 32.853 | 32 | 268 |
| switch-b1 | inter-pair | 7.853 | 32.853 | 225 | 4 |
| switch-b1 | lo | 7.853 | 32.853 | 1 | 1 |
| switch-b1 | mgmt | 7.853 | 32.853 | 201 | 189 |
| switch-b2 | ether1 | 7.854 | 32.854 | 201 | 186 |
| switch-b2 | ether2 | 7.854 | 32.854 | 67 | 66 |
| switch-b2 | ether3 | 7.854 | 32.854 | 267 | 267 |
| switch-b2 | ether4 | 7.854 | 32.854 | 271 | 264 |
| switch-b2 | host1 | 7.854 | 32.854 | 271 | 264 |
| switch-b2 | inter-pair | 7.854 | 32.854 | 267 | 267 |
| switch-b2 | lo | 7.854 | 32.854 | 1 | 1 |
| switch-b2 | mgmt | 7.854 | 32.854 | 203 | 188 |

**Inter-pair impairment cleared**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 32.852 | 51.852 | 1286 | 1031 |
| switch-a1 | ether2 | 32.852 | 51.852 | 45 | 44 |
| switch-a1 | ether3 | 32.852 | 51.852 | 369 | 364 |
| switch-a1 | ether4 | 32.852 | 51.852 | 375 | 382 |
| switch-a1 | host2 | 32.852 | 51.852 | 375 | 382 |
| switch-a1 | inter-pair | 32.852 | 51.852 | 369 | 364 |
| switch-a1 | mgmt | 32.852 | 51.852 | 1286 | 1031 |
| switch-a2 | ether1 | 32.853 | 51.853 | 1294 | 1029 |
| switch-a2 | ether2 | 32.853 | 51.853 | 44 | 45 |
| switch-a2 | ether3 | 32.853 | 51.853 | 200 | 200 |
| switch-a2 | ether4 | 32.853 | 51.853 | 200 | 202 |
| switch-a2 | host2 | 32.853 | 51.853 | 200 | 202 |
| switch-a2 | inter-pair | 32.853 | 51.853 | 200 | 200 |
| switch-a2 | mgmt | 32.853 | 51.853 | 1294 | 1029 |
| switch-b1 | ether1 | 32.853 | 51.853 | 1291 | 1043 |
| switch-b1 | ether2 | 32.853 | 51.853 | 47 | 46 |
| switch-b1 | ether3 | 32.853 | 51.853 | 368 | 365 |
| switch-b1 | ether4 | 32.853 | 51.853 | 376 | 381 |
| switch-b1 | host1 | 32.853 | 51.853 | 376 | 381 |
| switch-b1 | inter-pair | 32.853 | 51.853 | 368 | 365 |
| switch-b1 | mgmt | 32.853 | 51.853 | 1290 | 1043 |
| switch-b2 | ether1 | 32.854 | 51.854 | 1292 | 1043 |
| switch-b2 | ether2 | 32.854 | 51.854 | 46 | 47 |
| switch-b2 | ether3 | 32.854 | 51.854 | 200 | 200 |
| switch-b2 | ether4 | 32.854 | 51.854 | 200 | 202 |
| switch-b2 | host1 | 32.854 | 51.854 | 200 | 202 |
| switch-b2 | inter-pair | 32.854 | 51.854 | 200 | 200 |
| switch-b2 | mgmt | 32.854 | 51.854 | 1292 | 1043 |

**Inter-pair bond recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 51.852 | 55.852 | 32 | 30 |
| switch-a1 | ether2 | 51.852 | 55.852 | 12 | 10 |
| switch-a1 | ether3 | 51.852 | 55.852 | 82 | 84 |
| switch-a1 | ether4 | 51.852 | 55.852 | 84 | 81 |
| switch-a1 | host2 | 51.852 | 55.852 | 84 | 81 |
| switch-a1 | inter-pair | 51.852 | 55.852 | 82 | 84 |
| switch-a1 | mgmt | 51.852 | 55.852 | 32 | 30 |
| switch-a2 | ether1 | 51.853 | 55.853 | 32 | 31 |
| switch-a2 | ether2 | 51.853 | 55.853 | 10 | 11 |
| switch-a2 | ether3 | 51.853 | 55.853 | 42 | 42 |
| switch-a2 | ether4 | 51.853 | 55.853 | 42 | 42 |
| switch-a2 | host2 | 51.853 | 55.853 | 42 | 42 |
| switch-a2 | inter-pair | 51.853 | 55.853 | 42 | 42 |
| switch-a2 | mgmt | 51.853 | 55.853 | 32 | 31 |
| switch-b1 | ether1 | 51.853 | 55.853 | 23 | 21 |
| switch-b1 | ether2 | 51.853 | 55.853 | 7 | 6 |
| switch-b1 | ether3 | 51.853 | 55.853 | 62 | 61 |
| switch-b1 | ether4 | 51.853 | 55.853 | 61 | 61 |
| switch-b1 | host1 | 51.853 | 55.853 | 82 | 83 |
| switch-b1 | inter-pair | 51.853 | 55.853 | 84 | 82 |
| switch-b1 | mgmt | 51.853 | 55.853 | 31 | 28 |
| switch-b2 | ether1 | 51.854 | 55.854 | 30 | 30 |
| switch-b2 | ether2 | 51.854 | 55.854 | 8 | 10 |
| switch-b2 | ether3 | 51.854 | 55.854 | 43 | 43 |
| switch-b2 | ether4 | 51.854 | 55.854 | 43 | 42 |
| switch-b2 | host1 | 51.854 | 55.854 | 43 | 42 |
| switch-b2 | inter-pair | 51.854 | 55.854 | 43 | 43 |
| switch-b2 | mgmt | 51.854 | 55.854 | 30 | 30 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.597345 to 57.808 s | must\_not ether3 link down | pass | not logged |
| Whole test | switch-b1 -0.532012 to 57.8753 s | must\_not ether3 link down | pass | not logged |
| Whole test | switch-a1 -0.597345 to 57.808 s, switch-a2 -0.571492 to 57.8359 s, switch-b1 -0.532012 to 57.8753 s, switch-b2 -0.498067 to 57.9058 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.447 | test | inter-pair-member-two-way-loss started in lab two-pair-strict |
| -0.623 | state | lab state before the test, try 1: pass |
| -0.597 | switch-a1 log | script,info networka inter-pair-member-two-way-loss start |
| -0.571 | switch-a2 log | script,info networka inter-pair-member-two-way-loss start |
| -0.532 | switch-b1 log | script,info networka inter-pair-member-two-way-loss start |
| -0.498 | switch-b2 log | script,info networka inter-pair-member-two-way-loss start |
| -0.495 | switch log | marker 'networka inter-pair-member-two-way-loss start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.148 | state | check before the steps: pass |
| -0.148 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.148 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.148 | state | All four switches run with spanning tree off. pass |
| -0.148 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.148 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.148 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.148 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.148 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.148 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.148 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.147 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.147 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.146 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.115 | capture | started at host1:bond0 |
| -0.115 | capture | started at host1:eth1 |
| -0.115 | capture | started at host1:eth2 |
| -0.115 | capture | started at host1:via-secondaries |
| -0.115 | capture | started at host2:bond0 |
| -0.114 | capture | started at host2:eth1 |
| -0.114 | capture | started at host2:eth2 |
| -0.114 | capture | started at switch-a1:eth2 |
| -0.064 | capture | started at switch-a1:eth1 |
| -0.064 | capture | started at switch-a2:eth1 |
| -0.064 | capture | started at switch-a2:eth2 |
| -0.063 | capture | started at switch-b1:eth1 |
| -0.063 | capture | started at switch-b1:eth2 |
| -0.063 | capture | started at switch-b2:eth1 |
| -0.063 | capture | started at switch-b2:eth2 |
| -0.009 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.006 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.000 | quiet window | clean |
| 4.001 | step | Baseline |
| 8.040 | state | Baseline pass |
| 8.040 | step | Inter-pair member loses frames in both directions |
| 8.083 | fault | applying the rule for switch-a1:eth2 on switch-a1:eth2, switch-b1:eth2 |
| 8.100 | fault | read back the rule for switch-a1:eth2 |
| 8.106 | host1-to-host2 | 242 pings lost at one ping every 100 ms, traffic stopped for 25.064 to 25.272 s, request absent at destination; lost requests seen at host1:eth1 242 of 242, host1:eth2 0 of 242, host2:eth1 0 of 242, host2:eth2 0 of 242, switch-a1:eth2 0 of 242, switch-a2:eth2 0 of 242, switch-b1:eth2 0 of 242, switch-b2:eth2 0 of 242 |
| 8.107 | host2-to-host1 | 242 pings lost at one ping every 100 ms, traffic stopped for 25.063 to 25.277 s, request absent at destination; lost requests seen at host1:eth1 0 of 242, host1:eth2 0 of 242, host2:eth1 242 of 242, host2:eth2 0 of 242, switch-a1:eth2 0 of 242, switch-a2:eth2 0 of 242, switch-b1:eth2 0 of 242, switch-b2:eth2 0 of 242 |
| 33.195 | state | Inter-pair member loses frames in both directions pass |
| 33.195 | step | Inter-pair impairment cleared |
| 33.216 | fault | removed the rule for switch-a1:eth2, 446 packets dropped |
| 33.577 | recovery | full lab state after clearing the rule is fail |
| 34.133 | recovery | full lab state after clearing the rule is fail |
| 34.680 | recovery | full lab state after clearing the rule is fail |
| 35.219 | recovery | full lab state after clearing the rule is fail |
| 35.756 | recovery | full lab state after clearing the rule is fail |
| 36.314 | recovery | full lab state after clearing the rule is fail |
| 36.876 | recovery | full lab state after clearing the rule is fail |
| 37.423 | recovery | full lab state after clearing the rule is fail |
| 37.967 | recovery | full lab state after clearing the rule is fail |
| 38.517 | recovery | full lab state after clearing the rule is fail |
| 39.069 | recovery | full lab state after clearing the rule is fail |
| 39.616 | recovery | full lab state after clearing the rule is fail |
| 40.161 | recovery | full lab state after clearing the rule is fail |
| 40.719 | recovery | full lab state after clearing the rule is fail |
| 41.268 | recovery | full lab state after clearing the rule is fail |
| 41.806 | recovery | full lab state after clearing the rule is fail |
| 42.365 | recovery | full lab state after clearing the rule is fail |
| 42.917 | recovery | full lab state after clearing the rule is fail |
| 43.466 | recovery | full lab state after clearing the rule is fail |
| 44.014 | recovery | full lab state after clearing the rule is fail |
| 44.572 | recovery | full lab state after clearing the rule is fail |
| 45.129 | recovery | full lab state after clearing the rule is fail |
| 45.677 | recovery | full lab state after clearing the rule is fail |
| 46.226 | recovery | full lab state after clearing the rule is fail |
| 46.777 | recovery | full lab state after clearing the rule is fail |
| 47.326 | recovery | full lab state after clearing the rule is pass |
| 52.326 | step | Inter-pair bond recovery |
| 56.327 | state | MLAG-state sampling stopped |
| 56.327 | steps | last step ended |
| 57.274 | state | check after the steps: pass |
| 57.274 | state | All four switches run RouterOS 7.26rc4. pass |
| 57.274 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 57.274 | state | All four switches run with spanning tree off. pass |
| 57.274 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 57.274 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 57.274 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 57.274 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 57.274 | state | Both cables of every host are eligible in its LACP bond. pass |
| 57.274 | streams | measurement ended; captures wait for final replies |
| 57.787 | stopped | captures and streams stopped |
| 57.808 | switch-a1 log | script,info networka inter-pair-member-two-way-loss end |
| 57.836 | switch-a2 log | script,info networka inter-pair-member-two-way-loss end |
| 57.875 | switch-b1 log | script,info networka inter-pair-member-two-way-loss end |
| 57.906 | switch-b2 log | script,info networka inter-pair-member-two-way-loss end |
| 57.908 | switch log | marker 'networka inter-pair-member-two-way-loss end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
