# PASS — inter-pair-member-two-way-loss

Drop every frame in both directions on the inter-pair bond member between switch-a1 and switch-b1 while carrier stays up. Measure failover to the surviving member and any outage when the impaired member returns.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair member loses frames in both directions | host1:bond0 → host2:bond0 | 4 s | 28 at one ping every 100 ms | 2.80801 to 3.01601 s | pass |
| Inter-pair member loses frames in both directions | host2:bond0 → host1:bond0 | 4 s | 28 at one ping every 100 ms | 2.80802 to 3.01601 s | pass |
| Inter-pair member loses frames in both directions | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair impairment cleared | host1:bond0 → host2:bond0 | 4 s | 3 at one ping every 100 ms | 0.206652 to 0.410848 s | pass |
| Inter-pair impairment cleared | host2:bond0 → host1:bond0 | 4 s | 3 at one ping every 100 ms | 0.208001 to 0.418349 s | pass |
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
- switch-a1:eth1 · 284 frames (142 from 52:54:00:14:50:01, 142 from 52:54:00:1d:7c:01), most in 10 s: 56, from 0.519092 s (quiet window), most in 1 s: 12 · pass.
- switch-a2:eth1 · 284 frames (142 from 52:54:00:14:50:01, 142 from 52:54:00:1d:7c:01), most in 10 s: 56, from 0.519102 s (quiet window), most in 1 s: 12 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 278 frames (139 from 52:54:00:95:70:01, 139 from 52:54:00:c0:f1:01), most in 10 s: 54, from 46.9088 s (Inter-pair impairment cleared), most in 1 s: 12 · pass.
- switch-b2:eth1 · 280 frames (140 from 52:54:00:95:70:01, 140 from 52:54:00:c0:f1:01), most in 10 s: 54, from 46.9088 s (Inter-pair impairment cleared), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 58 samples, 0 unreachable, longest interval 1.00009 s.
- switch-a2 · 58 samples, 0 unreachable, longest interval 1.00009 s.
- switch-b1 · 58 samples, 0 unreachable, longest interval 1.00044 s.
- switch-b2 · 58 samples, 0 unreachable, longest interval 1.00069 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.157 | 3.843 | 176 | 137 |
| switch-a1 | ether2 | -0.157 | 3.843 | 30 | 27 |
| switch-a1 | ether3 | -0.157 | 3.843 | 89 | 88 |
| switch-a1 | ether4 | -0.157 | 3.843 | 92 | 83 |
| switch-a1 | host2 | -0.157 | 3.843 | 92 | 83 |
| switch-a1 | inter-pair | -0.157 | 3.843 | 89 | 88 |
| switch-a1 | lo | -0.157 | 3.843 | 1 | 1 |
| switch-a1 | mgmt | -0.157 | 3.843 | 178 | 136 |
| switch-a2 | ether1 | -0.158 | 3.842 | 193 | 140 |
| switch-a2 | ether2 | -0.158 | 3.842 | 27 | 30 |
| switch-a2 | ether3 | -0.158 | 3.842 | 48 | 48 |
| switch-a2 | ether4 | -0.158 | 3.842 | 52 | 44 |
| switch-a2 | host2 | -0.158 | 3.842 | 52 | 44 |
| switch-a2 | inter-pair | -0.158 | 3.842 | 48 | 48 |
| switch-a2 | lo | -0.158 | 3.842 | 1 | 1 |
| switch-a2 | mgmt | -0.158 | 3.842 | 195 | 140 |
| switch-b1 | ether1 | -0.157 | 3.843 | 174 | 129 |
| switch-b1 | ether2 | -0.157 | 3.843 | 25 | 21 |
| switch-b1 | ether3 | -0.157 | 3.843 | 67 | 67 |
| switch-b1 | ether4 | -0.157 | 3.843 | 71 | 63 |
| switch-b1 | host1 | -0.157 | 3.843 | 92 | 84 |
| switch-b1 | inter-pair | -0.157 | 3.843 | 88 | 89 |
| switch-b1 | lo | -0.157 | 3.843 | 1 | 1 |
| switch-b1 | mgmt | -0.157 | 3.843 | 185 | 138 |
| switch-b2 | ether1 | -0.156 | 3.844 | 177 | 137 |
| switch-b2 | ether2 | -0.156 | 3.844 | 23 | 27 |
| switch-b2 | ether3 | -0.156 | 3.844 | 48 | 48 |
| switch-b2 | ether4 | -0.156 | 3.844 | 52 | 44 |
| switch-b2 | host1 | -0.156 | 3.844 | 52 | 44 |
| switch-b2 | inter-pair | -0.156 | 3.844 | 48 | 48 |
| switch-b2 | lo | -0.156 | 3.844 | 1 | 1 |
| switch-b2 | mgmt | -0.156 | 3.844 | 179 | 137 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.843 | 7.843 | 36 | 30 |
| switch-a1 | ether2 | 3.843 | 7.843 | 10 | 8 |
| switch-a1 | ether3 | 3.843 | 7.843 | 84 | 81 |
| switch-a1 | ether4 | 3.843 | 7.843 | 81 | 81 |
| switch-a1 | host2 | 3.843 | 7.843 | 81 | 81 |
| switch-a1 | inter-pair | 3.843 | 7.843 | 84 | 81 |
| switch-a1 | mgmt | 3.843 | 7.843 | 36 | 30 |
| switch-a2 | ether1 | 3.842 | 7.842 | 38 | 30 |
| switch-a2 | ether2 | 3.842 | 7.842 | 8 | 10 |
| switch-a2 | ether3 | 3.842 | 7.842 | 42 | 42 |
| switch-a2 | ether4 | 3.842 | 7.842 | 42 | 42 |
| switch-a2 | host2 | 3.842 | 7.842 | 42 | 42 |
| switch-a2 | inter-pair | 3.842 | 7.842 | 42 | 42 |
| switch-a2 | mgmt | 3.842 | 7.842 | 38 | 29 |
| switch-b1 | ether1 | 3.843 | 7.843 | 34 | 28 |
| switch-b1 | ether2 | 3.843 | 7.843 | 8 | 8 |
| switch-b1 | ether3 | 3.843 | 7.843 | 80 | 84 |
| switch-b1 | ether4 | 3.843 | 7.843 | 80 | 80 |
| switch-b1 | host1 | 3.843 | 7.843 | 59 | 59 |
| switch-b1 | inter-pair | 3.843 | 7.843 | 59 | 62 |
| switch-b1 | mgmt | 3.843 | 7.843 | 25 | 19 |
| switch-b2 | ether1 | 3.844 | 7.844 | 38 | 31 |
| switch-b2 | ether2 | 3.844 | 7.844 | 8 | 10 |
| switch-b2 | ether3 | 3.844 | 7.844 | 42 | 42 |
| switch-b2 | ether4 | 3.844 | 7.844 | 42 | 42 |
| switch-b2 | host1 | 3.844 | 7.844 | 42 | 42 |
| switch-b2 | inter-pair | 3.844 | 7.844 | 42 | 42 |
| switch-b2 | mgmt | 3.844 | 7.844 | 38 | 31 |

**Inter-pair member loses frames in both directions**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.843 | 32.843 | 197 | 169 |
| switch-a1 | ether2 | 7.843 | 32.843 | 491 | 69 |
| switch-a1 | ether3 | 7.843 | 32.843 | 49 | 7 |
| switch-a1 | ether4 | 7.843 | 32.843 | 35 | 487 |
| switch-a1 | host2 | 7.843 | 32.843 | 35 | 487 |
| switch-a1 | inter-pair | 7.843 | 32.843 | 49 | 7 |
| switch-a1 | lo | 7.843 | 32.843 | 1 | 1 |
| switch-a1 | mgmt | 7.843 | 32.843 | 199 | 171 |
| switch-a2 | ether1 | 7.842 | 32.842 | 200 | 173 |
| switch-a2 | ether2 | 7.842 | 32.842 | 69 | 491 |
| switch-a2 | ether3 | 7.842 | 32.842 | 694 | 697 |
| switch-a2 | ether4 | 7.842 | 32.842 | 701 | 265 |
| switch-a2 | host2 | 7.842 | 32.842 | 701 | 265 |
| switch-a2 | inter-pair | 7.842 | 32.842 | 694 | 697 |
| switch-a2 | lo | 7.842 | 32.842 | 1 | 1 |
| switch-a2 | mgmt | 7.842 | 32.842 | 202 | 175 |
| switch-b1 | ether1 | 7.843 | 32.843 | 206 | 181 |
| switch-b1 | ether2 | 7.843 | 32.843 | 473 | 59 |
| switch-b1 | ether3 | 7.843 | 32.843 | 60 | 28 |
| switch-b1 | ether4 | 7.843 | 32.843 | 50 | 489 |
| switch-b1 | host1 | 7.843 | 32.843 | 50 | 489 |
| switch-b1 | inter-pair | 7.843 | 32.843 | 60 | 28 |
| switch-b1 | mgmt | 7.843 | 32.843 | 206 | 180 |
| switch-b2 | ether1 | 7.844 | 32.844 | 197 | 185 |
| switch-b2 | ether2 | 7.844 | 32.844 | 68 | 495 |
| switch-b2 | ether3 | 7.844 | 32.844 | 697 | 694 |
| switch-b2 | ether4 | 7.844 | 32.844 | 698 | 265 |
| switch-b2 | host1 | 7.844 | 32.844 | 698 | 265 |
| switch-b2 | inter-pair | 7.844 | 32.844 | 697 | 694 |
| switch-b2 | lo | 7.844 | 32.844 | 1 | 1 |
| switch-b2 | mgmt | 7.844 | 32.844 | 200 | 186 |

**Inter-pair impairment cleared**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 32.843 | 52.843 | 1337 | 1075 |
| switch-a1 | ether2 | 32.843 | 52.843 | 332 | 48 |
| switch-a1 | ether3 | 32.843 | 52.843 | 111 | 117 |
| switch-a1 | ether4 | 32.843 | 52.843 | 122 | 407 |
| switch-a1 | host2 | 32.843 | 52.843 | 122 | 407 |
| switch-a1 | inter-pair | 32.843 | 52.843 | 111 | 117 |
| switch-a1 | mgmt | 32.843 | 52.843 | 1336 | 1074 |
| switch-a2 | ether1 | 32.842 | 52.842 | 1348 | 1079 |
| switch-a2 | ether2 | 32.842 | 52.842 | 48 | 332 |
| switch-a2 | ether3 | 32.842 | 52.842 | 494 | 491 |
| switch-a2 | ether4 | 32.842 | 52.842 | 492 | 211 |
| switch-a2 | host2 | 32.842 | 52.842 | 492 | 211 |
| switch-a2 | inter-pair | 32.842 | 52.842 | 494 | 491 |
| switch-a2 | mgmt | 32.842 | 52.842 | 1348 | 1079 |
| switch-b1 | ether1 | 32.843 | 52.843 | 1336 | 1056 |
| switch-b1 | ether2 | 32.843 | 52.843 | 350 | 54 |
| switch-b1 | ether3 | 32.843 | 52.843 | 100 | 90 |
| switch-b1 | ether4 | 32.843 | 52.843 | 107 | 408 |
| switch-b1 | host1 | 32.843 | 52.843 | 107 | 408 |
| switch-b1 | inter-pair | 32.843 | 52.843 | 100 | 90 |
| switch-b1 | lo | 32.843 | 52.843 | 1 | 1 |
| switch-b1 | mgmt | 32.843 | 52.843 | 1338 | 1058 |
| switch-b2 | ether1 | 32.844 | 52.844 | 1343 | 1089 |
| switch-b2 | ether2 | 32.844 | 52.844 | 46 | 327 |
| switch-b2 | ether3 | 32.844 | 52.844 | 491 | 494 |
| switch-b2 | ether4 | 32.844 | 52.844 | 494 | 211 |
| switch-b2 | host1 | 32.844 | 52.844 | 494 | 211 |
| switch-b2 | inter-pair | 32.844 | 52.844 | 491 | 494 |
| switch-b2 | mgmt | 32.844 | 52.844 | 1342 | 1089 |

**Inter-pair bond recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 52.843 | 56.843 | 32 | 27 |
| switch-a1 | ether2 | 52.843 | 56.843 | 10 | 10 |
| switch-a1 | ether3 | 52.843 | 56.843 | 79 | 79 |
| switch-a1 | ether4 | 52.843 | 56.843 | 79 | 80 |
| switch-a1 | host2 | 52.843 | 56.843 | 79 | 80 |
| switch-a1 | inter-pair | 52.843 | 56.843 | 79 | 79 |
| switch-a1 | mgmt | 52.843 | 56.843 | 32 | 27 |
| switch-a2 | ether1 | 52.842 | 56.842 | 37 | 30 |
| switch-a2 | ether2 | 52.842 | 56.842 | 10 | 10 |
| switch-a2 | ether3 | 52.842 | 56.842 | 41 | 42 |
| switch-a2 | ether4 | 52.842 | 56.842 | 41 | 42 |
| switch-a2 | host2 | 52.842 | 56.842 | 41 | 42 |
| switch-a2 | inter-pair | 52.842 | 56.842 | 41 | 42 |
| switch-a2 | mgmt | 52.842 | 56.842 | 37 | 30 |
| switch-b1 | ether1 | 52.843 | 56.843 | 27 | 25 |
| switch-b1 | ether2 | 52.843 | 56.843 | 9 | 9 |
| switch-b1 | ether3 | 52.843 | 56.843 | 81 | 81 |
| switch-b1 | ether4 | 52.843 | 56.843 | 82 | 82 |
| switch-b1 | host1 | 52.843 | 56.843 | 82 | 82 |
| switch-b1 | inter-pair | 52.843 | 56.843 | 81 | 81 |
| switch-b1 | mgmt | 52.843 | 56.843 | 26 | 24 |
| switch-b2 | ether1 | 52.844 | 56.844 | 33 | 29 |
| switch-b2 | ether2 | 52.844 | 56.844 | 8 | 8 |
| switch-b2 | ether3 | 52.844 | 56.844 | 42 | 41 |
| switch-b2 | ether4 | 52.844 | 56.844 | 41 | 42 |
| switch-b2 | host1 | 52.844 | 56.844 | 41 | 42 |
| switch-b2 | inter-pair | 52.844 | 56.844 | 42 | 41 |
| switch-b2 | mgmt | 52.844 | 56.844 | 33 | 29 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.643916 to 58.3448 s | must\_not ether3 link down | pass | not logged |
| Whole test | switch-b1 -0.561797 to 58.4273 s | must\_not ether3 link down | pass | not logged |
| Whole test | switch-a1 -0.643916 to 58.3448 s, switch-a2 -0.600186 to 58.3993 s, switch-b1 -0.561797 to 58.4273 s, switch-b2 -0.511077 to 58.4539 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.491 | test | inter-pair-member-two-way-loss started in lab two-pair-strict-min-links-1 |
| -0.671 | state | lab state before the test, try 1: pass |
| -0.644 | switch-a1 log | script,info networka inter-pair-member-two-way-loss start |
| -0.600 | switch-a2 log | script,info networka inter-pair-member-two-way-loss start |
| -0.562 | switch-b1 log | script,info networka inter-pair-member-two-way-loss start |
| -0.511 | switch-b2 log | script,info networka inter-pair-member-two-way-loss start |
| -0.509 | switch log | marker 'networka inter-pair-member-two-way-loss start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.159 | state | check before the steps: pass |
| -0.159 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.159 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.159 | state | All four switches run with spanning tree off. pass |
| -0.159 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.159 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.159 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.159 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.159 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.158 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.158 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.157 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.157 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.156 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.118 | capture | started at host1:bond0 |
| -0.118 | capture | started at host1:eth1 |
| -0.118 | capture | started at host1:eth2 |
| -0.117 | capture | started at host1:via-secondaries |
| -0.117 | capture | started at host2:bond0 |
| -0.117 | capture | started at host2:eth1 |
| -0.117 | capture | started at host2:eth2 |
| -0.117 | capture | started at switch-a2:eth2 |
| -0.066 | capture | started at switch-a1:eth1 |
| -0.066 | capture | started at switch-a1:eth2 |
| -0.066 | capture | started at switch-a2:eth1 |
| -0.066 | capture | started at switch-b1:eth1 |
| -0.066 | capture | started at switch-b1:eth2 |
| -0.066 | capture | started at switch-b2:eth1 |
| -0.066 | capture | started at switch-b2:eth2 |
| -0.011 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.003 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.005 | quiet window | clean |
| 4.005 | step | Baseline |
| 8.034 | state | Baseline pass |
| 8.034 | step | Inter-pair member loses frames in both directions |
| 8.102 | fault | applying the rule for switch-a1:eth2 on switch-a1:eth2, switch-b1:eth2 |
| 8.118 | fault | read back the rule for switch-a1:eth2 |
| 8.207 | host2-to-host1 | 28 pings lost at one ping every 100 ms, traffic stopped for 2.808 to 3.016 s, request absent at destination; lost requests seen at host1:eth1 0 of 28, host1:eth2 0 of 28, host2:eth1 28 of 28, host2:eth2 0 of 28, switch-a1:eth2 0 of 28, switch-a2:eth2 0 of 28, switch-b1:eth2 0 of 28, switch-b2:eth2 0 of 28 |
| 8.207 | host1-to-host2 | 28 pings lost at one ping every 100 ms, traffic stopped for 2.808 to 3.016 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 28 of 28, host1:eth2 0 of 28, host2:eth1 0 of 28, host2:eth2 3 of 28, switch-a1:eth2 0 of 28, switch-a2:eth2 3 of 28, switch-b1:eth2 0 of 28, switch-b2:eth2 3 of 28; lost replies seen at host1:eth1 0 of 28, host1:eth2 0 of 28, host2:eth1 3 of 28, host2:eth2 0 of 28, switch-a1:eth2 0 of 28, switch-a2:eth2 0 of 28, switch-b1:eth2 0 of 28, switch-b2:eth2 0 of 28 |
| 10.774 | switch-b1 log | interface,info inter-pair link down |
| 11.046 | switch-a1 log | interface,info inter-pair link down |
| 33.212 | state | Inter-pair member loses frames in both directions pass |
| 33.212 | step | Inter-pair impairment cleared |
| 33.234 | fault | removed the rule for switch-a1:eth2, 78 packets dropped |
| 33.581 | recovery | full lab state after clearing the rule is fail |
| 34.130 | recovery | full lab state after clearing the rule is fail |
| 34.669 | recovery | full lab state after clearing the rule is fail |
| 35.228 | recovery | full lab state after clearing the rule is fail |
| 35.766 | recovery | full lab state after clearing the rule is fail |
| 36.314 | recovery | full lab state after clearing the rule is fail |
| 36.842 | recovery | full lab state after clearing the rule is fail |
| 37.399 | recovery | full lab state after clearing the rule is fail |
| 37.955 | recovery | full lab state after clearing the rule is fail |
| 38.493 | recovery | full lab state after clearing the rule is fail |
| 39.056 | recovery | full lab state after clearing the rule is fail |
| 39.594 | recovery | full lab state after clearing the rule is fail |
| 40.140 | recovery | full lab state after clearing the rule is fail |
| 40.682 | recovery | full lab state after clearing the rule is fail |
| 41.235 | recovery | full lab state after clearing the rule is fail |
| 41.791 | recovery | full lab state after clearing the rule is fail |
| 42.338 | recovery | full lab state after clearing the rule is fail |
| 42.880 | recovery | full lab state after clearing the rule is fail |
| 43.442 | recovery | full lab state after clearing the rule is fail |
| 43.999 | recovery | full lab state after clearing the rule is fail |
| 44.548 | recovery | full lab state after clearing the rule is fail |
| 45.104 | recovery | full lab state after clearing the rule is fail |
| 45.646 | recovery | full lab state after clearing the rule is fail |
| 46.192 | recovery | full lab state after clearing the rule is fail |
| 46.745 | recovery | full lab state after clearing the rule is fail |
| 47.184 | switch-b1 log | interface,info inter-pair link up |
| 47.191 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.418 s, reply absent at source; lost requests seen at host1:eth1 0 of 3, host1:eth2 3 of 3, host2:eth1 3 of 3, host2:eth2 0 of 3, switch-a1:eth2 0 of 3, switch-a2:eth2 3 of 3, switch-b1:eth2 0 of 3, switch-b2:eth2 3 of 3; lost replies seen at host1:eth1 3 of 3, host1:eth2 0 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch-a1:eth2 3 of 3, switch-a2:eth2 0 of 3, switch-b1:eth2 3 of 3, switch-b2:eth2 0 of 3 |
| 47.208 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.207 to 0.411 s, request absent at destination; lost requests seen at host1:eth1 3 of 3, host1:eth2 0 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch-a1:eth2 3 of 3, switch-a2:eth2 0 of 3, switch-b1:eth2 3 of 3, switch-b2:eth2 0 of 3 |
| 47.305 | recovery | full lab state after clearing the rule is fail |
| 47.456 | switch-a1 log | interface,info inter-pair link up |
| 47.856 | recovery | full lab state after clearing the rule is pass |
| 52.856 | step | Inter-pair bond recovery |
| 56.858 | state | MLAG-state sampling stopped |
| 56.859 | steps | last step ended |
| 57.807 | state | check after the steps: pass |
| 57.807 | state | All four switches run RouterOS 7.26rc4. pass |
| 57.807 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 57.807 | state | All four switches run with spanning tree off. pass |
| 57.807 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 57.807 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 57.807 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 57.807 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 57.807 | state | Both cables of every host are eligible in its LACP bond. pass |
| 57.808 | streams | measurement ended; captures wait for final replies |
| 58.322 | stopped | captures and streams stopped |
| 58.345 | switch-a1 log | script,info networka inter-pair-member-two-way-loss end |
| 58.399 | switch-a2 log | script,info networka inter-pair-member-two-way-loss end |
| 58.427 | switch-b1 log | script,info networka inter-pair-member-two-way-loss end |
| 58.454 | switch-b2 log | script,info networka inter-pair-member-two-way-loss end |
| 58.458 | switch log | marker 'networka inter-pair-member-two-way-loss end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
