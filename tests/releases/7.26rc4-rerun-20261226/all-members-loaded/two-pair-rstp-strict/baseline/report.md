# PASS — baseline

Check forwarding in both directions between the hosts across both MLAG pairs. Two host streams cross the MLAG primaries and one the MLAG secondaries.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Steady traffic | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Steady traffic state** · pass
- Every host bond member on the switches is synchronized, collecting and distributing. · pass
- The inter-pair bond and the host bond are forwarding bridge ports on all four switches. · pass

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-secondaries → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-secondaries → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Path check · Steady traffic

**pass**
- host1-to-host2 requests at host1:eth1 · 40 of 40 delivered pings.
- host1-to-host2 requests at switch-a1:eth2 · 40 of 40 delivered pings.
- host1-to-host2 requests at host2:eth1 · 40 of 40 delivered pings.
- host1-to-host2 replies at host1:eth1 · 40 of 40 delivered pings.
- host1-to-host2 replies at switch-a1:eth2 · 40 of 40 delivered pings.
- host1-to-host2 replies at host2:eth1 · 40 of 40 delivered pings.
- host2-to-host1 requests at host1:eth1 · 40 of 40 delivered pings.
- host2-to-host1 requests at switch-a1:eth2 · 40 of 40 delivered pings.
- host2-to-host1 requests at host2:eth1 · 40 of 40 delivered pings.
- host2-to-host1 replies at host1:eth1 · 40 of 40 delivered pings.
- host2-to-host1 replies at switch-a1:eth2 · 40 of 40 delivered pings.
- host2-to-host1 replies at host2:eth1 · 40 of 40 delivered pings.
- host1-via-secondaries-to-host2 requests at host1:eth2 · 40 of 40 delivered pings.
- host1-via-secondaries-to-host2 requests at switch-a2:eth2 · 40 of 40 delivered pings.
- host1-via-secondaries-to-host2 requests at host2:eth2 · 40 of 40 delivered pings.
- host1-via-secondaries-to-host2 replies at host1:eth2 · 40 of 40 delivered pings.
- host1-via-secondaries-to-host2 replies at switch-a2:eth2 · 40 of 40 delivered pings.
- host1-via-secondaries-to-host2 replies at host2:eth2 · 40 of 40 delivered pings.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 48 frames (24 from 52:54:00:81:78:01, 24 from 52:54:00:ad:fe:01), most in 10 s: 48, from 0.589531 s (quiet window), most in 1 s: 8 · pass.
- switch-a2:eth1 · 48 frames (24 from 52:54:00:81:78:01, 24 from 52:54:00:ad:fe:01), most in 10 s: 48, from 0.589541 s (quiet window), most in 1 s: 8 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 50 frames (25 from 52:54:00:a7:a3:01, 25 from 52:54:00:c3:95:01), most in 10 s: 50, from 0.0293 s (quiet window), most in 1 s: 8 · pass.
- switch-b2:eth1 · 50 frames (25 from 52:54:00:a7:a3:01, 25 from 52:54:00:c3:95:01), most in 10 s: 50, from 0.029312 s (quiet window), most in 1 s: 8 · pass.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.794 | test | baseline started in lab two-pair-rstp-strict |
| -0.810 | state | lab state before the test, try 1: pass |
| -0.784 | switch-a1 log | script,info networka baseline start |
| -0.749 | switch-a2 log | script,info networka baseline start |
| -0.714 | switch-b1 log | script,info networka baseline start |
| -0.687 | switch-b2 log | script,info networka baseline start |
| -0.685 | switch log | marker 'networka baseline start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.176 | state | check before the steps: pass |
| -0.176 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.176 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.176 | state | All four switches run RSTP. pass |
| -0.176 | state | Pair A is the RSTP root bridge with switch-a1's bridge ID, and pair B reaches it through the inter-pair bond. pass |
| -0.176 | state | Every bridge port of the four switches forwards, and the host ports are edge ports. pass |
| -0.176 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.176 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.176 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.176 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.063 | capture | started at host1:bond0 |
| -0.063 | capture | started at host1:eth1 |
| -0.063 | capture | started at host1:eth2 |
| -0.063 | capture | started at host1:via-secondaries |
| -0.063 | capture | started at host2:bond0 |
| -0.063 | capture | started at host2:eth1 |
| -0.063 | capture | started at host2:eth2 |
| -0.063 | capture | started at switch-a1:eth1 |
| -0.063 | capture | started at switch-a1:eth2 |
| -0.063 | capture | started at switch-a2:eth1 |
| -0.063 | capture | started at switch-a2:eth2 |
| -0.063 | capture | started at switch-b1:eth1 |
| -0.063 | capture | started at switch-b2:eth1 |
| -0.009 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.005 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.029 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.030 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.030 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.030 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 0.030 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 2.033 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.034 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.034 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 2.034 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.034 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 3.976 | quiet window | clean |
| 3.976 | step | Steady traffic |
| 4.037 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.037 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.037 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 4.037 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.037 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 6.040 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.040 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.040 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 6.040 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.040 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 8.042 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.042 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.042 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 8.042 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.042 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 8.201 | state | Steady traffic pass |
| 8.201 | steps | last step ended |
| 9.306 | state | check after the steps: pass |
| 9.306 | state | All four switches run RouterOS 7.26rc4. pass |
| 9.306 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 9.306 | state | All four switches run RSTP. pass |
| 9.306 | state | Pair A is the RSTP root bridge with switch-a1's bridge ID, and pair B reaches it through the inter-pair bond. pass |
| 9.306 | state | Every bridge port of the four switches forwards, and the host ports are edge ports. pass |
| 9.306 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 9.306 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 9.306 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 9.306 | state | Both cables of every host are eligible in its LACP bond. pass |
| 9.306 | streams | measurement ended; captures wait for final replies |
| 9.824 | stopped | captures and streams stopped |
| 9.851 | switch-a1 log | script,info networka baseline end |
| 9.878 | switch-a2 log | script,info networka baseline end |
| 9.905 | switch-b1 log | script,info networka baseline end |
| 9.939 | switch-b2 log | script,info networka baseline end |
| 9.944 | switch log | marker 'networka baseline end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
