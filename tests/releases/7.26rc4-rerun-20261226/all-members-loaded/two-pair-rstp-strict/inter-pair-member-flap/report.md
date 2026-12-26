# PASS — inter-pair-member-flap

Take the inter-pair bond member between switch-a1 and switch-b1 down and back. Measure the two host streams that cross this member and the one that crosses the other, and sample the host entries of both hosts on all four switches.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Inter-pair member down | host1:bond0 → host2:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208008 s | pass |
| Inter-pair member down | host2:bond0 → host1:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.20898 s | pass |
| Inter-pair member down | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair member back | host1:bond0 → host2:bond0 | 3 s | 21 at one ping every 100 ms | 1.76802 to 1.97601 s | pass |
| Inter-pair member back | host2:bond0 → host1:bond0 | 3 s | 21 at one ping every 100 ms | 1.76813 to 1.97913 s | pass |
| Inter-pair member back | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap recovery | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-secondaries → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-secondaries → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 136 frames (68 from 52:54:00:81:78:01, 68 from 52:54:00:ad:fe:01), most in 10 s: 66, from 6.64478 s (Inter-pair member down), most in 1 s: 18 · pass.
- switch-a2:eth1 · 136 frames (68 from 52:54:00:81:78:01, 68 from 52:54:00:ad:fe:01), most in 10 s: 66, from 6.64479 s (Inter-pair member down), most in 1 s: 18 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 152 frames (76 from 52:54:00:a7:a3:01, 76 from 52:54:00:c3:95:01), most in 10 s: 74, from 4.13418 s (Inter-pair member down), most in 1 s: 26 · pass.
- switch-b2:eth1 · 152 frames (76 from 52:54:00:a7:a3:01, 76 from 52:54:00:c3:95:01), most in 10 s: 74, from 4.13419 s (Inter-pair member down), most in 1 s: 26 · pass.

## Bridge host entries

**pass**
- switch-a1 · 53 samples across 3 steps, longest interval 0.350101 s.
- switch-a2 · 53 samples across 3 steps, longest interval 0.350107 s.
- switch-b1 · 53 samples across 3 steps, longest interval 0.350556 s.
- switch-b2 · 53 samples across 3 steps, longest interval 0.353094 s.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.735377 to 24.7054 s, switch-a2 -0.706991 to 24.7406 s, switch-b1 -0.680288 to 24.7829 s, switch-b2 -0.644173 to 24.8213 s | must\_not heartbeat timeout | pass | not logged |
| Inter-pair member down | switch-a1 3.99093 to 12.0329 s | must ether3 link down | pass | 2026-12-26T12:43:32.041779+00:00 switch-a1 interface,info ether3 link down |
| Inter-pair member down | switch-b1 3.99093 to 12.0329 s | must ether3 link down | pass | 2026-12-26T12:43:32.147379+00:00 switch-b1 interface,info ether3 link down |
| Inter-pair member back | switch-a1 12.0329 to 20.0632 s | must ether3 link up | pass | 2026-12-26T12:43:40.046235+00:00 switch-a1 interface,info ether3 link up (speed 10G, full duplex) |
| Inter-pair member back | switch-b1 12.0329 to 20.0632 s | must ether3 link up | pass | 2026-12-26T12:43:40.151047+00:00 switch-b1 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.609 | test | inter-pair-member-flap started in lab two-pair-rstp-strict |
| -0.774 | state | lab state before the test, try 1: pass |
| -0.735 | switch-a1 log | script,info networka inter-pair-member-flap start |
| -0.707 | switch-a2 log | script,info networka inter-pair-member-flap start |
| -0.680 | switch-b1 log | script,info networka inter-pair-member-flap start |
| -0.644 | switch-b2 log | script,info networka inter-pair-member-flap start |
| -0.641 | switch log | marker 'networka inter-pair-member-flap start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.126 | state | check before the steps: pass |
| -0.126 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.126 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.126 | state | All four switches run RSTP. pass |
| -0.126 | state | Pair A is the RSTP root bridge with switch-a1's bridge ID, and pair B reaches it through the inter-pair bond. pass |
| -0.126 | state | Every bridge port of the four switches forwards, and the host ports are edge ports. pass |
| -0.126 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.126 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.126 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.126 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.113 | capture | started at host1:via-secondaries |
| -0.063 | capture | started at host1:bond0 |
| -0.063 | capture | started at host2:bond0 |
| -0.063 | capture | started at switch-a1:eth1 |
| -0.063 | capture | started at switch-a1:eth2 |
| -0.062 | capture | started at switch-a2:eth1 |
| -0.062 | capture | started at switch-b1:eth1 |
| -0.062 | capture | started at switch-b1:eth2 |
| -0.062 | capture | started at switch-b2:eth1 |
| -0.009 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.005 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 1.109 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.110 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.110 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 1.110 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.110 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 3.113 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.113 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.113 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 3.113 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.113 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 3.989 | quiet window | clean |
| 3.989 | state | watching bridge host entries on switch-a1, switch-a2, switch-b1, switch-b2 |
| 3.991 | step | Inter-pair member down |
| 4.033 | cable | switch-a1:eth2 set down |
| 4.033 | cable | switch-a1:eth2 down at both ends |
| 4.044 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination |
| 4.052 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 4.132 | switch-b1 log | interface,info inter-pair link down |
| 4.134 | switch-b1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 4.134 | switch-b1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 4.135 | switch-a1 log | interface,info inter-pair link down |
| 4.157 | switch-a1 log | interface,info ether3 link down |
| 4.263 | switch-b1 log | interface,info ether3 link down |
| 4.398 | switch-b2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.399 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.399 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 4.399 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.399 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 4.399 | switch-a1 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 40000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.399 | switch-a1 log | bridge,stp,debug ether2:0  rcv info InferiorRootAlternate |
| 4.399 | switch-b1 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.399 | switch-b1 log | bridge,stp,debug ether2:0  rcv info SuperiorDesignated |
| 4.399 | switch-b1 log | bridge,stp ether2:0  becomes Root |
| 4.399 | switch-b1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 4.399 | switch-b1 log | bridge,stp,debug ether2:0  role transition ROOT\_AGREED |
| 4.399 | switch-a2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.656 | switch-a2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.656 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.656 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 5.656 | switch-b1 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.656 | switch-b1 log | bridge,stp,debug ether2:0  rcv info SuperiorDesignated |
| 7.656 | switch-a2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.657 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.657 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 7.657 | switch-b1 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.657 | switch-b1 log | bridge,stp,debug ether2:0  rcv info SuperiorDesignated |
| 9.656 | switch-a2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.657 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.657 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 9.657 | switch-b1 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.657 | switch-b1 log | bridge,stp,debug ether2:0  rcv info SuperiorDesignated |
| 11.657 | switch-a2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.658 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.658 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 11.658 | switch-b1 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.658 | switch-b1 log | bridge,stp,debug ether2:0  rcv info SuperiorDesignated |
| 12.033 | step | Inter-pair member back |
| 12.063 | cable | switch-a1:eth2 set up |
| 12.063 | cable | switch-a1:eth2 up at both ends |
| 12.162 | switch-a1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 12.162 | switch-b1 log | interface,info inter-pair link up |
| 12.165 | switch-a1 log | interface,info inter-pair link up |
| 12.166 | switch-b1 log | bridge,stp inter-pair:0  becomes Designated |
| 12.166 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_PROPOSE |
| 12.166 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_SYNCED |
| 12.166 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.168 | switch-a1 log | bridge,stp inter-pair:0  becomes Designated |
| 12.168 | switch-a1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_PROPOSE |
| 12.168 | switch-a1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_SYNCED |
| 12.168 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.168 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.168 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 12.168 | switch-a2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 12.168 | switch-a2 log | bridge,stp,debug ether2:0  fdb flush |
| 12.252 | host2-to-host1 | 18 pings lost at one ping every 100 ms, traffic stopped for 1.768 to 1.979 s, request absent at destination |
| 12.260 | host1-to-host2 | 18 pings lost at one ping every 100 ms, traffic stopped for 1.768 to 1.976 s, request absent at destination |
| 12.267 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 14.100 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.101 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.101 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorDesignated |
| 14.101 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.101 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorDesignated |
| 14.111 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.112 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.112 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 14.112 | switch-b1 log | bridge,stp ether2:0  becomes Designated |
| 14.112 | switch-b1 log | bridge,stp inter-pair:0  becomes Root |
| 14.112 | switch-b1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 14.112 | switch-b1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 14.112 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition ROOT\_PROPOSED |
| 14.112 | switch-b1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 14.112 | switch-b1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 14.112 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition ROOT\_AGREED |
| 14.112 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition REROOT |
| 14.112 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition ROOT\_LEARN |
| 14.112 | switch-b1 log | bridge,stp inter-pair:0  learning |
| 14.112 | switch-b1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_RETIRED |
| 14.112 | switch-b1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| 14.112 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition ROOT\_FORWARD |
| 14.112 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 2000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.112 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.112 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 14.112 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition ROOT\_AGREED |
| 14.112 | switch-b2 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 14.112 | switch-b2 log | bridge,stp,debug inter-pair:0  fdb flush |
| 14.112 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 14.112 | switch-a1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_LEARN |
| 14.113 | switch-a1 log | bridge,stp inter-pair:0  learning |
| 14.113 | switch-a1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_FORWARD |
| 14.114 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 2000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.114 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 14.114 | switch-a2 log | bridge,stp,debug ether2:0  fdb flush |
| 14.114 | switch-a2 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 14.114 | switch-a2 log | bridge,stp,debug inter-pair:0  fdb flush |
| 14.114 | switch-b1 log | bridge,stp inter-pair:0  forwarding |
| 14.114 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition REROOTED |
| 14.114 | switch-b1 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 14.114 | switch-b1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 14.114 | switch-b1 log | bridge,stp,debug ether2:0  fdb flush |
| 14.114 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 2000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.115 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.115 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 14.115 | switch-b1 log | bridge,stp,debug ether2:0  fdb flush |
| 14.115 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.115 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 14.115 | switch-b2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 14.115 | switch-b2 log | bridge,stp,debug ether2:0  fdb flush |
| 14.116 | switch-a1 log | bridge,stp inter-pair:0  forwarding |
| 14.116 | switch-a1 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 14.116 | switch-a1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 14.116 | switch-a1 log | bridge,stp,debug ether2:0  fdb flush |
| 14.116 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.116 | switch-b1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 14.540 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination |
| 14.548 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination |
| 14.658 | switch-a2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 16.101 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 2000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.101 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 2000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.101 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 16.101 | switch-a1 log | bridge,stp,debug ether2:0  fdb flush |
| 16.102 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 2000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.102 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 16.102 | switch-a2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 16.102 | switch-a2 log | bridge,stp,debug ether2:0  fdb flush |
| 16.102 | switch-a1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 16.109 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.110 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.110 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 16.110 | switch-b1 log | bridge,stp,debug ether2:0  fdb flush |
| 16.110 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.110 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 16.110 | switch-b2 log | bridge,stp,debug ether2:0  fdb flush |
| 16.394 | switch-b2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 16.394 | switch-b2 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 16.659 | switch-a2 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 17.100 | switch-b1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 17.100 | switch-b1 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 17.108 | switch-a1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 17.108 | switch-a1 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 18.108 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.109 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.109 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 18.109 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.109 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 18.659 | switch-a2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 20.063 | step | Flap recovery |
| 20.109 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.109 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.109 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 20.109 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.109 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 22.109 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.110 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.110 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 22.110 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.110 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 23.064 | state | bridge host-entry sampling stopped |
| 23.064 | steps | last step ended |
| 24.115 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.115 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.115 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 24.116 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.116 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 24.170 | state | check after the steps: pass |
| 24.170 | state | All four switches run RouterOS 7.26rc4. pass |
| 24.170 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 24.170 | state | All four switches run RSTP. pass |
| 24.170 | state | Pair A is the RSTP root bridge with switch-a1's bridge ID, and pair B reaches it through the inter-pair bond. pass |
| 24.170 | state | Every bridge port of the four switches forwards, and the host ports are edge ports. pass |
| 24.170 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 24.170 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 24.170 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 24.170 | state | Both cables of every host are eligible in its LACP bond. pass |
| 24.170 | streams | measurement ended; captures wait for final replies |
| 24.685 | stopped | captures and streams stopped |
| 24.705 | switch-a1 log | script,info networka inter-pair-member-flap end |
| 24.741 | switch-a2 log | script,info networka inter-pair-member-flap end |
| 24.783 | switch-b1 log | script,info networka inter-pair-member-flap end |
| 24.821 | switch-b2 log | script,info networka inter-pair-member-flap end |
| 24.826 | switch log | marker 'networka inter-pair-member-flap end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
