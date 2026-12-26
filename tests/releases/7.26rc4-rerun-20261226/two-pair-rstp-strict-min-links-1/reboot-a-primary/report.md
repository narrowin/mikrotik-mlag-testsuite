# FAIL — reboot-a-primary

Reboot switch-a1 in its checked MLAG primary role of pair A and measure both directions between the hosts.

- Step Reboot switch-a1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a1 | host1:bond0 → host2:bond0 | 5 s | 79 at one ping every 100 ms | 5.096 to 5.304 s | fail |
| Reboot switch-a1 | host2:bond0 → host1:bond0 | 5 s | 79 at one ping every 100 ms | 5.096 to 5.30402 s | fail |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch-a1

Reboot switch-a1 · pass

- Uptime before dispatch was 270 s. The switch reported 6 s at +9.21065 s.
- Full lab state was pass at +19.174 s, against a 60 s limit.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 198 frames (101 from 52:54:00:97:58:01, 97 from 52:54:00:b6:56:01), most in 10 s: 78, from 23.518 s (Reboot switch-a1), most in 1 s: 35 · pass.
- switch-a2:eth1 · 198 frames (101 from 52:54:00:97:58:01, 97 from 52:54:00:b6:56:01), most in 10 s: 78, from 23.5179 s (Reboot switch-a1), most in 1 s: 35 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 260 frames (130 from 52:54:00:67:74:01, 130 from 52:54:00:bc:8f:01), most in 10 s: 72, from 17.4714 s (Reboot switch-a1), most in 1 s: 20 · pass.
- switch-b2:eth1 · 260 frames (130 from 52:54:00:67:74:01, 130 from 52:54:00:bc:8f:01), most in 10 s: 72, from 17.4713 s (Reboot switch-a1), most in 1 s: 20 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 42 samples, 2 unreachable, longest interval 5.00869 s.
- switch-a2 · 47 samples, 0 unreachable, longest interval 1.00017 s.
- switch-b1 · 47 samples, 0 unreachable, longest interval 1.00136 s.
- switch-b2 · 47 samples, 0 unreachable, longest interval 1.00129 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a1**: first state other than connected: switch-a2 connecting at 8.872 s; first unreachable sample: switch-a1 at 8.872 s; traffic back: host1-to-host2 at 24.214 s, host2-to-host1 at 24.222 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.129 | 3.871 | 293 | 225 |
| switch-a1 | ether2 | -0.129 | 3.871 | 102 | 35 |
| switch-a1 | ether3 | -0.129 | 3.871 | 196 | 115 |
| switch-a1 | ether4 | -0.129 | 3.871 | 114 | 190 |
| switch-a1 | host2 | -0.129 | 3.871 | 114 | 190 |
| switch-a1 | inter-pair | -0.129 | 3.871 | 196 | 115 |
| switch-a1 | mgmt | -0.129 | 3.871 | 293 | 225 |
| switch-a2 | ether1 | -0.129 | 3.871 | 218 | 168 |
| switch-a2 | ether2 | -0.129 | 3.871 | 16 | 92 |
| switch-a2 | ether3 | -0.129 | 3.871 | 7 | 7 |
| switch-a2 | ether4 | -0.129 | 3.871 | 7 | 7 |
| switch-a2 | host2 | -0.129 | 3.871 | 7 | 7 |
| switch-a2 | inter-pair | -0.129 | 3.871 | 7 | 7 |
| switch-a2 | mgmt | -0.129 | 3.871 | 217 | 167 |
| switch-b1 | ether1 | -0.128 | 3.872 | 253 | 186 |
| switch-b1 | ether2 | -0.128 | 3.872 | 101 | 29 |
| switch-b1 | ether3 | -0.128 | 3.872 | 85 | 166 |
| switch-b1 | ether4 | -0.128 | 3.872 | 161 | 85 |
| switch-b1 | host1 | -0.128 | 3.872 | 161 | 85 |
| switch-b1 | inter-pair | -0.128 | 3.872 | 85 | 166 |
| switch-b1 | mgmt | -0.128 | 3.872 | 252 | 185 |
| switch-b2 | ether1 | -0.128 | 3.873 | 241 | 168 |
| switch-b2 | ether2 | -0.128 | 3.873 | 27 | 99 |
| switch-b2 | ether3 | -0.128 | 3.873 | 8 | 14 |
| switch-b2 | ether4 | -0.128 | 3.873 | 12 | 9 |
| switch-b2 | host1 | -0.128 | 3.873 | 12 | 9 |
| switch-b2 | inter-pair | -0.128 | 3.873 | 8 | 14 |
| switch-b2 | mgmt | -0.128 | 3.873 | 241 | 168 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.871 | 7.872 | 33 | 29 |
| switch-a1 | ether2 | 3.871 | 7.872 | 86 | 10 |
| switch-a1 | ether3 | 3.871 | 7.872 | 158 | 79 |
| switch-a1 | ether4 | 3.871 | 7.872 | 80 | 156 |
| switch-a1 | host2 | 3.871 | 7.872 | 80 | 156 |
| switch-a1 | inter-pair | 3.871 | 7.872 | 158 | 79 |
| switch-a1 | mgmt | 3.871 | 7.872 | 33 | 29 |
| switch-a2 | ether1 | 3.871 | 7.872 | 31 | 31 |
| switch-a2 | ether2 | 3.871 | 7.872 | 10 | 86 |
| switch-a2 | ether3 | 3.871 | 7.872 | 3 | 3 |
| switch-a2 | ether4 | 3.871 | 7.872 | 3 | 4 |
| switch-a2 | host2 | 3.871 | 7.872 | 3 | 4 |
| switch-a2 | inter-pair | 3.871 | 7.872 | 3 | 3 |
| switch-a2 | mgmt | 3.871 | 7.872 | 31 | 31 |
| switch-b1 | ether1 | 3.872 | 7.873 | 33 | 26 |
| switch-b1 | ether2 | 3.872 | 7.873 | 85 | 9 |
| switch-b1 | ether3 | 3.872 | 7.873 | 79 | 158 |
| switch-b1 | ether4 | 3.872 | 7.873 | 155 | 80 |
| switch-b1 | host1 | 3.872 | 7.873 | 155 | 80 |
| switch-b1 | inter-pair | 3.872 | 7.873 | 79 | 158 |
| switch-b1 | mgmt | 3.872 | 7.873 | 33 | 26 |
| switch-b2 | ether1 | 3.873 | 7.873 | 32 | 27 |
| switch-b2 | ether2 | 3.873 | 7.873 | 9 | 85 |
| switch-b2 | ether3 | 3.873 | 7.873 | 3 | 3 |
| switch-b2 | ether4 | 3.873 | 7.873 | 3 | 4 |
| switch-b2 | host1 | 3.873 | 7.873 | 3 | 4 |
| switch-b2 | inter-pair | 3.873 | 7.873 | 3 | 3 |
| switch-b2 | mgmt | 3.873 | 7.873 | 32 | 27 |

**Reboot switch-a1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.872 | 43.153 | 477 | 371 |
| switch-a1 | ether2 | 7.872 | 43.153 | 440 | 63 |
| switch-a1 | ether3 | 7.872 | 43.153 | 757 | 383 |
| switch-a1 | ether4 | 7.872 | 43.153 | 382 | 872 |
| switch-a1 | bridge | 7.872 | 43.153 | 8 | 0 |
| switch-a1 | host2 | 7.872 | 43.153 | 382 | 872 |
| switch-a1 | inter-pair | 7.872 | 43.153 | 757 | 383 |
| switch-a1 | lo | 7.872 | 43.153 | 1 | 1 |
| switch-a1 | mgmt | 7.872 | 43.153 | 449 | 350 |
| switch-a2 | ether1 | 7.872 | 42.875 | 442 | 357 |
| switch-a2 | ether2 | 7.872 | 42.875 | 70 | 473 |
| switch-a2 | ether3 | 7.872 | 42.875 | 354 | 180 |
| switch-a2 | ether4 | 7.872 | 42.875 | 183 | 342 |
| switch-a2 | bridge | 7.872 | 42.875 | 4 | 0 |
| switch-a2 | host2 | 7.872 | 42.875 | 183 | 342 |
| switch-a2 | inter-pair | 7.872 | 42.875 | 354 | 180 |
| switch-a2 | lo | 7.872 | 42.875 | 1 | 1 |
| switch-a2 | mgmt | 7.872 | 42.875 | 443 | 356 |
| switch-b1 | ether1 | 7.873 | 42.878 | 495 | 359 |
| switch-b1 | ether2 | 7.873 | 42.878 | 627 | 264 |
| switch-b1 | ether3 | 7.873 | 42.878 | 459 | 815 |
| switch-b1 | ether4 | 7.873 | 42.878 | 794 | 637 |
| switch-b1 | host1 | 7.873 | 42.878 | 794 | 637 |
| switch-b1 | inter-pair | 7.873 | 42.878 | 459 | 815 |
| switch-b1 | lo | 7.873 | 42.878 | 2 | 2 |
| switch-b1 | mgmt | 7.873 | 42.878 | 499 | 360 |
| switch-b2 | ether1 | 7.873 | 42.879 | 464 | 363 |
| switch-b2 | ether2 | 7.873 | 42.879 | 264 | 627 |
| switch-b2 | ether3 | 7.873 | 42.879 | 180 | 354 |
| switch-b2 | ether4 | 7.873 | 42.879 | 349 | 33 |
| switch-b2 | host1 | 7.873 | 42.879 | 349 | 33 |
| switch-b2 | inter-pair | 7.873 | 42.879 | 180 | 354 |
| switch-b2 | lo | 7.873 | 42.879 | 1 | 1 |
| switch-b2 | mgmt | 7.873 | 42.879 | 465 | 361 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 43.153 | 46.154 | 29 | 23 |
| switch-a1 | ether2 | 43.153 | 46.154 | 71 | 8 |
| switch-a1 | ether3 | 43.153 | 46.154 | 127 | 60 |
| switch-a1 | ether4 | 43.153 | 46.154 | 66 | 119 |
| switch-a1 | host2 | 43.153 | 46.154 | 66 | 119 |
| switch-a1 | inter-pair | 43.153 | 46.154 | 127 | 60 |
| switch-a1 | lo | 43.153 | 46.154 | 1 | 1 |
| switch-a1 | mgmt | 43.153 | 46.154 | 31 | 25 |
| switch-a2 | ether1 | 42.875 | 45.875 | 29 | 22 |
| switch-a2 | ether2 | 42.875 | 45.875 | 8 | 71 |
| switch-a2 | ether3 | 42.875 | 45.875 | 3 | 3 |
| switch-a2 | ether4 | 42.875 | 45.875 | 3 | 3 |
| switch-a2 | host2 | 42.875 | 45.875 | 3 | 3 |
| switch-a2 | inter-pair | 42.875 | 45.875 | 3 | 3 |
| switch-a2 | mgmt | 42.875 | 45.875 | 29 | 22 |
| switch-b1 | ether1 | 42.878 | 45.878 | 29 | 18 |
| switch-b1 | ether2 | 42.878 | 45.878 | 71 | 9 |
| switch-b1 | ether3 | 42.878 | 45.878 | 61 | 127 |
| switch-b1 | ether4 | 42.878 | 45.878 | 123 | 61 |
| switch-b1 | host1 | 42.878 | 45.878 | 123 | 61 |
| switch-b1 | inter-pair | 42.878 | 45.878 | 61 | 127 |
| switch-b1 | mgmt | 42.878 | 45.878 | 29 | 18 |
| switch-b2 | ether1 | 42.879 | 45.879 | 32 | 22 |
| switch-b2 | ether2 | 42.879 | 45.879 | 9 | 71 |
| switch-b2 | ether3 | 42.879 | 45.879 | 3 | 3 |
| switch-b2 | ether4 | 42.879 | 45.879 | 3 | 3 |
| switch-b2 | host1 | 42.879 | 45.879 | 3 | 3 |
| switch-b2 | inter-pair | 42.879 | 45.879 | 3 | 3 |
| switch-b2 | mgmt | 42.879 | 45.879 | 32 | 22 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 47 samples, 0 unreachable, longest interval 1.00201 s.
- host2 · 47 samples, 0 unreachable, longest interval 1.00315 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.128 | 3.873 | 79 | 156 |
| host1 | eth2 | -0.128 | 3.873 | 4 | 4 |
| host2 | eth1 | -0.125 | 3.877 | 155 | 80 |
| host2 | eth2 | -0.125 | 3.877 | 3 | 4 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.873 | 7.875 | 82 | 159 |
| host1 | eth2 | 3.873 | 7.875 | 4 | 3 |
| host2 | eth1 | 3.877 | 7.881 | 160 | 82 |
| host2 | eth2 | 3.877 | 7.881 | 4 | 3 |

**Reboot switch-a1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.875 | 42.883 | 636 | 791 |
| host1 | eth2 | 7.875 | 42.883 | 33 | 349 |
| host2 | eth1 | 7.881 | 42.885 | 991 | 411 |
| host2 | eth2 | 7.881 | 42.885 | 342 | 183 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 42.883 | 45.883 | 60 | 122 |
| host1 | eth2 | 42.883 | 45.883 | 3 | 3 |
| host2 | eth1 | 42.885 | 45.885 | 119 | 66 |
| host2 | eth2 | 42.885 | 45.885 | 3 | 3 |

## Flood check

**pass**
- host2:bond0 → 10.110.0.255 · 459 frames at one every 100 ms, 0 returned to the sender, 42 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 460 frames at one every 100 ms, 0 returned to the sender, 43 reached the witness host1:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.771983 to 48.3173 s, switch-a2 -0.73544 to 48.3495 s, switch-b1 -0.698173 to 48.3958 s, switch-b2 -0.663463 to 48.422 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.638 | test | reboot-a-primary started in lab two-pair-rstp-strict-min-links-1 |
| -0.808 | state | lab state before the test, try 1: pass |
| -0.772 | switch-a1 log | script,info networka reboot-a-primary start |
| -0.735 | switch-a2 log | script,info networka reboot-a-primary start |
| -0.698 | switch-b1 log | script,info networka reboot-a-primary start |
| -0.663 | switch-b2 log | script,info networka reboot-a-primary start |
| -0.657 | switch log | marker 'networka reboot-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.305 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.305 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.305 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| -0.305 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.305 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| -0.143 | state | check before the steps: pass |
| -0.143 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.143 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.143 | state | All four switches run RSTP. pass |
| -0.143 | state | Pair A is the RSTP root bridge with switch-a1's bridge ID, and pair B reaches it through the inter-pair bond. pass |
| -0.143 | state | Every bridge port of the four switches forwards, and the host ports are edge ports. pass |
| -0.143 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.143 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.143 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.143 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.130 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.130 | state | watching host bonds on host1, host2 |
| -0.129 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.129 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.128 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.128 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.128 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:bc:8f:03 |
| -0.128 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:bc:8f:03 |
| -0.125 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:97:58:03 |
| -0.125 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:97:58:03 |
| -0.111 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.060 | capture | started at host2:eth1 |
| -0.060 | capture | started at host2:eth2 |
| -0.060 | capture | started at switch-a1:eth1 |
| -0.060 | capture | started at switch-a2:eth1 |
| -0.060 | capture | started at switch-b1:eth1 |
| -0.060 | capture | started at switch-b2:eth1 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.003 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.000 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 1.698 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.698 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.698 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 1.698 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.698 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 3.698 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.698 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.698 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 3.698 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.698 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 4.376 | quiet window | clean |
| 4.377 | step | Baseline |
| 5.691 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.692 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.692 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 5.692 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.692 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 7.698 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.698 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.698 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 7.698 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.698 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 8.377 | step | Reboot switch-a1 |
| 8.481 | reboot | dispatching the reboot to switch-a1 |
| 8.516 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.516 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 8.516 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.516 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 8.516 | switch-a2 log | bridge,warning "bridge" peer rebooted |
| 8.516 | switch-a2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.516 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.518 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 8.518 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.524 | reboot | switch-a1 command returned: accepted |
| 8.724 | host1-to-host2 | 29 pings lost at one ping every 100 ms, traffic stopped for 2.915 to 3.119 s, request absent at destination |
| 8.734 | host2-to-host1 | 29 pings lost at one ping every 100 ms, traffic stopped for 2.912 to 3.12 s, reply absent at source, request absent at destination |
| 8.872 | switch-a1 MLAG | unreachable: Device did not acknowledge the command |
| 8.872 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 10.471 | switch-a2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.471 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.471 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 10.472 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.472 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 10.881 | host2 eth1 | eligible yes → no; between 9.880 and 10.936 s |
| 11.714 | switch-b1 log | interface,info inter-pair link down |
| 11.718 | switch-b1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 11.718 | switch-b1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 11.768 | switch-b2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.769 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.769 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 12.478 | switch-a2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.478 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.479 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 12.479 | switch-b1 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.479 | switch-b1 log | bridge,stp,debug ether2:0  rcv info SuperiorDesignated |
| 12.479 | switch-b1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 12.479 | switch-b1 log | bridge,stp ether2:0  becomes Root |
| 12.479 | switch-b1 log | bridge,stp,debug ether2:0  role transition ROOT\_AGREED |
| 14.478 | switch-a2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.478 | switch-b1 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.478 | switch-b1 log | bridge,stp,debug ether2:0  rcv info SuperiorDesignated |
| 14.478 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.479 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 14.880 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 14.882 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:97:58:03 → 00:00:00:00:00:00; between 13.881 and 14.947 s |
| 16.477 | switch-a2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.477 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.478 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 16.478 | switch-b1 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.478 | switch-b1 log | bridge,stp,debug ether2:0  rcv info SuperiorDesignated |
| 16.882 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:97:58:03; between 15.882 and 16.947 s |
| 18.470 | switch-a2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.471 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.471 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 18.471 | switch-b1 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.471 | switch-b1 log | bridge,stp,debug ether2:0  rcv info SuperiorDesignated |
| 19.084 | switch-b1 log | interface,info inter-pair link up |
| 19.087 | switch-b1 log | bridge,stp inter-pair:0  becomes Designated |
| 19.087 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_PROPOSE |
| 19.087 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_SYNCED |
| 19.087 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.118 | host1-to-host2 | 50 pings lost at one ping every 100 ms, traffic stopped for 5.096 to 5.304 s, request absent at destination |
| 19.126 | host2-to-host1 | 50 pings lost at one ping every 100 ms, traffic stopped for 5.096 to 5.304 s, request absent at destination |
| 20.200 | recovery | full lab state after reboot of switch-a1: fail |
| 20.281 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.477 | switch-a2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.478 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.478 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 20.478 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.478 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 20.478 | switch-b1 log | bridge,stp inter-pair:0  becomes Alternate |
| 20.478 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition ALTERNATE\_AGREED |
| 20.478 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x44 { AGREE ALT/BACK } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.426 | switch-a1 log | bridge,warning "bridge" peer link down |
| 22.480 | switch-a2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.480 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.480 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 22.480 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.480 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 22.480 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition ALTERNATE\_PORT |
| 23.519 | switch-a1 log | bridge,stp ether2:0  learning |
| 23.519 | switch-a2 log | bridge,stp ether2:0  learning |
| 23.519 | switch-a1 log | bridge,stp ether2:0  forwarding |
| 23.519 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.520 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 23.520 | switch-b2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.520 | switch-b2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.521 | switch-a2 log | bridge,stp ether2:0  forwarding |
| 23.522 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.522 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 23.522 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition ALTERNATE\_PORT |
| 23.522 | switch-a2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.522 | switch-a2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.522 | switch-a2 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 23.522 | switch-a2 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.522 | switch-a2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.525 | switch-a1 log | interface,info inter-pair link up |
| 23.529 | switch-a1 log | interface,info host2 link down |
| 23.529 | switch-a1 log | interface,info host2 link up |
| 23.532 | switch-a1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.532 | switch-a1 log | bridge,stp inter-pair:0  becomes Designated |
| 23.533 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.533 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 23.533 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition ROOT\_AGREED |
| 23.533 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.533 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 23.533 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition ALTERNATE\_PORT |
| 23.533 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition ALTERNATE\_AGREED |
| 23.533 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x44 { AGREE ALT/BACK } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.533 | switch-a1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.533 | switch-a1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_PROPOSE |
| 23.533 | switch-a1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_SYNCED |
| 23.533 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.535 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x44 { AGREE ALT/BACK } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.535 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 23.535 | switch-a1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_LEARN |
| 23.535 | switch-a1 log | bridge,stp inter-pair:0  learning |
| 23.536 | switch-a1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_FORWARD |
| 23.536 | switch-a1 log | bridge,stp inter-pair:0  forwarding |
| 23.536 | switch-a1 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 23.536 | switch-a1 log | bridge,stp,debug ether2:0  fdb flush |
| 23.536 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.537 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.537 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 23.537 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.537 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 23.537 | switch-b2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.537 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition ALTERNATE\_PORT |
| 23.540 | switch-a1 log | bridge,stp host2:0  becomes Designated |
| 23.540 | switch-a1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.540 | switch-a1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 23.541 | switch-a1 log | bridge,stp host2:0  learning |
| 23.541 | switch-a1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 23.541 | switch-a1 log | bridge,stp host2:0  forwarding |
| 23.541 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x44 { AGREE ALT/BACK } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.541 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 23.541 | switch-a2 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.873 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.883 | host2 eth1 | eligible no → yes; between 22.882 and 23.948 s |
| 24.152 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.281 | switch-b1 log | bridge,stp inter-pair:0  becomes Root |
| 24.281 | switch-b1 log | bridge,stp ether2:0  becomes Designated |
| 24.281 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition REROOT |
| 24.281 | switch-b1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_RETIRED |
| 24.281 | switch-b1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 24.281 | switch-b1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 24.281 | switch-b1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| 24.281 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition ROOT\_LEARN |
| 24.281 | switch-b1 log | bridge,stp inter-pair:0  learning |
| 24.281 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition ROOT\_FORWARD |
| 24.281 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.281 | switch-b1 log | bridge,stp inter-pair:0  forwarding |
| 24.281 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition REROOTED |
| 24.281 | switch-b1 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 24.281 | switch-b1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 24.281 | switch-b1 log | bridge,stp,debug ether2:0  fdb flush |
| 24.281 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.281 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 24.281 | switch-b2 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 24.281 | switch-b2 log | bridge,stp,debug inter-pair:0  fdb flush |
| 24.281 | switch-a1 log | bridge,stp,debug ether2:0  fdb flush |
| 24.282 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.282 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 24.282 | switch-a2 log | bridge,stp,debug ether2:0  fdb flush |
| 25.377 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.377 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.377 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 25.377 | switch-b1 log | bridge,stp,debug ether2:0  fdb flush |
| 25.377 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.377 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 25.377 | switch-b2 log | bridge,stp,debug ether2:0  fdb flush |
| 25.808 | switch-b2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.284 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.284 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.284 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 26.284 | switch-a1 log | bridge,stp,debug ether2:0  fdb flush |
| 26.284 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.284 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 26.284 | switch-a2 log | bridge,stp,debug ether2:0  fdb flush |
| 26.375 | switch-a1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.375 | switch-a1 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 26.485 | switch-a2 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 26.485 | switch-a2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.804 | switch-b2 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 27.281 | switch-b1 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 27.281 | switch-b1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 27.376 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.377 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.377 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 27.377 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.377 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 27.655 | recovery | full lab state after reboot of switch-a1: pass |
| 29.376 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.376 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.376 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 29.376 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.376 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 31.376 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.377 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.377 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 31.377 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.377 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 33.377 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.377 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.377 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 33.377 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.377 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 35.376 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.377 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.377 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 35.377 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.377 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 37.377 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.377 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.377 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 37.377 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.377 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 39.377 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.377 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.377 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 39.378 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.378 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 41.377 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.377 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.377 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 41.378 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.378 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 43.377 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.377 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.377 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 43.378 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.378 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 43.655 | step | Reboot recovery |
| 45.377 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.379 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.379 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 45.379 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.379 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 46.656 | state | MLAG-state sampling stopped |
| 46.656 | state | host-bond sampling stopped |
| 46.656 | steps | last step ended |
| 47.380 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.380 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.380 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 47.380 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.380 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 47.766 | state | check after the steps: pass |
| 47.766 | state | All four switches run RouterOS 7.26rc4. pass |
| 47.766 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 47.766 | state | All four switches run RSTP. pass |
| 47.766 | state | Pair A is the RSTP root bridge with switch-a1's bridge ID, and pair B reaches it through the inter-pair bond. pass |
| 47.766 | state | Every bridge port of the four switches forwards, and the host ports are edge ports. pass |
| 47.766 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 47.766 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 47.766 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 47.766 | state | Both cables of every host are eligible in its LACP bond. pass |
| 47.766 | streams | measurement ended; captures wait for final replies |
| 48.278 | stopped | captures and streams stopped |
| 48.317 | switch-a1 log | script,info networka reboot-a-primary end |
| 48.349 | switch-a2 log | script,info networka reboot-a-primary end |
| 48.396 | switch-b1 log | script,info networka reboot-a-primary end |
| 48.422 | switch-b2 log | script,info networka reboot-a-primary end |
| 48.424 | switch log | marker 'networka reboot-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
