# FAIL — primary-reboot

Reboot switch1 in its checked MLAG primary role and measure both directions between host1 and host2.

- The devices showed a state other than the expected one on try 23, the last before the 120 s start deadline: access-switch bridge\_port: expected {"forwarding": true}, observed {"forwarding": false}.
- The state before the test was not checked.
- The run stopped before the switch log window started, so the log rules are not judged.
- The run stopped: The lab state checks did not pass within the 120 s start deadline

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Baseline | host2:bond0 → host1:eth1 | 0 s | unmeasured | unmeasured | error |
| Reboot switch1 | host1:eth1 → host2:bond0 | 5 s | unmeasured | unmeasured | error |
| Reboot switch1 | host2:bond0 → host1:eth1 | 5 s | unmeasured | unmeasured | error |
| Reboot recovery | host1:eth1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Reboot recovery | host2:bond0 → host1:eth1 | 0 s | unmeasured | unmeasured | error |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -372.620 | switch1 log | interface,info ether3 link down |
| -372.620 | switch1 log | interface,info ether4 link down |
| -372.618 | switch1 log | bridge,stp ether2:0  learning |
| -372.618 | switch1 log | bridge,stp ether2:0  forwarding |
| -372.615 | switch1 log | interface,info access-switch link up |
| -372.609 | switch1 log | interface,info host2 link up |
| -372.607 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| -372.607 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| -372.607 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| -372.607 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| -372.607 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| -372.607 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -372.605 | switch1 log | bridge,stp host2:0  becomes Designated |
| -372.605 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -372.605 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| -372.604 | switch1 log | bridge,stp host2:0  learning |
| -372.604 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| -372.604 | switch1 log | bridge,stp host2:0  forwarding |
| -372.581 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| -372.581 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| -372.580 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| -372.580 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| -372.580 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| -372.580 | switch2 log | bridge,stp host2:0  becomes Designated |
| -372.580 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -372.580 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| -372.580 | switch2 log | bridge,stp host2:0  learning |
| -372.580 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| -372.580 | switch2 log | bridge,stp host2:0  forwarding |
| -372.280 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -372.280 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -372.280 | switch1 log | bridge,stp access-switch:0  becomes Root |
| -372.280 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -372.280 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -372.280 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -372.280 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOT |
| -372.280 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| -372.280 | switch1 log | bridge,stp access-switch:0  learning |
| -372.280 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_RETIRED |
| -372.280 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -372.280 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| -372.280 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| -372.280 | access-switch log | bridge,stp uplink:0  becomes Designated |
| -372.280 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| -372.280 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| -372.280 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -372.279 | access-switch log | bridge,stp ether4:0  becomes Designated |
| -372.279 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| -372.279 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_LEARN |
| -372.279 | access-switch log | bridge,stp ether4:0  learning |
| -372.279 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_FORWARD |
| -372.279 | access-switch log | bridge,stp ether4:0  forwarding |
| -372.278 | switch1 log | bridge,stp access-switch:0  forwarding |
| -372.278 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| -372.278 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -372.278 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| -372.278 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| -372.278 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -372.278 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -372.278 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -372.278 | switch2 log | bridge,stp access-switch:0  becomes Root |
| -372.278 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -372.278 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -372.278 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -372.278 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOT |
| -372.278 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| -372.278 | switch2 log | bridge,stp access-switch:0  learning |
| -372.278 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_RETIRED |
| -372.278 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -372.278 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -372.278 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| -372.278 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| -372.278 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| -372.278 | switch2 log | bridge,stp access-switch:0  forwarding |
| -372.278 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| -372.278 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -372.278 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| -372.278 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| -372.277 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| -372.276 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| -371.944 | switch1 log | ssh,critical SSH host key regenerated: SHA256:bXYkn/rxHMLx2vQJeb/4LyJAy3RYJfV09CV4+V5eQ+c= |
| -371.625 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| -371.625 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| -371.624 | switch2 log | ssh,critical SSH host key regenerated: SHA256:0n6jnkakM9jFBkBnc/hHPLQUVK/FuBcQam6J/j9c4h8= |
| -371.597 | switch1 log | bridge,warning "bridge" peer failed to sync fdb: 02:00:00:21:01:01 vid: 0 - possible vlan misconfiguration |
| -371.304 | access-switch log | ssh,critical SSH host key regenerated: SHA256:P0ipJ74+UWi705KafKwwzMoLsrw55hqZ3uBHsjtfqaQ= |
| -370.945 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -370.945 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -370.945 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| -370.304 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -369.944 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| -369.944 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| -369.623 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| -369.623 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| -368.302 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -368.302 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -368.302 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -368.302 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -368.302 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -368.302 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -368.302 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -368.302 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -368.302 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -368.302 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -368.302 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -368.302 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -368.302 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -366.301 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -366.300 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -366.300 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -366.300 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -366.300 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -366.300 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -366.300 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -366.300 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -366.300 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -366.300 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -366.300 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -366.300 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -366.300 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -364.298 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -364.298 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -364.298 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -364.298 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -364.298 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -364.298 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -364.298 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -364.297 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -364.297 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -364.297 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -364.297 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -364.297 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -364.297 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -362.298 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -362.298 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -362.298 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -362.298 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -362.298 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -362.298 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -362.298 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -362.297 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -362.297 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -362.297 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -362.297 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -362.297 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -362.297 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -360.296 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -360.295 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -360.295 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -360.295 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -360.295 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -360.295 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -360.295 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -360.295 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -360.295 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -360.295 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -360.295 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -360.295 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -360.295 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -358.293 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -358.293 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -358.293 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -358.293 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -358.293 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -358.293 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -358.293 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -358.293 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -358.292 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -358.292 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -358.292 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -358.292 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -358.292 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -356.291 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -356.290 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -356.290 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -356.290 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -356.290 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -356.290 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -356.290 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -356.290 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -356.290 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -356.290 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -356.290 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -356.290 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -356.290 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -354.290 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -354.289 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -354.289 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -354.289 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -354.289 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -354.289 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -354.289 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -354.289 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -354.289 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -354.289 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -354.289 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -354.289 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -354.289 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -352.288 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -352.288 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -352.288 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -352.288 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -352.288 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -352.288 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -352.288 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -352.288 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -352.288 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -352.288 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -352.288 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -352.287 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -352.287 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -350.286 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -350.286 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -350.286 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -350.286 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -350.286 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -350.286 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -350.286 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -350.285 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -350.285 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -350.285 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -350.285 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -350.285 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -350.285 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -348.284 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -348.283 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -348.283 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -348.283 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -348.283 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -348.283 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -348.283 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -348.283 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -348.283 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -348.283 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -348.283 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -348.283 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -348.283 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -346.288 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -346.288 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -346.288 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -346.288 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -346.288 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -346.288 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -346.288 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -346.287 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -346.287 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -346.287 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -346.287 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -346.287 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -346.287 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -344.286 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -344.286 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -344.286 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -344.286 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -344.286 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -344.286 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -344.286 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -344.285 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -344.285 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -344.285 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -344.285 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -344.285 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -344.285 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -342.287 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -342.286 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -342.286 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -342.286 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -342.286 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -342.286 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -342.286 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -342.286 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -342.286 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -342.286 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -342.286 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -342.286 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -342.286 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -340.285 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -340.284 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -340.284 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -340.284 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -340.284 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -340.284 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -340.284 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -340.284 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -340.284 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -340.284 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -340.284 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -340.284 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -340.284 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -338.282 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -338.282 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -338.282 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -338.282 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -338.282 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -338.282 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -338.282 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -338.282 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -338.282 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -338.282 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -338.282 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -338.282 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -338.282 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -336.285 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -336.285 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -336.285 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -336.285 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -336.285 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -336.285 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -336.285 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -336.284 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -336.284 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -336.284 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -336.284 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -336.284 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -336.284 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -334.283 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -334.282 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -334.282 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -334.282 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -334.282 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -334.282 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -334.282 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -334.282 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -334.282 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -334.282 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -334.282 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -334.282 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -334.282 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -332.281 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -332.281 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -332.281 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -332.281 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -332.281 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -332.281 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -332.281 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -332.280 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -332.280 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -332.280 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -332.280 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -332.280 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -332.280 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -330.280 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -330.280 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -330.280 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -330.280 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -330.280 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -330.280 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -330.280 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -330.279 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -330.279 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -330.279 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -330.279 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -330.279 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -330.279 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -328.278 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -328.277 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -328.277 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -328.277 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -328.277 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -328.277 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -328.277 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -328.277 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -328.277 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -328.277 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -328.277 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -328.277 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -328.277 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -326.275 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -326.274 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -326.274 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -326.274 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -326.274 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -326.274 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -326.274 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -326.274 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -326.274 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -326.274 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -326.274 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -326.274 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -326.274 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -324.273 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -324.272 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -324.272 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -324.272 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -324.272 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -324.272 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -324.272 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -324.272 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -324.272 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -324.272 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -324.272 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -324.272 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -324.272 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -322.271 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -322.271 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -322.271 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -322.271 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -322.271 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -322.271 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -322.271 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -322.270 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -322.270 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -322.270 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -322.270 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -322.270 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -322.270 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -320.263 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -320.263 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -320.263 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -320.263 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -320.263 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -320.263 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -320.263 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -320.263 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -320.263 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -320.263 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -320.263 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -320.263 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -320.263 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -318.262 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -318.262 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -318.262 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -318.262 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -318.262 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -318.262 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -318.262 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -318.262 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -318.262 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -318.262 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -318.262 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -318.262 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -318.262 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -316.260 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -316.260 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -316.260 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -316.260 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -316.260 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -316.260 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -316.260 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -316.259 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -316.259 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -316.259 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -316.259 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -316.259 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -316.259 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -314.250 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -314.250 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -314.250 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -314.250 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -314.250 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -314.250 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -314.250 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -314.250 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -314.250 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -314.250 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -314.250 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -314.250 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -314.250 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -312.248 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -312.248 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -312.248 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -312.248 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -312.248 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -312.248 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -312.248 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -312.247 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -312.247 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -312.247 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -312.247 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -312.247 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -312.247 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -310.249 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -310.249 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -310.249 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -310.249 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -310.249 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -310.249 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -310.249 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -310.249 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -310.249 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -310.249 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -310.249 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -310.249 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -310.249 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -308.247 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -308.247 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -308.247 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -308.247 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -308.247 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -308.247 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -308.247 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -308.247 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -308.247 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -308.247 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -308.247 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -308.247 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -308.247 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -306.245 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -306.245 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -306.245 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -306.245 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -306.245 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -306.245 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -306.245 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -306.244 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -306.244 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -306.244 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -306.244 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -306.244 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -306.244 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -304.244 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -304.244 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -304.244 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -304.244 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -304.244 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -304.244 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -304.244 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -304.244 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -304.244 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -304.244 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -304.244 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -304.244 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -304.244 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -302.242 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -302.242 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -302.242 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -302.242 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -302.242 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -302.242 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -302.242 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -302.242 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -302.242 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -302.242 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -302.242 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -302.242 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -302.242 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -300.240 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -300.240 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -300.240 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -300.240 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -300.240 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -300.240 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -300.240 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -300.240 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -300.240 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -300.240 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -300.240 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -300.240 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -300.240 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -298.235 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -298.235 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -298.235 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -298.235 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -298.235 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -298.235 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -298.235 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -298.235 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -298.235 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -298.235 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -298.235 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -298.235 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -298.235 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -296.233 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -296.233 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -296.233 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -296.233 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -296.233 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -296.233 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -296.233 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -296.232 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -296.232 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -296.232 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -296.232 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -296.232 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -296.232 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -294.237 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -294.236 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -294.236 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -294.236 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -294.236 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -294.236 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -294.236 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -294.236 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -294.236 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -294.236 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -294.236 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -294.236 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -294.236 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -292.235 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -292.234 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -292.234 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -292.234 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -292.234 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -292.234 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -292.234 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -292.234 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -292.234 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -292.234 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -292.234 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -292.234 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -292.234 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -290.232 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -290.232 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -290.232 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -290.232 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -290.232 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -290.232 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -290.232 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -290.232 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -290.232 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -290.232 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -290.232 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -290.232 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -290.232 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -288.237 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -288.236 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -288.236 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -288.236 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -288.236 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -288.236 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -288.236 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -288.236 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -288.236 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -288.236 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -288.236 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -288.236 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -288.236 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -286.234 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -286.234 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -286.234 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -286.234 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -286.234 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -286.234 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -286.234 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -286.234 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -286.234 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -286.234 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -286.234 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -286.234 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -286.234 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -284.232 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -284.232 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -284.232 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -284.232 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -284.232 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -284.232 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -284.232 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -284.232 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -284.232 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -284.232 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -284.232 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -284.232 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -284.232 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -282.230 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -282.230 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -282.230 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -282.230 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -282.230 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -282.230 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -282.230 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -282.230 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -282.230 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -282.230 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -282.230 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -282.230 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -282.230 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -280.228 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -280.228 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -280.228 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -280.228 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -280.228 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -280.228 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -280.228 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -280.228 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -280.228 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -280.228 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -280.228 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -280.228 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -280.228 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -278.225 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -278.225 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -278.225 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -278.225 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -278.225 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -278.225 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -278.225 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -278.225 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -278.225 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -278.225 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -278.225 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -278.225 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -278.225 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -276.223 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -276.223 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -276.223 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -276.223 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -276.223 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -276.223 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -276.223 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -276.223 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -276.223 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -276.223 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -276.223 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -276.222 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -276.222 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -274.221 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -274.221 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -274.221 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -274.221 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -274.221 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -274.221 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -274.221 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -274.221 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -274.221 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -274.221 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -274.221 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -274.221 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -274.221 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -272.213 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -272.213 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -272.213 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -272.213 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -272.213 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -272.212 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -272.212 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -272.212 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -272.212 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -272.212 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -272.212 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -272.212 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -272.212 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -270.211 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -270.211 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -270.211 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -270.211 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -270.211 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -270.211 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -270.211 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -270.211 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -270.211 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -270.211 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -270.211 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -270.211 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -270.211 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -268.209 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -268.209 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -268.209 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -268.209 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -268.209 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -268.209 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -268.209 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -268.209 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -268.209 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -268.209 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -268.209 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -268.209 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -268.209 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -266.208 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -266.208 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -266.208 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -266.208 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -266.208 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -266.208 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -266.208 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -266.207 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -266.207 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -266.207 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -266.207 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -266.207 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -266.207 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -264.206 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -264.206 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -264.206 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -264.206 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -264.206 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -264.206 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -264.206 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -264.205 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -264.205 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -264.205 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -264.205 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -264.205 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -264.205 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -262.208 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -262.207 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -262.207 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -262.207 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -262.207 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -262.207 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -262.207 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -262.207 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -262.207 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -262.207 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -262.207 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -262.207 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -262.207 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -260.205 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -260.205 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -260.205 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -260.205 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -260.205 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -260.205 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -260.205 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -260.205 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -260.205 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -260.205 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -260.205 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -260.205 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -260.205 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -258.203 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -258.203 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -258.203 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -258.203 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -258.203 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -258.203 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -258.203 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -258.203 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -258.203 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -258.203 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -258.203 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -258.203 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -258.203 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -256.208 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -256.208 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -256.208 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -256.208 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -256.208 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -256.208 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -256.208 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -256.208 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -256.208 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -256.208 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -256.208 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -256.207 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -256.207 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -254.206 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -254.206 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -254.206 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -254.206 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -254.206 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -254.206 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -254.206 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -254.205 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -254.205 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -254.205 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -254.205 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -254.205 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -254.205 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -252.204 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -252.203 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -252.203 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -252.203 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -252.203 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -252.203 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -252.203 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -252.203 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -252.203 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -252.203 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -252.203 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -252.203 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -252.203 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -250.207 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -250.207 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -250.207 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -250.207 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -250.207 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -250.207 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -250.207 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -250.207 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -250.207 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -250.207 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -250.207 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -250.207 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -250.207 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -248.205 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -248.205 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -248.205 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -248.205 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -248.205 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -248.205 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -248.205 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -248.205 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -248.205 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -248.205 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -248.205 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -248.205 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -248.205 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -246.208 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -246.208 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -246.208 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -246.208 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -246.208 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -246.208 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -246.208 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -246.208 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -246.208 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -246.208 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -246.208 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -246.208 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -246.208 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -244.308 | access-switch log | script,info networka access-uplink-member-loss end |
| -244.267 | switch1 log | script,info networka access-uplink-member-loss end |
| -244.242 | switch2 log | script,info networka access-uplink-member-loss end |
| -244.208 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -244.208 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -244.208 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -244.208 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -244.208 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -244.208 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -244.208 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -244.208 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -244.208 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -244.208 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -244.208 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -244.208 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -244.207 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -242.208 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -242.208 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -242.208 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -242.208 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -242.208 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -242.208 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -242.208 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -242.207 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -242.207 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -242.207 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -242.207 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -242.207 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -242.207 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -240.206 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -240.205 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -240.205 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -240.205 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -240.205 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -240.205 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -240.205 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -240.205 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -240.205 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -240.205 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -240.205 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -240.205 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -240.205 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -238.204 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -238.203 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -238.203 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -238.203 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -238.203 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -238.203 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -238.203 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -238.203 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -238.203 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -238.203 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -238.203 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -238.203 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -238.203 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -236.200 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -236.200 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -236.200 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -236.200 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -236.200 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -236.200 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -236.200 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -236.200 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -236.200 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -236.200 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -236.200 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -236.200 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -236.200 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -234.198 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -234.198 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -234.198 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -234.198 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -234.198 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -234.198 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -234.198 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -234.198 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -234.198 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -234.198 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -234.198 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -234.198 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -234.198 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -232.196 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -232.196 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -232.196 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -232.196 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -232.196 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -232.196 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -232.196 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -232.196 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -232.196 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -232.196 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -232.196 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -232.196 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -232.196 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -230.192 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -230.192 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -230.192 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -230.192 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -230.192 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -230.192 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -230.192 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -230.192 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -230.192 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -230.192 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -230.192 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -230.192 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -230.192 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -228.190 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -228.190 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -228.190 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -228.190 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -228.190 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -228.190 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -228.190 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -228.190 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -228.190 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -228.190 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -228.190 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -228.190 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -228.190 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -226.185 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -226.185 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -226.185 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -226.185 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -226.185 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -226.185 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -226.185 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -226.185 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -226.185 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -226.185 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -226.185 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -226.185 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -226.185 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -224.183 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -224.183 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -224.183 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -224.183 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -224.183 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -224.183 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -224.183 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -224.182 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -224.182 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -224.182 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -224.182 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -224.182 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -224.182 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -222.181 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -222.181 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -222.181 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -222.181 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -222.181 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -222.181 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -222.181 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -222.181 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -222.181 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -222.181 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -222.181 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -222.181 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -222.181 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -220.183 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -220.182 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -220.182 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -220.182 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -220.182 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -220.182 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -220.182 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -220.182 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -220.182 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -220.182 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -220.182 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -220.182 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -220.182 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -218.181 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -218.180 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -218.180 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -218.180 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -218.180 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -218.180 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -218.180 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -218.180 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -218.180 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -218.180 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -218.180 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -218.180 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -218.180 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -216.178 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -216.178 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -216.178 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -216.178 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -216.178 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -216.178 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -216.178 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -216.178 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -216.178 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -216.178 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -216.178 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -216.178 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -216.178 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -214.179 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -214.178 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -214.178 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -214.178 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -214.178 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -214.178 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -214.178 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -214.178 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -214.178 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -214.178 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -214.178 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -214.178 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -214.178 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -212.177 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -212.176 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -212.176 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -212.176 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -212.176 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -212.176 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -212.176 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -212.176 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -212.176 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -212.176 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -212.176 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -212.176 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -212.176 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -210.177 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -210.177 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -210.177 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -210.177 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -210.177 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -210.177 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -210.177 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -210.177 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -210.177 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -210.177 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -210.177 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -210.177 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -210.177 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -208.175 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -208.175 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -208.175 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -208.175 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -208.175 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -208.175 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -208.175 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -208.175 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -208.175 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -208.175 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -208.175 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -208.175 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -208.175 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -206.173 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -206.173 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -206.173 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -206.173 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -206.173 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -206.173 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -206.173 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -206.172 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -206.172 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -206.172 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -206.172 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -206.172 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -206.172 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -204.171 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -204.170 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -204.170 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -204.170 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -204.170 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -204.170 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -204.170 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -204.170 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -204.170 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -204.170 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -204.170 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -204.170 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -204.170 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -202.168 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -202.168 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -202.168 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -202.168 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -202.168 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -202.168 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -202.168 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -202.168 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -202.168 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -202.168 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -202.168 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -202.168 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -202.168 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -200.166 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -200.166 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -200.166 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -200.166 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -200.166 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -200.166 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -200.166 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -200.166 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -200.166 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -200.166 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -200.166 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -200.166 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -200.166 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -198.169 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -198.169 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -198.169 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -198.169 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -198.169 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -198.169 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -198.169 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -198.168 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -198.168 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -198.168 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -198.168 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -198.168 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -198.168 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -196.167 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -196.166 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -196.166 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -196.166 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -196.166 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -196.166 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -196.166 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -196.166 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -196.166 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -196.166 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -196.166 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -196.166 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -196.166 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -194.162 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -194.162 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -194.162 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -194.162 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -194.162 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -194.162 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -194.162 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -194.162 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -194.162 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -194.162 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -194.162 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -194.162 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -194.162 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -192.161 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -192.160 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -192.160 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -192.160 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -192.160 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -192.160 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -192.160 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -192.160 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -192.160 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -192.160 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -192.160 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -192.160 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -192.160 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -190.158 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -190.158 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -190.158 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -190.158 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -190.158 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -190.158 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -190.158 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -190.158 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -190.158 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -190.158 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -190.158 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -190.158 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -190.158 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -188.158 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -188.158 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -188.158 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -188.158 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -188.158 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -188.158 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -188.158 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -188.158 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -188.158 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -188.158 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -188.158 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -188.158 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -188.158 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -186.156 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -186.156 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -186.156 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -186.156 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -186.156 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -186.156 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -186.156 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -186.156 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -186.156 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -186.156 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -186.156 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -186.156 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -186.156 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -184.154 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -184.154 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -184.154 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -184.154 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -184.154 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -184.154 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -184.154 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -184.154 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -184.154 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -184.154 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -184.154 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -184.154 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -184.154 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -182.156 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -182.156 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -182.156 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -182.156 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -182.156 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -182.156 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -182.156 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -182.156 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -182.156 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -182.156 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -182.156 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -182.156 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -182.156 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -180.154 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -180.154 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -180.154 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -180.154 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -180.154 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -180.154 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -180.154 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -180.153 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -180.153 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -180.153 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -180.153 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -180.153 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -180.153 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -178.151 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -178.151 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -178.151 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -178.151 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -178.151 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -178.151 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -178.151 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -178.150 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -178.150 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -178.150 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -178.150 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -178.150 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -178.150 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -176.149 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -176.148 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -176.148 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -176.148 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -176.148 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -176.148 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -176.148 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -176.148 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -176.148 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -176.148 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -176.148 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -176.148 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -176.148 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -174.146 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -174.146 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -174.146 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -174.146 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -174.146 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -174.146 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -174.146 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -174.146 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -174.146 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -174.146 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -174.146 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -174.146 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -174.146 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -172.144 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -172.143 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -172.143 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -172.143 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -172.143 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -172.143 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -172.143 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -172.143 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -172.143 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -172.143 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -172.143 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -172.143 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -172.143 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -170.142 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -170.141 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -170.141 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -170.141 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -170.141 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -170.141 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -170.141 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -170.141 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -170.141 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -170.141 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -170.141 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -170.141 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -170.141 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -168.140 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -168.139 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -168.139 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -168.139 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -168.139 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -168.139 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -168.139 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -168.139 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -168.139 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -168.139 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -168.139 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -168.139 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -168.139 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -166.133 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -166.133 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -166.133 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -166.133 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -166.133 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -166.132 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -166.132 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -166.132 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -166.132 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -166.132 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -166.132 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -166.132 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -166.132 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -164.131 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -164.130 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -164.130 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -164.130 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -164.130 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -164.130 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -164.130 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -164.130 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -164.130 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -164.130 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -164.130 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -164.130 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -164.130 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -162.124 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -162.123 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -162.123 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -162.123 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -162.123 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -162.123 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -162.123 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -162.123 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -162.123 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -162.123 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -162.123 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -162.123 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -162.123 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -160.122 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -160.121 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -160.121 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -160.121 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -160.121 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -160.121 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -160.121 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -160.121 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -160.121 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -160.121 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -160.121 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -160.121 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -160.121 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -158.120 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -158.120 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -158.120 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -158.120 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -158.120 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -158.119 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -158.119 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -158.119 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -158.119 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -158.119 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -158.119 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -158.119 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -158.119 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -156.111 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -156.111 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -156.111 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -156.111 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -156.111 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -156.111 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -156.111 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -156.110 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -156.110 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -156.110 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -156.110 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -156.110 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -156.110 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -154.109 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -154.108 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -154.108 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -154.108 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -154.108 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -154.108 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -154.108 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -154.108 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -154.108 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -154.108 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -154.108 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -154.108 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -154.108 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -152.107 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -152.106 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -152.106 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -152.106 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -152.106 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -152.106 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -152.106 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -152.106 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -152.106 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -152.106 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -152.106 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -152.106 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -152.106 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -150.106 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -150.105 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -150.105 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -150.105 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -150.105 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -150.105 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -150.105 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -150.105 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -150.105 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -150.105 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -150.105 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -150.105 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -150.105 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -148.103 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -148.103 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -148.103 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -148.103 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -148.103 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -148.103 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -148.103 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -148.103 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -148.103 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -148.103 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -148.103 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -148.103 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -148.103 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -146.109 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -146.109 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -146.109 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -146.109 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -146.109 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -146.109 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -146.109 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -146.108 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -146.108 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -146.108 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -146.108 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -146.108 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -146.108 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -144.107 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -144.107 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -144.107 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -144.107 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -144.107 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -144.107 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -144.107 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -144.106 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -144.106 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -144.106 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -144.106 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -144.106 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -144.106 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -142.105 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -142.104 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -142.104 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -142.104 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -142.104 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -142.104 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -142.104 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -142.104 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -142.104 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -142.104 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -142.104 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -142.104 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -142.104 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -140.108 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -140.108 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -140.108 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -140.108 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -140.108 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -140.108 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -140.108 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -140.108 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -140.108 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -140.108 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -140.108 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -140.108 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -140.108 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -138.106 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -138.106 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -138.106 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -138.106 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -138.106 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -138.106 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -138.106 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -138.106 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -138.106 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -138.106 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -138.106 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -138.106 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -138.106 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -136.104 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -136.104 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -136.104 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -136.104 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -136.104 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -136.104 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -136.104 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -136.104 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -136.104 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -136.104 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -136.104 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -136.103 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -136.103 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -134.101 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -134.101 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -134.101 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -134.101 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -134.101 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -134.101 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -134.101 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -134.101 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -134.101 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -134.101 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -134.101 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -134.100 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -134.100 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -132.099 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -132.099 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -132.099 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -132.099 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -132.099 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -132.099 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -132.099 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -132.098 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -132.098 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -132.098 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -132.098 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -132.098 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -132.098 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -130.100 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -130.100 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -130.100 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -130.100 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -130.100 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -130.100 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -130.100 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -130.100 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -130.100 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -130.100 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -130.100 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -130.100 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -130.100 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -128.098 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -128.098 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -128.098 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -128.098 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -128.098 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -128.098 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -128.098 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -128.098 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -128.098 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -128.098 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -128.098 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -128.098 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -128.098 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -126.096 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -126.096 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -126.096 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -126.096 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -126.096 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -126.096 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -126.096 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -126.095 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -126.095 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -126.095 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -126.095 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -126.095 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -126.095 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -124.092 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -124.091 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -124.091 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -124.091 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -124.091 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -124.091 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -124.091 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -124.091 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -124.091 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -124.091 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -124.091 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -124.091 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -124.091 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -122.917 | access-switch log | script,info networka baseline end |
| -122.884 | switch1 log | script,info networka baseline end |
| -122.859 | switch2 log | script,info networka baseline end |
| -122.085 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -122.084 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -122.084 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -122.084 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -122.084 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -122.084 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -122.084 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -122.084 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -122.084 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -122.084 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -122.084 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -122.084 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -122.084 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -120.088 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -120.088 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -120.088 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -120.088 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -120.088 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -120.088 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -120.088 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -120.088 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -120.088 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -120.088 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -120.088 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -120.088 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -120.088 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -118.086 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -118.086 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -118.086 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -118.086 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -118.086 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -118.086 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -118.086 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -118.086 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -118.086 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -118.086 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -118.086 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -118.086 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -118.086 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -116.084 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -116.084 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -116.084 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -116.084 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -116.084 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -116.084 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -116.084 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -116.084 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -116.084 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -116.084 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -116.084 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -116.084 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -116.084 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -114.087 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -114.087 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -114.087 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -114.087 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -114.087 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -114.087 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -114.087 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -114.087 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -114.087 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -114.087 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -114.087 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -114.087 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -114.087 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -112.085 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -112.085 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -112.085 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -112.085 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -112.085 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -112.085 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -112.085 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -112.085 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -112.085 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -112.085 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -112.085 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -112.085 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -112.085 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -110.084 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -110.084 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -110.084 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -110.084 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -110.084 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -110.084 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -110.084 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -110.084 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -110.084 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -110.084 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -110.084 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -110.084 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -110.084 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -108.083 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -108.083 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -108.083 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -108.083 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -108.083 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -108.083 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -108.083 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -108.083 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -108.083 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -108.083 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -108.083 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -108.083 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -108.083 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -106.081 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -106.081 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -106.081 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -106.081 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -106.081 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -106.081 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -106.081 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -106.081 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -106.081 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -106.081 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -106.081 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -106.081 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -106.081 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -104.080 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -104.080 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -104.080 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -104.080 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -104.080 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -104.080 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -104.080 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -104.080 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -104.080 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -104.080 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -104.080 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -104.080 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -104.080 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -102.078 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -102.078 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -102.078 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -102.078 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -102.078 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -102.078 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -102.078 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -102.077 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -102.077 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -102.077 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -102.077 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -102.077 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -102.077 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -100.076 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -100.075 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -100.075 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -100.075 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -100.075 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -100.075 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -100.075 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -100.075 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -100.075 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -100.075 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -100.075 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -100.075 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -100.075 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -98.080 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -98.079 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -98.079 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -98.079 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -98.079 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -98.079 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -98.079 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -98.079 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -98.079 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -98.079 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -98.079 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -98.079 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -98.079 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -96.077 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -96.077 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -96.077 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -96.077 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -96.077 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -96.077 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -96.077 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -96.077 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -96.077 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -96.077 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -96.077 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -96.077 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -96.077 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -94.075 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -94.075 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -94.075 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -94.075 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -94.075 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -94.075 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -94.075 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -94.074 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -94.074 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -94.074 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -94.074 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -94.074 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -94.074 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -92.073 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -92.073 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -92.073 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -92.073 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -92.073 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -92.073 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -92.073 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -92.073 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -92.073 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -92.073 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -92.073 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -92.073 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -92.073 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -90.071 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -90.071 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -90.071 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -90.071 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -90.071 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -90.071 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -90.071 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -90.071 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -90.071 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -90.071 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -90.071 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -90.071 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -90.071 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -88.061 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -88.061 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -88.061 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -88.061 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -88.061 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -88.061 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -88.061 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -88.061 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -88.061 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -88.061 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -88.061 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -88.061 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -88.061 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -86.059 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -86.059 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -86.059 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -86.059 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -86.059 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -86.059 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -86.059 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -86.059 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -86.059 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -86.059 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -86.059 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -86.059 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -86.059 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -84.057 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -84.057 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -84.057 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -84.057 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -84.057 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -84.057 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -84.057 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -84.056 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -84.056 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -84.056 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -84.056 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -84.056 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -84.056 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -82.059 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -82.059 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -82.059 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -82.059 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -82.059 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -82.059 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -82.059 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -82.058 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -82.058 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -82.058 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -82.058 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -82.058 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -82.058 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -80.057 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -80.057 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -80.057 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -80.057 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -80.057 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -80.057 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -80.057 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -80.056 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -80.056 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -80.056 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -80.056 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -80.056 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -80.056 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -78.053 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -78.053 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -78.053 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -78.053 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -78.053 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -78.053 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -78.053 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -78.053 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -78.053 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -78.053 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -78.053 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -78.053 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -78.053 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -76.051 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -76.050 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -76.050 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -76.050 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -76.050 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -76.050 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -76.050 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -76.050 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -76.050 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -76.050 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -76.050 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -76.050 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -76.050 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -74.049 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -74.049 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -74.049 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -74.049 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -74.049 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -74.049 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -74.049 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -74.049 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -74.049 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -74.049 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -74.049 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -74.049 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -74.049 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -72.046 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -72.046 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -72.046 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -72.046 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -72.046 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -72.046 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -72.046 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -72.045 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -72.045 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -72.045 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -72.045 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -72.045 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -72.045 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -70.044 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -70.044 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -70.044 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -70.044 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -70.044 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -70.043 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -70.043 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -70.043 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -70.043 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -70.043 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -70.043 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -70.043 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -70.043 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -68.042 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -68.042 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -68.042 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -68.042 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -68.042 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -68.042 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -68.042 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -68.042 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -68.042 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -68.042 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -68.042 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -68.042 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -68.042 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -66.047 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -66.047 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -66.047 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -66.047 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -66.047 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -66.047 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -66.047 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -66.047 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -66.047 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -66.047 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -66.047 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -66.047 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -66.047 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -64.045 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -64.045 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -64.045 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -64.045 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -64.045 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -64.045 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -64.045 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -64.045 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -64.045 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -64.045 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -64.045 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -64.045 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -64.045 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -62.050 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -62.049 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -62.049 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -62.049 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -62.049 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -62.049 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -62.049 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -62.049 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -62.049 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -62.049 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -62.049 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -62.049 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -62.049 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -60.047 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -60.047 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -60.047 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -60.047 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -60.047 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -60.047 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -60.047 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -60.047 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -60.047 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -60.047 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -60.047 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -60.047 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -60.047 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -58.045 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -58.045 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -58.045 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -58.045 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -58.045 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -58.045 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -58.045 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -58.045 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -58.045 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -58.045 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -58.045 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -58.045 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -58.045 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -56.050 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -56.050 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -56.050 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -56.050 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -56.050 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -56.050 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -56.050 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -56.050 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -56.050 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -56.050 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -56.050 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -56.050 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -56.050 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -54.048 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -54.048 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -54.048 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -54.048 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -54.048 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -54.048 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -54.048 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -54.048 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -54.048 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -54.048 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -54.048 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -54.048 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -54.048 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -52.046 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -52.046 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -52.046 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -52.046 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -52.046 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -52.046 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -52.046 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -52.045 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -52.045 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -52.045 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -52.045 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -52.045 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -52.045 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -50.045 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -50.045 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -50.045 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -50.045 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -50.045 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -50.045 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -50.045 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -50.045 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -50.045 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -50.045 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -50.045 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -50.045 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -50.045 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -48.043 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -48.043 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -48.043 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -48.043 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -48.043 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -48.043 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -48.043 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -48.043 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -48.043 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -48.043 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -48.043 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -48.043 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -48.043 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -46.049 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -46.049 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -46.049 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -46.049 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -46.049 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -46.049 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -46.049 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -46.049 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -46.049 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -46.049 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -46.049 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -46.049 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -46.049 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -44.047 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -44.047 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -44.047 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -44.047 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -44.047 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -44.047 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -44.047 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -44.047 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -44.047 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -44.047 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -44.047 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -44.047 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -44.047 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -42.045 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -42.045 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -42.045 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -42.045 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -42.045 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -42.045 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -42.045 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -42.044 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -42.044 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -42.044 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -42.044 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -42.044 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -42.044 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -40.049 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -40.048 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -40.048 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -40.048 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -40.048 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -40.048 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -40.048 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -40.048 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -40.048 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -40.048 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -40.048 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -40.048 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -40.048 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -38.047 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -38.046 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -38.046 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -38.046 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -38.046 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -38.046 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -38.046 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -38.046 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -38.046 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -38.046 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -38.046 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -38.046 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -38.046 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -36.044 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -36.044 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -36.044 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -36.044 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -36.044 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -36.044 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -36.044 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -36.044 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -36.044 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -36.044 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -36.044 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -36.044 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -36.044 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -34.049 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -34.049 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -34.049 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -34.049 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -34.049 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -34.049 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -34.049 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -34.048 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -34.048 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -34.048 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -34.048 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -34.048 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -34.048 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -32.047 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -32.047 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -32.047 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -32.047 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -32.046 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -32.046 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -32.046 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -32.046 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -32.046 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -32.046 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -32.046 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -32.046 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -32.046 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -30.043 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -30.042 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -30.042 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -30.042 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -30.042 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -30.042 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -30.042 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -30.042 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -30.042 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -30.042 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -30.042 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -30.042 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -30.042 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -28.040 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -28.040 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -28.040 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -28.040 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -28.040 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -28.040 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -28.040 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -28.040 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -28.040 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -28.040 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -28.040 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -28.040 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -28.040 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -26.038 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -26.038 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -26.038 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -26.038 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -26.038 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -26.038 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -26.038 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -26.038 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -26.038 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -26.038 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -26.038 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -26.038 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -26.038 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -24.034 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -24.034 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -24.034 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -24.034 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -24.034 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -24.034 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -24.034 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -24.034 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -24.034 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -24.034 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -24.034 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -24.034 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -24.034 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -22.032 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -22.032 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -22.032 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -22.032 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -22.032 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -22.032 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -22.032 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -22.032 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -22.032 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -22.032 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -22.032 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -22.032 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -22.032 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -20.030 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -20.030 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -20.030 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -20.030 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -20.030 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -20.030 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -20.030 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -20.030 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -20.030 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -20.030 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -20.030 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -20.030 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -20.030 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -18.025 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -18.025 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -18.025 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -18.025 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -18.025 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -18.025 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -18.025 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -18.025 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -18.025 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -18.025 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -18.025 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -18.025 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -18.025 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -16.024 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -16.023 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -16.023 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -16.023 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -16.023 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -16.023 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -16.023 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -16.023 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -16.023 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -16.023 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -16.023 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -16.023 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -16.023 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -14.028 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -14.028 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -14.028 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -14.028 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -14.028 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -14.028 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -14.028 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -14.028 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -14.028 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -14.028 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -14.028 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -14.028 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -14.028 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -12.026 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -12.026 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -12.026 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -12.026 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -12.026 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -12.026 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -12.025 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -12.025 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -12.025 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -12.025 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -12.025 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -12.025 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -12.025 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -10.024 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -10.023 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -10.023 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -10.023 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -10.023 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -10.023 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -10.023 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -10.023 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -10.023 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -10.023 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -10.023 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -10.023 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -10.023 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -8.028 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -8.027 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -8.027 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -8.027 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -8.027 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -8.027 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -8.027 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -8.027 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -8.027 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -8.027 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -8.027 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -8.027 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -8.027 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -6.026 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -6.025 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -6.025 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -6.025 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -6.025 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -6.025 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -6.025 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -6.025 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -6.025 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -6.025 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -6.025 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -6.025 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -6.025 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -4.024 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -4.023 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -4.023 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -4.023 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -4.023 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -4.023 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -4.023 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -4.023 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -4.023 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -4.023 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -4.023 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -4.023 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -4.023 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -2.029 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -2.028 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -2.028 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -2.028 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -2.028 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -2.028 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -2.028 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -2.028 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -2.028 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -2.028 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -2.028 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -2.028 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -2.028 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.392 | access-switch log | script,info networka primary-power-loss end |
| -1.370 | switch1 log | script,info networka primary-power-loss end |
| -1.346 | switch2 log | script,info networka primary-power-loss end |
| -0.022 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.021 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.021 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -0.021 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -0.021 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -0.021 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -0.021 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -0.021 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.021 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -0.021 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -0.021 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -0.021 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -0.021 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.000 | test | primary-reboot started in lab medium-mlag-rstp-access-root |
| 0.556 | state | lab state before the test, try 1: fail |
| 1.986 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.987 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.987 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 1.987 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 1.987 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 1.987 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 1.987 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 1.987 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.987 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 1.987 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 1.987 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 1.987 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 1.987 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 3.988 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.989 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.989 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 3.989 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 3.989 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 3.989 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 3.989 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 3.989 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.989 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 3.989 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 3.989 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 3.989 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 3.989 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.900 | state | lab state before the test, try 2: fail |
| 5.989 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.989 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.989 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 5.989 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.989 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 5.989 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 5.989 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.989 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.989 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 5.989 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.989 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 5.989 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 5.989 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 7.991 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.991 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.991 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 7.991 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 7.991 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 7.991 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 7.991 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 7.992 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.992 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 7.992 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 7.992 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 7.992 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 7.992 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 9.993 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.994 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.994 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 9.994 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 9.994 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 9.994 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 9.994 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 9.994 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.994 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 9.994 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 9.994 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 9.994 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 9.994 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 11.242 | state | lab state before the test, try 3: fail |
| 11.989 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.990 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.990 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 11.990 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 11.990 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 11.990 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 11.990 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 11.990 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.990 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 11.990 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 11.990 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 11.990 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 11.990 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 13.992 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.992 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.992 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 13.992 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 13.992 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 13.992 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 13.992 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 13.992 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.992 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 13.992 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 13.992 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 13.992 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 13.992 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 15.994 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.994 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.994 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 15.994 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 15.994 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 15.994 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 15.994 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 15.994 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.994 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 15.994 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 15.994 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 15.994 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 15.994 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.585 | state | lab state before the test, try 4: fail |
| 17.994 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.994 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.994 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 17.994 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 17.994 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 17.994 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 17.994 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 17.994 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.994 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 17.994 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 17.994 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 17.994 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 17.994 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 19.996 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.996 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.996 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 19.996 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 19.996 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 19.996 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 19.996 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 19.996 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.996 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 19.996 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 19.996 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 19.996 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 19.996 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.917 | state | lab state before the test, try 5: fail |
| 21.996 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.996 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.996 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 21.996 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.996 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 21.996 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 21.996 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.996 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.996 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 21.996 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.996 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 21.996 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 21.996 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 23.997 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.998 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.998 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 23.998 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 23.998 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 23.998 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.998 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 23.998 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.998 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 23.998 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 23.998 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 23.998 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.998 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 25.999 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.000 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.000 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 26.000 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 26.000 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 26.000 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 26.000 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 26.000 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.000 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 26.000 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 26.000 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 26.000 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 26.000 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 27.261 | state | lab state before the test, try 6: fail |
| 28.003 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.003 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.003 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 28.003 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 28.003 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 28.003 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 28.003 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 28.003 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.003 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 28.003 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 28.003 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 28.003 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 28.003 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.005 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.005 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.005 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 30.005 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.005 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 30.005 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 30.005 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.006 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.006 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 30.006 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.006 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 30.006 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 30.006 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.006 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.007 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.007 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 32.007 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.007 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 32.007 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 32.007 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.007 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.007 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 32.007 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.007 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 32.007 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 32.007 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.593 | state | lab state before the test, try 7: fail |
| 34.008 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.009 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.009 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 34.009 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 34.009 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 34.009 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 34.009 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 34.009 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.009 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 34.009 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 34.009 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 34.009 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 34.009 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.010 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.011 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.011 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 36.011 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.011 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 36.011 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 36.011 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.011 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.011 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 36.011 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.011 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 36.011 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 36.011 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 37.945 | state | lab state before the test, try 8: fail |
| 38.014 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.014 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.014 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 38.014 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.014 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 38.014 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 38.014 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.014 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.014 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 38.014 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.014 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 38.014 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 38.014 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.016 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.016 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.016 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 40.016 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.016 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 40.016 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 40.016 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.016 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 40.016 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.016 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 40.016 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 40.016 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.016 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.017 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.018 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.018 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 42.018 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.018 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 42.018 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 42.018 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.018 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.018 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 42.018 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.018 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 42.018 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 42.018 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 43.292 | state | lab state before the test, try 9: fail |
| 44.015 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.016 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.016 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 44.016 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 44.016 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 44.016 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 44.016 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 44.016 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.016 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 44.016 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 44.016 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 44.016 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 44.016 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.017 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.018 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.018 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 46.018 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.018 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 46.018 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 46.018 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.018 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.018 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 46.018 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.018 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 46.018 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 46.018 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.019 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.019 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.019 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.019 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.019 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 48.019 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 48.019 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.020 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.020 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.020 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.020 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 48.020 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 48.020 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.645 | state | lab state before the test, try 10: fail |
| 50.023 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.023 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.023 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 50.023 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 50.023 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 50.023 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 50.023 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 50.023 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.023 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 50.023 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 50.023 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 50.023 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 50.023 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.025 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.025 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.025 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 52.025 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.025 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 52.025 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 52.025 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.025 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.025 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 52.025 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.025 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 52.025 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 52.025 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 53.968 | state | lab state before the test, try 11: fail |
| 54.024 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 54.024 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 54.024 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 54.024 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.024 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 54.024 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 54.024 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.024 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 54.024 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 54.024 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.024 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 54.024 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 54.024 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.026 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 56.026 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 56.026 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 56.026 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.027 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 56.027 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 56.027 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.027 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 56.027 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 56.027 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.027 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 56.027 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 56.027 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.028 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 58.028 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 58.028 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 58.028 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.028 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 58.028 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 58.028 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.029 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 58.029 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 58.029 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.029 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 58.029 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 58.029 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 59.320 | state | lab state before the test, try 12: fail |
| 60.034 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 60.035 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 60.035 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 60.035 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 60.035 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 60.035 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 60.035 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 60.035 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 60.035 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 60.035 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 60.035 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 60.035 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 60.035 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.036 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 62.036 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 62.036 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 62.036 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.037 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 62.037 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 62.037 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.037 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 62.037 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 62.037 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.037 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 62.037 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 62.037 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.038 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 64.038 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 64.038 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 64.038 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.038 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 64.038 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 64.038 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.039 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 64.039 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 64.039 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.039 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 64.039 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 64.039 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.663 | state | lab state before the test, try 13: fail |
| 66.046 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 66.046 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 66.046 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 66.046 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 66.046 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 66.046 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 66.046 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 66.046 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 66.046 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 66.046 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 66.046 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 66.046 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 66.046 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.047 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 68.047 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 68.047 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 68.047 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.047 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 68.047 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 68.047 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.048 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 68.048 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 68.048 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.048 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 68.048 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 68.048 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 69.995 | state | lab state before the test, try 14: fail |
| 70.050 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 70.051 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 70.051 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 70.051 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.051 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 70.051 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 70.051 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.051 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 70.051 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 70.051 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.051 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 70.051 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 70.051 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.053 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 72.053 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 72.053 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 72.053 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.053 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 72.053 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 72.053 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.053 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 72.053 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 72.053 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.053 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 72.053 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 72.053 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.055 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 74.055 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 74.055 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 74.055 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.055 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 74.055 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 74.055 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.055 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 74.055 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 74.055 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.055 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 74.055 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 74.055 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 75.337 | state | lab state before the test, try 15: fail |
| 76.053 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 76.054 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 76.054 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 76.054 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 76.054 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 76.054 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 76.054 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 76.054 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 76.054 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 76.054 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 76.054 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 76.054 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 76.054 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.055 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 78.056 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 78.056 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 78.056 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.056 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 78.056 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 78.056 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.056 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 78.056 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 78.056 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.056 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 78.056 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 78.056 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.057 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 80.057 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 80.057 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 80.057 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.057 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 80.057 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 80.057 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.058 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 80.058 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 80.058 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.058 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 80.058 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 80.058 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.679 | state | lab state before the test, try 16: fail |
| 82.056 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 82.056 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 82.056 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 82.056 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 82.056 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 82.056 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 82.056 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 82.057 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 82.057 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 82.057 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 82.057 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 82.057 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 82.057 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 84.058 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 84.058 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 84.058 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 84.058 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 84.058 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 84.058 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 84.058 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 84.059 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 84.059 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 84.059 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 84.059 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 84.059 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 84.059 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.021 | state | lab state before the test, try 17: fail |
| 86.062 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 86.062 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 86.062 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 86.062 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.062 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 86.062 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 86.062 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.062 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 86.062 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 86.062 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.062 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 86.062 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 86.062 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 88.064 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 88.064 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 88.064 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 88.064 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 88.064 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 88.065 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 88.065 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 88.065 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 88.065 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 88.065 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 88.065 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 88.065 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 88.065 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 90.066 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 90.066 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 90.066 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 90.066 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 90.066 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 90.066 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 90.066 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 90.066 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 90.066 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 90.066 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 90.066 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 90.066 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 90.066 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 91.364 | state | lab state before the test, try 18: fail |
| 92.062 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 92.062 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 92.062 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 92.062 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 92.062 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 92.062 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 92.062 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 92.062 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 92.062 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 92.062 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 92.062 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 92.062 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 92.062 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 94.064 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 94.064 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 94.064 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 94.064 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 94.064 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 94.064 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 94.064 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 94.064 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 94.064 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 94.064 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 94.064 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 94.064 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 94.064 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.066 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 96.066 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 96.066 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 96.066 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.066 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 96.066 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 96.067 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.067 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 96.067 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 96.067 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.067 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 96.067 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 96.067 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.706 | state | lab state before the test, try 19: fail |
| 98.069 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 98.069 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 98.069 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 98.069 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 98.069 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 98.069 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 98.069 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 98.069 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 98.069 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 98.069 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 98.069 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 98.069 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 98.070 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 100.071 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 100.071 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 100.071 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 100.071 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 100.071 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 100.071 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 100.071 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 100.072 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 100.072 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 100.072 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 100.072 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 100.072 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 100.072 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.049 | state | lab state before the test, try 20: fail |
| 102.073 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 102.073 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 102.073 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 102.073 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.073 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 102.073 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 102.073 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.073 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 102.073 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 102.073 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.073 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 102.073 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 102.073 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 104.075 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 104.076 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 104.076 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 104.076 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 104.076 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 104.076 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 104.076 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 104.076 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 104.076 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 104.076 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 104.076 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 104.076 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 104.076 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 106.077 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 106.077 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 106.077 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 106.077 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 106.077 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 106.077 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 106.077 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 106.077 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 106.077 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 106.077 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 106.077 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 106.078 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 106.078 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 107.381 | state | lab state before the test, try 21: fail |
| 108.074 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 108.074 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 108.074 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 108.074 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 108.074 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 108.074 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 108.074 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 108.075 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 108.075 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 108.075 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 108.075 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 108.075 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 108.075 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 110.076 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 110.076 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 110.076 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 110.076 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 110.076 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 110.076 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 110.076 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 110.076 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 110.076 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 110.076 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 110.076 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 110.076 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 110.076 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.078 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 112.078 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 112.078 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 112.078 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.078 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 112.078 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 112.078 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.078 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 112.078 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 112.078 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.078 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 112.078 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 112.078 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.733 | state | lab state before the test, try 22: fail |
| 114.083 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 114.083 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 114.083 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 114.083 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 114.083 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 114.083 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 114.083 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 114.083 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 114.083 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 114.083 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 114.083 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 114.083 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 114.083 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 116.085 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 116.085 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 116.085 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 116.085 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 116.085 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 116.085 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 116.085 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 116.085 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 116.085 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 116.085 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 116.085 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 116.085 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 116.085 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.078 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 118.078 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 118.078 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 118.078 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.078 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 118.078 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 118.078 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.078 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 118.078 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 118.078 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.078 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 118.078 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 118.078 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.090 | state | lab state before the test, try 23: fail |
| 120.000 | state | start deadline of 120 s passed |
| 120.000 | stopped | captures and streams stopped |
| 120.001 | run error | The lab state checks did not pass within the 120 s start deadline |
| 120.022 | access-switch log | script,info networka primary-reboot end |
| 120.045 | switch1 log | script,info networka primary-reboot end |
| 120.069 | switch2 log | script,info networka primary-reboot end |
| 120.070 | switch log | marker 'networka primary-reboot end' written on access-switch, switch1, switch2 |
