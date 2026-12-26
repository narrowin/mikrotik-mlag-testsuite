# FAIL — baseline

Check forwarding in both directions between host1 behind the access switch and host2 on its MLAG bond. Check that flooded probes reach host1 once.

- The devices showed a state other than the expected one on try 23, the last before the 120 s start deadline: access-switch bridge\_port: expected {"forwarding": true}, observed {"forwarding": false}.
- The state before the test was not checked.
- The run stopped before the switch log window started, so the log rules are not judged.
- The run stopped: The lab state checks did not pass within the 120 s start deadline
- Frame-rate check peer-link-sync: switch1:eth1: no capture; switch2:eth1: no capture.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Steady traffic | host1:eth1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Steady traffic | host2:bond0 → host1:eth1 | 0 s | unmeasured | unmeasured | error |
| Steady traffic | host1:via-switch1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Steady traffic | host1:via-switch2 → host2:bond0 | 0 s | unmeasured | unmeasured | error |

## Frame-rate check · peer-link-sync

**error** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · no capture.
- switch2:eth1 · no capture.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -257.110 | switch2 log | interface,info ether3 link down |
| -257.110 | switch2 log | interface,info ether4 link down |
| -256.385 | switch2 log | bridge,stp ether2:0  learning |
| -256.385 | switch2 log | bridge,stp ether2:0  forwarding |
| -256.385 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| -256.385 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| -256.380 | switch2 log | interface,info access-switch link up |
| -256.375 | switch2 log | interface,info host2 link up |
| -256.367 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| -256.367 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| -256.367 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| -256.367 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -256.364 | switch2 log | bridge,stp host2:0  becomes Designated |
| -256.364 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -256.364 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| -256.364 | switch2 log | bridge,stp host2:0  learning |
| -256.364 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| -256.364 | switch2 log | bridge,stp host2:0  forwarding |
| -256.344 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| -256.344 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| -256.343 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| -256.343 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| -256.343 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| -256.343 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -256.343 | switch1 log | bridge,stp host2:0  becomes Designated |
| -256.343 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -256.343 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| -256.343 | switch1 log | bridge,stp host2:0  learning |
| -256.343 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| -256.343 | switch1 log | bridge,stp host2:0  forwarding |
| -256.300 | switch2 log | ssh,critical SSH host key regenerated: SHA256:6aJrbMKc31bv5HZ3yktUWFVHVi1KnfR/DHOQS7GaT9c= |
| -256.109 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| -256.109 | switch2 log | interface,info ether4 link up (speed 10G, full duplex) |
| -255.464 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -255.464 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -255.464 | switch1 log | bridge,stp access-switch:0  becomes Root |
| -255.464 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -255.464 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -255.464 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -255.464 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOT |
| -255.464 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| -255.464 | switch1 log | bridge,stp access-switch:0  learning |
| -255.464 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_RETIRED |
| -255.464 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -255.464 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| -255.464 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| -255.464 | switch1 log | bridge,stp access-switch:0  forwarding |
| -255.464 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| -255.464 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -255.463 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -255.463 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| -255.463 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| -255.463 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -255.463 | access-switch log | bridge,stp uplink:0  becomes Designated |
| -255.463 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| -255.463 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| -255.463 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -255.463 | access-switch log | bridge,stp ether4:0  becomes Designated |
| -255.463 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| -255.463 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_LEARN |
| -255.463 | access-switch log | bridge,stp ether4:0  learning |
| -255.463 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_FORWARD |
| -255.463 | access-switch log | bridge,stp ether4:0  forwarding |
| -255.461 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -255.461 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -255.461 | switch2 log | bridge,stp access-switch:0  becomes Root |
| -255.461 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -255.461 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -255.461 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -255.461 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOT |
| -255.461 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| -255.461 | switch2 log | bridge,stp access-switch:0  learning |
| -255.461 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_RETIRED |
| -255.461 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -255.461 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| -255.461 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| -255.461 | switch2 log | bridge,stp access-switch:0  forwarding |
| -255.461 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| -255.461 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -255.461 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -255.461 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| -255.461 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| -255.461 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| -255.461 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| -255.461 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -255.461 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| -255.401 | switch1 log | ssh,critical SSH host key regenerated: SHA256:quCADa9VmLr0WtioLFBdF/ZT6pq6DbEZ+LwFc0sLepM= |
| -255.370 | switch2 log | bridge,warning "bridge" peer failed to sync fdb: 02:00:00:21:01:02 vid: 0 - possible vlan misconfiguration |
| -254.497 | access-switch log | ssh,critical SSH host key regenerated: SHA256:1Y/i8kEsYtbQIxqgK5TBTKYcoHUq/zHINwYzKiIdlFI= |
| -254.390 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -254.390 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -254.390 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| -254.300 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| -253.499 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -253.389 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| -253.389 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| -253.299 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| -251.497 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -251.497 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -251.497 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -251.497 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -251.497 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -251.497 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -251.497 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -251.496 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -251.496 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -251.496 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -251.496 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -251.496 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -251.496 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -249.495 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -249.495 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -249.495 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -249.495 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -249.495 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -249.495 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -249.495 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -249.494 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -249.494 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -249.494 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -249.494 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -249.494 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -249.494 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -247.493 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -247.493 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -247.493 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -247.493 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -247.493 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -247.493 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -247.493 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -247.493 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -247.493 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -247.493 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -247.492 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -247.492 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -247.492 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -245.491 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -245.491 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -245.491 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -245.491 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -245.491 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -245.491 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -245.491 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -245.490 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -245.490 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -245.490 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -245.490 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -245.490 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -245.490 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -243.489 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -243.489 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -243.488 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -243.488 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -243.488 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -243.488 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -243.488 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -243.488 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -243.488 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -243.488 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -243.488 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -243.488 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -243.488 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -241.483 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -241.483 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -241.483 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -241.483 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -241.483 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -241.483 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -241.483 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -241.483 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -241.483 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -241.483 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -241.483 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -241.483 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -241.483 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -239.481 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -239.481 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -239.481 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -239.481 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -239.481 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -239.481 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -239.481 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -239.480 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -239.480 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -239.480 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -239.480 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -239.480 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -239.480 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -237.477 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -237.477 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -237.477 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -237.477 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -237.477 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -237.477 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -237.477 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -237.477 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -237.477 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -237.477 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -237.477 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -237.477 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -237.477 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -235.475 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -235.475 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -235.475 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -235.475 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -235.475 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -235.475 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -235.475 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -235.475 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -235.475 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -235.475 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -235.475 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -235.475 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -235.475 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -233.473 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -233.473 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -233.473 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -233.473 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -233.473 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -233.473 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -233.473 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -233.473 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -233.473 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -233.473 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -233.473 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -233.473 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -233.473 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -231.467 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -231.466 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -231.466 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -231.466 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -231.466 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -231.466 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -231.466 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -231.466 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -231.466 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -231.466 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -231.466 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -231.466 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -231.466 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -229.464 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -229.464 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -229.464 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -229.464 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -229.464 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -229.464 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -229.464 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -229.463 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -229.463 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -229.463 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -229.463 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -229.463 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -229.463 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -227.462 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -227.462 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -227.462 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -227.462 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -227.462 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -227.462 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -227.462 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -227.461 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -227.461 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -227.461 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -227.461 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -227.461 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -227.461 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -225.458 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -225.458 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -225.458 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -225.458 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -225.458 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -225.458 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -225.458 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -225.458 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -225.458 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -225.458 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -225.458 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -225.458 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -225.458 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -223.456 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -223.456 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -223.456 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -223.456 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -223.456 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -223.456 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -223.456 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -223.455 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -223.455 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -223.455 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -223.455 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -223.455 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -223.455 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -221.463 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -221.462 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -221.462 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -221.462 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -221.462 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -221.462 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -221.462 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -221.462 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -221.462 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -221.462 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -221.462 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -221.462 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -221.462 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -219.461 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -219.460 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -219.460 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -219.460 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -219.460 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -219.460 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -219.460 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -219.460 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -219.460 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -219.460 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -219.460 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -219.460 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -219.460 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -217.458 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -217.458 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -217.458 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -217.458 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -217.458 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -217.458 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -217.458 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -217.458 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -217.458 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -217.458 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -217.458 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -217.458 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -217.458 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -215.454 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -215.454 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -215.454 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -215.454 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -215.454 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -215.454 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -215.454 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -215.454 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -215.454 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -215.454 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -215.454 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -215.454 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -215.454 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -213.453 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -213.452 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -213.452 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -213.452 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -213.452 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -213.452 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -213.452 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -213.452 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -213.452 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -213.452 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -213.452 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -213.452 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -213.452 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -211.451 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -211.450 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -211.450 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -211.450 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -211.450 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -211.450 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -211.450 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -211.450 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -211.450 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -211.450 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -211.450 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -211.450 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -211.450 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -209.444 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -209.443 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -209.442 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -209.442 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -209.442 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -209.442 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -209.442 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -209.442 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -209.442 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -209.442 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -209.442 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -209.442 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -209.442 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -207.443 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -207.442 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -207.442 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -207.442 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -207.442 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -207.442 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -207.442 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -207.442 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -207.442 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -207.442 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -207.442 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -207.442 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -207.442 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -205.444 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -205.443 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -205.443 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -205.443 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -205.443 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -205.443 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -205.443 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -205.443 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -205.443 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -205.443 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -205.443 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -205.443 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -205.443 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -203.441 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -203.441 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -203.441 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -203.441 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -203.441 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -203.441 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -203.441 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -203.441 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -203.441 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -203.441 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -203.441 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -203.441 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -203.441 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -201.439 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -201.439 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -201.439 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -201.439 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -201.439 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -201.439 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -201.439 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -201.438 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -201.438 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -201.438 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -201.438 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -201.438 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -201.438 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -199.439 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -199.438 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -199.438 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -199.438 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -199.438 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -199.438 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -199.438 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -199.438 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -199.438 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -199.438 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -199.438 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -199.438 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -199.438 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -197.436 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -197.436 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -197.436 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -197.436 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -197.436 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -197.436 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -197.436 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -197.436 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -197.436 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -197.436 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -197.436 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -197.436 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -197.436 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -195.434 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -195.434 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -195.434 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -195.434 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -195.434 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -195.434 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -195.434 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -195.434 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -195.434 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -195.434 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -195.434 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -195.434 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -195.434 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -193.439 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -193.439 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -193.439 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -193.439 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -193.439 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -193.439 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -193.439 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -193.438 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -193.438 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -193.438 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -193.438 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -193.438 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -193.438 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -191.436 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -191.436 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -191.436 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -191.436 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -191.436 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -191.436 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -191.436 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -191.436 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -191.436 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -191.436 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -191.436 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -191.436 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -191.436 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -189.444 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -189.443 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -189.443 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -189.443 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -189.443 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -189.443 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -189.443 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -189.443 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -189.443 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -189.443 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -189.443 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -189.443 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -189.443 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -187.441 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -187.441 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -187.441 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -187.441 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -187.441 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -187.441 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -187.441 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -187.441 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -187.441 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -187.441 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -187.441 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -187.441 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -187.441 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -185.439 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -185.439 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -185.439 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -185.439 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -185.439 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -185.439 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -185.439 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -185.439 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -185.439 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -185.439 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -185.439 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -185.439 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -185.439 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -183.436 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -183.436 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -183.436 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -183.436 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -183.436 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -183.436 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -183.436 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -183.436 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -183.436 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -183.436 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -183.436 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -183.436 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -183.436 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -181.434 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -181.434 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -181.434 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -181.434 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -181.434 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -181.434 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -181.434 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -181.433 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -181.433 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -181.433 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -181.433 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -181.433 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -181.433 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -179.432 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -179.431 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -179.431 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -179.431 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -179.431 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -179.431 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -179.431 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -179.431 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -179.431 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -179.431 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -179.431 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -179.431 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -179.431 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -177.431 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -177.431 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -177.431 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -177.431 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -177.431 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -177.431 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -177.431 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -177.430 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -177.430 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -177.430 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -177.430 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -177.430 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -177.430 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -175.429 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -175.428 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -175.428 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -175.428 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -175.428 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -175.428 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -175.428 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -175.428 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -175.428 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -175.428 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -175.428 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -175.428 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -175.428 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -173.425 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -173.425 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -173.425 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -173.425 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -173.425 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -173.425 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -173.425 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -173.424 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -173.424 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -173.424 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -173.424 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -173.424 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -173.424 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -171.423 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -171.423 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -171.423 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -171.423 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -171.423 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -171.423 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -171.423 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -171.422 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -171.422 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -171.422 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -171.422 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -171.422 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -171.422 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -169.421 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -169.420 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -169.420 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -169.420 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -169.420 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -169.420 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -169.420 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -169.420 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -169.420 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -169.420 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -169.420 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -169.420 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -169.420 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -167.415 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -167.415 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -167.415 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -167.415 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -167.415 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -167.415 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -167.415 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -167.414 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -167.414 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -167.414 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -167.414 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -167.414 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -167.414 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -165.413 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -165.413 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -165.413 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -165.413 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -165.413 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -165.413 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -165.413 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -165.412 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -165.412 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -165.412 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -165.412 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -165.412 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -165.412 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -163.411 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -163.411 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -163.411 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -163.411 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -163.411 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -163.411 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -163.411 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -163.410 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -163.410 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -163.410 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -163.410 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -163.410 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -163.410 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -161.407 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -161.407 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -161.407 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -161.407 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -161.407 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -161.407 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -161.407 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -161.407 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -161.407 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -161.407 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -161.407 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -161.407 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -161.407 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -159.405 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -159.405 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -159.405 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -159.405 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -159.405 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -159.405 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -159.405 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -159.405 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -159.405 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -159.405 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -159.405 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -159.405 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -159.405 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -157.396 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -157.396 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -157.396 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -157.396 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -157.396 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -157.396 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -157.396 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -157.395 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -157.395 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -157.395 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -157.395 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -157.395 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -157.395 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -155.394 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -155.394 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -155.394 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -155.394 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -155.394 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -155.394 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -155.394 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -155.393 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -155.393 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -155.393 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -155.393 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -155.393 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -155.393 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -153.392 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -153.392 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -153.392 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -153.392 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -153.392 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -153.392 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -153.392 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -153.392 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -153.392 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -153.392 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -153.392 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -153.392 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -153.391 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -151.385 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -151.385 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -151.385 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -151.385 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -151.385 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -151.385 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -151.385 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -151.384 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -151.384 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -151.384 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -151.384 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -151.384 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -151.384 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -149.383 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -149.383 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -149.383 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -149.383 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -149.383 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -149.383 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -149.383 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -149.383 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -149.383 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -149.383 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -149.383 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -149.383 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -149.383 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -147.381 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -147.381 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -147.381 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -147.381 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -147.381 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -147.381 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -147.381 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -147.381 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -147.381 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -147.381 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -147.381 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -147.380 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -147.380 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -145.379 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -145.379 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -145.379 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -145.379 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -145.379 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -145.379 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -145.379 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -145.379 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -145.379 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -145.379 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -145.379 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -145.379 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -145.379 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -143.377 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -143.377 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -143.377 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -143.377 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -143.377 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -143.377 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -143.377 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -143.376 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -143.376 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -143.376 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -143.376 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -143.376 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -143.376 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -141.382 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -141.381 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -141.381 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -141.381 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -141.381 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -141.381 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -141.381 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -141.381 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -141.381 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -141.381 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -141.381 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -141.381 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -141.381 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -139.379 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -139.379 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -139.379 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -139.379 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -139.379 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -139.379 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -139.379 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -139.379 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -139.379 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -139.379 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -139.379 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -139.379 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -139.379 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -137.377 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -137.376 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -137.376 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -137.376 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -137.376 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -137.376 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -137.376 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -137.376 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -137.376 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -137.376 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -137.376 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -137.376 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -137.376 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -135.383 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -135.383 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -135.383 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -135.383 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -135.383 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -135.383 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -135.383 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -135.383 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -135.383 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -135.383 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -135.383 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -135.383 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -135.383 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -133.381 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -133.381 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -133.381 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -133.381 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -133.381 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -133.381 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -133.381 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -133.381 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -133.381 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -133.381 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -133.381 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -133.381 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -133.381 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -131.379 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -131.379 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -131.379 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -131.379 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -131.379 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -131.379 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -131.379 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -131.379 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -131.379 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -131.379 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -131.379 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -131.379 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -131.379 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -129.378 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -129.378 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -129.378 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -129.378 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -129.378 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -129.378 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -129.378 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -129.378 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -129.378 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -129.378 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -129.378 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -129.378 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -129.378 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -127.376 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -127.375 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -127.375 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -127.375 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -127.375 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -127.375 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -127.375 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -127.375 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -127.375 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -127.375 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -127.375 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -127.375 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -127.375 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -125.376 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -125.376 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -125.376 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -125.376 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -125.376 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -125.376 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -125.376 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -125.376 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -125.376 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -125.376 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -125.376 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -125.376 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -125.376 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -123.650 | access-switch log | script,info networka access-switch-reboot end |
| -123.615 | switch1 log | script,info networka access-switch-reboot end |
| -123.585 | switch2 log | script,info networka access-switch-reboot end |
| -123.377 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -123.376 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -123.376 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -123.376 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -123.376 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -123.376 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -123.376 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -123.376 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -123.376 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -123.376 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -123.376 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -123.376 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -123.376 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -121.381 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -121.381 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -121.381 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -121.381 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -121.381 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -121.381 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -121.381 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -121.380 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -121.380 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -121.380 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -121.380 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -121.380 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -121.380 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -119.379 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -119.379 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -119.379 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -119.379 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -119.379 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -119.379 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -119.379 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -119.379 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -119.379 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -119.379 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -119.379 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -119.379 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -119.379 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -117.377 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -117.377 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -117.377 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -117.377 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -117.377 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -117.377 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -117.377 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -117.377 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -117.377 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -117.377 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -117.377 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -117.377 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -117.377 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -115.383 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -115.383 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -115.383 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -115.383 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -115.383 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -115.383 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -115.383 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -115.383 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -115.383 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -115.383 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -115.383 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -115.383 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -115.383 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -113.381 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -113.381 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -113.381 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -113.381 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -113.381 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -113.381 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -113.381 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -113.381 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -113.381 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -113.381 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -113.381 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -113.381 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -113.381 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -111.379 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -111.379 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -111.379 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -111.379 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -111.379 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -111.379 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -111.379 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -111.379 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -111.379 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -111.379 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -111.379 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -111.379 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -111.379 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -109.381 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -109.380 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -109.380 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -109.380 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -109.380 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -109.380 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -109.380 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -109.380 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -109.380 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -109.380 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -109.380 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -109.380 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -109.380 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -107.379 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -107.379 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -107.379 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -107.379 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -107.379 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -107.379 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -107.379 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -107.379 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -107.379 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -107.379 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -107.379 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -107.379 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -107.379 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -105.384 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -105.384 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -105.384 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -105.384 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -105.384 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -105.384 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -105.384 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -105.383 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -105.383 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -105.383 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -105.383 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -105.383 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -105.383 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -103.381 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -103.381 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -103.381 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -103.381 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -103.381 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -103.381 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -103.381 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -103.381 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -103.381 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -103.381 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -103.381 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -103.381 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -103.381 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -101.379 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -101.379 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -101.379 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -101.379 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -101.379 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -101.379 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -101.379 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -101.379 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -101.379 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -101.379 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -101.379 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -101.379 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -101.379 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -99.381 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -99.380 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -99.380 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -99.380 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -99.380 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -99.380 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -99.380 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -99.380 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -99.380 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -99.380 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -99.380 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -99.380 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -99.380 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -97.378 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -97.378 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -97.378 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -97.378 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -97.378 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -97.378 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -97.378 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -97.378 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -97.378 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -97.378 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -97.378 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -97.378 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -97.378 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -95.376 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -95.376 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -95.376 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -95.376 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -95.376 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -95.376 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -95.376 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -95.376 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -95.376 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -95.376 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -95.376 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -95.376 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -95.376 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -93.381 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -93.381 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -93.381 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -93.381 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -93.381 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -93.381 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -93.381 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -93.380 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -93.380 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -93.380 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -93.380 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -93.380 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -93.380 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -91.380 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -91.379 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -91.379 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -91.379 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -91.379 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -91.379 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -91.379 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -91.379 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -91.379 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -91.379 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -91.379 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -91.379 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -91.379 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -89.383 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -89.383 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -89.383 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -89.383 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -89.383 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -89.383 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -89.383 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -89.383 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -89.383 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -89.383 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -89.383 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -89.382 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -89.382 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -87.380 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -87.380 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -87.380 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -87.380 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -87.380 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -87.380 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -87.380 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -87.380 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -87.380 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -87.380 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -87.380 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -87.380 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -87.380 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -85.379 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -85.378 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -85.378 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -85.378 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -85.378 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -85.378 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -85.378 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -85.378 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -85.378 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -85.378 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -85.378 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -85.378 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -85.378 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -83.378 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -83.378 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -83.378 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -83.378 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -83.378 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -83.378 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -83.378 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -83.378 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -83.378 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -83.378 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -83.378 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -83.378 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -83.378 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -81.376 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -81.376 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -81.376 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -81.376 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -81.376 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -81.376 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -81.376 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -81.375 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -81.375 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -81.375 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -81.375 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -81.375 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -81.375 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -79.375 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -79.375 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -79.375 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -79.375 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -79.375 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -79.375 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -79.375 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -79.374 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -79.374 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -79.374 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -79.374 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -79.374 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -79.374 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -77.373 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -77.372 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -77.372 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -77.372 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -77.372 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -77.372 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -77.372 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -77.372 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -77.372 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -77.372 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -77.372 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -77.372 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -77.372 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -75.371 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -75.370 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -75.370 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -75.370 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -75.370 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -75.370 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -75.370 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -75.370 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -75.370 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -75.370 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -75.370 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -75.370 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -75.370 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -73.371 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -73.370 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -73.370 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -73.370 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -73.370 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -73.370 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -73.370 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -73.370 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -73.370 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -73.370 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -73.370 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -73.370 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -73.370 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -71.370 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -71.370 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -71.370 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -71.370 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -71.370 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -71.370 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -71.370 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -71.369 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -71.369 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -71.369 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -71.369 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -71.369 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -71.369 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -69.368 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -69.367 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -69.367 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -69.367 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -69.367 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -69.367 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -69.367 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -69.367 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -69.367 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -69.367 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -69.367 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -69.367 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -69.367 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -67.367 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -67.366 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -67.366 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -67.366 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -67.366 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -67.366 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -67.366 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -67.366 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -67.366 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -67.366 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -67.366 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -67.366 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -67.366 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -65.365 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -65.365 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -65.365 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -65.365 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -65.365 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -65.365 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -65.365 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -65.365 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -65.365 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -65.365 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -65.365 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -65.364 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -65.364 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -63.363 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -63.363 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -63.363 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -63.363 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -63.363 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -63.363 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -63.363 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -63.362 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -63.362 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -63.362 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -63.362 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -63.362 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -63.362 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -61.357 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -61.357 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -61.357 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -61.357 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -61.357 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -61.357 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -61.357 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -61.357 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -61.357 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -61.357 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -61.357 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -61.357 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -61.357 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -59.355 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -59.355 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -59.355 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -59.355 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -59.355 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -59.355 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -59.355 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -59.355 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -59.355 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -59.355 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -59.355 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -59.355 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -59.355 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -57.347 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -57.347 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -57.347 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -57.347 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -57.347 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -57.347 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -57.347 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -57.346 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -57.346 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -57.346 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -57.346 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -57.346 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -57.346 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -55.348 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -55.348 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -55.348 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -55.348 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -55.348 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -55.348 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -55.348 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -55.348 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -55.348 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -55.348 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -55.348 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -55.347 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -55.347 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -53.346 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -53.346 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -53.346 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -53.346 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -53.346 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -53.346 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -53.346 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -53.345 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -53.345 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -53.345 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -53.345 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -53.345 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -53.345 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -51.340 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -51.340 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -51.340 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -51.340 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -51.340 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -51.340 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -51.340 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -51.340 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -51.340 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -51.340 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -51.340 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -51.340 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -51.340 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -49.339 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -49.338 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -49.338 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -49.338 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -49.338 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -49.338 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -49.338 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -49.338 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -49.338 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -49.338 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -49.338 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -49.338 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -49.338 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -47.337 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -47.336 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -47.336 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -47.336 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -47.336 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -47.336 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -47.336 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -47.336 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -47.336 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -47.336 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -47.336 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -47.336 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -47.336 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -45.341 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -45.341 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -45.341 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -45.341 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -45.341 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -45.341 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -45.341 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -45.341 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -45.341 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -45.341 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -45.341 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -45.341 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -45.341 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -43.340 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -43.339 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -43.339 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -43.339 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -43.339 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -43.339 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -43.339 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -43.339 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -43.339 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -43.339 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -43.339 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -43.339 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -43.339 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -41.338 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -41.338 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -41.338 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -41.338 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -41.338 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -41.338 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -41.338 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -41.337 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -41.337 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -41.337 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -41.337 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -41.337 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -41.337 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -39.343 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -39.343 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -39.343 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -39.343 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -39.343 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -39.343 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -39.343 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -39.342 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -39.342 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -39.342 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -39.342 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -39.342 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -39.342 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -37.341 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -37.340 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -37.340 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -37.340 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -37.340 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -37.340 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -37.340 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -37.340 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -37.340 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -37.340 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -37.340 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -37.340 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -37.340 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -35.336 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -35.336 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -35.336 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -35.336 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -35.336 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -35.336 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -35.336 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -35.336 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -35.336 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -35.336 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -35.336 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -35.336 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -35.336 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -33.334 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -33.334 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -33.334 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -33.334 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -33.334 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -33.334 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -33.334 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -33.334 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -33.334 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -33.334 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -33.334 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -33.334 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -33.334 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -31.332 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -31.332 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -31.332 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -31.332 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -31.332 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -31.332 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -31.332 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -31.331 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -31.331 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -31.331 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -31.331 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -31.331 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -31.331 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -29.330 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -29.330 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -29.330 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -29.330 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -29.330 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -29.330 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -29.330 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -29.330 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -29.330 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -29.330 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -29.330 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -29.330 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -29.330 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -27.329 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -27.329 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -27.329 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -27.329 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -27.329 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -27.329 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -27.329 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -27.328 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -27.328 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -27.328 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -27.328 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -27.328 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -27.328 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -25.327 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -25.327 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -25.327 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -25.327 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -25.327 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -25.327 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -25.326 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -25.326 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -25.326 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -25.326 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -25.326 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -25.326 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -25.326 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -23.330 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -23.330 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -23.330 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -23.330 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -23.330 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -23.330 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -23.330 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -23.330 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -23.330 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -23.330 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -23.330 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -23.330 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -23.330 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.329 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -21.329 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -21.329 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -21.329 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -21.329 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -21.329 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.329 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.328 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -21.328 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -21.328 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -21.328 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -21.328 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.328 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -19.332 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -19.332 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -19.332 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -19.332 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -19.332 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -19.332 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -19.332 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -19.332 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -19.332 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -19.332 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -19.332 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -19.332 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -19.332 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.330 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -17.330 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -17.330 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -17.330 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -17.330 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -17.330 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.330 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.329 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -17.329 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -17.329 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -17.329 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -17.329 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.329 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -15.328 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -15.328 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -15.328 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -15.328 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -15.328 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -15.328 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -15.328 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -15.327 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -15.327 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -15.327 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -15.327 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -15.327 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -15.327 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -13.325 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -13.325 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -13.325 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -13.325 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -13.325 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -13.325 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -13.325 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -13.325 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -13.325 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -13.325 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -13.325 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -13.325 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -13.325 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -11.323 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -11.323 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -11.323 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -11.323 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -11.323 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -11.323 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -11.323 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -11.323 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -11.323 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -11.323 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -11.323 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -11.323 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -11.323 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -9.321 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -9.321 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -9.321 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -9.321 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -9.321 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -9.321 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -9.321 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -9.320 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -9.320 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -9.320 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -9.320 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -9.320 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -9.320 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -7.319 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -7.319 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -7.319 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -7.319 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -7.319 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -7.319 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -7.319 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -7.318 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -7.318 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -7.318 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -7.318 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -7.318 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -7.318 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -5.317 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -5.317 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -5.317 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -5.317 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -5.317 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -5.317 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -5.317 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -5.316 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -5.316 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -5.316 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -5.316 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -5.316 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -5.316 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -3.320 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -3.320 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -3.320 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -3.320 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -3.320 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -3.320 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -3.320 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -3.320 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -3.320 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -3.320 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -3.320 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -3.320 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -3.320 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.833 | access-switch log | script,info networka access-uplink-member-loss end |
| -1.810 | switch1 log | script,info networka access-uplink-member-loss end |
| -1.783 | switch2 log | script,info networka access-uplink-member-loss end |
| -1.324 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -1.324 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -1.324 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -1.324 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -1.324 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -1.324 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.324 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.323 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -1.323 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -1.323 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -1.323 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -1.323 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.323 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.000 | test | baseline started in lab medium-mlag-rstp-access-root |
| 0.600 | state | lab state before the test, try 1: fail |
| 0.684 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.684 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.684 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 0.684 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 0.684 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 0.684 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.684 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.684 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.684 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 0.684 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 0.684 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 0.684 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.684 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 2.686 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.686 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.686 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 2.686 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 2.686 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 2.686 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 2.686 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 2.686 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.686 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 2.686 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 2.686 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 2.686 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 2.686 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 4.688 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.688 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.688 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.688 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 4.688 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 4.688 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 4.688 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 4.689 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.689 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.689 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 4.689 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 4.689 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 4.689 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.952 | state | lab state before the test, try 2: fail |
| 6.689 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.689 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.689 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 6.689 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 6.689 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 6.689 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 6.689 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 6.689 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.689 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 6.689 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 6.689 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 6.689 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 6.689 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 8.691 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.691 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.691 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 8.691 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 8.691 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 8.691 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 8.691 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 8.691 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.691 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 8.691 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 8.691 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 8.691 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 8.691 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 10.693 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.693 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.693 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 10.693 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 10.693 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 10.693 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 10.693 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 10.693 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.693 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 10.694 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 10.694 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 10.694 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 10.694 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 11.301 | state | lab state before the test, try 3: fail |
| 12.690 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.690 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.690 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 12.690 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 12.690 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 12.690 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 12.690 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 12.690 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.690 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 12.690 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 12.690 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 12.690 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 12.690 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 14.692 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.692 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.692 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 14.692 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 14.692 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.692 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 14.692 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 14.693 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.693 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 14.693 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 14.693 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.693 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 14.693 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.651 | state | lab state before the test, try 4: fail |
| 16.689 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.689 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.689 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 16.689 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 16.689 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 16.689 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.689 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.689 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.689 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 16.689 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 16.689 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 16.689 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.689 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 18.691 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.691 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.691 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 18.691 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 18.691 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 18.691 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 18.691 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 18.691 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.691 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 18.691 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 18.691 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 18.691 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 18.691 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 20.693 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.693 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.693 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 20.693 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 20.693 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 20.693 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 20.693 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 20.693 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.693 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 20.694 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 20.694 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 20.694 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 20.694 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 22.005 | state | lab state before the test, try 5: fail |
| 22.691 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.692 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.692 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 22.692 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 22.692 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 22.692 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 22.692 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 22.692 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.692 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 22.692 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 22.692 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 22.692 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 22.692 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 24.694 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.694 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.694 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 24.694 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 24.694 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 24.694 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 24.694 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 24.694 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.694 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 24.694 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 24.694 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 24.694 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 24.694 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 26.695 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.696 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.696 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 26.696 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 26.696 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 26.696 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 26.696 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 26.696 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.696 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 26.696 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 26.696 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 26.696 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 26.696 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 27.353 | state | lab state before the test, try 6: fail |
| 28.703 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.704 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.704 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 28.704 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 28.704 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 28.704 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 28.704 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 28.704 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.704 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 28.704 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 28.704 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 28.704 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 28.704 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.705 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.706 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.706 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 30.706 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 30.706 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 30.706 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.706 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.706 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.706 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 30.706 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 30.706 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 30.706 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.706 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.701 | state | lab state before the test, try 7: fail |
| 32.706 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.706 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.706 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 32.706 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 32.706 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 32.706 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.706 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.707 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.707 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 32.707 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 32.707 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 32.707 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.707 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 34.708 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.709 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.709 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 34.709 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 34.709 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 34.709 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 34.709 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 34.709 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.709 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 34.709 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 34.709 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 34.709 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 34.709 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.711 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.711 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.711 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 36.711 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 36.711 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 36.711 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.711 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.711 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.711 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 36.711 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 36.711 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 36.711 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.711 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.059 | state | lab state before the test, try 8: fail |
| 38.714 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.714 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.714 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 38.714 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 38.714 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 38.714 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.714 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.715 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.715 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 38.715 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 38.715 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 38.715 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.715 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.716 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.717 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.717 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 40.717 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 40.717 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 40.717 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.717 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.717 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.717 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 40.717 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 40.717 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 40.717 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.717 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.719 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.719 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.719 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 42.719 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 42.719 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 42.719 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.719 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.719 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.719 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 42.719 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 42.719 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 42.719 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.719 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 43.398 | state | lab state before the test, try 9: fail |
| 44.719 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.720 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.720 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 44.720 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 44.720 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 44.720 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 44.720 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 44.720 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.720 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 44.720 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 44.720 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 44.720 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 44.720 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.722 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.722 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.722 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 46.722 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 46.722 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 46.722 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.722 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.722 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.722 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 46.722 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 46.722 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 46.722 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.722 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.721 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.722 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.722 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.722 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 48.722 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 48.722 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.722 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.722 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.722 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.722 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 48.722 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 48.722 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.722 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.747 | state | lab state before the test, try 10: fail |
| 50.724 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.724 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.724 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 50.724 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 50.724 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 50.724 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 50.724 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 50.724 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.724 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 50.724 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 50.724 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 50.724 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 50.724 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.725 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.725 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.725 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 52.725 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 52.725 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 52.725 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.725 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.726 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.726 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 52.726 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 52.726 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 52.726 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.726 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.105 | state | lab state before the test, try 11: fail |
| 54.729 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 54.729 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 54.729 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 54.729 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 54.729 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 54.729 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.729 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.730 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 54.730 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 54.730 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 54.730 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 54.730 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.730 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.730 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 56.731 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 56.731 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 56.731 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 56.731 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 56.731 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.731 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.731 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 56.731 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 56.731 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 56.731 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 56.731 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.731 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.732 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 58.733 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 58.733 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 58.733 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 58.733 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 58.733 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.733 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.733 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 58.733 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 58.733 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 58.733 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 58.733 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.733 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 59.457 | state | lab state before the test, try 12: fail |
| 60.726 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 60.726 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 60.726 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 60.726 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 60.726 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 60.726 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 60.726 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 60.726 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 60.726 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 60.726 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 60.726 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 60.726 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 60.726 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.727 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 62.727 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 62.727 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 62.727 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 62.727 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 62.727 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.727 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.727 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 62.727 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 62.727 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 62.727 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 62.727 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.727 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.734 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 64.734 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 64.734 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 64.734 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 64.734 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 64.734 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.734 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.734 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 64.734 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 64.734 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 64.734 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 64.734 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.734 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.804 | state | lab state before the test, try 13: fail |
| 66.736 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 66.736 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 66.736 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 66.736 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 66.736 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 66.736 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 66.736 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 66.737 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 66.737 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 66.737 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 66.737 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 66.737 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 66.737 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.738 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 68.738 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 68.738 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 68.738 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 68.738 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 68.739 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.739 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.739 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 68.739 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 68.739 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 68.739 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 68.739 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.739 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.143 | state | lab state before the test, try 14: fail |
| 70.738 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 70.739 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 70.739 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 70.739 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 70.739 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 70.739 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.739 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.739 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 70.739 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 70.739 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 70.739 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 70.739 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.739 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.740 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 72.740 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 72.740 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 72.740 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 72.740 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 72.740 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.740 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.741 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 72.741 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 72.741 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 72.741 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 72.741 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.741 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.742 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 74.743 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 74.743 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 74.743 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 74.743 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 74.743 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.743 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.743 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 74.743 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 74.743 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 74.743 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 74.743 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.743 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 75.491 | state | lab state before the test, try 15: fail |
| 76.738 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 76.739 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 76.739 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 76.739 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 76.739 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 76.739 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 76.739 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 76.739 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 76.739 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 76.739 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 76.739 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 76.739 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 76.739 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.740 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 78.740 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 78.740 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 78.740 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 78.740 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 78.740 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.740 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.741 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 78.741 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 78.741 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 78.741 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 78.741 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.741 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.742 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 80.743 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 80.743 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 80.743 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 80.743 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 80.743 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.743 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.743 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 80.743 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 80.743 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 80.743 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 80.743 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.743 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.839 | state | lab state before the test, try 16: fail |
| 82.744 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 82.744 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 82.744 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 82.744 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 82.744 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 82.744 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 82.744 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 82.744 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 82.744 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 82.744 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 82.745 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 82.745 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 82.745 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 84.746 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 84.746 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 84.746 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 84.746 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 84.746 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 84.746 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 84.746 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 84.747 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 84.747 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 84.747 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 84.747 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 84.747 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 84.747 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.179 | state | lab state before the test, try 17: fail |
| 86.752 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 86.752 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 86.752 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 86.752 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 86.752 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 86.752 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.752 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.752 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 86.752 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 86.752 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 86.752 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 86.752 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.752 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 88.754 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 88.754 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 88.754 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 88.754 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 88.754 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 88.754 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 88.754 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 88.754 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 88.754 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 88.754 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 88.754 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 88.754 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 88.754 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 90.756 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 90.756 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 90.756 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 90.756 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 90.756 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 90.756 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 90.756 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 90.757 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 90.757 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 90.757 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 90.757 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 90.757 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 90.757 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 91.527 | state | lab state before the test, try 18: fail |
| 92.759 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 92.759 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 92.759 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 92.759 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 92.759 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 92.759 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 92.759 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 92.760 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 92.760 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 92.760 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 92.760 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 92.760 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 92.760 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 94.761 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 94.761 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 94.761 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 94.761 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 94.761 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 94.761 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 94.761 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 94.762 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 94.762 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 94.762 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 94.762 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 94.762 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 94.762 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.763 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 96.763 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 96.763 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 96.763 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 96.763 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 96.763 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.763 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.763 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 96.763 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 96.763 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 96.763 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 96.763 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.763 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.876 | state | lab state before the test, try 19: fail |
| 98.756 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 98.757 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 98.757 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 98.757 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 98.757 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 98.757 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 98.757 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 98.757 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 98.757 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 98.757 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 98.757 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 98.757 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 98.757 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 100.759 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 100.759 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 100.759 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 100.759 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 100.759 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 100.759 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 100.759 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 100.759 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 100.759 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 100.759 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 100.759 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 100.759 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 100.759 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.213 | state | lab state before the test, try 20: fail |
| 102.762 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 102.762 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 102.762 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 102.762 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 102.762 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 102.762 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.762 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.762 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 102.762 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 102.762 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 102.762 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 102.762 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.762 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 104.764 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 104.764 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 104.764 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 104.764 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 104.764 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 104.764 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 104.764 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 104.764 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 104.764 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 104.764 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 104.764 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 104.764 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 104.764 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 106.766 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 106.766 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 106.766 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 106.766 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 106.766 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 106.766 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 106.766 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 106.767 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 106.767 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 106.767 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 106.767 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 106.767 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 106.767 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 107.560 | state | lab state before the test, try 21: fail |
| 108.770 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 108.770 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 108.770 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 108.770 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 108.770 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 108.770 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 108.770 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 108.770 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 108.770 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 108.770 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 108.771 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 108.771 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 108.771 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 110.772 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 110.772 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 110.772 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 110.772 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 110.772 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 110.772 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 110.772 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 110.773 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 110.773 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 110.773 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 110.773 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 110.773 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 110.773 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.768 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 112.770 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 112.770 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 112.770 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 112.770 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 112.770 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.770 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.770 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 112.770 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 112.770 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 112.770 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 112.770 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.770 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.900 | state | lab state before the test, try 22: fail |
| 114.769 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 114.769 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 114.769 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 114.769 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 114.769 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 114.769 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 114.769 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 114.769 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 114.769 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 114.769 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 114.769 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 114.769 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 114.769 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 116.770 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 116.770 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 116.770 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 116.770 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 116.770 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 116.770 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 116.770 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 116.770 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 116.770 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 116.770 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 116.770 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 116.770 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 116.770 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.238 | state | lab state before the test, try 23: fail |
| 118.766 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 118.767 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 118.767 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 118.767 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 118.767 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 118.767 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.767 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.767 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 118.767 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 118.767 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 118.767 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 118.767 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.767 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 120.000 | state | start deadline of 120 s passed |
| 120.000 | stopped | captures and streams stopped |
| 120.001 | run error | The lab state checks did not pass within the 120 s start deadline |
| 120.023 | access-switch log | script,info networka baseline end |
| 120.059 | switch1 log | script,info networka baseline end |
| 120.084 | switch2 log | script,info networka baseline end |
| 120.085 | switch log | marker 'networka baseline end' written on access-switch, switch1, switch2 |
