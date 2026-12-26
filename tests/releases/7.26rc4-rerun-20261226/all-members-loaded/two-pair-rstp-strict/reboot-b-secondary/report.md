# FAIL — reboot-b-secondary

Reboot switch-b2 in its checked MLAG secondary role of pair B and measure two streams through the MLAG primaries and one through the MLAG secondaries, with their paths proven first.

- Step Reboot switch-b2 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b2 | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.20802 s | pass |
| Reboot switch-b2 | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b2 | host1:via-secondaries → host2:bond0 | 5 s | 155 at one ping every 100 ms | 16.016 to 16.225 s | fail |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-secondaries → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-secondaries → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch-b2

Reboot switch-b2 · pass

- Uptime before dispatch was 227 s. The switch reported 5 s at +8.15035 s.
- Full lab state was pass at +18.1519 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at host1:eth1 · 39 of 39 delivered pings.
- host1-to-host2 requests at switch-a1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at host2:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at host1:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at switch-a1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at host1:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at switch-a1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 requests at host2:eth1 · 39 of 39 delivered pings.
- host2-to-host1 replies at host1:eth1 · 39 of 39 delivered pings.
- host2-to-host1 replies at switch-a1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at host1:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at switch-a2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at host1:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at switch-a2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 238 frames (119 from 52:54:00:81:78:01, 119 from 52:54:00:ad:fe:01), most in 10 s: 64, from 15.8929 s (Reboot switch-b2), most in 1 s: 20 · pass.
- switch-a2:eth1 · 238 frames (119 from 52:54:00:81:78:01, 119 from 52:54:00:ad:fe:01), most in 10 s: 64, from 15.8928 s (Reboot switch-b2), most in 1 s: 20 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 214 frames (105 from 52:54:00:a7:a3:01, 109 from 52:54:00:c3:95:01), most in 10 s: 85, from 22.6274 s (Reboot switch-b2), most in 1 s: 33 · pass.
- switch-b2:eth1 · 214 frames (105 from 52:54:00:a7:a3:01, 109 from 52:54:00:c3:95:01), most in 10 s: 85, from 22.6274 s (Reboot switch-b2), most in 1 s: 33 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 46 samples, 0 unreachable, longest interval 1.00015 s.
- switch-a2 · 46 samples, 0 unreachable, longest interval 1.00083 s.
- switch-b1 · 46 samples, 0 unreachable, longest interval 1.00222 s.
- switch-b2 · 42 samples, 2 unreachable, longest interval 5.00798 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b2**: first state other than connected: switch-b1 connecting at 8.856 s; first unreachable sample: switch-b2 at 8.855 s; traffic back: host1-to-host2 at 24.430 s, host2-to-host1 no outage, host1-via-secondaries-to-host2 at 24.325 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-b2 connected, switch-a1 connected, switch-b1 connected, switch-a2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.145 | 3.855 | 77 | 67 |
| switch-a1 | ether2 | -0.145 | 3.855 | 8 | 8 |
| switch-a1 | ether3 | -0.145 | 3.855 | 82 | 80 |
| switch-a1 | ether4 | -0.145 | 3.855 | 80 | 80 |
| switch-a1 | host2 | -0.145 | 3.855 | 80 | 80 |
| switch-a1 | inter-pair | -0.145 | 3.855 | 82 | 80 |
| switch-a1 | mgmt | -0.145 | 3.855 | 76 | 66 |
| switch-a2 | ether1 | -0.145 | 3.856 | 86 | 73 |
| switch-a2 | ether2 | -0.145 | 3.856 | 8 | 8 |
| switch-a2 | ether3 | -0.145 | 3.856 | 37 | 37 |
| switch-a2 | ether4 | -0.145 | 3.856 | 37 | 37 |
| switch-a2 | host2 | -0.145 | 3.856 | 37 | 37 |
| switch-a2 | inter-pair | -0.145 | 3.856 | 37 | 37 |
| switch-a2 | mgmt | -0.145 | 3.856 | 86 | 73 |
| switch-b1 | ether1 | -0.145 | 3.855 | 41 | 33 |
| switch-b1 | ether2 | -0.145 | 3.855 | 9 | 9 |
| switch-b1 | ether3 | -0.145 | 3.855 | 59 | 61 |
| switch-b1 | ether4 | -0.145 | 3.855 | 59 | 59 |
| switch-b1 | host1 | -0.145 | 3.855 | 59 | 59 |
| switch-b1 | inter-pair | -0.145 | 3.855 | 59 | 61 |
| switch-b1 | mgmt | -0.145 | 3.855 | 41 | 33 |
| switch-b2 | ether1 | -0.146 | 3.855 | 71 | 54 |
| switch-b2 | ether2 | -0.146 | 3.855 | 12 | 12 |
| switch-b2 | ether3 | -0.146 | 3.855 | 42 | 42 |
| switch-b2 | ether4 | -0.146 | 3.855 | 42 | 42 |
| switch-b2 | host1 | -0.146 | 3.855 | 42 | 42 |
| switch-b2 | inter-pair | -0.146 | 3.855 | 42 | 42 |
| switch-b2 | mgmt | -0.146 | 3.855 | 72 | 54 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.855 | 7.855 | 35 | 30 |
| switch-a1 | ether2 | 3.855 | 7.855 | 10 | 10 |
| switch-a1 | ether3 | 3.855 | 7.855 | 81 | 80 |
| switch-a1 | ether4 | 3.855 | 7.855 | 80 | 80 |
| switch-a1 | host2 | 3.855 | 7.855 | 80 | 80 |
| switch-a1 | inter-pair | 3.855 | 7.855 | 81 | 80 |
| switch-a1 | mgmt | 3.855 | 7.855 | 35 | 30 |
| switch-a2 | ether1 | 3.856 | 7.857 | 30 | 29 |
| switch-a2 | ether2 | 3.856 | 7.857 | 10 | 10 |
| switch-a2 | ether3 | 3.856 | 7.857 | 43 | 42 |
| switch-a2 | ether4 | 3.856 | 7.857 | 43 | 43 |
| switch-a2 | host2 | 3.856 | 7.857 | 43 | 43 |
| switch-a2 | inter-pair | 3.856 | 7.857 | 43 | 42 |
| switch-a2 | mgmt | 3.856 | 7.857 | 30 | 29 |
| switch-b1 | ether1 | 3.855 | 7.856 | 33 | 29 |
| switch-b1 | ether2 | 3.855 | 7.856 | 10 | 10 |
| switch-b1 | ether3 | 3.855 | 7.856 | 81 | 83 |
| switch-b1 | ether4 | 3.855 | 7.856 | 81 | 81 |
| switch-b1 | host1 | 3.855 | 7.856 | 81 | 81 |
| switch-b1 | inter-pair | 3.855 | 7.856 | 81 | 83 |
| switch-b1 | mgmt | 3.855 | 7.856 | 32 | 28 |
| switch-b2 | ether1 | 3.855 | 7.855 | 29 | 19 |
| switch-b2 | ether2 | 3.855 | 7.855 | 8 | 8 |
| switch-b2 | ether3 | 3.855 | 7.855 | 32 | 32 |
| switch-b2 | ether4 | 3.855 | 7.855 | 32 | 32 |
| switch-b2 | host1 | 3.855 | 7.855 | 42 | 42 |
| switch-b2 | inter-pair | 3.855 | 7.855 | 42 | 42 |
| switch-b2 | mgmt | 3.855 | 7.855 | 34 | 26 |

**Reboot switch-b2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.855 | 41.859 | 436 | 341 |
| switch-a1 | ether2 | 7.855 | 41.859 | 98 | 96 |
| switch-a1 | ether3 | 7.855 | 41.859 | 707 | 807 |
| switch-a1 | ether4 | 7.855 | 41.859 | 809 | 687 |
| switch-a1 | host2 | 7.855 | 41.859 | 809 | 687 |
| switch-a1 | inter-pair | 7.855 | 41.859 | 707 | 807 |
| switch-a1 | lo | 7.855 | 41.859 | 1 | 1 |
| switch-a1 | mgmt | 7.855 | 41.859 | 437 | 340 |
| switch-a2 | ether1 | 7.857 | 41.860 | 421 | 360 |
| switch-a2 | ether2 | 7.857 | 41.860 | 96 | 98 |
| switch-a2 | ether3 | 7.857 | 41.860 | 294 | 207 |
| switch-a2 | ether4 | 7.857 | 41.860 | 212 | 321 |
| switch-a2 | host2 | 7.857 | 41.860 | 212 | 321 |
| switch-a2 | inter-pair | 7.857 | 41.860 | 294 | 207 |
| switch-a2 | lo | 7.857 | 41.860 | 1 | 1 |
| switch-a2 | mgmt | 7.857 | 41.860 | 422 | 359 |
| switch-b1 | ether1 | 7.856 | 41.865 | 458 | 359 |
| switch-b1 | ether2 | 7.856 | 41.865 | 73 | 81 |
| switch-b1 | ether3 | 7.856 | 41.865 | 827 | 726 |
| switch-b1 | ether4 | 7.856 | 41.865 | 713 | 824 |
| switch-b1 | bridge | 7.856 | 41.865 | 4 | 0 |
| switch-b1 | host1 | 7.856 | 41.865 | 713 | 824 |
| switch-b1 | inter-pair | 7.856 | 41.865 | 827 | 726 |
| switch-b1 | lo | 7.856 | 41.865 | 1 | 1 |
| switch-b1 | mgmt | 7.856 | 41.865 | 460 | 359 |
| switch-b2 | ether1 | 7.855 | 42.114 | 526 | 374 |
| switch-b2 | ether2 | 7.855 | 42.114 | 72 | 68 |
| switch-b2 | ether3 | 7.855 | 42.114 | 197 | 279 |
| switch-b2 | ether4 | 7.855 | 42.114 | 199 | 205 |
| switch-b2 | bridge | 7.855 | 42.114 | 10 | 0 |
| switch-b2 | host1 | 7.855 | 42.114 | 199 | 205 |
| switch-b2 | inter-pair | 7.855 | 42.114 | 197 | 279 |
| switch-b2 | lo | 7.855 | 42.114 | 1 | 1 |
| switch-b2 | mgmt | 7.855 | 42.114 | 500 | 356 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 41.859 | 44.859 | 34 | 27 |
| switch-a1 | ether2 | 41.859 | 44.859 | 14 | 14 |
| switch-a1 | ether3 | 41.859 | 44.859 | 63 | 66 |
| switch-a1 | ether4 | 41.859 | 44.859 | 65 | 61 |
| switch-a1 | host2 | 41.859 | 44.859 | 65 | 61 |
| switch-a1 | inter-pair | 41.859 | 44.859 | 63 | 66 |
| switch-a1 | mgmt | 41.859 | 44.859 | 34 | 27 |
| switch-a2 | ether1 | 41.860 | 44.861 | 27 | 23 |
| switch-a2 | ether2 | 41.860 | 44.861 | 8 | 12 |
| switch-a2 | ether3 | 41.860 | 44.861 | 31 | 31 |
| switch-a2 | ether4 | 41.860 | 44.861 | 30 | 31 |
| switch-a2 | host2 | 41.860 | 44.861 | 30 | 31 |
| switch-a2 | inter-pair | 41.860 | 44.861 | 31 | 31 |
| switch-a2 | mgmt | 41.860 | 44.861 | 27 | 23 |
| switch-b1 | ether1 | 41.865 | 44.865 | 32 | 22 |
| switch-b1 | ether2 | 41.865 | 44.865 | 14 | 16 |
| switch-b1 | ether3 | 41.865 | 44.865 | 66 | 63 |
| switch-b1 | ether4 | 41.865 | 44.865 | 66 | 61 |
| switch-b1 | host1 | 41.865 | 44.865 | 66 | 61 |
| switch-b1 | inter-pair | 41.865 | 44.865 | 66 | 63 |
| switch-b1 | lo | 41.865 | 44.865 | 1 | 1 |
| switch-b1 | mgmt | 41.865 | 44.865 | 34 | 24 |
| switch-b2 | ether1 | 42.114 | 45.115 | 33 | 23 |
| switch-b2 | ether2 | 42.114 | 45.115 | 16 | 14 |
| switch-b2 | ether3 | 42.114 | 45.115 | 37 | 31 |
| switch-b2 | ether4 | 42.114 | 45.115 | 37 | 32 |
| switch-b2 | host1 | 42.114 | 45.115 | 37 | 32 |
| switch-b2 | inter-pair | 42.114 | 45.115 | 37 | 31 |
| switch-b2 | lo | 42.114 | 45.115 | 1 | 1 |
| switch-b2 | mgmt | 42.114 | 45.115 | 35 | 25 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 46 samples, 0 unreachable, longest interval 1.00079 s.
- host2 · 46 samples, 0 unreachable, longest interval 1.00076 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.143 | 3.857 | 79 | 80 |
| host1 | eth2 | -0.143 | 3.857 | 42 | 42 |
| host2 | eth1 | -0.144 | 3.857 | 80 | 80 |
| host2 | eth2 | -0.144 | 3.857 | 42 | 41 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.857 | 7.858 | 82 | 82 |
| host1 | eth2 | 3.857 | 7.858 | 43 | 42 |
| host2 | eth1 | 3.857 | 7.857 | 82 | 82 |
| host2 | eth2 | 3.857 | 7.857 | 43 | 43 |

**Reboot switch-b2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.858 | 41.863 | 804 | 693 |
| host1 | eth2 | 7.858 | 41.863 | 245 | 209 |
| host2 | eth1 | 7.857 | 41.861 | 687 | 809 |
| host2 | eth2 | 7.857 | 41.861 | 320 | 212 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 41.863 | 44.863 | 61 | 66 |
| host1 | eth2 | 41.863 | 44.863 | 32 | 37 |
| host2 | eth1 | 41.861 | 44.862 | 60 | 64 |
| host2 | eth2 | 41.861 | 44.862 | 31 | 35 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.777831 to 46.9335 s, switch-a2 -0.747222 to 46.9675 s, switch-b1 -0.713456 to 46.9923 s, switch-b2 -0.673843 to 47.0304 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.673 | test | reboot-b-secondary started in lab two-pair-rstp-strict |
| -0.817 | state | lab state before the test, try 1: pass |
| -0.778 | switch-a1 log | script,info networka reboot-b-secondary start |
| -0.747 | switch-a2 log | script,info networka reboot-b-secondary start |
| -0.713 | switch-b1 log | script,info networka reboot-b-secondary start |
| -0.674 | switch-b2 log | script,info networka reboot-b-secondary start |
| -0.670 | switch log | marker 'networka reboot-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.147 | state | check before the steps: pass |
| -0.147 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.147 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.147 | state | All four switches run RSTP. pass |
| -0.147 | state | Pair A is the RSTP root bridge with switch-a1's bridge ID, and pair B reaches it through the inter-pair bond. pass |
| -0.147 | state | Every bridge port of the four switches forwards, and the host ports are edge ports. pass |
| -0.147 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.147 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.147 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.147 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.147 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.146 | state | watching host bonds on host1, host2 |
| -0.146 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.145 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.145 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.145 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.144 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:81:78:03 |
| -0.144 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:81:78:03 |
| -0.143 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a7:a3:03 |
| -0.143 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a7:a3:03 |
| -0.115 | capture | started at host1:bond0 |
| -0.115 | capture | started at host1:eth1 |
| -0.115 | capture | started at host1:eth2 |
| -0.115 | capture | started at host1:via-secondaries |
| -0.115 | capture | started at host2:bond0 |
| -0.114 | capture | started at host2:eth1 |
| -0.064 | capture | started at host2:eth2 |
| -0.064 | capture | started at switch-a1:eth1 |
| -0.064 | capture | started at switch-a1:eth2 |
| -0.064 | capture | started at switch-a2:eth1 |
| -0.064 | capture | started at switch-a2:eth2 |
| -0.063 | capture | started at switch-b1:eth1 |
| -0.063 | capture | started at switch-b2:eth1 |
| -0.009 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.006 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.424 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.424 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.424 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 0.424 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.424 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 2.426 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.426 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.426 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 2.426 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.426 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 4.027 | quiet window | clean |
| 4.027 | step | Baseline |
| 4.425 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.426 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.426 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 4.426 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.426 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 6.424 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.424 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.424 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 6.425 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.425 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 8.027 | step | Reboot switch-b2 |
| 8.114 | reboot | dispatching the reboot to switch-b2 |
| 8.153 | switch-b1 log | bridge,warning "bridge" peer rebooted |
| 8.153 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.154 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.154 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 8.155 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.155 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 8.155 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 8.155 | switch-b2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.156 | switch-b2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 8.156 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.158 | reboot | switch-b2 command returned: accepted |
| 8.309 | host1-via-secondaries-to-host2 | 155 pings lost at one ping every 100 ms, traffic stopped for 16.016 to 16.225 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 116 of 155, host1:eth2 39 of 155, host2:eth1 116 of 155, host2:eth2 0 of 155, switch-a1:eth2 116 of 155, switch-a2:eth2 0 of 155; lost replies seen at host1:eth1 0 of 155, host1:eth2 0 of 155, host2:eth1 0 of 155, host2:eth2 116 of 155, switch-a1:eth2 0 of 155, switch-a2:eth2 86 of 155 |
| 8.426 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.426 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.426 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 8.855 | switch-b2 MLAG | unreachable: Device did not acknowledge the command |
| 8.856 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 10.428 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.428 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.428 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 11.859 | host1 eth2 | eligible yes → no; between 10.858 and 11.914 s |
| 12.427 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.427 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.427 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 14.426 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.426 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.426 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 14.860 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:a7:a3:03 → 00:00:00:00:00:00; between 13.859 and 14.913 s |
| 14.863 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 14.891 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x4000:020000210013 cistEpc: 0 cistRegionalRootId: 0x4000:020000210013 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.891 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorDesignated |
| 14.892 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x4000:020000210013 cistEpc: 0 cistRegionalRootId: 0x4000:020000210013 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.892 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorDesignated |
| 15.860 | host1 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:c3:95:03; between 14.859 and 15.914 s |
| 15.893 | switch-b2 log | bridge,stp inter-pair:0  becomes Designated |
| 15.893 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_PROPOSE |
| 15.893 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_SYNCED |
| 15.893 | switch-b2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x4000:020000210013 cistEpc: 0 cistRegionalRootId: 0x4000:020000210013 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.893 | switch-b2 log | bridge,stp host1:0  becomes Designated |
| 15.893 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 15.893 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 15.893 | switch-b2 log | bridge,stp host1:0  learning |
| 15.893 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 15.893 | switch-b2 log | bridge,stp host1:0  forwarding |
| 15.893 | switch-b2 log | interface,info lo link up |
| 15.893 | switch-b2 log | interface,info mgmt link up |
| 15.893 | switch-b2 log | interface,info inter-pair link up |
| 15.893 | switch-b2 log | interface,info host1 link up |
| 16.429 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.429 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.429 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 16.817 | switch-b2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x4000:020000210013 cistEpc: 0 cistRegionalRootId: 0x4000:020000210013 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.817 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x4000:020000210013 cistEpc: 0 cistRegionalRootId: 0x4000:020000210013 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.817 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorDesignated |
| 16.817 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x4000:020000210013 cistEpc: 0 cistRegionalRootId: 0x4000:020000210013 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.817 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorDesignated |
| 17.817 | switch-b2 log | bridge,stp,debug inter-pair becomes edge port |
| 17.817 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_LEARN |
| 17.817 | switch-b2 log | bridge,stp inter-pair:0  learning |
| 17.819 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_FORWARD |
| 17.819 | switch-b2 log | bridge,stp inter-pair:0  forwarding |
| 18.432 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.432 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.432 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 18.765 | recovery | full lab state after reboot of switch-b2: fail |
| 18.816 | switch-b2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x4000:020000210013 cistEpc: 0 cistRegionalRootId: 0x4000:020000210013 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.426 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.426 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.426 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 20.627 | switch-b2 log | bridge,warning "bridge" peer link down |
| 20.818 | switch-b2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x4000:020000210013 cistEpc: 0 cistRegionalRootId: 0x4000:020000210013 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.425 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.425 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.425 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 22.818 | switch-b2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x4000:020000210013 cistEpc: 0 cistRegionalRootId: 0x4000:020000210013 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.148 | switch-b1 log | bridge,stp ether2:0  learning |
| 23.148 | switch-b1 log | bridge,stp ether2:0  forwarding |
| 23.149 | switch-b2 log | bridge,stp ether2:0  learning |
| 23.149 | switch-b2 log | bridge,stp ether2:0  forwarding |
| 23.149 | switch-b2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.149 | switch-b2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.149 | switch-b2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x4000:020000210012 cistEpc: 0 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.152 | switch-b1 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 23.152 | switch-b1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.152 | switch-b1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.152 | switch-b1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.154 | switch-b2 log | interface,info inter-pair link down |
| 23.154 | switch-b2 log | interface,info inter-pair link up |
| 23.158 | switch-b2 log | interface,info host1 link down |
| 23.158 | switch-b2 log | interface,info host1 link up |
| 23.164 | switch-b2 log | bridge,stp inter-pair:0  becomes Designated |
| 23.164 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_PROPOSE |
| 23.164 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_SYNCED |
| 23.172 | switch-b2 log | bridge,stp host1:0  becomes Designated |
| 23.172 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 23.172 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 23.172 | switch-b2 log | bridge,stp host1:0  learning |
| 23.172 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 23.172 | switch-b2 log | bridge,stp host1:0  forwarding |
| 23.722 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.722 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.722 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 23.722 | switch-a1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.722 | switch-a1 log | bridge,stp,debug ether2:0  fdb flush |
| 23.723 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.723 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 23.723 | switch-a2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.723 | switch-a2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.723 | switch-a2 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 23.723 | switch-a2 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.723 | switch-a1 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 23.723 | switch-a1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.861 | host1 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:c3:95:03 → 52:54:00:a7:a3:03; between 22.860 and 23.910 s |
| 23.863 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.113 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.425 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.425 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.425 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 24.425 | switch-b1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 24.425 | switch-b1 log | bridge,stp,debug ether2:0  fdb flush |
| 24.425 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.425 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 24.425 | switch-b2 log | bridge,stp inter-pair:0  becomes Root |
| 24.425 | switch-b2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 24.425 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition ROOT\_AGREED |
| 24.426 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition REROOT |
| 24.426 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition ROOT\_LEARN |
| 24.426 | switch-b2 log | bridge,stp inter-pair:0  learning |
| 24.426 | switch-b2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| 24.426 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_RETIRED |
| 24.426 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition ROOT\_FORWARD |
| 24.426 | switch-b2 log | bridge,stp inter-pair:0  forwarding |
| 24.426 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition REROOTED |
| 24.426 | switch-b2 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 24.426 | switch-b2 log | bridge,stp,debug ether2:0  fdb flush |
| 24.429 | switch-b1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 24.430 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, switch-a1:eth2 0 of 1, switch-a2:eth2 0 of 1 |
| 25.720 | switch-b1 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 25.720 | switch-b1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.720 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.721 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.721 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 25.721 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.721 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 25.819 | switch-b2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.244 | switch-a2 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 26.244 | switch-a2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.266 | recovery | full lab state after reboot of switch-b2: pass |
| 26.424 | switch-a1 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 26.424 | switch-a1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.424 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.425 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.425 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 26.426 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.426 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 26.817 | switch-b2 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 28.432 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.432 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.432 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 28.433 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.433 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 30.427 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.427 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.427 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 30.427 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.427 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 32.426 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.426 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.426 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 32.426 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.426 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 34.427 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.427 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.427 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 34.427 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.427 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 36.426 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.426 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.426 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 36.426 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.426 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 38.426 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.426 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.426 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 38.426 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.426 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 40.426 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.426 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.426 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 40.426 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.426 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 42.267 | step | Reboot recovery |
| 42.426 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.426 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.426 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 42.427 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.427 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 44.427 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.427 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.427 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 44.427 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.427 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 45.267 | state | MLAG-state sampling stopped |
| 45.267 | state | host-bond sampling stopped |
| 45.268 | steps | last step ended |
| 46.394 | state | check after the steps: pass |
| 46.394 | state | All four switches run RouterOS 7.26rc4. pass |
| 46.394 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 46.394 | state | All four switches run RSTP. pass |
| 46.394 | state | Pair A is the RSTP root bridge with switch-a1's bridge ID, and pair B reaches it through the inter-pair bond. pass |
| 46.394 | state | Every bridge port of the four switches forwards, and the host ports are edge ports. pass |
| 46.394 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 46.394 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 46.394 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 46.394 | state | Both cables of every host are eligible in its LACP bond. pass |
| 46.394 | streams | measurement ended; captures wait for final replies |
| 46.443 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.443 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.443 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 46.444 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.444 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 46.909 | stopped | captures and streams stopped |
| 46.934 | switch-a1 log | script,info networka reboot-b-secondary end |
| 46.968 | switch-a2 log | script,info networka reboot-b-secondary end |
| 46.992 | switch-b1 log | script,info networka reboot-b-secondary end |
| 47.030 | switch-b2 log | script,info networka reboot-b-secondary end |
| 47.036 | switch log | marker 'networka reboot-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
