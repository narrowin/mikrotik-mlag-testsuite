# FAIL — secondary-reboot

Reboot switch2 in its checked MLAG secondary role and measure both directions between host1 and host2, plus one stream that crosses switch2 and one that crosses switch1 only, with their paths proven first.

- The devices showed a state other than the expected one on try 23, the last before the 120 s start deadline: access-switch bridge\_port: expected {"forwarding": true}, observed {"forwarding": false}.
- The state before the test was not checked.
- The run stopped before the switch log window started, so the log rules are not judged.
- The run stopped: The lab state checks did not pass within the 120 s start deadline
- Frame-rate check peer-link-sync: switch1:eth1: no capture; switch2:eth1: no capture.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Baseline | host2:bond0 → host1:eth1 | 0 s | unmeasured | unmeasured | error |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Reboot switch2 | host1:eth1 → host2:bond0 | 5 s | unmeasured | unmeasured | error |
| Reboot switch2 | host2:bond0 → host1:eth1 | 5 s | unmeasured | unmeasured | error |
| Reboot switch2 | host1:via-switch1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Reboot switch2 | host1:via-switch2 → host2:bond0 | 5 s | unmeasured | unmeasured | error |
| Reboot recovery | host1:eth1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Reboot recovery | host2:bond0 → host1:eth1 | 0 s | unmeasured | unmeasured | error |
| Reboot recovery | host1:via-switch1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Reboot recovery | host1:via-switch2 → host2:bond0 | 0 s | unmeasured | unmeasured | error |

## Frame-rate check · peer-link-sync

**error** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · no capture.
- switch2:eth1 · no capture.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | every | must\_not heartbeat timeout | error | error |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -745.218 | switch2 log | interface,info ether3 link down |
| -745.218 | switch2 log | interface,info ether4 link down |
| -744.493 | switch2 log | bridge,stp ether2:0  learning |
| -744.493 | switch2 log | bridge,stp ether2:0  forwarding |
| -744.493 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| -744.493 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| -744.488 | switch2 log | interface,info access-switch link up |
| -744.483 | switch2 log | interface,info host2 link up |
| -744.475 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| -744.475 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| -744.475 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| -744.475 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -744.472 | switch2 log | bridge,stp host2:0  becomes Designated |
| -744.472 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -744.472 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| -744.472 | switch2 log | bridge,stp host2:0  learning |
| -744.472 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| -744.472 | switch2 log | bridge,stp host2:0  forwarding |
| -744.452 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| -744.452 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| -744.451 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| -744.451 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| -744.451 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| -744.451 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -744.451 | switch1 log | bridge,stp host2:0  becomes Designated |
| -744.451 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -744.451 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| -744.451 | switch1 log | bridge,stp host2:0  learning |
| -744.451 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| -744.451 | switch1 log | bridge,stp host2:0  forwarding |
| -744.408 | switch2 log | ssh,critical SSH host key regenerated: SHA256:6aJrbMKc31bv5HZ3yktUWFVHVi1KnfR/DHOQS7GaT9c= |
| -744.217 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| -744.217 | switch2 log | interface,info ether4 link up (speed 10G, full duplex) |
| -743.572 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -743.572 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -743.572 | switch1 log | bridge,stp access-switch:0  becomes Root |
| -743.572 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -743.572 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -743.572 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -743.572 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOT |
| -743.572 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| -743.572 | switch1 log | bridge,stp access-switch:0  learning |
| -743.572 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_RETIRED |
| -743.572 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -743.572 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| -743.572 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| -743.572 | switch1 log | bridge,stp access-switch:0  forwarding |
| -743.572 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| -743.572 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -743.571 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -743.571 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| -743.571 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| -743.571 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -743.571 | access-switch log | bridge,stp uplink:0  becomes Designated |
| -743.571 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| -743.571 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| -743.571 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -743.571 | access-switch log | bridge,stp ether4:0  becomes Designated |
| -743.571 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| -743.571 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_LEARN |
| -743.571 | access-switch log | bridge,stp ether4:0  learning |
| -743.571 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_FORWARD |
| -743.571 | access-switch log | bridge,stp ether4:0  forwarding |
| -743.569 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -743.569 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -743.569 | switch2 log | bridge,stp access-switch:0  becomes Root |
| -743.569 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -743.569 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -743.569 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -743.569 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOT |
| -743.569 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| -743.569 | switch2 log | bridge,stp access-switch:0  learning |
| -743.569 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_RETIRED |
| -743.569 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -743.569 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| -743.569 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| -743.569 | switch2 log | bridge,stp access-switch:0  forwarding |
| -743.569 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| -743.569 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -743.569 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -743.569 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| -743.569 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| -743.569 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| -743.569 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| -743.569 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -743.569 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| -743.509 | switch1 log | ssh,critical SSH host key regenerated: SHA256:quCADa9VmLr0WtioLFBdF/ZT6pq6DbEZ+LwFc0sLepM= |
| -743.478 | switch2 log | bridge,warning "bridge" peer failed to sync fdb: 02:00:00:21:01:02 vid: 0 - possible vlan misconfiguration |
| -742.605 | access-switch log | ssh,critical SSH host key regenerated: SHA256:1Y/i8kEsYtbQIxqgK5TBTKYcoHUq/zHINwYzKiIdlFI= |
| -742.498 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -742.498 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -742.498 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| -742.408 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| -741.607 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -741.497 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| -741.497 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| -741.407 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| -739.605 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -739.605 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -739.605 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -739.605 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -739.605 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -739.605 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -739.605 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -739.604 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -739.604 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -739.604 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -739.604 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -739.604 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -739.604 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -737.603 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -737.603 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -737.603 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -737.603 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -737.603 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -737.603 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -737.603 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -737.602 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -737.602 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -737.602 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -737.602 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -737.602 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -737.602 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -735.601 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -735.601 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -735.601 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -735.601 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -735.601 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -735.601 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -735.601 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -735.601 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -735.601 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -735.601 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -735.601 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -735.601 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -735.600 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -733.599 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -733.599 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -733.599 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -733.599 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -733.599 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -733.599 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -733.599 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -733.598 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -733.598 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -733.598 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -733.598 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -733.598 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -733.598 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -731.597 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -731.597 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -731.596 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -731.596 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -731.596 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -731.596 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -731.596 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -731.596 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -731.596 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -731.596 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -731.596 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -731.596 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -731.596 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -729.591 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -729.591 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -729.591 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -729.591 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -729.591 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -729.591 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -729.591 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -729.591 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -729.591 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -729.591 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -729.591 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -729.591 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -729.591 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -727.589 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -727.589 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -727.589 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -727.589 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -727.589 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -727.589 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -727.589 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -727.588 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -727.588 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -727.588 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -727.588 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -727.588 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -727.588 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -725.585 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -725.585 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -725.585 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -725.585 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -725.585 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -725.585 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -725.585 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -725.585 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -725.585 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -725.585 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -725.585 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -725.585 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -725.585 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -723.583 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -723.583 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -723.583 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -723.583 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -723.583 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -723.583 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -723.583 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -723.583 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -723.583 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -723.583 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -723.583 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -723.583 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -723.583 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -721.581 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -721.581 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -721.581 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -721.581 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -721.581 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -721.581 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -721.581 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -721.581 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -721.581 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -721.581 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -721.581 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -721.581 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -721.581 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -719.575 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -719.574 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -719.574 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -719.574 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -719.574 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -719.574 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -719.574 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -719.574 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -719.574 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -719.574 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -719.574 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -719.574 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -719.574 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -717.572 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -717.572 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -717.572 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -717.572 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -717.572 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -717.572 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -717.572 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -717.571 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -717.571 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -717.571 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -717.571 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -717.571 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -717.571 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -715.570 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -715.570 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -715.570 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -715.570 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -715.570 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -715.570 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -715.570 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -715.569 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -715.569 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -715.569 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -715.569 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -715.569 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -715.569 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -713.566 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -713.566 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -713.566 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -713.566 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -713.566 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -713.566 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -713.566 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -713.566 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -713.566 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -713.566 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -713.566 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -713.566 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -713.566 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -711.564 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -711.564 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -711.564 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -711.564 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -711.564 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -711.564 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -711.564 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -711.563 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -711.563 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -711.563 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -711.563 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -711.563 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -711.563 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -709.571 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -709.570 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -709.570 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -709.570 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -709.570 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -709.570 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -709.570 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -709.570 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -709.570 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -709.570 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -709.570 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -709.570 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -709.570 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -707.569 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -707.568 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -707.568 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -707.568 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -707.568 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -707.568 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -707.568 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -707.568 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -707.568 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -707.568 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -707.568 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -707.568 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -707.568 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -705.566 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -705.566 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -705.566 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -705.566 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -705.566 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -705.566 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -705.566 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -705.566 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -705.566 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -705.566 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -705.566 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -705.566 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -705.566 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -703.562 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -703.562 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -703.562 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -703.562 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -703.562 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -703.562 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -703.562 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -703.562 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -703.562 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -703.562 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -703.562 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -703.562 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -703.562 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -701.561 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -701.560 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -701.560 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -701.560 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -701.560 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -701.560 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -701.560 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -701.560 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -701.560 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -701.560 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -701.560 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -701.560 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -701.560 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -699.559 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -699.558 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -699.558 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -699.558 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -699.558 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -699.558 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -699.558 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -699.558 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -699.558 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -699.558 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -699.558 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -699.558 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -699.558 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -697.552 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -697.551 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -697.550 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -697.550 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -697.550 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -697.550 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -697.550 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -697.550 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -697.550 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -697.550 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -697.550 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -697.550 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -697.550 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -695.551 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -695.550 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -695.550 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -695.550 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -695.550 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -695.550 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -695.550 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -695.550 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -695.550 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -695.550 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -695.550 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -695.550 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -695.550 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -693.552 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -693.551 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -693.551 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -693.551 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -693.551 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -693.551 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -693.551 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -693.551 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -693.551 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -693.551 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -693.551 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -693.551 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -693.551 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -691.549 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -691.549 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -691.549 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -691.549 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -691.549 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -691.549 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -691.549 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -691.549 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -691.549 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -691.549 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -691.549 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -691.549 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -691.549 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -689.547 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -689.547 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -689.547 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -689.547 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -689.547 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -689.547 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -689.547 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -689.546 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -689.546 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -689.546 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -689.546 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -689.546 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -689.546 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -687.547 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -687.546 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -687.546 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -687.546 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -687.546 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -687.546 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -687.546 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -687.546 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -687.546 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -687.546 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -687.546 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -687.546 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -687.546 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -685.544 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -685.544 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -685.544 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -685.544 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -685.544 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -685.544 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -685.544 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -685.544 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -685.544 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -685.544 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -685.544 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -685.544 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -685.544 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -683.542 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -683.542 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -683.542 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -683.542 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -683.542 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -683.542 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -683.542 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -683.542 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -683.542 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -683.542 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -683.542 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -683.542 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -683.542 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -681.547 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -681.547 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -681.547 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -681.547 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -681.547 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -681.547 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -681.547 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -681.546 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -681.546 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -681.546 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -681.546 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -681.546 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -681.546 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -679.544 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -679.544 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -679.544 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -679.544 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -679.544 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -679.544 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -679.544 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -679.544 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -679.544 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -679.544 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -679.544 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -679.544 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -679.544 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -677.552 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -677.551 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -677.551 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -677.551 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -677.551 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -677.551 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -677.551 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -677.551 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -677.551 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -677.551 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -677.551 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -677.551 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -677.551 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -675.549 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -675.549 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -675.549 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -675.549 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -675.549 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -675.549 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -675.549 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -675.549 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -675.549 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -675.549 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -675.549 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -675.549 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -675.549 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -673.547 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -673.547 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -673.547 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -673.547 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -673.547 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -673.547 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -673.547 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -673.547 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -673.547 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -673.547 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -673.547 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -673.547 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -673.547 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -671.544 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -671.544 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -671.544 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -671.544 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -671.544 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -671.544 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -671.544 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -671.544 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -671.544 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -671.544 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -671.544 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -671.544 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -671.544 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -669.542 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -669.542 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -669.542 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -669.542 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -669.542 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -669.542 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -669.542 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -669.541 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -669.541 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -669.541 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -669.541 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -669.541 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -669.541 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -667.540 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -667.539 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -667.539 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -667.539 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -667.539 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -667.539 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -667.539 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -667.539 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -667.539 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -667.539 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -667.539 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -667.539 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -667.539 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -665.539 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -665.539 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -665.539 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -665.539 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -665.539 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -665.539 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -665.539 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -665.538 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -665.538 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -665.538 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -665.538 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -665.538 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -665.538 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -663.537 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -663.536 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -663.536 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -663.536 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -663.536 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -663.536 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -663.536 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -663.536 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -663.536 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -663.536 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -663.536 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -663.536 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -663.536 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -661.533 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -661.533 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -661.533 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -661.533 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -661.533 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -661.533 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -661.533 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -661.532 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -661.532 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -661.532 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -661.532 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -661.532 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -661.532 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -659.531 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -659.531 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -659.531 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -659.531 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -659.531 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -659.531 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -659.531 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -659.530 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -659.530 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -659.530 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -659.530 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -659.530 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -659.530 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -657.529 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -657.528 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -657.528 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -657.528 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -657.528 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -657.528 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -657.528 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -657.528 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -657.528 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -657.528 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -657.528 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -657.528 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -657.528 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -655.523 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -655.523 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -655.523 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -655.523 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -655.523 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -655.523 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -655.523 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -655.522 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -655.522 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -655.522 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -655.522 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -655.522 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -655.522 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -653.521 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -653.521 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -653.521 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -653.521 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -653.521 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -653.521 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -653.521 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -653.520 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -653.520 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -653.520 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -653.520 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -653.520 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -653.520 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -651.519 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -651.519 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -651.519 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -651.519 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -651.519 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -651.519 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -651.519 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -651.518 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -651.518 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -651.518 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -651.518 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -651.518 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -651.518 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -649.515 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -649.515 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -649.515 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -649.515 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -649.515 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -649.515 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -649.515 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -649.515 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -649.515 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -649.515 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -649.515 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -649.515 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -649.515 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -647.513 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -647.513 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -647.513 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -647.513 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -647.513 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -647.513 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -647.513 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -647.513 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -647.513 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -647.513 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -647.513 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -647.513 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -647.513 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -645.504 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -645.504 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -645.504 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -645.504 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -645.504 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -645.504 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -645.504 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -645.503 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -645.503 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -645.503 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -645.503 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -645.503 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -645.503 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -643.502 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -643.502 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -643.502 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -643.502 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -643.502 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -643.502 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -643.502 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -643.501 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -643.501 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -643.501 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -643.501 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -643.501 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -643.501 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -641.500 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -641.500 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -641.500 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -641.500 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -641.500 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -641.500 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -641.500 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -641.500 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -641.500 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -641.500 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -641.500 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -641.500 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -641.499 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -639.493 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -639.493 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -639.493 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -639.493 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -639.493 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -639.493 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -639.493 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -639.492 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -639.492 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -639.492 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -639.492 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -639.492 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -639.492 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -637.491 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -637.491 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -637.491 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -637.491 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -637.491 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -637.491 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -637.491 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -637.491 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -637.491 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -637.491 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -637.491 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -637.491 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -637.491 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -635.489 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -635.489 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -635.489 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -635.489 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -635.489 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -635.489 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -635.489 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -635.489 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -635.489 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -635.489 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -635.489 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -635.488 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -635.488 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -633.487 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -633.487 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -633.487 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -633.487 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -633.487 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -633.487 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -633.487 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -633.487 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -633.487 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -633.487 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -633.487 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -633.487 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -633.487 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -631.485 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -631.485 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -631.485 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -631.485 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -631.485 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -631.485 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -631.485 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -631.484 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -631.484 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -631.484 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -631.484 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -631.484 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -631.484 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -629.490 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -629.489 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -629.489 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -629.489 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -629.489 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -629.489 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -629.489 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -629.489 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -629.489 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -629.489 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -629.489 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -629.489 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -629.489 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -627.487 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -627.487 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -627.487 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -627.487 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -627.487 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -627.487 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -627.487 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -627.487 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -627.487 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -627.487 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -627.487 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -627.487 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -627.487 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -625.485 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -625.484 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -625.484 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -625.484 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -625.484 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -625.484 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -625.484 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -625.484 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -625.484 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -625.484 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -625.484 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -625.484 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -625.484 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -623.491 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -623.491 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -623.491 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -623.491 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -623.491 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -623.491 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -623.491 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -623.491 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -623.491 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -623.491 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -623.491 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -623.491 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -623.491 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -621.489 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -621.489 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -621.489 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -621.489 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -621.489 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -621.489 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -621.489 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -621.489 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -621.489 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -621.489 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -621.489 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -621.489 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -621.489 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -619.487 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -619.487 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -619.487 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -619.487 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -619.487 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -619.487 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -619.487 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -619.487 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -619.487 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -619.487 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -619.487 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -619.487 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -619.487 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -617.486 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -617.486 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -617.486 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -617.486 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -617.486 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -617.486 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -617.486 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -617.486 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -617.486 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -617.486 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -617.486 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -617.486 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -617.486 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -615.484 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -615.483 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -615.483 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -615.483 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -615.483 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -615.483 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -615.483 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -615.483 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -615.483 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -615.483 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -615.483 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -615.483 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -615.483 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -613.484 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -613.484 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -613.484 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -613.484 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -613.484 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -613.484 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -613.484 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -613.484 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -613.484 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -613.484 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -613.484 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -613.484 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -613.484 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -611.758 | access-switch log | script,info networka access-switch-reboot end |
| -611.723 | switch1 log | script,info networka access-switch-reboot end |
| -611.693 | switch2 log | script,info networka access-switch-reboot end |
| -611.485 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -611.484 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -611.484 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -611.484 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -611.484 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -611.484 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -611.484 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -611.484 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -611.484 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -611.484 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -611.484 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -611.484 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -611.484 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -609.489 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -609.489 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -609.489 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -609.489 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -609.489 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -609.489 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -609.489 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -609.488 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -609.488 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -609.488 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -609.488 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -609.488 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -609.488 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -607.487 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -607.487 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -607.487 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -607.487 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -607.487 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -607.487 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -607.487 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -607.487 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -607.487 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -607.487 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -607.487 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -607.487 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -607.487 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -605.485 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -605.485 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -605.485 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -605.485 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -605.485 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -605.485 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -605.485 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -605.485 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -605.485 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -605.485 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -605.485 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -605.485 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -605.485 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -603.491 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -603.491 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -603.491 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -603.491 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -603.491 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -603.491 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -603.491 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -603.491 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -603.491 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -603.491 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -603.491 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -603.491 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -603.491 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -601.489 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -601.489 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -601.489 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -601.489 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -601.489 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -601.489 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -601.489 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -601.489 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -601.489 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -601.489 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -601.489 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -601.489 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -601.489 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -599.487 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -599.487 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -599.487 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -599.487 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -599.487 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -599.487 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -599.487 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -599.487 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -599.487 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -599.487 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -599.487 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -599.487 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -599.487 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -597.489 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -597.488 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -597.488 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -597.488 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -597.488 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -597.488 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -597.488 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -597.488 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -597.488 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -597.488 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -597.488 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -597.488 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -597.488 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -595.487 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -595.487 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -595.487 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -595.487 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -595.487 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -595.487 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -595.487 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -595.487 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -595.487 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -595.487 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -595.487 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -595.487 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -595.487 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -593.492 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -593.492 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -593.492 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -593.492 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -593.492 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -593.492 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -593.492 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -593.491 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -593.491 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -593.491 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -593.491 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -593.491 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -593.491 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -591.489 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -591.489 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -591.489 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -591.489 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -591.489 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -591.489 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -591.489 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -591.489 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -591.489 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -591.489 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -591.489 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -591.489 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -591.489 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -589.487 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -589.487 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -589.487 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -589.487 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -589.487 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -589.487 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -589.487 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -589.487 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -589.487 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -589.487 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -589.487 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -589.487 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -589.487 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -587.489 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -587.488 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -587.488 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -587.488 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -587.488 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -587.488 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -587.488 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -587.488 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -587.488 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -587.488 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -587.488 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -587.488 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -587.488 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -585.486 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -585.486 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -585.486 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -585.486 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -585.486 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -585.486 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -585.486 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -585.486 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -585.486 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -585.486 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -585.486 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -585.486 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -585.486 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -583.484 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -583.484 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -583.484 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -583.484 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -583.484 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -583.484 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -583.484 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -583.484 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -583.484 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -583.484 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -583.484 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -583.484 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -583.484 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -581.489 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -581.489 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -581.489 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -581.489 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -581.489 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -581.489 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -581.489 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -581.489 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -581.489 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -581.489 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -581.489 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -581.488 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -581.488 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -579.488 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -579.487 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -579.487 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -579.487 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -579.487 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -579.487 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -579.487 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -579.487 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -579.487 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -579.487 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -579.487 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -579.487 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -579.487 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -577.491 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -577.491 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -577.491 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -577.491 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -577.491 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -577.491 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -577.491 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -577.491 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -577.491 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -577.491 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -577.491 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -577.490 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -577.490 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -575.488 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -575.488 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -575.488 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -575.488 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -575.488 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -575.488 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -575.488 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -575.488 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -575.488 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -575.488 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -575.488 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -575.488 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -575.488 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -573.487 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -573.486 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -573.486 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -573.486 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -573.486 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -573.486 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -573.486 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -573.486 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -573.486 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -573.486 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -573.486 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -573.486 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -573.486 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -571.486 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -571.486 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -571.486 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -571.486 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -571.486 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -571.486 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -571.486 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -571.486 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -571.486 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -571.486 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -571.486 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -571.486 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -571.486 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -569.484 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -569.484 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -569.484 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -569.484 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -569.484 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -569.484 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -569.484 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -569.483 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -569.483 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -569.483 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -569.483 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -569.483 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -569.483 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -567.483 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -567.483 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -567.483 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -567.483 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -567.483 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -567.483 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -567.483 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -567.482 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -567.482 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -567.482 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -567.482 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -567.482 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -567.482 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -565.481 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -565.480 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -565.480 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -565.480 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -565.480 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -565.480 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -565.480 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -565.480 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -565.480 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -565.480 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -565.480 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -565.480 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -565.480 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -563.479 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -563.478 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -563.478 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -563.478 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -563.478 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -563.478 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -563.478 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -563.478 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -563.478 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -563.478 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -563.478 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -563.478 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -563.478 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -561.479 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -561.478 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -561.478 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -561.478 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -561.478 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -561.478 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -561.478 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -561.478 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -561.478 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -561.478 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -561.478 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -561.478 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -561.478 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -559.478 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -559.478 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -559.478 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -559.478 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -559.478 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -559.478 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -559.478 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -559.477 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -559.477 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -559.477 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -559.477 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -559.477 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -559.477 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -557.476 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -557.475 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -557.475 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -557.475 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -557.475 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -557.475 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -557.475 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -557.475 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -557.475 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -557.475 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -557.475 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -557.475 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -557.475 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -555.475 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -555.474 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -555.474 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -555.474 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -555.474 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -555.474 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -555.474 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -555.474 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -555.474 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -555.474 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -555.474 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -555.474 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -555.474 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -553.473 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -553.473 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -553.473 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -553.473 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -553.473 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -553.473 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -553.473 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -553.473 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -553.473 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -553.473 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -553.473 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -553.472 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -553.472 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -551.471 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -551.471 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -551.471 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -551.471 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -551.471 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -551.471 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -551.471 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -551.470 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -551.470 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -551.470 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -551.470 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -551.470 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -551.470 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -549.465 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -549.465 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -549.465 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -549.465 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -549.465 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -549.465 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -549.465 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -549.465 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -549.465 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -549.465 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -549.465 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -549.465 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -549.465 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -547.463 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -547.463 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -547.463 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -547.463 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -547.463 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -547.463 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -547.463 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -547.463 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -547.463 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -547.463 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -547.463 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -547.463 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -547.463 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -545.455 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -545.455 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -545.455 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -545.455 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -545.455 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -545.455 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -545.455 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -545.454 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -545.454 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -545.454 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -545.454 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -545.454 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -545.454 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -543.456 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -543.456 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -543.456 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -543.456 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -543.456 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -543.456 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -543.456 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -543.456 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -543.456 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -543.456 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -543.456 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -543.455 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -543.455 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -541.454 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -541.454 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -541.454 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -541.454 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -541.454 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -541.454 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -541.454 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -541.453 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -541.453 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -541.453 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -541.453 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -541.453 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -541.453 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -539.448 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -539.448 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -539.448 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -539.448 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -539.448 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -539.448 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -539.448 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -539.448 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -539.448 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -539.448 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -539.448 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -539.448 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -539.448 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -537.447 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -537.447 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -537.447 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -537.447 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -537.447 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -537.447 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -537.446 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -537.446 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -537.446 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -537.446 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -537.446 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -537.446 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -537.446 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -535.445 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -535.444 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -535.444 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -535.444 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -535.444 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -535.444 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -535.444 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -535.444 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -535.444 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -535.444 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -535.444 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -535.444 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -535.444 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -533.449 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -533.449 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -533.449 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -533.449 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -533.449 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -533.449 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -533.449 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -533.449 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -533.449 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -533.449 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -533.449 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -533.449 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -533.449 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -531.448 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -531.447 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -531.447 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -531.447 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -531.447 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -531.447 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -531.447 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -531.447 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -531.447 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -531.447 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -531.447 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -531.447 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -531.447 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -529.446 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -529.446 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -529.446 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -529.446 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -529.446 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -529.446 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -529.446 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -529.445 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -529.445 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -529.445 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -529.445 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -529.445 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -529.445 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -527.451 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -527.451 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -527.451 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -527.451 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -527.451 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -527.451 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -527.451 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -527.450 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -527.450 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -527.450 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -527.450 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -527.450 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -527.450 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -525.449 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -525.448 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -525.448 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -525.448 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -525.448 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -525.448 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -525.448 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -525.448 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -525.448 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -525.448 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -525.448 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -525.448 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -525.448 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -523.444 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -523.444 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -523.444 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -523.444 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -523.444 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -523.444 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -523.444 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -523.444 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -523.444 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -523.444 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -523.444 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -523.444 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -523.444 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -521.442 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -521.442 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -521.442 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -521.442 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -521.442 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -521.442 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -521.442 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -521.442 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -521.442 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -521.442 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -521.442 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -521.442 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -521.442 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -519.440 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -519.440 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -519.440 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -519.440 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -519.440 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -519.440 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -519.440 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -519.439 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -519.439 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -519.439 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -519.439 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -519.439 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -519.439 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -517.438 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -517.438 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -517.438 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -517.438 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -517.438 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -517.438 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -517.438 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -517.438 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -517.438 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -517.438 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -517.438 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -517.438 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -517.438 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -515.437 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -515.437 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -515.437 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -515.437 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -515.437 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -515.437 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -515.437 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -515.436 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -515.436 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -515.436 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -515.436 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -515.436 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -515.436 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -513.435 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -513.435 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -513.435 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -513.435 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -513.435 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -513.435 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -513.435 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -513.434 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -513.434 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -513.434 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -513.434 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -513.434 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -513.434 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -511.438 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -511.438 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -511.438 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -511.438 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -511.438 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -511.438 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -511.438 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -511.438 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -511.438 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -511.438 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -511.438 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -511.438 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -511.438 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -509.437 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -509.437 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -509.437 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -509.437 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -509.437 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -509.437 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -509.437 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -509.436 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -509.436 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -509.436 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -509.436 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -509.436 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -509.436 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -507.440 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -507.440 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -507.440 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -507.440 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -507.440 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -507.440 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -507.440 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -507.440 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -507.440 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -507.440 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -507.440 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -507.440 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -507.440 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -505.438 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -505.438 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -505.438 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -505.438 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -505.438 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -505.438 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -505.438 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -505.437 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -505.437 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -505.437 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -505.437 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -505.437 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -505.437 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -503.436 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -503.436 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -503.436 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -503.436 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -503.436 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -503.436 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -503.436 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -503.435 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -503.435 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -503.435 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -503.435 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -503.435 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -503.435 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -501.433 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -501.433 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -501.433 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -501.433 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -501.433 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -501.433 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -501.433 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -501.433 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -501.433 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -501.433 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -501.433 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -501.433 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -501.433 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -499.431 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -499.431 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -499.431 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -499.431 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -499.431 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -499.431 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -499.431 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -499.431 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -499.431 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -499.431 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -499.431 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -499.431 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -499.431 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -497.429 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -497.429 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -497.429 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -497.429 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -497.429 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -497.429 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -497.429 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -497.428 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -497.428 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -497.428 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -497.428 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -497.428 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -497.428 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -495.427 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -495.427 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -495.427 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -495.427 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -495.427 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -495.427 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -495.427 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -495.426 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -495.426 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -495.426 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -495.426 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -495.426 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -495.426 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -493.425 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -493.425 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -493.425 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -493.425 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -493.425 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -493.425 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -493.425 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -493.424 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -493.424 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -493.424 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -493.424 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -493.424 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -493.424 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -491.428 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -491.428 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -491.428 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -491.428 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -491.428 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -491.428 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -491.428 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -491.428 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -491.428 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -491.428 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -491.428 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -491.428 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -491.428 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -489.941 | access-switch log | script,info networka access-uplink-member-loss end |
| -489.918 | switch1 log | script,info networka access-uplink-member-loss end |
| -489.891 | switch2 log | script,info networka access-uplink-member-loss end |
| -489.432 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -489.432 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -489.432 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -489.432 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -489.432 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -489.432 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -489.432 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -489.431 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -489.431 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -489.431 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -489.431 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -489.431 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -489.431 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -487.424 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -487.424 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -487.424 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -487.424 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -487.424 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -487.424 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -487.424 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -487.424 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -487.424 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -487.424 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -487.424 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -487.424 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -487.424 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -485.422 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -485.422 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -485.422 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -485.422 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -485.422 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -485.422 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -485.422 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -485.422 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -485.422 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -485.422 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -485.422 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -485.422 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -485.422 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -483.420 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -483.420 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -483.420 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -483.420 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -483.420 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -483.420 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -483.420 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -483.419 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -483.419 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -483.419 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -483.419 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -483.419 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -483.419 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -481.419 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -481.419 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -481.419 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -481.419 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -481.419 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -481.419 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -481.419 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -481.419 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -481.419 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -481.419 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -481.419 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -481.419 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -481.419 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -479.417 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -479.417 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -479.417 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -479.417 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -479.417 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -479.417 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -479.417 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -479.417 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -479.417 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -479.417 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -479.417 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -479.417 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -479.417 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -477.415 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -477.415 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -477.415 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -477.415 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -477.415 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -477.415 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -477.415 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -477.415 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -477.415 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -477.414 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -477.414 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -477.414 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -477.414 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -475.418 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -475.418 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -475.418 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -475.418 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -475.418 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -475.418 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -475.418 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -475.418 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -475.418 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -475.418 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -475.418 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -475.418 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -475.418 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -473.416 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -473.416 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -473.416 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -473.416 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -473.416 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -473.416 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -473.416 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -473.415 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -473.415 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -473.415 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -473.415 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -473.415 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -473.415 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -471.419 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -471.419 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -471.419 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -471.419 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -471.419 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -471.419 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -471.419 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -471.419 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -471.419 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -471.419 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -471.419 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -471.419 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -471.419 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -469.417 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -469.417 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -469.417 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -469.417 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -469.417 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -469.417 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -469.417 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -469.417 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -469.417 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -469.417 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -469.417 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -469.417 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -469.417 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -467.415 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -467.415 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -467.415 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -467.415 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -467.415 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -467.415 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -467.415 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -467.415 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -467.415 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -467.414 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -467.414 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -467.414 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -467.414 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -465.417 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -465.416 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -465.416 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -465.416 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -465.416 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -465.416 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -465.416 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -465.416 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -465.416 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -465.416 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -465.416 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -465.416 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -465.416 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -463.414 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -463.414 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -463.414 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -463.414 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -463.414 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -463.414 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -463.414 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -463.414 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -463.414 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -463.414 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -463.414 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -463.414 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -463.414 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -461.413 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -461.412 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -461.412 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -461.412 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -461.412 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -461.412 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -461.412 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -461.412 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -461.412 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -461.412 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -461.412 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -461.412 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -461.412 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -459.405 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -459.404 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -459.404 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -459.404 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -459.404 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -459.404 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -459.404 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -459.404 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -459.404 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -459.404 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -459.404 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -459.404 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -459.404 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -457.403 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -457.402 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -457.402 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -457.402 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -457.402 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -457.402 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -457.402 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -457.402 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -457.402 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -457.402 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -457.402 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -457.402 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -457.402 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -455.402 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -455.402 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -455.402 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -455.402 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -455.402 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -455.402 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -455.402 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -455.401 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -455.401 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -455.401 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -455.401 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -455.401 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -455.401 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -453.400 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -453.399 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -453.399 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -453.399 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -453.399 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -453.399 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -453.399 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -453.399 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -453.399 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -453.399 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -453.399 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -453.399 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -453.399 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -451.397 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -451.397 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -451.397 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -451.397 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -451.397 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -451.397 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -451.397 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -451.397 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -451.397 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -451.397 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -451.397 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -451.397 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -451.397 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -449.394 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -449.394 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -449.394 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -449.394 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -449.394 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -449.394 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -449.394 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -449.393 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -449.393 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -449.393 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -449.393 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -449.393 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -449.393 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -447.392 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -447.391 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -447.391 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -447.391 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -447.391 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -447.391 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -447.391 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -447.391 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -447.391 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -447.391 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -447.391 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -447.391 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -447.391 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -445.389 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -445.389 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -445.389 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -445.389 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -445.389 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -445.389 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -445.389 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -445.389 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -445.389 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -445.389 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -445.389 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -445.389 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -445.389 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -443.389 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -443.388 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -443.388 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -443.388 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -443.388 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -443.388 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -443.388 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -443.388 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -443.388 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -443.388 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -443.388 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -443.388 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -443.388 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -441.386 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -441.386 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -441.386 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -441.386 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -441.386 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -441.386 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -441.386 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -441.386 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -441.386 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -441.386 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -441.386 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -441.386 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -441.386 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -439.387 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -439.386 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -439.386 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -439.386 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -439.386 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -439.386 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -439.386 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -439.386 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -439.386 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -439.386 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -439.386 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -439.386 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -439.386 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -437.384 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -437.384 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -437.384 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -437.384 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -437.384 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -437.384 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -437.384 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -437.384 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -437.384 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -437.384 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -437.384 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -437.384 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -437.384 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -435.383 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -435.383 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -435.383 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -435.383 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -435.383 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -435.383 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -435.383 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -435.382 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -435.382 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -435.382 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -435.382 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -435.382 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -435.382 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -433.379 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -433.379 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -433.379 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -433.379 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -433.379 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -433.379 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -433.379 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -433.378 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -433.378 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -433.378 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -433.378 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -433.378 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -433.378 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -431.378 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -431.377 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -431.377 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -431.377 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -431.377 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -431.377 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -431.377 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -431.377 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -431.377 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -431.377 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -431.377 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -431.377 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -431.377 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -429.376 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -429.375 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -429.375 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -429.375 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -429.375 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -429.375 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -429.375 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -429.375 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -429.375 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -429.375 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -429.375 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -429.375 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -429.375 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -427.382 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -427.382 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -427.382 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -427.382 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -427.382 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -427.382 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -427.382 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -427.382 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -427.382 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -427.382 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -427.382 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -427.382 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -427.382 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -425.381 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -425.381 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -425.381 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -425.381 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -425.381 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -425.381 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -425.381 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -425.381 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -425.381 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -425.381 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -425.381 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -425.381 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -425.381 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -423.374 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -423.374 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -423.374 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -423.374 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -423.374 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -423.374 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -423.374 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -423.374 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -423.374 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -423.374 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -423.374 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -423.374 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -423.374 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -421.372 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -421.372 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -421.372 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -421.372 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -421.372 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -421.372 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -421.372 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -421.371 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -421.371 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -421.371 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -421.371 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -421.371 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -421.371 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -419.370 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -419.370 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -419.370 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -419.370 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -419.370 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -419.369 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -419.369 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -419.369 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -419.369 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -419.369 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -419.369 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -419.369 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -419.369 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -417.370 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -417.369 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -417.369 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -417.369 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -417.369 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -417.369 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -417.369 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -417.369 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -417.369 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -417.369 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -417.369 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -417.369 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -417.369 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -415.368 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -415.368 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -415.368 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -415.368 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -415.368 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -415.368 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -415.368 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -415.367 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -415.367 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -415.367 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -415.367 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -415.367 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -415.367 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -413.366 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -413.365 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -413.365 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -413.365 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -413.365 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -413.365 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -413.365 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -413.365 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -413.365 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -413.365 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -413.365 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -413.365 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -413.365 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -411.370 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -411.369 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -411.369 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -411.369 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -411.369 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -411.369 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -411.369 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -411.369 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -411.369 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -411.369 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -411.369 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -411.369 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -411.369 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -409.368 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -409.368 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -409.368 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -409.368 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -409.368 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -409.368 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -409.368 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -409.367 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -409.367 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -409.367 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -409.367 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -409.367 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -409.367 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -407.366 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -407.365 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -407.365 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -407.365 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -407.365 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -407.365 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -407.365 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -407.365 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -407.365 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -407.365 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -407.365 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -407.365 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -407.365 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -405.364 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -405.364 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -405.364 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -405.364 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -405.364 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -405.364 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -405.364 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -405.364 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -405.364 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -405.364 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -405.363 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -405.363 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -405.363 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -403.362 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -403.362 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -403.362 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -403.362 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -403.362 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -403.362 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -403.362 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -403.361 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -403.361 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -403.361 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -403.361 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -403.361 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -403.361 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -401.356 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -401.356 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -401.356 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -401.356 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -401.356 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -401.356 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -401.356 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -401.356 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -401.356 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -401.356 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -401.356 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -401.356 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -401.356 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -399.354 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -399.354 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -399.354 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -399.354 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -399.354 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -399.354 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -399.354 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -399.354 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -399.354 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -399.354 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -399.354 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -399.354 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -399.354 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -397.352 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -397.352 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -397.352 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -397.352 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -397.352 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -397.352 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -397.352 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -397.351 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -397.351 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -397.351 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -397.351 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -397.351 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -397.351 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -395.349 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -395.349 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -395.349 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -395.349 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -395.349 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -395.349 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -395.349 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -395.348 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -395.348 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -395.348 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -395.348 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -395.348 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -395.348 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -393.347 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -393.347 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -393.347 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -393.347 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -393.347 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -393.347 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -393.347 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -393.346 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -393.346 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -393.346 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -393.346 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -393.346 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -393.346 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -391.345 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -391.345 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -391.345 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -391.345 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -391.345 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -391.345 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -391.345 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -391.345 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -391.345 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -391.345 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -391.345 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -391.345 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -391.345 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -389.352 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -389.351 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -389.351 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -389.351 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -389.351 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -389.351 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -389.351 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -389.351 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -389.351 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -389.351 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -389.351 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -389.351 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -389.351 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -387.349 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -387.349 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -387.349 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -387.349 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -387.349 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -387.349 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -387.349 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -387.349 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -387.349 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -387.349 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -387.349 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -387.349 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -387.349 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -385.346 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -385.346 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -385.346 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -385.346 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -385.346 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -385.346 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -385.346 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -385.346 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -385.346 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -385.346 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -385.346 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -385.346 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -385.346 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -383.344 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -383.344 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -383.344 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -383.344 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -383.344 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -383.344 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -383.344 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -383.344 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -383.344 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -383.344 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -383.344 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -383.344 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -383.344 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -381.342 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -381.342 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -381.342 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -381.342 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -381.342 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -381.342 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -381.342 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -381.341 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -381.341 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -381.341 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -381.341 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -381.341 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -381.341 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -379.338 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -379.338 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -379.338 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -379.338 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -379.338 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -379.338 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -379.338 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -379.338 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -379.338 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -379.338 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -379.337 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -379.337 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -379.337 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -377.336 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -377.336 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -377.336 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -377.336 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -377.336 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -377.336 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -377.336 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -377.335 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -377.335 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -377.335 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -377.335 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -377.335 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -377.335 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -375.340 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -375.338 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -375.338 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -375.338 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -375.338 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -375.338 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -375.338 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -375.338 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -375.338 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -375.338 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -375.338 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -375.338 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -375.338 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -373.339 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -373.339 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -373.339 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -373.339 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -373.339 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -373.339 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -373.339 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -373.339 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -373.339 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -373.339 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -373.339 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -373.339 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -373.339 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -371.338 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -371.338 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -371.338 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -371.338 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -371.338 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -371.338 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -371.338 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -371.338 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -371.338 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -371.338 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -371.338 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -371.338 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -371.338 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -369.342 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -369.341 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -369.341 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -369.341 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -369.341 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -369.341 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -369.341 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -369.341 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -369.341 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -369.341 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -369.341 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -369.341 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -369.341 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -368.085 | access-switch log | script,info networka baseline end |
| -368.049 | switch1 log | script,info networka baseline end |
| -368.024 | switch2 log | script,info networka baseline end |
| -367.341 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -367.341 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -367.341 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -367.341 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -367.341 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -367.341 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -367.341 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -367.340 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -367.340 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -367.340 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -367.340 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -367.340 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -367.340 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -365.341 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -365.340 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -365.340 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -365.340 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -365.340 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -365.340 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -365.340 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -365.340 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -365.340 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -365.340 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -365.340 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -365.340 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -365.340 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -363.339 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -363.339 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -363.339 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -363.339 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -363.339 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -363.339 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -363.339 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -363.339 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -363.339 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -363.339 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -363.339 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -363.339 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -363.339 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -361.337 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -361.336 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -361.336 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -361.336 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -361.336 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -361.336 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -361.336 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -361.336 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -361.336 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -361.336 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -361.336 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -361.336 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -361.336 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -359.341 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -359.341 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -359.341 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -359.341 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -359.341 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -359.341 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -359.341 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -359.340 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -359.340 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -359.340 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -359.340 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -359.340 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -359.340 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -357.339 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -357.339 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -357.339 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -357.339 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -357.339 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -357.339 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -357.339 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -357.339 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -357.339 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -357.339 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -357.339 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -357.339 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -357.339 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -355.337 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -355.337 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -355.337 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -355.337 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -355.337 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -355.337 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -355.337 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -355.337 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -355.337 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -355.337 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -355.337 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -355.336 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -355.336 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -353.339 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -353.339 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -353.339 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -353.339 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -353.339 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -353.339 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -353.339 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -353.339 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -353.339 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -353.339 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -353.339 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -353.339 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -353.339 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -351.337 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -351.337 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -351.337 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -351.337 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -351.337 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -351.337 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -351.337 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -351.337 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -351.337 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -351.337 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -351.337 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -351.337 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -351.337 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -349.342 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -349.342 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -349.342 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -349.342 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -349.342 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -349.342 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -349.342 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -349.342 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -349.342 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -349.342 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -349.342 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -349.342 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -349.342 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -347.340 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -347.340 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -347.340 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -347.340 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -347.340 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -347.340 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -347.340 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -347.340 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -347.340 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -347.340 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -347.340 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -347.340 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -347.340 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -345.338 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -345.338 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -345.338 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -345.338 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -345.338 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -345.338 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -345.338 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -345.338 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -345.338 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -345.338 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -345.338 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -345.338 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -345.338 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -343.340 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -343.339 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -343.339 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -343.339 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -343.339 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -343.339 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -343.339 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -343.339 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -343.339 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -343.339 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -343.339 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -343.339 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -343.339 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -341.337 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -341.337 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -341.337 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -341.337 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -341.337 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -341.337 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -341.337 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -341.337 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -341.337 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -341.337 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -341.337 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -341.337 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -341.337 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -339.335 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -339.335 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -339.335 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -339.335 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -339.335 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -339.335 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -339.335 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -339.335 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -339.335 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -339.334 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -339.334 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -339.334 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -339.334 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -337.335 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -337.335 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -337.335 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -337.335 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -337.335 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -337.335 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -337.335 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -337.334 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -337.334 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -337.334 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -337.334 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -337.334 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -337.334 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -335.333 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -335.332 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -335.332 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -335.332 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -335.332 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -335.332 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -335.332 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -335.332 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -335.332 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -335.332 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -335.332 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -335.332 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -335.332 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -333.329 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -333.328 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -333.328 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -333.328 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -333.328 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -333.328 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -333.328 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -333.328 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -333.328 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -333.328 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -333.328 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -333.328 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -333.328 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -331.327 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -331.326 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -331.326 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -331.326 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -331.326 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -331.326 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -331.326 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -331.326 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -331.326 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -331.326 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -331.326 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -331.326 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -331.326 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -329.325 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -329.325 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -329.325 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -329.325 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -329.325 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -329.324 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -329.324 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -329.324 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -329.324 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -329.324 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -329.324 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -329.324 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -329.324 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -327.318 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -327.317 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -327.317 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -327.317 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -327.317 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -327.317 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -327.317 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -327.317 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -327.317 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -327.317 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -327.317 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -327.317 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -327.317 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -325.315 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -325.315 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -325.315 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -325.315 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -325.315 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -325.315 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -325.315 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -325.315 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -325.315 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -325.315 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -325.315 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -325.315 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -325.315 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -323.314 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -323.314 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -323.314 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -323.314 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -323.314 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -323.314 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -323.314 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -323.313 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -323.313 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -323.313 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -323.313 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -323.313 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -323.313 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -321.313 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -321.313 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -321.313 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -321.313 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -321.313 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -321.313 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -321.313 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -321.313 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -321.313 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -321.313 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -321.313 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -321.313 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -321.313 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -319.311 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -319.311 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -319.311 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -319.311 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -319.311 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -319.311 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -319.311 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -319.311 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -319.311 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -319.311 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -319.311 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -319.311 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -319.311 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -317.305 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -317.305 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -317.305 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -317.305 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -317.305 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -317.305 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -317.305 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -317.304 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -317.304 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -317.304 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -317.304 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -317.304 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -317.304 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -315.303 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -315.302 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -315.302 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -315.302 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -315.302 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -315.302 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -315.302 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -315.302 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -315.302 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -315.302 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -315.302 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -315.302 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -315.302 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -313.300 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -313.300 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -313.300 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -313.300 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -313.300 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -313.300 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -313.300 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -313.300 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -313.300 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -313.300 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -313.300 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -313.300 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -313.300 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -311.301 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -311.301 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -311.301 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -311.301 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -311.301 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -311.301 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -311.300 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -311.300 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -311.300 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -311.300 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -311.300 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -311.300 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -311.300 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -309.299 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -309.298 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -309.298 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -309.298 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -309.298 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -309.298 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -309.298 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -309.298 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -309.298 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -309.298 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -309.298 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -309.298 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -309.298 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -307.297 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -307.296 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -307.296 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -307.296 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -307.296 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -307.296 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -307.296 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -307.296 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -307.296 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -307.296 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -307.296 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -307.296 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -307.296 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -305.300 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -305.299 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -305.299 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -305.299 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -305.299 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -305.299 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -305.299 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -305.299 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -305.299 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -305.299 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -305.299 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -305.299 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -305.299 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -303.297 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -303.296 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -303.295 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -303.295 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -303.295 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -303.295 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -303.295 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -303.295 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -303.295 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -303.295 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -303.295 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -303.295 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -303.295 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -301.303 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -301.303 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -301.303 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -301.303 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -301.303 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -301.303 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -301.303 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -301.303 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -301.303 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -301.303 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -301.303 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -301.303 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -301.302 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -299.301 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -299.301 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -299.301 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -299.301 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -299.301 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -299.301 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -299.301 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -299.300 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -299.300 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -299.300 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -299.300 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -299.300 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -299.300 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -297.299 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -297.299 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -297.299 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -297.299 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -297.299 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -297.299 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -297.299 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -297.298 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -297.298 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -297.298 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -297.298 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -297.298 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -297.298 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -295.300 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -295.299 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -295.299 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -295.299 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -295.299 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -295.299 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -295.299 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -295.299 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -295.299 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -295.299 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -295.299 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -295.299 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -295.299 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -293.298 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -293.298 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -293.298 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -293.298 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -293.298 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -293.298 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -293.298 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -293.297 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -293.297 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -293.297 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -293.297 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -293.297 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -293.297 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -291.295 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -291.295 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -291.295 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -291.295 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -291.295 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -291.295 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -291.295 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -291.295 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -291.295 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -291.295 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -291.295 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -291.295 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -291.295 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -289.297 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -289.297 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -289.297 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -289.297 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -289.297 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -289.297 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -289.297 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -289.297 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -289.297 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -289.297 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -289.297 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -289.297 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -289.297 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -287.295 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -287.295 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -287.295 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -287.295 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -287.295 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -287.295 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -287.295 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -287.295 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -287.295 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -287.295 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -287.295 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -287.295 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -287.295 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -285.293 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -285.293 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -285.293 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -285.293 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -285.293 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -285.293 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -285.293 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -285.292 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -285.292 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -285.292 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -285.292 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -285.292 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -285.292 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -283.291 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -283.291 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -283.291 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -283.291 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -283.291 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -283.291 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -283.291 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -283.290 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -283.290 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -283.290 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -283.290 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -283.290 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -283.290 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -281.290 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -281.290 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -281.290 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -281.290 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -281.290 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -281.290 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -281.290 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -281.289 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -281.289 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -281.289 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -281.289 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -281.289 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -281.289 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -279.286 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -279.285 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -279.285 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -279.285 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -279.285 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -279.285 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -279.285 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -279.285 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -279.285 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -279.285 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -279.285 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -279.285 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -279.285 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -277.284 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -277.284 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -277.284 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -277.284 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -277.284 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -277.284 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -277.284 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -277.284 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -277.284 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -277.284 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -277.284 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -277.284 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -277.284 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -275.282 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -275.282 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -275.282 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -275.282 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -275.282 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -275.282 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -275.282 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -275.281 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -275.281 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -275.281 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -275.281 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -275.281 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -275.281 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -273.280 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -273.280 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -273.280 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -273.280 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -273.280 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -273.280 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -273.280 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -273.279 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -273.279 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -273.279 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -273.279 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -273.279 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -273.279 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -271.278 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -271.278 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -271.278 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -271.278 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -271.278 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -271.278 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -271.278 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -271.277 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -271.277 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -271.277 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -271.277 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -271.277 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -271.277 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -269.284 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -269.283 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -269.283 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -269.283 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -269.283 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -269.283 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -269.283 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -269.283 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -269.283 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -269.283 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -269.283 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -269.283 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -269.283 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -267.281 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -267.281 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -267.281 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -267.281 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -267.281 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -267.281 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -267.281 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -267.281 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -267.281 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -267.281 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -267.281 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -267.281 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -267.281 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -265.280 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -265.280 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -265.280 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -265.280 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -265.280 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -265.280 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -265.280 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -265.280 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -265.280 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -265.280 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -265.280 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -265.280 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -265.280 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -263.276 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -263.276 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -263.276 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -263.276 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -263.276 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -263.276 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -263.276 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -263.275 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -263.275 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -263.275 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -263.275 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -263.275 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -263.275 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -261.274 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -261.274 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -261.274 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -261.274 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -261.274 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -261.274 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -261.274 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -261.274 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -261.274 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -261.274 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -261.274 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -261.274 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -261.274 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -259.272 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -259.272 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -259.272 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -259.272 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -259.272 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -259.272 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -259.272 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -259.272 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -259.272 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -259.272 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -259.272 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -259.272 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -259.272 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -257.265 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -257.265 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -257.265 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -257.265 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -257.265 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -257.265 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -257.265 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -257.265 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -257.265 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -257.265 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -257.265 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -257.265 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -257.265 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -255.263 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -255.263 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -255.263 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -255.263 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -255.263 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -255.263 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -255.263 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -255.263 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -255.263 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -255.263 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -255.263 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -255.263 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -255.263 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -253.256 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -253.256 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -253.256 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -253.256 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -253.256 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -253.256 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -253.256 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -253.255 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -253.255 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -253.255 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -253.255 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -253.255 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -253.255 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -251.254 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -251.254 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -251.254 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -251.254 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -251.254 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -251.254 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -251.254 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -251.254 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -251.254 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -251.254 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -251.254 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -251.254 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -251.254 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -249.252 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -249.252 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -249.252 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -249.252 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -249.252 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -249.252 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -249.252 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -249.252 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -249.251 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -249.251 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -249.251 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -249.251 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -249.251 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -247.251 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -247.251 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -247.251 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -247.251 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -247.251 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -247.251 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -247.251 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -247.250 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -247.250 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -247.250 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -247.250 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -247.250 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -247.250 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -246.056 | access-switch log | script,info networka primary-power-loss end |
| -246.033 | switch1 log | script,info networka primary-power-loss end |
| -246.010 | switch2 log | script,info networka primary-power-loss end |
| -245.252 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -245.252 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -245.252 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -245.252 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -245.252 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -245.252 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -245.252 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -245.252 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -245.252 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -245.252 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -245.252 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -245.252 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -245.252 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -243.246 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -243.246 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -243.246 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -243.246 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -243.246 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -243.246 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -243.246 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -243.245 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -243.245 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -243.245 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -243.245 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -243.245 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -243.245 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -241.245 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -241.244 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -241.244 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -241.244 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -241.244 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -241.244 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -241.244 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -241.244 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -241.244 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -241.244 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -241.244 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -241.244 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -241.244 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -239.242 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -239.242 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -239.242 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -239.242 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -239.242 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -239.242 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -239.242 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -239.242 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -239.242 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -239.242 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -239.242 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -239.242 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -239.242 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -237.238 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -237.238 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -237.238 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -237.238 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -237.238 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -237.238 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -237.238 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -237.238 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -237.238 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -237.238 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -237.238 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -237.238 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -237.238 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -235.236 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -235.235 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -235.235 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -235.235 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -235.235 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -235.235 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -235.235 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -235.235 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -235.235 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -235.235 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -235.235 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -235.235 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -235.235 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -233.235 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -233.234 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -233.234 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -233.234 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -233.234 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -233.234 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -233.234 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -233.234 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -233.234 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -233.234 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -233.234 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -233.234 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -233.234 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -231.226 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -231.226 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -231.226 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -231.226 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -231.226 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -231.226 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -231.226 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -231.225 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -231.225 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -231.225 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -231.225 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -231.225 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -231.225 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -229.224 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -229.223 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -229.223 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -229.223 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -229.223 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -229.223 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -229.223 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -229.223 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -229.223 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -229.223 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -229.223 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -229.223 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -229.223 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -227.224 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -227.224 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -227.224 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -227.224 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -227.224 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -227.224 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -227.224 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -227.224 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -227.224 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -227.224 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -227.224 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -227.224 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -227.224 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -225.222 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -225.222 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -225.222 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -225.222 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -225.222 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -225.222 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -225.222 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -225.221 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -225.221 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -225.221 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -225.221 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -225.221 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -225.221 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -223.221 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -223.220 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -223.220 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -223.220 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -223.220 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -223.220 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -223.220 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -223.220 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -223.220 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -223.220 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -223.220 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -223.220 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -223.220 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -221.224 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -221.223 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -221.223 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -221.223 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -221.223 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -221.223 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -221.223 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -221.223 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -221.223 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -221.223 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -221.223 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -221.223 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -221.223 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -219.221 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -219.221 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -219.221 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -219.221 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -219.221 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -219.221 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -219.221 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -219.221 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -219.221 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -219.221 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -219.221 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -219.221 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -219.221 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -217.220 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -217.219 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -217.219 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -217.219 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -217.219 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -217.219 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -217.219 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -217.219 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -217.219 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -217.219 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -217.219 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -217.219 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -217.219 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -215.220 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -215.220 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -215.220 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -215.220 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -215.220 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -215.220 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -215.220 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -215.220 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -215.220 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -215.220 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -215.220 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -215.220 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -215.220 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -213.218 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -213.218 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -213.218 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -213.218 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -213.218 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -213.218 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -213.218 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -213.218 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -213.218 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -213.218 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -213.218 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -213.218 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -213.218 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -211.225 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -211.224 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -211.224 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -211.224 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -211.224 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -211.224 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -211.224 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -211.224 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -211.224 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -211.224 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -211.224 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -211.224 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -211.224 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -209.223 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -209.222 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -209.222 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -209.222 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -209.222 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -209.222 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -209.222 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -209.222 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -209.222 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -209.222 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -209.222 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -209.222 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -209.222 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -207.221 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -207.220 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -207.220 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -207.220 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -207.220 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -207.220 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -207.220 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -207.220 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -207.220 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -207.220 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -207.220 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -207.220 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -207.220 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -205.224 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -205.223 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -205.223 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -205.223 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -205.223 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -205.223 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -205.223 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -205.223 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -205.223 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -205.223 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -205.223 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -205.223 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -205.223 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -203.221 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -203.221 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -203.221 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -203.221 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -203.221 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -203.221 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -203.221 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -203.221 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -203.221 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -203.221 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -203.221 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -203.221 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -203.221 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -201.220 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -201.219 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -201.219 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -201.219 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -201.219 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -201.219 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -201.219 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -201.219 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -201.219 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -201.219 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -201.219 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -201.219 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -201.219 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -199.215 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -199.215 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -199.215 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -199.215 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -199.214 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -199.214 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -199.214 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -199.214 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -199.214 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -199.214 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -199.214 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -199.214 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -199.214 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -197.213 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -197.212 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -197.212 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -197.212 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -197.212 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -197.212 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -197.212 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -197.212 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -197.212 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -197.212 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -197.212 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -197.212 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -197.212 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -195.210 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -195.209 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -195.209 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -195.209 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -195.209 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -195.209 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -195.209 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -195.209 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -195.209 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -195.209 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -195.209 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -195.209 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -195.209 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -193.208 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -193.207 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -193.207 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -193.207 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -193.207 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -193.207 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -193.207 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -193.207 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -193.207 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -193.207 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -193.207 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -193.207 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -193.207 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -191.206 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -191.206 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -191.206 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -191.206 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -191.206 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -191.206 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -191.206 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -191.205 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -191.205 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -191.205 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -191.205 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -191.205 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -191.205 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -189.205 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -189.205 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -189.205 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -189.205 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -189.205 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -189.205 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -189.205 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -189.204 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -189.204 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -189.204 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -189.204 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -189.204 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -189.204 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -187.203 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -187.203 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -187.203 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -187.203 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -187.203 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -187.203 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -187.203 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -187.202 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -187.202 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -187.202 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -187.202 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -187.202 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -187.202 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -185.202 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -185.201 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -185.201 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -185.201 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -185.201 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -185.201 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -185.201 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -185.201 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -185.201 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -185.201 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -185.201 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -185.201 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -185.201 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -183.200 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -183.199 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -183.199 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -183.199 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -183.199 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -183.199 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -183.199 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -183.199 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -183.199 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -183.199 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -183.199 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -183.199 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -183.199 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -181.198 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -181.197 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -181.197 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -181.197 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -181.197 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -181.197 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -181.197 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -181.197 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -181.197 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -181.197 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -181.197 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -181.197 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -181.197 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -179.197 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -179.196 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -179.196 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -179.196 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -179.196 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -179.196 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -179.196 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -179.196 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -179.196 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -179.196 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -179.196 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -179.196 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -179.196 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -177.195 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -177.195 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -177.195 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -177.195 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -177.195 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -177.195 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -177.195 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -177.194 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -177.194 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -177.194 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -177.194 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -177.194 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -177.194 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -175.193 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -175.193 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -175.193 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -175.193 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -175.193 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -175.192 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -175.192 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -175.192 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -175.192 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -175.192 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -175.192 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -175.192 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -175.192 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -173.189 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -173.189 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -173.189 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -173.189 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -173.189 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -173.189 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -173.189 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -173.189 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -173.189 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -173.189 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -173.189 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -173.189 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -173.189 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -171.187 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -171.187 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -171.187 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -171.187 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -171.187 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -171.187 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -171.187 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -171.186 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -171.186 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -171.186 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -171.186 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -171.186 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -171.186 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -169.185 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -169.185 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -169.185 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -169.185 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -169.185 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -169.185 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -169.185 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -169.185 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -169.185 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -169.184 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -169.184 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -169.184 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -169.184 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -167.176 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -167.176 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -167.176 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -167.176 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -167.176 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -167.176 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -167.176 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -167.176 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -167.176 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -167.176 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -167.176 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -167.176 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -167.176 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -165.174 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -165.174 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -165.174 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -165.174 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -165.174 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -165.174 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -165.174 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -165.174 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -165.174 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -165.174 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -165.174 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -165.174 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -165.174 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -163.173 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -163.172 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -163.172 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -163.172 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -163.172 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -163.172 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -163.172 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -163.172 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -163.172 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -163.172 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -163.172 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -163.172 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -163.172 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -161.171 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -161.171 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -161.171 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -161.171 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -161.171 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -161.171 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -161.171 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -161.170 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -161.170 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -161.170 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -161.170 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -161.170 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -161.170 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -159.169 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -159.169 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -159.169 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -159.169 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -159.169 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -159.169 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -159.169 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -159.168 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -159.168 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -159.168 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -159.168 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -159.168 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -159.168 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -157.168 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -157.167 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -157.167 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -157.167 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -157.167 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -157.167 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -157.167 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -157.167 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -157.167 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -157.167 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -157.167 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -157.167 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -157.167 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -155.166 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -155.166 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -155.166 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -155.166 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -155.166 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -155.166 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -155.166 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -155.166 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -155.166 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -155.166 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -155.166 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -155.166 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -155.166 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -153.164 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -153.164 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -153.164 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -153.164 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -153.164 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -153.164 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -153.164 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -153.163 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -153.163 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -153.163 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -153.163 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -153.163 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -153.163 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -151.164 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -151.163 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -151.163 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -151.163 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -151.163 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -151.163 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -151.163 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -151.163 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -151.163 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -151.163 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -151.163 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -151.163 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -151.163 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -149.161 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -149.161 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -149.161 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -149.161 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -149.161 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -149.161 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -149.161 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -149.161 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -149.161 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -149.161 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -149.161 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -149.161 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -149.161 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -147.157 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -147.157 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -147.157 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -147.157 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -147.157 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -147.157 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -147.157 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -147.157 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -147.157 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -147.157 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -147.157 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -147.157 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -147.157 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -145.155 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -145.155 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -145.155 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -145.155 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -145.155 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -145.155 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -145.155 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -145.155 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -145.155 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -145.155 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -145.155 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -145.155 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -145.155 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -143.153 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -143.153 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -143.153 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -143.153 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -143.153 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -143.153 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -143.153 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -143.152 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -143.152 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -143.152 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -143.152 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -143.152 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -143.152 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -141.155 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -141.155 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -141.155 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -141.155 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -141.155 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -141.155 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -141.155 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -141.155 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -141.155 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -141.155 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -141.155 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -141.155 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -141.155 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -139.153 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -139.153 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -139.153 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -139.153 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -139.153 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -139.153 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -139.153 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -139.153 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -139.153 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -139.153 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -139.153 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -139.152 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -139.152 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -137.151 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -137.151 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -137.151 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -137.151 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -137.151 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -137.151 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -137.151 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -137.151 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -137.151 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -137.151 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -137.151 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -137.150 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -137.150 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -135.148 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -135.148 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -135.148 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -135.148 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -135.148 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -135.148 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -135.148 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -135.147 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -135.147 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -135.147 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -135.147 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -135.147 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -135.147 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -133.146 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -133.146 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -133.146 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -133.146 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -133.146 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -133.146 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -133.146 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -133.146 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -133.146 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -133.146 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -133.146 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -133.146 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -133.146 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -131.146 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -131.145 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -131.145 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -131.145 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -131.145 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -131.145 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -131.145 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -131.145 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -131.145 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -131.145 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -131.145 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -131.145 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -131.145 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -129.144 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -129.143 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -129.143 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -129.143 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -129.143 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -129.143 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -129.143 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -129.143 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -129.143 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -129.143 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -129.143 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -129.143 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -129.143 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -127.142 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -127.142 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -127.142 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -127.142 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -127.142 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -127.142 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -127.142 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -127.141 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -127.141 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -127.141 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -127.141 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -127.141 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -127.141 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -125.142 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -125.142 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -125.142 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -125.142 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -125.142 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -125.142 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -125.142 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -125.142 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -125.142 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -125.142 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -125.142 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -125.142 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -125.142 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -124.007 | access-switch log | script,info networka primary-reboot end |
| -123.984 | switch1 log | script,info networka primary-reboot end |
| -123.960 | switch2 log | script,info networka primary-reboot end |
| -123.137 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -123.137 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -123.137 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -123.137 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -123.137 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -123.137 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -123.137 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -123.137 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -123.137 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -123.137 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -123.137 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -123.137 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -123.137 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -121.134 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -121.134 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -121.134 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -121.134 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -121.134 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -121.134 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -121.134 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -121.134 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -121.134 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -121.134 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -121.134 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -121.134 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -121.134 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -119.132 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -119.132 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -119.132 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -119.132 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -119.132 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -119.132 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -119.132 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -119.132 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -119.132 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -119.132 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -119.132 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -119.132 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -119.132 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -117.130 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -117.130 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -117.130 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -117.130 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -117.130 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -117.130 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -117.130 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -117.130 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -117.130 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -117.130 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -117.130 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -117.130 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -117.130 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -115.135 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -115.135 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -115.135 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -115.135 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -115.135 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -115.135 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -115.135 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -115.135 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -115.135 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -115.135 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -115.135 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -115.135 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -115.135 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -113.133 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -113.133 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -113.133 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -113.133 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -113.133 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -113.133 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -113.133 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -113.132 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -113.132 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -113.132 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -113.132 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -113.132 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -113.132 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -111.131 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -111.131 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -111.131 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -111.131 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -111.131 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -111.131 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -111.131 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -111.131 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -111.131 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -111.131 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -111.131 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -111.131 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -111.131 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -109.126 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -109.125 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -109.125 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -109.125 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -109.125 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -109.125 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -109.125 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -109.125 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -109.125 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -109.125 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -109.125 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -109.125 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -109.125 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -107.123 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -107.123 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -107.123 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -107.123 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -107.123 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -107.123 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -107.123 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -107.123 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -107.123 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -107.123 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -107.123 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -107.123 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -107.123 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -105.123 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -105.123 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -105.123 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -105.123 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -105.123 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -105.123 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -105.123 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -105.123 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -105.123 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -105.123 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -105.123 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -105.123 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -105.123 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -103.122 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -103.121 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -103.121 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -103.121 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -103.121 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -103.121 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -103.121 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -103.121 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -103.121 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -103.121 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -103.121 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -103.121 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -103.121 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -101.119 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -101.119 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -101.119 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -101.119 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -101.119 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -101.119 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -101.119 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -101.118 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -101.118 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -101.118 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -101.118 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -101.118 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -101.118 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -99.118 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -99.118 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -99.118 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -99.118 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -99.118 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -99.118 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -99.118 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -99.118 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -99.118 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -99.118 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -99.118 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -99.118 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -99.118 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -97.117 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -97.117 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -97.117 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -97.117 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -97.117 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -97.117 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -97.117 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -97.116 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -97.116 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -97.116 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -97.116 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -97.116 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -97.116 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -95.115 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -95.114 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -95.114 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -95.114 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -95.114 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -95.114 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -95.114 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -95.114 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -95.114 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -95.114 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -95.114 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -95.114 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -95.114 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -93.110 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -93.110 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -93.110 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -93.110 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -93.110 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -93.110 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -93.110 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -93.110 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -93.110 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -93.110 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -93.110 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -93.110 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -93.110 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -91.108 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -91.108 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -91.108 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -91.108 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -91.108 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -91.108 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -91.108 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -91.108 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -91.108 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -91.108 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -91.108 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -91.107 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -91.107 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -89.108 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -89.108 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -89.108 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -89.108 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -89.108 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -89.108 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -89.108 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -89.107 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -89.107 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -89.107 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -89.107 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -89.107 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -89.107 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -87.106 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -87.106 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -87.106 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -87.106 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -87.106 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -87.105 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -87.105 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -87.105 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -87.105 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -87.105 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -87.105 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -87.105 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -87.105 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -85.104 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -85.103 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -85.103 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -85.103 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -85.103 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -85.103 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -85.103 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -85.103 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -85.103 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -85.103 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -85.103 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -85.103 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -85.103 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -83.104 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -83.104 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -83.104 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -83.104 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -83.104 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -83.104 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -83.104 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -83.104 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -83.104 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -83.104 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -83.104 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -83.104 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -83.104 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -81.102 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -81.102 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -81.102 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -81.102 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -81.102 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -81.102 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -81.102 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -81.101 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -81.101 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -81.101 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -81.101 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -81.101 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -81.101 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -79.101 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -79.101 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -79.101 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -79.101 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -79.101 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -79.101 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -79.100 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -79.100 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -79.100 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -79.100 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -79.100 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -79.100 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -79.100 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -77.105 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -77.105 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -77.105 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -77.105 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -77.105 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -77.105 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -77.105 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -77.104 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -77.104 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -77.104 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -77.104 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -77.104 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -77.104 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -75.103 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -75.102 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -75.102 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -75.102 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -75.102 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -75.102 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -75.102 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -75.102 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -75.102 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -75.102 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -75.102 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -75.102 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -75.102 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -73.106 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -73.105 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -73.105 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -73.105 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -73.105 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -73.105 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -73.105 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -73.105 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -73.105 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -73.105 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -73.105 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -73.105 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -73.105 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -71.103 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -71.103 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -71.103 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -71.103 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -71.103 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -71.103 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -71.103 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -71.103 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -71.103 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -71.103 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -71.103 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -71.103 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -71.103 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -69.102 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -69.102 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -69.102 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -69.102 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -69.102 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -69.102 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -69.102 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -69.101 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -69.101 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -69.101 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -69.101 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -69.101 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -69.101 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -67.102 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -67.102 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -67.102 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -67.102 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -67.102 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -67.102 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -67.102 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -67.101 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -67.101 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -67.101 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -67.101 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -67.101 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -67.101 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -65.100 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -65.099 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -65.099 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -65.099 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -65.099 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -65.099 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -65.099 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -65.099 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -65.099 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -65.099 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -65.099 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -65.099 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -65.099 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -63.098 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -63.097 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -63.097 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -63.097 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -63.097 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -63.097 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -63.097 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -63.097 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -63.097 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -63.097 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -63.097 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -63.097 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -63.097 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -61.097 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -61.097 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -61.097 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -61.097 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -61.097 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -61.097 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -61.097 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -61.097 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -61.097 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -61.097 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -61.097 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -61.097 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -61.097 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -59.095 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -59.095 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -59.095 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -59.095 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -59.095 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -59.095 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -59.095 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -59.094 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -59.094 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -59.094 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -59.094 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -59.094 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -59.094 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -57.090 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -57.089 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -57.089 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -57.089 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -57.089 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -57.089 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -57.089 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -57.089 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -57.089 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -57.089 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -57.089 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -57.089 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -57.089 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -55.088 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -55.087 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -55.087 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -55.087 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -55.087 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -55.087 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -55.087 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -55.087 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -55.087 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -55.087 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -55.087 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -55.087 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -55.087 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -53.086 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -53.086 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -53.086 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -53.086 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -53.086 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -53.086 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -53.086 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -53.086 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -53.086 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -53.086 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -53.086 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -53.085 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -53.085 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -51.078 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -51.078 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -51.078 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -51.078 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -51.078 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -51.078 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -51.078 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -51.077 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -51.077 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -51.077 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -51.077 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -51.077 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -51.077 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -49.076 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -49.076 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -49.076 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -49.076 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -49.076 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -49.076 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -49.076 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -49.076 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -49.076 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -49.076 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -49.076 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -49.076 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -49.076 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -47.074 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -47.074 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -47.074 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -47.074 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -47.074 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -47.074 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -47.074 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -47.073 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -47.073 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -47.073 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -47.073 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -47.073 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -47.073 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -45.068 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -45.067 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -45.067 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -45.067 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -45.067 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -45.067 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -45.067 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -45.067 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -45.067 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -45.067 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -45.067 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -45.067 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -45.067 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -43.066 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -43.066 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -43.066 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -43.066 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -43.066 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -43.066 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -43.066 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -43.066 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -43.066 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -43.066 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -43.066 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -43.066 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -43.066 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -41.066 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -41.065 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -41.065 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -41.065 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -41.065 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -41.065 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -41.065 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -41.065 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -41.065 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -41.065 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -41.065 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -41.065 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -41.065 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -39.064 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -39.063 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -39.063 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -39.063 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -39.063 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -39.063 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -39.063 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -39.063 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -39.063 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -39.063 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -39.063 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -39.063 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -39.063 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -37.062 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -37.062 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -37.062 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -37.062 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -37.062 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -37.062 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -37.062 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -37.061 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -37.061 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -37.061 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -37.061 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -37.061 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -37.061 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -35.064 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -35.064 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -35.064 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -35.064 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -35.064 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -35.064 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -35.064 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -35.063 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -35.063 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -35.063 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -35.063 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -35.063 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -35.063 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -33.062 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -33.062 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -33.062 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -33.062 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -33.062 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -33.062 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -33.062 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -33.062 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -33.062 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -33.062 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -33.062 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -33.062 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -33.062 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -31.060 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -31.060 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -31.060 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -31.060 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -31.060 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -31.059 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -31.059 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -31.059 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -31.059 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -31.059 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -31.059 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -31.059 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -31.059 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -29.063 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -29.063 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -29.063 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -29.063 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -29.063 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -29.063 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -29.063 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -29.062 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -29.062 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -29.062 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -29.062 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -29.062 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -29.062 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -27.061 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -27.061 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -27.061 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -27.061 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -27.061 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -27.061 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -27.061 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -27.061 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -27.061 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -27.061 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -27.061 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -27.061 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -27.061 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -25.060 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -25.060 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -25.060 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -25.060 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -25.060 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -25.060 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -25.060 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -25.060 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -25.060 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -25.060 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -25.060 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -25.060 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -25.060 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -23.058 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -23.058 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -23.058 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -23.058 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -23.058 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -23.058 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -23.058 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -23.058 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -23.058 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -23.058 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -23.058 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -23.058 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -23.058 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.056 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -21.056 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -21.056 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -21.056 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -21.056 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -21.056 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.056 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.056 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -21.056 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -21.056 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -21.056 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -21.056 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.056 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -19.050 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -19.050 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -19.050 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -19.050 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -19.050 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -19.050 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -19.050 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -19.049 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -19.049 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -19.049 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -19.049 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -19.049 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -19.049 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.048 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -17.047 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -17.047 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -17.047 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -17.047 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -17.047 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.047 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.047 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -17.047 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -17.047 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -17.047 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -17.047 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.047 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -15.046 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -15.046 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -15.046 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -15.046 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -15.046 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -15.046 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -15.046 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -15.046 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -15.046 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -15.046 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -15.046 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -15.046 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -15.046 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -13.045 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -13.045 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -13.045 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -13.045 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -13.045 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -13.045 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -13.045 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -13.045 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -13.045 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -13.045 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -13.045 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -13.045 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -13.045 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -11.043 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -11.043 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -11.043 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -11.043 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -11.043 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -11.043 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -11.043 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -11.043 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -11.043 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -11.043 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -11.043 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -11.043 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -11.043 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -9.040 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -9.040 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -9.040 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -9.040 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -9.040 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -9.040 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -9.040 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -9.040 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -9.040 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -9.040 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -9.040 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -9.040 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -9.040 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -7.038 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -7.038 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -7.038 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -7.038 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -7.038 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -7.038 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -7.038 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -7.038 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -7.038 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -7.038 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -7.038 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -7.038 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -7.038 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -5.037 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -5.036 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -5.036 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -5.036 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -5.036 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -5.036 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -5.036 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -5.036 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -5.036 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -5.036 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -5.036 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -5.036 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -5.036 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -3.032 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -3.032 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -3.032 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -3.032 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -3.032 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -3.032 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -3.032 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -3.032 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -3.032 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -3.032 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -3.032 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -3.032 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -3.032 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -2.010 | access-switch log | script,info networka secondary-power-loss end |
| -1.986 | switch1 log | script,info networka secondary-power-loss end |
| -1.956 | switch2 log | script,info networka secondary-power-loss end |
| -1.034 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -1.033 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -1.033 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -1.033 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -1.033 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -1.033 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.033 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.033 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -1.033 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -1.033 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -1.033 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -1.033 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.033 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.000 | test | secondary-reboot started in lab medium-mlag-rstp-access-root |
| 0.605 | state | lab state before the test, try 1: fail |
| 0.972 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.973 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.973 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 0.973 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 0.973 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 0.973 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.973 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.973 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.973 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 0.973 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 0.973 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 0.973 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.973 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 2.974 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.975 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.975 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 2.975 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 2.975 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 2.975 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 2.975 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 2.975 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.975 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 2.975 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 2.975 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 2.975 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 2.975 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 4.977 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.977 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.977 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.977 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 4.977 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 4.977 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 4.977 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 4.977 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.977 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.977 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 4.977 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 4.977 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 4.977 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.955 | state | lab state before the test, try 2: fail |
| 6.981 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.982 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.982 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 6.982 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 6.982 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 6.982 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 6.982 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 6.982 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.982 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 6.982 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 6.982 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 6.982 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 6.982 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 8.983 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.984 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.984 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 8.984 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 8.984 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 8.984 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 8.984 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 8.984 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.984 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 8.984 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 8.984 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 8.984 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 8.984 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 10.986 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.986 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.986 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 10.986 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 10.986 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 10.986 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 10.986 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 10.986 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.986 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 10.986 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 10.986 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 10.986 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 10.986 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 11.292 | state | lab state before the test, try 3: fail |
| 12.993 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.994 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.994 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 12.994 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 12.994 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 12.994 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 12.994 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 12.994 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.994 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 12.994 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 12.994 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 12.994 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 12.994 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 14.996 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.997 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.997 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 14.997 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 14.997 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.997 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 14.997 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 14.998 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.998 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 14.998 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 14.998 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.998 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 14.998 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.631 | state | lab state before the test, try 4: fail |
| 16.998 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.999 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.999 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 16.999 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 16.999 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 16.999 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.999 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.999 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.999 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 16.999 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 16.999 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 16.999 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.999 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 19.001 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.001 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.001 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 19.001 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 19.001 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 19.001 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 19.001 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 19.001 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.001 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 19.001 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 19.001 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 19.001 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 19.001 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.002 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.002 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.002 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 21.002 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 21.002 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 21.003 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.003 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.003 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.003 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 21.003 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 21.003 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 21.003 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.003 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.977 | state | lab state before the test, try 5: fail |
| 23.011 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.011 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.011 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 23.011 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 23.011 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.011 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 23.011 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 23.011 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.011 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 23.011 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 23.011 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.011 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 23.012 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 25.013 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.013 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.013 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 25.013 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 25.013 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 25.013 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 25.013 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 25.014 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.014 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 25.014 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 25.014 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 25.014 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 25.014 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 27.015 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.016 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.016 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 27.016 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 27.016 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 27.016 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 27.016 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 27.016 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.016 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 27.016 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 27.016 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 27.016 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 27.016 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 27.329 | state | lab state before the test, try 6: fail |
| 29.014 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.015 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.015 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 29.015 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 29.015 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 29.015 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 29.015 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 29.015 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.015 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 29.015 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 29.015 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 29.015 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 29.015 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 31.017 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.017 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.017 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 31.017 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 31.017 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 31.017 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 31.017 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 31.017 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.017 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 31.017 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 31.017 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 31.018 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 31.018 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.665 | state | lab state before the test, try 7: fail |
| 33.022 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.022 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.022 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 33.022 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 33.022 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 33.022 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 33.022 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 33.022 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.022 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 33.022 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 33.022 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 33.022 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 33.022 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 35.023 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.023 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.023 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 35.023 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 35.023 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 35.023 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 35.023 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 35.024 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.024 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 35.024 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 35.024 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 35.024 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 35.024 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 37.025 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.026 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.026 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 37.026 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 37.026 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 37.026 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 37.026 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 37.026 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.026 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 37.026 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 37.026 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 37.026 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 37.026 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.016 | state | lab state before the test, try 8: fail |
| 39.025 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.025 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.025 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 39.025 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 39.025 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 39.025 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 39.025 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 39.025 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.025 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 39.025 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 39.025 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 39.025 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 39.025 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 41.027 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.027 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.027 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 41.027 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 41.027 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 41.027 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 41.027 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 41.027 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.027 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 41.027 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 41.027 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 41.027 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 41.027 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 43.028 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.029 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.029 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 43.029 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 43.029 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 43.029 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 43.029 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 43.029 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.029 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 43.029 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 43.029 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 43.029 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 43.029 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 43.362 | state | lab state before the test, try 9: fail |
| 45.025 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.025 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.025 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 45.025 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 45.025 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 45.025 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 45.025 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 45.026 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.026 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 45.026 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 45.026 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 45.026 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 45.026 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 47.027 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.028 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.028 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 47.028 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 47.028 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 47.028 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 47.028 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 47.028 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.028 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 47.028 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 47.028 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 47.028 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 47.028 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.722 | state | lab state before the test, try 10: fail |
| 49.029 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.030 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.030 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 49.030 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 49.030 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 49.030 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 49.030 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 49.030 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.030 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 49.030 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 49.030 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 49.030 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 49.030 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 51.032 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.032 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.032 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 51.032 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 51.032 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 51.032 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 51.032 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 51.032 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.032 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 51.032 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 51.032 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 51.032 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 51.032 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 53.033 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 53.033 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 53.033 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 53.033 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 53.033 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 53.033 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 53.033 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 53.034 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 53.034 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 53.034 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 53.034 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 53.034 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 53.034 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.059 | state | lab state before the test, try 11: fail |
| 55.040 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 55.040 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 55.040 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 55.040 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 55.040 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 55.040 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 55.040 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 55.040 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 55.040 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 55.040 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 55.040 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 55.040 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 55.040 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 57.042 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 57.042 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 57.042 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 57.042 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 57.042 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 57.042 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 57.042 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 57.042 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 57.042 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 57.042 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 57.042 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 57.042 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 57.042 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 59.044 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 59.044 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 59.044 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 59.044 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 59.044 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 59.044 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 59.044 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 59.045 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 59.045 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 59.045 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 59.045 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 59.045 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 59.045 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 59.405 | state | lab state before the test, try 12: fail |
| 61.044 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 61.044 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 61.044 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 61.044 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 61.044 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 61.044 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 61.044 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 61.045 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 61.045 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 61.045 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 61.045 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 61.045 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 61.045 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 63.046 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 63.047 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 63.047 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 63.047 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 63.047 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 63.047 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 63.047 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 63.047 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 63.047 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 63.047 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 63.047 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 63.047 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 63.047 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.750 | state | lab state before the test, try 13: fail |
| 65.050 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 65.050 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 65.050 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 65.050 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 65.050 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 65.050 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 65.050 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 65.050 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 65.050 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 65.050 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 65.050 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 65.050 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 65.050 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 67.052 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 67.052 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 67.052 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 67.052 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 67.052 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 67.052 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 67.052 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 67.052 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 67.052 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 67.052 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 67.052 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 67.052 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 67.052 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 69.054 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 69.054 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 69.054 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 69.054 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 69.054 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 69.054 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 69.054 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 69.055 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 69.055 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 69.055 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 69.055 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 69.055 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 69.055 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.087 | state | lab state before the test, try 14: fail |
| 71.054 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 71.055 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 71.055 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 71.055 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 71.055 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 71.055 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 71.055 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 71.055 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 71.055 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 71.055 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 71.055 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 71.055 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 71.055 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 73.057 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 73.057 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 73.057 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 73.057 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 73.057 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 73.057 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 73.057 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 73.057 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 73.057 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 73.057 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 73.057 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 73.057 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 73.057 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 75.058 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 75.058 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 75.058 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 75.058 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 75.058 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 75.058 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 75.058 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 75.059 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 75.059 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 75.059 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 75.059 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 75.059 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 75.059 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 75.435 | state | lab state before the test, try 15: fail |
| 77.056 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 77.057 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 77.057 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 77.057 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 77.057 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 77.057 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 77.057 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 77.057 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 77.057 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 77.057 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 77.057 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 77.057 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 77.057 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 79.058 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 79.058 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 79.058 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 79.058 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 79.058 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 79.058 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 79.058 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 79.058 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 79.058 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 79.058 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 79.058 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 79.058 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 79.058 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.782 | state | lab state before the test, try 16: fail |
| 81.055 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 81.055 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 81.055 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 81.055 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 81.055 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 81.055 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 81.055 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 81.055 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 81.055 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 81.055 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 81.055 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 81.055 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 81.055 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 83.057 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 83.057 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 83.057 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 83.057 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 83.057 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 83.057 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 83.057 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 83.057 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 83.057 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 83.057 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 83.057 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 83.057 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 83.057 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 85.059 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 85.059 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 85.059 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 85.059 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 85.059 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 85.059 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 85.059 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 85.060 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 85.060 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 85.060 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 85.060 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 85.060 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 85.060 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.130 | state | lab state before the test, try 17: fail |
| 87.062 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 87.062 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 87.062 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 87.062 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 87.062 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 87.062 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 87.062 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 87.062 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 87.062 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 87.062 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 87.062 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 87.062 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 87.062 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 89.064 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 89.064 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 89.064 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 89.064 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 89.064 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 89.064 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 89.064 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 89.064 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 89.064 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 89.064 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 89.064 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 89.064 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 89.064 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 91.066 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 91.066 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 91.066 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 91.066 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 91.066 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 91.066 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 91.066 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 91.067 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 91.067 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 91.067 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 91.067 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 91.067 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 91.067 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 91.465 | state | lab state before the test, try 18: fail |
| 93.071 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 93.071 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 93.071 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 93.071 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 93.071 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 93.071 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 93.071 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 93.071 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 93.071 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 93.071 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 93.071 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 93.071 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 93.071 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 95.073 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 95.073 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 95.073 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 95.073 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 95.073 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 95.073 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 95.073 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 95.073 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 95.073 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 95.073 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 95.073 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 95.073 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 95.073 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.811 | state | lab state before the test, try 19: fail |
| 97.080 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 97.081 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 97.081 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 97.081 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 97.081 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 97.081 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 97.081 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 97.081 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 97.081 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 97.081 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 97.081 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 97.081 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 97.081 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 99.082 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 99.083 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 99.083 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 99.083 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 99.083 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 99.083 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 99.083 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 99.083 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 99.083 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 99.083 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 99.083 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 99.083 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 99.083 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 101.085 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 101.085 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 101.085 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 101.085 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 101.085 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 101.085 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 101.085 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 101.085 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 101.085 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 101.085 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 101.085 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 101.085 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 101.085 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.159 | state | lab state before the test, try 20: fail |
| 103.087 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 103.087 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 103.087 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 103.087 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 103.087 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 103.087 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 103.087 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 103.087 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 103.087 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 103.087 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 103.087 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 103.087 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 103.087 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 105.089 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 105.089 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 105.089 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 105.089 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 105.089 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 105.089 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 105.089 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 105.089 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 105.089 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 105.089 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 105.089 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 105.089 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 105.089 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 107.091 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 107.091 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 107.091 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 107.091 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 107.091 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 107.091 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 107.091 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 107.092 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 107.092 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 107.092 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 107.092 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 107.092 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 107.092 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 107.516 | state | lab state before the test, try 21: fail |
| 109.087 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 109.087 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 109.087 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 109.087 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 109.087 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 109.087 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 109.087 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 109.087 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 109.087 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 109.087 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 109.087 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 109.087 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 109.087 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 111.089 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 111.089 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 111.089 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 111.089 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 111.089 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 111.089 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 111.089 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 111.089 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 111.089 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 111.089 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 111.089 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 111.089 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 111.089 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.865 | state | lab state before the test, try 22: fail |
| 113.087 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 113.088 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 113.088 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 113.088 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 113.088 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 113.088 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 113.088 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 113.088 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 113.088 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 113.088 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 113.088 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 113.088 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 113.088 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 115.089 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 115.090 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 115.090 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 115.090 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 115.090 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 115.090 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 115.090 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 115.090 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 115.090 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 115.090 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 115.090 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 115.090 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 115.090 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 117.091 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 117.091 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 117.092 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 117.092 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 117.092 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 117.092 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 117.092 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 117.092 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 117.092 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 117.092 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 117.092 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 117.092 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 117.092 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.212 | state | lab state before the test, try 23: fail |
| 119.101 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 119.102 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 119.102 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 119.102 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 119.102 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 119.102 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 119.102 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 119.102 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 119.102 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 119.102 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 119.102 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 119.102 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 119.102 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 120.000 | state | start deadline of 120 s passed |
| 120.000 | stopped | captures and streams stopped |
| 120.001 | run error | The lab state checks did not pass within the 120 s start deadline |
| 120.023 | access-switch log | script,info networka secondary-reboot end |
| 120.046 | switch1 log | script,info networka secondary-reboot end |
| 120.089 | switch2 log | script,info networka secondary-reboot end |
| 120.094 | switch log | marker 'networka secondary-reboot end' written on access-switch, switch1, switch2 |
