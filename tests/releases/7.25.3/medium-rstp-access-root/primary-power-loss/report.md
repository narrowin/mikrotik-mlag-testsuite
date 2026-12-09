# FAIL — primary-power-loss

Withdraw all data links of switch1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

- The devices showed a state other than the expected one on try 23, the last before the 120 s start deadline: access-switch bridge\_port: expected {"forwarding": true}, observed {"forwarding": false}.
- The state before the test was not checked.
- The run stopped before the switch log window started, so the log rules are not judged.
- The run stopped: The lab state checks did not pass within the 120 s start deadline

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Baseline | host2:bond0 → host1:eth1 | 0 s | unmeasured | unmeasured | error |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| switch1 power lost | host1:eth1 → host2:bond0 | 5 s | unmeasured | unmeasured | error |
| switch1 power lost | host2:bond0 → host1:eth1 | 5 s | unmeasured | unmeasured | error |
| switch1 power lost | host1:via-switch1 → host2:bond0 | 5 s | unmeasured | unmeasured | error |
| switch1 power lost | host1:via-switch2 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| switch1 power restored | host1:eth1 → host2:bond0 | 5 s | unmeasured | unmeasured | error |
| switch1 power restored | host2:bond0 → host1:eth1 | 5 s | unmeasured | unmeasured | error |
| switch1 power restored | host1:via-switch1 → host2:bond0 | 5 s | unmeasured | unmeasured | error |
| switch1 power restored | host1:via-switch2 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Power recovery | host1:eth1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Power recovery | host2:bond0 → host1:eth1 | 0 s | unmeasured | unmeasured | error |
| Power recovery | host1:via-switch1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Power recovery | host1:via-switch2 → host2:bond0 | 0 s | unmeasured | unmeasured | error |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -254.588 | switch2 log | interface,info ether3 link down |
| -254.588 | switch2 log | interface,info ether4 link down |
| -254.572 | access-switch log | bridge,stp uplink:0  becomes Designated |
| -254.572 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| -254.572 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| -254.572 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -254.572 | access-switch log | bridge,stp ether4:0  becomes Designated |
| -254.572 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| -254.572 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_LEARN |
| -254.572 | access-switch log | bridge,stp ether4:0  learning |
| -254.572 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_FORWARD |
| -254.572 | access-switch log | bridge,stp ether4:0  forwarding |
| -254.385 | switch2 log | bridge,stp ether2:0  learning |
| -254.384 | switch2 log | bridge,stp ether2:0  forwarding |
| -254.384 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| -254.384 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| -254.379 | switch2 log | interface,info access-switch link up |
| -254.376 | switch1 log | interface,info access-switch link up |
| -254.374 | switch2 log | interface,info host2 link up |
| -254.371 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| -254.371 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| -254.371 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| -254.371 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -254.369 | switch2 log | bridge,stp host2:0  becomes Designated |
| -254.369 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -254.369 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| -254.369 | switch2 log | bridge,stp host2:0  learning |
| -254.369 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| -254.369 | switch2 log | bridge,stp host2:0  forwarding |
| -254.365 | switch1 log | interface,info host2 link up |
| -254.357 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| -254.357 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| -254.357 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -254.357 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| -254.357 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| -254.357 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| -254.357 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| -254.357 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -254.356 | switch1 log | bridge,stp host2:0  becomes Designated |
| -254.356 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -254.356 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| -254.356 | switch1 log | bridge,stp host2:0  learning |
| -254.356 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| -254.356 | switch1 log | bridge,stp host2:0  forwarding |
| -253.783 | switch2 log | ssh,critical SSH host key regenerated: SHA256:+w2cpmD+VzTfMM1y7c73koKgP/wwWJSLlIu5iyNvnZg= |
| -253.593 | access-switch log | ssh,critical SSH host key regenerated: SHA256:h3zipNawbKfjbXXrWgBUXBL8Du/W8YceypeOCT2w8LU= |
| -253.582 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| -253.582 | switch2 log | interface,info ether4 link up (speed 10G, full duplex) |
| -253.396 | switch1 log | ssh,critical SSH host key regenerated: SHA256:McLYG1YGoMeEPBEg/2csbzhDlfJHmwbOo7Q7iA6JWNI= |
| -253.363 | switch2 log | bridge,warning "bridge" peer failed to sync fdb: 02:00:00:21:01:02 vid: 0 - possible vlan misconfiguration |
| -252.595 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -252.594 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -252.594 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -252.594 | switch1 log | bridge,stp access-switch:0  becomes Root |
| -252.594 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -252.594 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -252.594 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -252.594 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOT |
| -252.594 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| -252.594 | switch1 log | bridge,stp access-switch:0  learning |
| -252.594 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_RETIRED |
| -252.594 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -252.594 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| -252.594 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| -252.594 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -252.594 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| -252.592 | switch1 log | bridge,stp access-switch:0  forwarding |
| -252.592 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| -252.592 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -252.592 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -252.592 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| -252.592 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| -252.592 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -252.592 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -252.592 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -252.592 | switch2 log | bridge,stp access-switch:0  becomes Root |
| -252.592 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -252.592 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -252.592 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -252.592 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOT |
| -252.592 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| -252.592 | switch2 log | bridge,stp access-switch:0  learning |
| -252.592 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_RETIRED |
| -252.592 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -252.592 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| -252.592 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| -252.592 | switch2 log | bridge,stp access-switch:0  forwarding |
| -252.592 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| -252.592 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -252.592 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -252.592 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| -252.592 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| -252.592 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| -252.592 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| -252.393 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -252.393 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -252.393 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| -251.782 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| -251.391 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| -250.601 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -250.600 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -250.600 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -250.600 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -250.600 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -250.600 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -250.600 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -250.600 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -250.600 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -250.600 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -250.600 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -250.600 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -250.600 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -250.389 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| -250.389 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x38 { LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -250.389 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x38 { LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -250.389 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| -249.788 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| -248.597 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -248.596 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -248.596 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -248.596 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -248.596 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -248.596 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -248.596 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -248.596 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -248.596 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -248.596 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -248.596 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -248.596 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -248.596 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -246.594 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -246.594 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -246.594 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -246.594 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -246.594 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -246.594 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -246.594 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -246.594 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -246.594 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -246.594 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -246.594 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -246.594 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -246.594 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -244.592 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -244.592 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -244.592 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -244.592 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -244.592 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -244.592 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -244.592 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -244.592 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -244.592 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -244.592 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -244.592 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -244.592 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -244.592 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -242.590 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -242.590 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -242.590 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -242.590 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -242.590 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -242.590 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -242.590 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -242.590 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -242.590 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -242.590 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -242.590 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -242.590 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -242.590 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -240.584 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -240.583 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -240.583 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -240.583 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -240.583 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -240.583 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -240.583 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -240.583 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -240.583 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -240.583 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -240.583 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -240.583 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -240.583 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -238.581 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -238.581 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -238.581 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -238.581 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -238.581 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -238.581 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -238.581 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -238.581 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -238.581 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -238.581 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -238.581 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -238.581 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -238.581 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -236.577 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -236.577 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -236.577 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -236.577 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -236.577 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -236.577 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -236.577 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -236.577 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -236.577 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -236.577 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -236.577 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -236.577 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -236.577 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -234.575 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -234.575 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -234.575 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -234.575 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -234.575 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -234.575 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -234.575 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -234.575 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -234.575 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -234.575 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -234.575 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -234.575 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -234.575 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -232.573 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -232.573 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -232.573 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -232.573 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -232.573 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -232.573 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -232.573 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -232.573 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -232.573 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -232.573 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -232.573 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -232.573 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -232.573 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -230.567 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -230.567 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -230.567 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -230.567 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -230.567 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -230.567 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -230.567 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -230.567 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -230.567 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -230.567 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -230.567 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -230.567 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -230.567 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -228.565 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -228.565 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -228.565 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -228.565 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -228.565 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -228.565 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -228.565 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -228.564 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -228.564 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -228.564 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -228.564 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -228.564 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -228.564 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -226.564 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -226.564 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -226.564 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -226.564 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -226.564 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -226.564 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -226.564 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -226.564 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -226.564 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -226.564 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -226.564 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -226.564 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -226.564 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -224.570 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -224.570 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -224.570 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -224.570 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -224.570 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -224.570 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -224.570 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -224.570 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -224.570 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -224.570 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -224.570 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -224.570 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -224.570 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -222.568 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -222.568 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -222.568 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -222.568 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -222.568 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -222.568 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -222.568 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -222.568 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -222.568 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -222.568 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -222.568 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -222.568 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -222.568 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -220.571 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -220.571 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -220.571 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -220.571 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -220.571 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -220.571 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -220.571 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -220.571 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -220.571 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -220.571 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -220.571 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -220.571 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -220.571 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -218.569 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -218.569 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -218.569 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -218.569 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -218.569 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -218.569 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -218.569 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -218.569 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -218.569 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -218.569 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -218.569 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -218.569 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -218.569 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -216.567 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -216.566 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -216.566 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -216.566 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -216.566 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -216.566 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -216.566 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -216.566 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -216.566 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -216.566 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -216.566 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -216.566 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -216.566 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -214.564 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -214.564 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -214.564 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -214.564 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -214.564 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -214.564 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -214.564 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -214.564 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -214.564 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -214.564 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -214.564 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -214.563 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -214.563 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -212.562 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -212.562 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -212.562 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -212.562 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -212.562 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -212.562 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -212.562 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -212.561 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -212.561 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -212.561 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -212.561 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -212.561 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -212.561 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -210.560 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -210.560 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -210.560 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -210.560 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -210.560 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -210.560 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -210.560 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -210.559 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -210.559 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -210.559 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -210.559 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -210.559 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -210.559 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -208.556 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -208.556 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -208.556 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -208.556 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -208.556 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -208.556 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -208.556 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -208.556 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -208.556 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -208.556 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -208.556 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -208.556 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -208.556 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -206.554 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -206.554 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -206.554 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -206.554 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -206.554 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -206.554 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -206.554 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -206.554 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -206.554 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -206.554 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -206.554 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -206.554 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -206.554 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -204.557 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -204.557 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -204.557 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -204.557 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -204.557 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -204.557 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -204.557 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -204.556 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -204.556 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -204.556 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -204.556 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -204.556 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -204.556 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -202.555 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -202.554 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -202.554 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -202.554 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -202.554 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -202.554 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -202.554 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -202.554 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -202.554 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -202.554 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -202.554 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -202.554 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -202.554 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -200.553 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -200.552 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -200.552 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -200.552 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -200.552 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -200.552 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -200.552 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -200.552 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -200.552 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -200.552 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -200.552 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -200.552 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -200.552 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -198.548 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -198.548 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -198.548 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -198.548 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -198.548 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -198.548 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -198.548 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -198.547 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -198.547 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -198.547 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -198.547 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -198.547 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -198.547 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -196.546 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -196.545 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -196.545 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -196.545 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -196.545 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -196.545 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -196.545 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -196.545 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -196.545 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -196.545 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -196.545 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -196.545 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -196.545 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -194.543 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -194.543 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -194.543 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -194.543 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -194.543 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -194.543 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -194.543 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -194.543 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -194.543 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -194.543 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -194.543 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -194.543 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -194.543 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -192.543 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -192.543 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -192.543 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -192.543 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -192.543 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -192.543 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -192.543 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -192.543 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -192.543 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -192.543 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -192.543 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -192.543 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -192.543 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -190.541 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -190.541 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -190.541 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -190.541 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -190.541 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -190.541 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -190.541 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -190.541 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -190.541 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -190.541 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -190.541 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -190.541 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -190.541 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -188.541 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -188.541 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -188.541 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -188.541 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -188.541 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -188.541 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -188.541 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -188.541 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -188.541 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -188.541 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -188.541 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -188.541 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -188.541 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -186.539 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -186.539 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -186.539 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -186.539 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -186.539 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -186.539 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -186.539 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -186.539 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -186.539 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -186.539 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -186.539 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -186.539 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -186.539 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -184.537 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -184.537 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -184.537 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -184.537 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -184.537 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -184.537 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -184.537 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -184.537 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -184.537 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -184.537 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -184.537 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -184.537 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -184.537 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -182.535 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -182.535 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -182.535 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -182.535 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -182.535 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -182.535 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -182.535 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -182.535 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -182.535 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -182.535 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -182.535 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -182.535 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -182.535 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -180.533 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -180.533 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -180.533 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -180.533 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -180.533 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -180.533 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -180.533 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -180.533 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -180.533 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -180.533 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -180.533 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -180.533 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -180.533 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -178.531 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -178.531 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -178.531 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -178.531 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -178.531 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -178.531 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -178.531 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -178.531 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -178.531 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -178.531 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -178.531 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -178.531 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -178.531 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -176.529 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -176.529 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -176.529 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -176.529 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -176.529 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -176.529 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -176.529 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -176.529 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -176.529 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -176.529 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -176.529 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -176.528 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -176.528 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -174.527 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -174.526 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -174.526 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -174.526 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -174.526 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -174.526 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -174.526 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -174.526 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -174.526 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -174.526 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -174.526 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -174.526 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -174.526 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -172.522 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -172.522 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -172.522 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -172.522 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -172.522 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -172.522 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -172.522 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -172.522 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -172.522 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -172.522 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -172.522 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -172.522 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -172.522 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -170.520 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -170.520 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -170.520 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -170.520 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -170.520 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -170.520 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -170.520 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -170.519 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -170.519 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -170.519 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -170.519 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -170.519 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -170.519 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -168.518 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -168.517 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -168.517 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -168.517 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -168.517 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -168.517 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -168.517 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -168.517 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -168.517 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -168.517 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -168.517 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -168.517 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -168.517 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -166.520 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -166.520 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -166.520 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -166.520 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -166.520 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -166.520 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -166.520 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -166.520 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -166.520 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -166.520 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -166.520 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -166.520 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -166.520 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -164.518 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -164.518 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -164.518 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -164.518 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -164.518 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -164.518 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -164.518 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -164.518 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -164.518 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -164.518 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -164.518 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -164.518 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -164.518 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -162.516 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -162.516 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -162.516 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -162.516 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -162.516 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -162.516 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -162.516 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -162.515 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -162.515 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -162.515 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -162.515 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -162.515 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -162.515 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -160.514 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -160.514 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -160.514 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -160.514 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -160.514 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -160.514 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -160.514 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -160.513 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -160.513 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -160.513 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -160.513 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -160.513 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -160.513 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -158.512 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -158.512 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -158.512 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -158.512 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -158.512 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -158.512 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -158.512 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -158.511 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -158.511 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -158.511 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -158.511 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -158.511 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -158.511 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -156.507 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -156.507 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -156.507 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -156.507 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -156.507 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -156.507 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -156.507 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -156.507 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -156.507 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -156.507 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -156.507 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -156.507 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -156.507 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -154.505 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -154.505 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -154.505 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -154.505 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -154.505 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -154.505 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -154.505 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -154.504 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -154.504 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -154.504 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -154.504 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -154.504 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -154.504 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -152.503 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -152.502 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -152.502 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -152.502 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -152.502 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -152.502 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -152.502 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -152.502 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -152.502 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -152.502 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -152.502 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -152.502 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -152.502 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -150.506 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -150.506 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -150.506 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -150.506 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -150.506 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -150.506 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -150.506 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -150.505 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -150.505 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -150.505 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -150.505 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -150.505 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -150.505 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -148.504 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -148.503 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -148.503 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -148.503 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -148.503 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -148.503 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -148.503 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -148.503 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -148.503 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -148.503 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -148.503 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -148.503 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -148.503 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -146.502 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -146.501 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -146.501 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -146.501 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -146.501 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -146.501 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -146.501 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -146.501 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -146.501 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -146.501 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -146.501 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -146.501 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -146.501 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -144.499 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -144.499 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -144.499 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -144.499 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -144.499 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -144.499 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -144.499 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -144.499 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -144.499 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -144.498 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -144.498 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -144.498 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -144.498 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -142.497 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -142.496 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -142.496 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -142.496 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -142.496 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -142.496 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -142.496 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -142.496 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -142.496 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -142.496 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -142.496 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -142.496 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -142.496 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -140.498 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -140.498 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -140.498 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -140.498 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -140.498 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -140.498 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -140.498 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -140.498 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -140.498 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -140.498 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -140.498 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -140.498 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -140.498 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -138.496 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -138.496 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -138.496 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -138.496 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -138.496 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -138.496 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -138.496 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -138.496 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -138.496 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -138.496 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -138.496 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -138.496 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -138.496 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -136.494 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -136.494 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -136.494 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -136.494 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -136.494 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -136.494 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -136.494 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -136.493 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -136.493 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -136.493 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -136.493 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -136.493 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -136.493 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -134.496 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -134.495 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -134.495 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -134.495 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -134.495 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -134.495 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -134.495 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -134.495 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -134.495 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -134.495 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -134.495 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -134.495 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -134.495 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -132.493 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -132.493 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -132.493 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -132.493 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -132.493 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -132.493 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -132.493 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -132.493 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -132.493 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -132.493 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -132.493 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -132.493 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -132.493 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -130.492 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -130.492 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -130.492 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -130.492 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -130.492 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -130.492 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -130.492 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -130.492 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -130.492 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -130.492 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -130.492 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -130.492 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -130.492 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -128.498 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -128.498 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -128.498 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -128.498 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -128.498 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -128.498 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -128.498 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -128.498 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -128.498 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -128.498 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -128.498 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -128.498 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -128.498 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -126.496 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -126.496 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -126.496 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -126.496 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -126.496 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -126.496 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -126.496 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -126.496 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -126.496 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -126.496 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -126.496 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -126.496 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -126.496 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -124.493 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -124.492 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -124.492 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -124.492 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -124.492 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -124.492 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -124.492 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -124.492 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -124.492 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -124.492 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -124.492 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -124.492 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -124.492 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -122.936 | access-switch log | script,info networka access-uplink-member-loss end |
| -122.904 | switch1 log | script,info networka access-uplink-member-loss end |
| -122.882 | switch2 log | script,info networka access-uplink-member-loss end |
| -122.498 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -122.497 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -122.497 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -122.497 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -122.497 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -122.497 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -122.497 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -122.497 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -122.497 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -122.497 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -122.497 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -122.497 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -122.497 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -120.492 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -120.492 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -120.492 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -120.492 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -120.492 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -120.492 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -120.492 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -120.492 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -120.492 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -120.492 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -120.492 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -120.492 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -120.492 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -118.491 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -118.491 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -118.491 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -118.491 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -118.491 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -118.491 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -118.491 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -118.491 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -118.491 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -118.491 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -118.491 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -118.491 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -118.491 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -116.489 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -116.488 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -116.488 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -116.488 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -116.488 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -116.488 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -116.488 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -116.488 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -116.488 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -116.488 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -116.488 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -116.488 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -116.488 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -114.483 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -114.483 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -114.483 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -114.483 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -114.483 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -114.483 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -114.483 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -114.483 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -114.483 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -114.483 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -114.483 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -114.483 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -114.483 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -112.482 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -112.482 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -112.482 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -112.482 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -112.482 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -112.482 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -112.482 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -112.481 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -112.481 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -112.481 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -112.481 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -112.481 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -112.481 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -110.478 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -110.478 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -110.478 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -110.478 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -110.478 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -110.478 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -110.478 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -110.477 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -110.477 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -110.477 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -110.477 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -110.477 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -110.477 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -108.476 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -108.475 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -108.475 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -108.475 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -108.475 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -108.475 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -108.475 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -108.475 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -108.475 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -108.475 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -108.475 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -108.475 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -108.475 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -106.473 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -106.473 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -106.473 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -106.473 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -106.473 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -106.473 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -106.473 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -106.473 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -106.473 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -106.473 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -106.473 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -106.473 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -106.473 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -104.477 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -104.476 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -104.476 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -104.476 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -104.476 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -104.476 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -104.476 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -104.476 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -104.476 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -104.476 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -104.476 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -104.476 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -104.476 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -102.474 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -102.474 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -102.474 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -102.474 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -102.474 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -102.474 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -102.474 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -102.474 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -102.474 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -102.474 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -102.474 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -102.474 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -102.474 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -100.472 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -100.472 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -100.472 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -100.472 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -100.472 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -100.472 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -100.472 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -100.472 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -100.472 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -100.472 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -100.472 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -100.472 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -100.472 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -98.473 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -98.472 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -98.472 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -98.472 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -98.472 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -98.472 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -98.472 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -98.472 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -98.472 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -98.472 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -98.472 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -98.472 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -98.472 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -96.471 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -96.470 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -96.470 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -96.470 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -96.470 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -96.470 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -96.470 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -96.470 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -96.470 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -96.470 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -96.470 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -96.470 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -96.470 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -94.468 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -94.468 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -94.468 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -94.468 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -94.468 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -94.468 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -94.468 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -94.467 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -94.467 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -94.467 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -94.467 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -94.467 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -94.467 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -92.466 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -92.465 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -92.465 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -92.465 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -92.465 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -92.465 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -92.465 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -92.465 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -92.465 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -92.465 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -92.465 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -92.465 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -92.465 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -90.463 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -90.463 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -90.463 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -90.463 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -90.463 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -90.463 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -90.463 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -90.463 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -90.463 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -90.463 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -90.463 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -90.463 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -90.463 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -88.462 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -88.462 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -88.462 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -88.462 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -88.462 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -88.462 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -88.462 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -88.462 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -88.462 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -88.462 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -88.462 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -88.462 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -88.462 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -86.460 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -86.460 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -86.460 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -86.460 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -86.460 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -86.460 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -86.460 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -86.460 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -86.460 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -86.460 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -86.460 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -86.460 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -86.460 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -84.458 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -84.458 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -84.458 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -84.458 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -84.458 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -84.458 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -84.458 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -84.458 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -84.458 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -84.458 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -84.458 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -84.458 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -84.458 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -82.450 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -82.450 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -82.450 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -82.450 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -82.450 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -82.450 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -82.450 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -82.450 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -82.450 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -82.450 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -82.450 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -82.450 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -82.450 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -80.448 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -80.448 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -80.448 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -80.448 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -80.448 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -80.448 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -80.448 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -80.448 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -80.448 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -80.448 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -80.448 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -80.448 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -80.448 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -78.441 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -78.441 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -78.441 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -78.441 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -78.441 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -78.441 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -78.441 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -78.441 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -78.441 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -78.441 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -78.441 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -78.441 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -78.441 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -76.440 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -76.440 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -76.440 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -76.440 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -76.440 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -76.440 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -76.440 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -76.440 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -76.440 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -76.440 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -76.440 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -76.440 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -76.440 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -74.438 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -74.438 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -74.438 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -74.438 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -74.438 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -74.438 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -74.438 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -74.437 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -74.437 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -74.437 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -74.437 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -74.437 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -74.437 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -72.430 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -72.430 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -72.430 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -72.430 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -72.430 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -72.430 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -72.430 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -72.429 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -72.429 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -72.429 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -72.429 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -72.429 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -72.429 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -70.428 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -70.428 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -70.428 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -70.428 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -70.428 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -70.427 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -70.427 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -70.427 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -70.427 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -70.427 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -70.427 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -70.427 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -70.427 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -68.426 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -68.425 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -68.425 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -68.425 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -68.425 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -68.425 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -68.425 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -68.425 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -68.425 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -68.425 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -68.425 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -68.425 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -68.425 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -66.428 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -66.428 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -66.428 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -66.428 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -66.428 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -66.428 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -66.428 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -66.428 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -66.428 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -66.428 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -66.428 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -66.428 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -66.428 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -64.426 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -64.426 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -64.426 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -64.426 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -64.426 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -64.426 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -64.426 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -64.426 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -64.426 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -64.426 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -64.426 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -64.426 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -64.426 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -62.422 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -62.422 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -62.422 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -62.422 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -62.422 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -62.422 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -62.422 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -62.422 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -62.422 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -62.422 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -62.422 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -62.422 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -62.422 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -60.421 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -60.420 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -60.420 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -60.420 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -60.420 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -60.420 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -60.420 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -60.420 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -60.420 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -60.420 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -60.420 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -60.420 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -60.420 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -58.419 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -58.419 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -58.419 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -58.419 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -58.418 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -58.418 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -58.418 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -58.418 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -58.418 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -58.418 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -58.418 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -58.418 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -58.418 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -56.411 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -56.411 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -56.411 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -56.411 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -56.411 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -56.411 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -56.411 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -56.411 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -56.411 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -56.411 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -56.411 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -56.411 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -56.411 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -54.410 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -54.410 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -54.410 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -54.410 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -54.410 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -54.410 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -54.410 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -54.409 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -54.409 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -54.409 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -54.409 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -54.409 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -54.409 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -52.407 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -52.407 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -52.407 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -52.407 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -52.407 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -52.407 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -52.407 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -52.407 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -52.407 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -52.407 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -52.407 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -52.407 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -52.407 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -50.401 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -50.401 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -50.401 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -50.401 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -50.401 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -50.401 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -50.401 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -50.401 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -50.401 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -50.401 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -50.401 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -50.401 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -50.401 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -48.400 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -48.399 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -48.399 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -48.399 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -48.399 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -48.399 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -48.399 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -48.399 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -48.399 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -48.399 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -48.399 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -48.399 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -48.399 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -46.397 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -46.397 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -46.397 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -46.397 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -46.397 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -46.397 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -46.397 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -46.397 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -46.397 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -46.397 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -46.397 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -46.397 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -46.397 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -44.395 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -44.395 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -44.395 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -44.395 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -44.395 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -44.395 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -44.395 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -44.394 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -44.394 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -44.394 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -44.394 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -44.394 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -44.394 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -42.393 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -42.392 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -42.392 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -42.392 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -42.392 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -42.392 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -42.392 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -42.392 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -42.392 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -42.392 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -42.392 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -42.392 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -42.392 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -40.392 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -40.391 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -40.391 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -40.391 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -40.391 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -40.391 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -40.391 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -40.391 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -40.391 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -40.391 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -40.391 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -40.391 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -40.391 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -38.390 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -38.390 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -38.390 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -38.390 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -38.390 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -38.390 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -38.390 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -38.390 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -38.390 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -38.390 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -38.390 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -38.390 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -38.390 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -36.388 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -36.388 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -36.388 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -36.388 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -36.388 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -36.388 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -36.388 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -36.388 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -36.388 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -36.388 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -36.388 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -36.388 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -36.388 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -34.382 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -34.382 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -34.382 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -34.382 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -34.382 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -34.382 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -34.382 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -34.382 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -34.382 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -34.382 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -34.382 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -34.382 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -34.382 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -32.380 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -32.380 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -32.380 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -32.380 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -32.380 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -32.380 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -32.380 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -32.380 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -32.380 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -32.380 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -32.380 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -32.380 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -32.380 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -30.378 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -30.378 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -30.378 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -30.378 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -30.378 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -30.378 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -30.378 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -30.377 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -30.377 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -30.377 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -30.377 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -30.377 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -30.377 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -28.376 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -28.376 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -28.376 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -28.376 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -28.376 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -28.376 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -28.376 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -28.375 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -28.375 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -28.375 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -28.375 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -28.375 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -28.375 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -26.374 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -26.373 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -26.373 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -26.373 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -26.373 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -26.373 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -26.373 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -26.373 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -26.373 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -26.373 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -26.373 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -26.373 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -26.373 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -24.373 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -24.373 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -24.373 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -24.373 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -24.373 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -24.373 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -24.373 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -24.373 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -24.373 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -24.373 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -24.373 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -24.373 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -24.373 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -22.371 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -22.371 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -22.371 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -22.371 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -22.371 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -22.371 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -22.371 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -22.370 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -22.370 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -22.370 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -22.370 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -22.370 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -22.370 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -20.369 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -20.369 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -20.369 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -20.369 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -20.369 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -20.369 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -20.369 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -20.369 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -20.369 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -20.369 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -20.369 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -20.369 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -20.369 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -18.366 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -18.366 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -18.366 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -18.366 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -18.366 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -18.366 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -18.366 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -18.365 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -18.365 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -18.365 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -18.365 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -18.365 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -18.365 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -16.364 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -16.363 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -16.363 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -16.363 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -16.363 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -16.363 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -16.363 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -16.363 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -16.363 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -16.363 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -16.363 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -16.363 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -16.363 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -14.362 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -14.362 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -14.362 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -14.362 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -14.362 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -14.362 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -14.362 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -14.361 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -14.361 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -14.361 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -14.361 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -14.361 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -14.361 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -12.360 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -12.359 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -12.359 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -12.359 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -12.359 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -12.359 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -12.359 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -12.359 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -12.359 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -12.359 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -12.359 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -12.359 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -12.359 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -10.358 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -10.357 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -10.357 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -10.357 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -10.357 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -10.357 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -10.357 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -10.357 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -10.357 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -10.357 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -10.357 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -10.357 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -10.357 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -8.356 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -8.356 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -8.356 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -8.356 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -8.356 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -8.356 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -8.356 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -8.356 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -8.356 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -8.356 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -8.356 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -8.356 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -8.356 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -6.354 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -6.354 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -6.354 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -6.354 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -6.354 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -6.354 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -6.354 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -6.354 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -6.354 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -6.354 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -6.354 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -6.354 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -6.354 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -4.352 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -4.352 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -4.352 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -4.352 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -4.352 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -4.352 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -4.352 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -4.352 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -4.352 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -4.352 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -4.352 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -4.352 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -4.352 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -2.356 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -2.356 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -2.356 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -2.356 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -2.356 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -2.356 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -2.356 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -2.356 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -2.356 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -2.356 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -2.356 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -2.356 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -2.356 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.613 | access-switch log | script,info networka baseline end |
| -1.577 | switch1 log | script,info networka baseline end |
| -1.537 | switch2 log | script,info networka baseline end |
| -0.357 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.357 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.357 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -0.357 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -0.357 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -0.357 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -0.357 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -0.356 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.356 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -0.356 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -0.356 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -0.356 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -0.356 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.000 | test | primary-power-loss started in lab medium-mlag-rstp-access-root |
| 0.567 | state | lab state before the test, try 1: fail |
| 1.651 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.651 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.651 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 1.651 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 1.651 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 1.651 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 1.651 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 1.651 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.651 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 1.651 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 1.651 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 1.651 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 1.651 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 3.653 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.653 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.653 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 3.653 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 3.653 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 3.653 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 3.653 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 3.653 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.653 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 3.653 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 3.653 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 3.653 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 3.653 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.656 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.656 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.656 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 5.656 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 5.656 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 5.656 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.656 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.656 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.656 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 5.656 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 5.656 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 5.656 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.656 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.890 | state | lab state before the test, try 2: fail |
| 7.659 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.659 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.659 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 7.659 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 7.659 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 7.659 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 7.659 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 7.659 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.659 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 7.659 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 7.659 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 7.659 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 7.659 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 9.661 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.661 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.661 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 9.661 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 9.661 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 9.661 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 9.661 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 9.661 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.661 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 9.661 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 9.661 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 9.661 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 9.661 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 11.233 | state | lab state before the test, try 3: fail |
| 11.663 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.663 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.663 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 11.663 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 11.663 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 11.663 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 11.663 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 11.663 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.663 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 11.663 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 11.663 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 11.664 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 11.664 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 13.665 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.666 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.666 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 13.666 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 13.666 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 13.666 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 13.666 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 13.666 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.666 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 13.666 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 13.666 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 13.666 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 13.666 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 15.667 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.668 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.668 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 15.668 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 15.668 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 15.668 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 15.668 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 15.668 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.668 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 15.668 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 15.668 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 15.668 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 15.668 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.573 | state | lab state before the test, try 4: fail |
| 17.671 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.671 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.671 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 17.671 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 17.671 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 17.671 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 17.671 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 17.671 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.671 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 17.671 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 17.671 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 17.671 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 17.671 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 19.673 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.673 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.673 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 19.673 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 19.673 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 19.673 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 19.673 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 19.673 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.673 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 19.673 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 19.673 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 19.673 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 19.673 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.672 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.673 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.673 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 21.673 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 21.673 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 21.673 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.673 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.673 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.673 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 21.673 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 21.673 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 21.673 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.673 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.915 | state | lab state before the test, try 5: fail |
| 23.679 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.679 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.679 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 23.679 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 23.679 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.679 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 23.679 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 23.679 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.679 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 23.679 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 23.679 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.679 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 23.679 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 25.681 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.681 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.681 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 25.681 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 25.681 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 25.681 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 25.681 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 25.682 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.682 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 25.682 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 25.682 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 25.682 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 25.682 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 27.249 | state | lab state before the test, try 6: fail |
| 27.692 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.692 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.692 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 27.692 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 27.692 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 27.692 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 27.692 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 27.692 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.692 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 27.692 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 27.692 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 27.692 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 27.692 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 29.694 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.695 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.695 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 29.695 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 29.695 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 29.695 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 29.695 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 29.695 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.695 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 29.695 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 29.695 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 29.695 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 29.695 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 31.696 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.697 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.697 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 31.697 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 31.697 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 31.697 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 31.697 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 31.697 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.697 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 31.697 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 31.697 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 31.697 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 31.697 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.595 | state | lab state before the test, try 7: fail |
| 33.698 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.698 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.698 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 33.698 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 33.698 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 33.698 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 33.698 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 33.698 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.698 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 33.698 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 33.698 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 33.698 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 33.698 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 35.700 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.700 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.700 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 35.700 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 35.700 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 35.700 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 35.700 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 35.700 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.700 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 35.700 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 35.700 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 35.700 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 35.700 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 37.693 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.693 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.693 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 37.693 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 37.693 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 37.693 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 37.693 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 37.693 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.693 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 37.693 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 37.693 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 37.693 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 37.693 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 37.939 | state | lab state before the test, try 8: fail |
| 39.700 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.700 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.700 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 39.700 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 39.700 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 39.700 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 39.700 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 39.700 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.700 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 39.700 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 39.700 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 39.700 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 39.700 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 41.701 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.702 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.702 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 41.702 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 41.702 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 41.702 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 41.702 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 41.702 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.702 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 41.702 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 41.702 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 41.702 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 41.702 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 43.283 | state | lab state before the test, try 9: fail |
| 43.704 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.704 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.704 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 43.704 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 43.704 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 43.704 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 43.704 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 43.704 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.704 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 43.704 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 43.704 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 43.704 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 43.704 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 45.706 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.706 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.706 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 45.706 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 45.706 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 45.706 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 45.706 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 45.706 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.706 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 45.706 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 45.706 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 45.707 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 45.707 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 47.708 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.708 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.708 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 47.708 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 47.708 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 47.708 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 47.708 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 47.709 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.709 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 47.709 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 47.709 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 47.709 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 47.709 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.615 | state | lab state before the test, try 10: fail |
| 49.710 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.710 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.710 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 49.710 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 49.710 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 49.710 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 49.710 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 49.710 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.710 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 49.710 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 49.710 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 49.710 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 49.710 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 51.712 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.712 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.712 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 51.712 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 51.712 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 51.712 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 51.712 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 51.712 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.712 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 51.712 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 51.712 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 51.712 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 51.712 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 53.717 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 53.717 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 53.717 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 53.717 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 53.717 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 53.717 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 53.717 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 53.717 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 53.717 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 53.717 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 53.717 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 53.717 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 53.717 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 53.967 | state | lab state before the test, try 11: fail |
| 55.716 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 55.716 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 55.716 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 55.716 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 55.716 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 55.716 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 55.716 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 55.717 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 55.717 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 55.717 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 55.717 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 55.717 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 55.717 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 57.718 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 57.719 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 57.719 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 57.719 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 57.719 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 57.719 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 57.719 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 57.719 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 57.719 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 57.719 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 57.719 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 57.719 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 57.719 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 59.310 | state | lab state before the test, try 12: fail |
| 59.720 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 59.721 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 59.721 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 59.721 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 59.721 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 59.721 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 59.721 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 59.721 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 59.721 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 59.721 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 59.721 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 59.721 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 59.721 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 61.722 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 61.722 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 61.722 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 61.722 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 61.722 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 61.722 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 61.722 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 61.722 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 61.722 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 61.722 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 61.722 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 61.722 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 61.722 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 63.724 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 63.724 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 63.724 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 63.724 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 63.724 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 63.724 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 63.724 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 63.724 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 63.724 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 63.724 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 63.724 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 63.724 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 63.724 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.651 | state | lab state before the test, try 13: fail |
| 65.730 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 65.731 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 65.731 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 65.731 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 65.731 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 65.731 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 65.731 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 65.731 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 65.731 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 65.731 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 65.731 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 65.731 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 65.731 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 67.732 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 67.732 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 67.732 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 67.732 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 67.732 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 67.732 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 67.732 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 67.732 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 67.732 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 67.732 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 67.732 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 67.732 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 67.732 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 69.733 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 69.734 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 69.734 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 69.734 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 69.734 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 69.734 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 69.734 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 69.734 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 69.734 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 69.734 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 69.734 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 69.734 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 69.734 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 69.996 | state | lab state before the test, try 14: fail |
| 71.741 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 71.741 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 71.741 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 71.741 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 71.741 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 71.741 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 71.741 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 71.741 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 71.741 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 71.741 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 71.741 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 71.741 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 71.741 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 73.742 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 73.742 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 73.742 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 73.742 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 73.742 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 73.742 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 73.742 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 73.743 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 73.743 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 73.743 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 73.743 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 73.743 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 73.743 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 75.328 | state | lab state before the test, try 15: fail |
| 75.751 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 75.751 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 75.751 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 75.751 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 75.751 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 75.751 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 75.751 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 75.751 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 75.751 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 75.751 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 75.751 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 75.751 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 75.751 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 77.753 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 77.753 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 77.753 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 77.753 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 77.753 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 77.753 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 77.753 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 77.753 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 77.753 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 77.753 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 77.753 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 77.753 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 77.753 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 79.755 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 79.756 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 79.756 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 79.756 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 79.756 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 79.756 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 79.756 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 79.756 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 79.756 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 79.756 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 79.756 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 79.756 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 79.756 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.658 | state | lab state before the test, try 16: fail |
| 81.763 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 81.763 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 81.763 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 81.763 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 81.763 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 81.763 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 81.763 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 81.764 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 81.764 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 81.764 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 81.764 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 81.764 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 81.764 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 83.765 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 83.766 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 83.766 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 83.766 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 83.766 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 83.766 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 83.766 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 83.766 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 83.766 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 83.766 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 83.766 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 83.766 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 83.766 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 85.770 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 85.771 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 85.771 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 85.771 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 85.771 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 85.771 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 85.771 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 85.771 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 85.771 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 85.771 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 85.771 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 85.771 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 85.771 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 85.997 | state | lab state before the test, try 17: fail |
| 87.769 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 87.769 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 87.769 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 87.769 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 87.769 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 87.769 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 87.769 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 87.769 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 87.769 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 87.769 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 87.769 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 87.769 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 87.769 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 89.771 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 89.771 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 89.771 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 89.771 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 89.771 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 89.771 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 89.771 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 89.771 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 89.771 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 89.771 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 89.771 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 89.771 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 89.771 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 91.339 | state | lab state before the test, try 18: fail |
| 91.773 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 91.774 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 91.774 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 91.774 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 91.774 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 91.774 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 91.774 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 91.774 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 91.774 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 91.774 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 91.774 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 91.774 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 91.774 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 93.776 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 93.776 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 93.776 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 93.776 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 93.776 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 93.776 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 93.776 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 93.776 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 93.776 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 93.776 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 93.776 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 93.776 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 93.776 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 95.778 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 95.778 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 95.778 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 95.778 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 95.778 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 95.778 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 95.778 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 95.778 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 95.778 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 95.778 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 95.778 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 95.778 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 95.778 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.681 | state | lab state before the test, try 19: fail |
| 97.775 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 97.775 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 97.775 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 97.775 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 97.775 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 97.775 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 97.775 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 97.775 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 97.775 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 97.775 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 97.776 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 97.776 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 97.776 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 99.777 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 99.777 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 99.777 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 99.777 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 99.777 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 99.778 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 99.778 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 99.778 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 99.778 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 99.778 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 99.778 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 99.778 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 99.778 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 101.778 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 101.778 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 101.778 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 101.778 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 101.778 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 101.778 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 101.778 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 101.778 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 101.778 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 101.778 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 101.778 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 101.778 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 101.778 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.014 | state | lab state before the test, try 20: fail |
| 103.784 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 103.784 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 103.784 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 103.784 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 103.784 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 103.784 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 103.784 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 103.784 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 103.784 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 103.784 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 103.784 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 103.784 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 103.784 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 105.786 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 105.786 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 105.786 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 105.786 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 105.786 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 105.786 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 105.786 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 105.786 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 105.786 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 105.786 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 105.786 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 105.786 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 105.786 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 107.368 | state | lab state before the test, try 21: fail |
| 107.785 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 107.786 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 107.786 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 107.786 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 107.786 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 107.786 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 107.786 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 107.786 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 107.786 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 107.786 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 107.786 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 107.786 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 107.786 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 109.788 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 109.788 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 109.788 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 109.788 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 109.788 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 109.788 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 109.788 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 109.788 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 109.788 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 109.788 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 109.788 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 109.788 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 109.788 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 111.790 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 111.790 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 111.790 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 111.790 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 111.790 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 111.790 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 111.790 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 111.790 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 111.790 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 111.790 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 111.790 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 111.790 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 111.790 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.703 | state | lab state before the test, try 22: fail |
| 113.792 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 113.793 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 113.793 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 113.793 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 113.793 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 113.793 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 113.793 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 113.793 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 113.793 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 113.793 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 113.793 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 113.793 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 113.793 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 115.794 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 115.794 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 115.794 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 115.794 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 115.794 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 115.794 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 115.794 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 115.795 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 115.795 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 115.795 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 115.795 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 115.795 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 115.795 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 117.800 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 117.800 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 117.800 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 117.800 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 117.800 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 117.800 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 117.800 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 117.800 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 117.800 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 117.800 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 117.800 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 117.800 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 117.800 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.059 | state | lab state before the test, try 23: fail |
| 119.805 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 119.805 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 119.805 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 119.805 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 119.805 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 119.805 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 119.805 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 119.806 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 119.806 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 119.806 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 119.806 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 119.806 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 119.806 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 120.000 | state | start deadline of 120 s passed |
| 120.001 | stopped | captures and streams stopped |
| 120.001 | run error | The lab state checks did not pass within the 120 s start deadline |
| 120.028 | access-switch log | script,info networka primary-power-loss end |
| 120.069 | switch1 log | script,info networka primary-power-loss end |
| 120.111 | switch2 log | script,info networka primary-power-loss end |
| 120.119 | switch log | marker 'networka primary-power-loss end' written on access-switch, switch1, switch2 |
