# FAIL — access-uplink-member-loss

Disconnect and reconnect the cable between the access switch and the MLAG primary, and measure all four host streams.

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
| Primary access uplink cable disconnected | host1:eth1 → host2:bond0 | 1 s | unmeasured | unmeasured | error |
| Primary access uplink cable disconnected | host2:bond0 → host1:eth1 | 1 s | unmeasured | unmeasured | error |
| Primary access uplink cable disconnected | host1:via-switch1 → host2:bond0 | 1 s | unmeasured | unmeasured | error |
| Primary access uplink cable disconnected | host1:via-switch2 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Primary access uplink cable reconnected | host1:eth1 → host2:bond0 | 4 s | unmeasured | unmeasured | error |
| Primary access uplink cable reconnected | host2:bond0 → host1:eth1 | 4 s | unmeasured | unmeasured | error |
| Primary access uplink cable reconnected | host1:via-switch1 → host2:bond0 | 4 s | unmeasured | unmeasured | error |
| Primary access uplink cable reconnected | host1:via-switch2 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Uplink recovery | host1:eth1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Uplink recovery | host2:bond0 → host1:eth1 | 0 s | unmeasured | unmeasured | error |
| Uplink recovery | host1:via-switch1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Uplink recovery | host1:via-switch2 → host2:bond0 | 0 s | unmeasured | unmeasured | error |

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
| -135.254 | switch2 log | interface,info ether3 link down |
| -135.254 | switch2 log | interface,info ether4 link down |
| -134.530 | switch2 log | bridge,stp ether2:0  learning |
| -134.529 | switch2 log | bridge,stp ether2:0  forwarding |
| -134.529 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| -134.529 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| -134.525 | switch2 log | interface,info access-switch link up |
| -134.520 | switch2 log | interface,info host2 link up |
| -134.511 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| -134.511 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| -134.511 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| -134.511 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -134.509 | switch2 log | bridge,stp host2:0  becomes Designated |
| -134.509 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -134.509 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| -134.509 | switch2 log | bridge,stp host2:0  learning |
| -134.509 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| -134.509 | switch2 log | bridge,stp host2:0  forwarding |
| -134.489 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| -134.489 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| -134.488 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| -134.488 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| -134.488 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| -134.488 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -134.487 | switch1 log | bridge,stp host2:0  becomes Designated |
| -134.487 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -134.487 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| -134.487 | switch1 log | bridge,stp host2:0  learning |
| -134.487 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| -134.487 | switch1 log | bridge,stp host2:0  forwarding |
| -134.445 | switch2 log | ssh,critical SSH host key regenerated: SHA256:6aJrbMKc31bv5HZ3yktUWFVHVi1KnfR/DHOQS7GaT9c= |
| -134.253 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| -134.253 | switch2 log | interface,info ether4 link up (speed 10G, full duplex) |
| -133.609 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -133.609 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -133.609 | switch1 log | bridge,stp access-switch:0  becomes Root |
| -133.609 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -133.609 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -133.609 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -133.609 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOT |
| -133.609 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| -133.608 | switch1 log | bridge,stp access-switch:0  learning |
| -133.608 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_RETIRED |
| -133.608 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -133.608 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| -133.608 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| -133.608 | switch1 log | bridge,stp access-switch:0  forwarding |
| -133.608 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| -133.608 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -133.608 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -133.608 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| -133.608 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| -133.608 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -133.608 | access-switch log | bridge,stp uplink:0  becomes Designated |
| -133.608 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| -133.608 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| -133.608 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -133.608 | access-switch log | bridge,stp ether4:0  becomes Designated |
| -133.608 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| -133.608 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_LEARN |
| -133.607 | access-switch log | bridge,stp ether4:0  learning |
| -133.607 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_FORWARD |
| -133.607 | access-switch log | bridge,stp ether4:0  forwarding |
| -133.606 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -133.606 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -133.606 | switch2 log | bridge,stp access-switch:0  becomes Root |
| -133.606 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -133.606 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -133.606 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -133.606 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOT |
| -133.606 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| -133.606 | switch2 log | bridge,stp access-switch:0  learning |
| -133.606 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_RETIRED |
| -133.606 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -133.606 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| -133.606 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| -133.606 | switch2 log | bridge,stp access-switch:0  forwarding |
| -133.606 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| -133.606 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -133.606 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -133.606 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| -133.606 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| -133.606 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| -133.605 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| -133.605 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -133.605 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| -133.545 | switch1 log | ssh,critical SSH host key regenerated: SHA256:quCADa9VmLr0WtioLFBdF/ZT6pq6DbEZ+LwFc0sLepM= |
| -133.515 | switch2 log | bridge,warning "bridge" peer failed to sync fdb: 02:00:00:21:01:02 vid: 0 - possible vlan misconfiguration |
| -132.641 | access-switch log | ssh,critical SSH host key regenerated: SHA256:1Y/i8kEsYtbQIxqgK5TBTKYcoHUq/zHINwYzKiIdlFI= |
| -132.535 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -132.535 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -132.535 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| -132.445 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| -131.644 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -131.533 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| -131.533 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| -131.443 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| -129.641 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -129.641 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -129.641 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -129.641 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -129.641 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -129.641 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -129.641 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -129.641 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -129.641 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -129.641 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -129.641 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -129.641 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -129.641 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -127.639 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -127.639 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -127.639 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -127.639 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -127.639 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -127.639 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -127.639 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -127.639 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -127.639 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -127.639 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -127.639 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -127.638 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -127.638 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -125.638 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -125.637 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -125.637 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -125.637 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -125.637 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -125.637 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -125.637 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -125.637 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -125.637 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -125.637 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -125.637 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -125.637 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -125.637 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -123.635 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -123.635 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -123.635 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -123.635 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -123.635 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -123.635 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -123.635 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -123.635 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -123.635 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -123.635 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -123.635 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -123.635 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -123.635 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -121.633 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -121.633 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -121.633 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -121.633 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -121.633 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -121.633 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -121.633 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -121.633 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -121.633 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -121.633 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -121.633 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -121.633 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -121.633 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -119.628 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -119.627 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -119.627 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -119.627 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -119.627 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -119.627 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -119.627 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -119.627 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -119.627 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -119.627 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -119.627 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -119.627 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -119.627 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -117.625 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -117.625 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -117.625 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -117.625 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -117.625 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -117.625 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -117.625 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -117.625 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -117.625 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -117.625 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -117.625 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -117.625 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -117.625 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -115.622 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -115.621 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -115.621 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -115.621 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -115.621 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -115.621 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -115.621 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -115.621 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -115.621 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -115.621 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -115.621 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -115.621 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -115.621 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -113.620 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -113.619 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -113.619 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -113.619 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -113.619 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -113.619 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -113.619 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -113.619 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -113.619 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -113.619 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -113.619 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -113.619 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -113.619 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -111.618 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -111.618 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -111.618 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -111.618 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -111.618 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -111.618 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -111.618 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -111.617 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -111.617 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -111.617 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -111.617 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -111.617 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -111.617 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -109.611 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -109.611 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -109.611 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -109.611 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -109.611 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -109.611 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -109.611 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -109.610 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -109.610 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -109.610 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -109.610 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -109.610 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -109.610 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -107.609 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -107.608 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -107.608 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -107.608 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -107.608 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -107.608 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -107.608 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -107.608 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -107.608 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -107.608 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -107.608 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -107.608 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -107.608 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -105.606 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -105.606 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -105.606 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -105.606 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -105.606 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -105.606 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -105.606 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -105.606 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -105.606 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -105.606 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -105.606 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -105.606 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -105.606 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -103.603 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -103.602 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -103.602 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -103.602 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -103.602 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -103.602 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -103.602 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -103.602 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -103.602 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -103.602 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -103.602 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -103.602 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -103.602 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -101.600 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -101.600 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -101.600 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -101.600 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -101.600 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -101.600 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -101.600 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -101.600 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -101.600 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -101.600 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -101.600 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -101.600 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -101.600 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -99.607 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -99.607 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -99.607 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -99.607 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -99.607 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -99.607 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -99.607 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -99.606 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -99.606 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -99.606 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -99.606 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -99.606 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -99.606 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -97.605 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -97.604 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -97.604 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -97.604 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -97.604 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -97.604 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -97.604 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -97.604 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -97.604 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -97.604 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -97.604 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -97.604 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -97.604 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -95.603 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -95.602 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -95.602 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -95.602 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -95.602 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -95.602 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -95.602 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -95.602 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -95.602 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -95.602 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -95.602 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -95.602 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -95.602 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -93.599 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -93.598 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -93.598 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -93.598 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -93.598 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -93.598 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -93.598 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -93.598 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -93.598 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -93.598 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -93.598 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -93.598 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -93.598 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -91.597 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -91.597 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -91.597 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -91.597 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -91.597 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -91.597 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -91.597 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -91.596 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -91.596 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -91.596 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -91.596 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -91.596 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -91.596 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -89.595 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -89.595 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -89.595 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -89.595 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -89.595 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -89.595 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -89.595 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -89.594 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -89.594 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -89.594 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -89.594 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -89.594 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -89.594 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -87.588 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -87.587 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -87.587 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -87.587 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -87.587 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -87.587 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -87.587 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -87.586 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -87.586 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -87.586 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -87.586 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -87.586 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -87.586 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -85.587 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -85.587 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -85.587 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -85.587 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -85.587 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -85.587 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -85.587 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -85.586 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -85.586 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -85.586 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -85.586 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -85.586 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -85.586 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -83.588 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -83.588 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -83.588 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -83.588 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -83.588 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -83.588 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -83.588 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -83.587 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -83.587 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -83.587 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -83.587 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -83.587 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -83.587 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -81.586 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -81.585 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -81.585 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -81.585 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -81.585 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -81.585 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -81.585 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -81.585 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -81.585 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -81.585 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -81.585 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -81.585 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -81.585 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -79.583 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -79.583 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -79.583 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -79.583 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -79.583 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -79.583 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -79.583 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -79.583 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -79.583 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -79.583 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -79.582 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -79.582 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -79.582 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -77.583 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -77.583 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -77.583 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -77.583 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -77.583 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -77.583 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -77.583 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -77.582 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -77.582 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -77.582 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -77.582 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -77.582 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -77.582 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -75.581 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -75.580 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -75.580 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -75.580 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -75.580 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -75.580 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -75.580 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -75.580 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -75.580 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -75.580 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -75.580 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -75.580 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -75.580 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -73.579 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -73.578 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -73.578 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -73.578 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -73.578 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -73.578 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -73.578 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -73.578 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -73.578 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -73.578 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -73.578 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -73.578 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -73.578 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -71.583 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -71.583 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -71.583 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -71.583 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -71.583 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -71.583 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -71.583 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -71.582 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -71.582 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -71.582 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -71.582 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -71.582 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -71.582 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -69.581 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -69.580 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -69.580 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -69.580 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -69.580 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -69.580 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -69.580 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -69.580 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -69.580 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -69.580 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -69.580 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -69.580 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -69.580 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -67.588 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -67.587 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -67.587 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -67.587 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -67.587 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -67.587 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -67.587 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -67.587 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -67.587 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -67.587 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -67.587 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -67.587 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -67.587 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -65.586 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -65.585 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -65.585 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -65.585 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -65.585 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -65.585 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -65.585 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -65.585 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -65.585 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -65.585 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -65.585 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -65.585 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -65.585 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -63.583 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -63.583 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -63.583 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -63.583 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -63.583 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -63.583 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -63.583 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -63.583 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -63.583 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -63.583 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -63.583 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -63.583 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -63.583 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -61.581 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -61.580 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -61.580 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -61.580 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -61.580 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -61.580 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -61.580 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -61.580 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -61.580 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -61.580 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -61.580 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -61.580 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -61.580 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -59.578 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -59.578 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -59.578 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -59.578 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -59.578 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -59.578 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -59.578 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -59.578 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -59.578 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -59.578 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -59.578 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -59.578 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -59.578 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -57.576 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -57.576 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -57.576 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -57.576 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -57.576 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -57.576 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -57.576 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -57.576 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -57.576 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -57.576 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -57.576 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -57.576 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -57.576 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -55.575 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -55.575 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -55.575 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -55.575 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -55.575 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -55.575 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -55.575 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -55.575 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -55.575 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -55.575 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -55.575 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -55.575 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -55.575 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -53.573 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -53.573 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -53.573 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -53.573 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -53.573 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -53.573 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -53.573 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -53.573 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -53.573 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -53.573 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -53.573 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -53.573 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -53.573 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -51.569 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -51.569 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -51.569 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -51.569 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -51.569 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -51.569 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -51.569 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -51.569 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -51.569 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -51.569 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -51.569 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -51.569 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -51.569 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -49.567 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -49.567 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -49.567 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -49.567 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -49.567 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -49.567 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -49.567 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -49.567 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -49.567 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -49.567 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -49.567 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -49.567 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -49.567 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -47.565 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -47.565 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -47.565 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -47.565 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -47.565 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -47.565 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -47.565 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -47.564 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -47.564 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -47.564 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -47.564 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -47.564 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -47.564 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -45.559 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -45.559 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -45.559 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -45.559 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -45.559 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -45.559 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -45.559 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -45.559 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -45.559 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -45.559 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -45.559 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -45.559 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -45.559 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -43.557 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -43.557 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -43.557 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -43.557 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -43.557 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -43.557 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -43.557 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -43.557 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -43.557 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -43.557 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -43.557 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -43.557 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -43.557 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -41.555 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -41.555 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -41.555 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -41.555 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -41.555 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -41.555 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -41.555 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -41.555 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -41.555 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -41.555 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -41.555 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -41.555 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -41.555 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -39.552 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -39.551 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -39.551 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -39.551 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -39.551 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -39.551 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -39.551 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -39.551 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -39.551 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -39.551 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -39.551 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -39.551 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -39.551 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -37.550 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -37.549 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -37.549 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -37.549 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -37.549 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -37.549 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -37.549 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -37.549 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -37.549 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -37.549 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -37.549 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -37.549 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -37.549 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -35.540 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -35.540 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -35.540 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -35.540 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -35.540 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -35.540 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -35.540 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -35.540 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -35.540 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -35.540 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -35.540 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -35.540 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -35.540 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -33.539 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -33.538 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -33.538 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -33.538 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -33.538 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -33.538 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -33.538 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -33.538 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -33.538 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -33.538 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -33.538 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -33.538 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -33.538 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -31.536 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -31.536 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -31.536 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -31.536 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -31.536 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -31.536 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -31.536 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -31.536 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -31.536 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -31.536 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -31.536 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -31.536 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -31.536 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -29.529 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -29.529 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -29.529 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -29.529 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -29.529 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -29.529 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -29.529 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -29.529 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -29.529 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -29.529 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -29.529 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -29.529 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -29.529 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -27.528 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -27.527 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -27.527 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -27.527 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -27.527 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -27.527 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -27.527 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -27.527 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -27.527 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -27.527 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -27.527 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -27.527 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -27.527 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -25.525 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -25.525 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -25.525 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -25.525 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -25.525 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -25.525 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -25.525 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -25.525 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -25.525 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -25.525 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -25.525 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -25.525 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -25.525 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -23.523 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -23.523 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -23.523 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -23.523 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -23.523 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -23.523 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -23.523 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -23.523 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -23.523 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -23.523 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -23.523 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -23.523 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -23.523 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.521 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -21.521 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -21.521 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -21.521 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -21.521 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -21.521 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.521 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.521 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -21.521 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -21.521 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -21.521 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -21.521 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.521 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -19.526 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -19.526 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -19.526 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -19.526 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -19.526 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -19.526 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -19.526 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -19.525 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -19.525 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -19.525 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -19.525 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -19.525 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -19.525 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.523 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -17.523 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -17.523 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -17.523 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -17.523 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -17.523 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.523 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.523 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -17.523 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -17.523 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -17.523 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -17.523 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.523 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -15.521 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -15.521 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -15.521 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -15.521 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -15.521 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -15.521 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -15.521 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -15.521 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -15.521 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -15.521 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -15.521 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -15.521 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -15.521 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -13.528 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -13.528 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -13.528 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -13.528 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -13.528 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -13.528 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -13.528 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -13.527 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -13.527 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -13.527 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -13.527 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -13.527 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -13.527 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -11.526 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -11.525 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -11.525 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -11.525 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -11.525 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -11.525 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -11.525 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -11.525 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -11.525 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -11.525 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -11.525 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -11.525 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -11.525 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -9.524 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -9.523 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -9.523 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -9.523 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -9.523 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -9.523 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -9.523 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -9.523 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -9.523 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -9.523 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -9.523 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -9.523 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -9.523 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -7.522 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -7.522 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -7.522 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -7.522 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -7.522 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -7.522 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -7.522 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -7.522 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -7.522 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -7.522 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -7.522 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -7.522 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -7.522 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -5.520 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -5.520 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -5.520 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -5.520 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -5.520 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -5.520 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -5.520 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -5.520 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -5.520 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -5.520 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -5.520 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -5.520 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -5.520 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -3.520 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -3.520 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -3.520 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -3.520 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -3.520 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -3.520 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -3.520 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -3.520 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -3.520 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -3.520 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -3.520 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -3.520 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -3.520 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.794 | access-switch log | script,info networka access-switch-reboot end |
| -1.759 | switch1 log | script,info networka access-switch-reboot end |
| -1.729 | switch2 log | script,info networka access-switch-reboot end |
| -1.521 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -1.521 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -1.521 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -1.521 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -1.521 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -1.521 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.520 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.520 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -1.520 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -1.520 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -1.520 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -1.520 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.520 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.000 | test | access-uplink-member-loss started in lab medium-mlag-rstp-access-root |
| 0.475 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.475 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.475 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 0.475 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 0.475 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 0.475 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.475 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.475 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.475 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 0.475 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 0.475 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 0.475 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.475 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.592 | state | lab state before the test, try 1: fail |
| 2.476 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.477 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.477 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 2.477 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 2.477 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 2.477 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 2.477 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 2.477 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.477 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 2.477 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 2.477 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 2.477 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 2.477 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 4.479 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.479 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.479 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.479 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 4.479 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 4.479 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 4.479 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 4.479 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.479 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.479 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 4.479 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 4.479 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 4.479 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.950 | state | lab state before the test, try 2: fail |
| 6.472 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.472 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.472 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 6.472 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 6.472 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 6.472 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 6.472 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 6.473 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.473 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 6.473 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 6.473 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 6.473 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 6.473 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 8.474 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.475 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.475 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 8.475 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 8.475 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 8.475 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 8.475 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 8.475 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.475 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 8.475 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 8.475 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 8.475 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 8.475 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 10.476 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.477 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.477 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 10.477 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 10.477 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 10.477 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 10.477 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 10.477 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.477 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 10.477 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 10.477 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 10.477 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 10.477 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 11.299 | state | lab state before the test, try 3: fail |
| 12.475 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.475 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.475 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 12.475 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 12.475 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 12.475 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 12.475 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 12.475 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.475 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 12.475 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 12.475 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 12.475 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 12.475 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 14.476 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.477 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.477 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 14.477 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 14.477 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.477 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 14.477 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 14.477 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.477 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 14.477 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 14.477 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.477 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 14.477 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.472 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.472 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.472 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 16.472 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 16.472 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 16.472 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.472 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.473 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.473 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 16.473 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 16.473 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 16.473 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.473 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.647 | state | lab state before the test, try 4: fail |
| 18.475 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.475 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.475 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 18.475 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 18.475 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 18.475 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 18.475 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 18.475 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.475 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 18.475 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 18.475 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 18.475 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 18.475 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 20.476 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.477 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.477 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 20.477 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 20.477 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 20.477 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 20.477 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 20.477 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.477 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 20.477 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 20.477 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 20.477 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 20.477 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.994 | state | lab state before the test, try 5: fail |
| 22.475 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.475 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.475 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 22.475 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 22.475 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 22.475 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 22.475 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 22.476 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.476 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 22.476 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 22.476 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 22.476 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 22.476 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 24.477 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.478 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.478 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 24.478 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 24.478 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 24.478 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 24.478 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 24.478 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.478 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 24.478 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 24.478 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 24.478 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 24.478 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 26.479 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.480 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.480 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 26.480 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 26.480 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 26.480 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 26.480 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 26.480 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.480 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 26.480 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 26.480 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 26.480 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 26.480 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 27.349 | state | lab state before the test, try 6: fail |
| 28.475 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.475 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.475 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 28.475 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 28.475 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 28.475 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 28.475 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 28.475 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.475 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 28.475 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 28.475 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 28.475 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 28.475 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.476 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.476 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.476 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 30.476 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 30.476 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 30.476 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.476 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.477 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.477 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 30.477 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 30.477 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 30.477 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.477 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.473 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.473 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.473 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 32.473 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 32.473 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 32.473 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.473 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.473 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.473 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 32.473 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 32.473 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 32.473 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.473 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.697 | state | lab state before the test, try 7: fail |
| 34.476 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.476 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.476 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 34.476 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 34.476 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 34.476 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 34.476 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 34.476 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.476 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 34.476 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 34.476 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 34.476 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 34.476 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.477 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.477 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.477 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 36.477 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 36.477 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 36.477 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.477 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.478 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.478 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 36.478 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 36.478 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 36.478 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.478 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.035 | state | lab state before the test, try 8: fail |
| 38.477 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.478 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.478 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 38.478 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 38.478 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 38.478 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.478 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.478 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.478 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 38.478 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 38.478 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 38.478 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.478 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.480 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.480 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.480 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 40.480 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 40.480 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 40.480 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.480 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.480 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.480 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 40.480 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 40.480 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 40.480 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.480 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.481 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.481 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.481 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 42.481 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 42.481 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 42.481 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.481 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.481 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.481 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 42.481 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 42.481 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 42.481 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.481 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 43.392 | state | lab state before the test, try 9: fail |
| 44.483 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.483 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.483 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 44.483 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 44.483 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 44.483 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 44.483 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 44.484 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.484 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 44.484 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 44.484 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 44.484 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 44.484 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.485 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.485 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.485 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 46.485 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 46.485 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 46.485 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.485 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.486 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.486 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 46.486 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 46.486 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 46.486 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.486 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.485 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.485 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.485 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.485 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 48.485 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 48.485 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.485 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.485 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.485 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.485 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 48.485 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 48.485 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.485 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.749 | state | lab state before the test, try 10: fail |
| 50.486 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.486 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.486 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 50.486 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 50.486 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 50.486 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 50.486 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 50.486 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.486 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 50.486 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 50.486 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 50.486 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 50.486 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.488 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.488 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.488 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 52.488 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 52.488 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 52.488 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.488 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.489 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.489 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 52.489 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 52.489 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 52.489 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.489 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.099 | state | lab state before the test, try 11: fail |
| 54.489 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 54.489 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 54.489 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 54.489 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 54.489 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 54.489 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.489 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.490 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 54.490 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 54.490 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 54.490 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 54.490 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.490 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.491 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 56.491 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 56.491 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 56.491 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 56.491 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 56.491 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.491 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.491 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 56.491 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 56.491 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 56.491 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 56.491 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.491 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.493 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 58.493 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 58.493 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 58.493 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 58.493 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 58.493 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.493 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.493 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 58.493 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 58.493 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 58.493 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 58.493 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.493 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 59.447 | state | lab state before the test, try 12: fail |
| 60.498 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 60.499 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 60.499 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 60.499 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 60.499 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 60.499 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 60.499 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 60.499 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 60.499 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 60.499 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 60.499 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 60.499 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 60.499 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.500 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 62.501 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 62.501 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 62.501 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 62.501 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 62.501 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.501 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.501 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 62.501 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 62.501 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 62.501 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 62.501 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.501 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.509 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 64.509 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 64.509 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 64.509 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 64.509 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 64.509 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.509 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.509 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 64.509 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 64.509 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 64.509 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 64.509 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.509 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.796 | state | lab state before the test, try 13: fail |
| 66.508 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 66.508 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 66.508 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 66.508 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 66.508 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 66.508 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 66.508 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 66.508 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 66.508 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 66.508 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 66.508 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 66.508 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 66.508 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.510 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 68.510 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 68.510 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 68.510 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 68.510 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 68.510 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.510 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.510 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 68.510 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 68.510 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 68.510 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 68.510 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.510 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.152 | state | lab state before the test, try 14: fail |
| 70.515 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 70.516 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 70.516 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 70.516 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 70.516 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 70.516 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.516 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.516 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 70.516 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 70.516 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 70.516 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 70.516 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.516 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.517 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 72.517 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 72.517 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 72.517 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 72.517 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 72.517 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.517 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.517 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 72.517 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 72.517 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 72.517 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 72.517 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.517 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.519 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 74.519 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 74.519 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 74.519 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 74.519 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 74.519 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.519 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.520 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 74.520 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 74.520 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 74.520 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 74.520 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.520 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 75.501 | state | lab state before the test, try 15: fail |
| 76.514 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 76.515 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 76.515 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 76.515 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 76.515 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 76.515 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 76.515 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 76.515 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 76.515 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 76.515 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 76.515 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 76.515 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 76.515 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.516 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 78.516 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 78.516 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 78.516 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 78.516 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 78.516 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.516 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.516 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 78.516 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 78.516 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 78.516 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 78.516 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.516 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.518 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 80.518 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 80.518 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 80.518 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 80.518 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 80.518 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.518 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.518 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 80.518 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 80.518 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 80.518 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 80.518 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.518 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.850 | state | lab state before the test, try 16: fail |
| 82.513 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 82.513 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 82.513 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 82.513 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 82.513 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 82.513 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 82.513 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 82.513 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 82.513 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 82.513 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 82.513 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 82.513 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 82.513 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 84.515 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 84.515 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 84.515 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 84.515 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 84.515 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 84.515 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 84.515 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 84.516 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 84.516 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 84.516 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 84.516 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 84.516 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 84.516 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.202 | state | lab state before the test, try 17: fail |
| 86.519 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 86.520 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 86.520 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 86.520 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 86.520 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 86.520 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.520 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.520 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 86.520 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 86.520 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 86.520 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 86.520 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.520 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 88.521 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 88.522 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 88.522 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 88.522 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 88.522 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 88.522 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 88.522 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 88.522 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 88.522 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 88.522 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 88.522 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 88.522 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 88.522 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 90.524 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 90.524 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 90.524 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 90.524 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 90.524 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 90.524 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 90.524 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 90.524 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 90.524 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 90.524 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 90.524 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 90.524 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 90.524 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 91.530 | state | lab state before the test, try 18: fail |
| 92.526 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 92.526 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 92.526 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 92.526 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 92.526 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 92.526 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 92.526 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 92.526 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 92.526 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 92.526 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 92.526 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 92.526 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 92.526 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 94.527 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 94.527 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 94.527 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 94.527 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 94.527 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 94.527 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 94.527 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 94.527 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 94.527 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 94.527 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 94.527 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 94.527 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 94.527 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.529 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 96.529 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 96.529 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 96.529 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 96.529 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 96.529 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.529 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.530 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 96.530 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 96.530 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 96.530 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 96.530 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.530 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.878 | state | lab state before the test, try 19: fail |
| 98.525 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 98.526 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 98.526 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 98.526 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 98.526 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 98.526 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 98.526 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 98.526 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 98.526 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 98.526 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 98.526 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 98.526 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 98.526 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 100.527 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 100.527 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 100.527 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 100.527 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 100.527 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 100.527 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 100.527 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 100.527 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 100.527 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 100.527 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 100.527 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 100.527 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 100.527 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.227 | state | lab state before the test, try 20: fail |
| 102.524 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 102.524 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 102.524 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 102.524 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 102.524 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 102.524 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.524 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.524 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 102.524 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 102.524 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 102.524 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 102.524 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.524 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 104.526 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 104.526 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 104.526 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 104.526 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 104.526 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 104.526 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 104.526 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 104.526 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 104.526 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 104.526 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 104.526 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 104.526 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 104.526 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 106.528 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 106.528 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 106.528 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 106.528 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 106.528 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 106.528 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 106.528 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 106.528 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 106.528 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 106.528 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 106.528 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 106.528 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 106.528 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 107.576 | state | lab state before the test, try 21: fail |
| 108.530 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 108.531 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 108.531 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 108.531 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 108.531 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 108.531 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 108.531 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 108.531 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 108.531 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 108.531 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 108.531 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 108.531 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 108.531 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 110.532 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 110.533 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 110.533 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 110.533 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 110.533 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 110.533 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 110.533 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 110.533 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 110.533 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 110.533 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 110.533 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 110.533 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 110.533 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.535 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 112.535 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 112.535 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 112.535 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 112.535 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 112.535 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.535 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.535 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 112.535 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 112.535 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 112.535 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 112.535 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.535 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.925 | state | lab state before the test, try 22: fail |
| 114.537 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 114.537 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 114.537 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 114.537 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 114.537 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 114.537 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 114.537 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 114.537 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 114.537 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 114.537 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 114.537 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 114.537 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 114.537 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 116.539 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 116.539 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 116.539 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 116.539 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 116.539 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 116.539 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 116.539 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 116.539 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 116.539 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 116.539 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 116.539 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 116.539 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 116.539 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.278 | state | lab state before the test, try 23: fail |
| 118.535 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 118.536 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 118.536 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 118.536 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 118.536 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 118.536 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.536 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.536 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 118.536 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 118.536 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 118.536 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 118.536 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.536 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 120.000 | state | start deadline of 120 s passed |
| 120.000 | stopped | captures and streams stopped |
| 120.001 | run error | The lab state checks did not pass within the 120 s start deadline |
| 120.023 | access-switch log | script,info networka access-uplink-member-loss end |
| 120.046 | switch1 log | script,info networka access-uplink-member-loss end |
| 120.073 | switch2 log | script,info networka access-uplink-member-loss end |
| 120.079 | switch log | marker 'networka access-uplink-member-loss end' written on access-switch, switch1, switch2 |
