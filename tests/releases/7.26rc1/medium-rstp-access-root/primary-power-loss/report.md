# FAIL — primary-power-loss

Withdraw all data links of switch1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between host1 and host2.

- The devices showed a state other than the expected one on try 23, the last before the 120 s start deadline: access-switch bridge\_port: expected {"forwarding": true}, observed {"forwarding": false}.
- The state before the test was not checked.
- The run stopped before the switch log window started, so the log rules are not judged.
- The run stopped: The lab state checks did not pass within the 120 s start deadline

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Baseline | host2:bond0 → host1:eth1 | 0 s | unmeasured | unmeasured | error |
| switch1 power lost | host1:eth1 → host2:bond0 | 5 s | unmeasured | unmeasured | error |
| switch1 power lost | host2:bond0 → host1:eth1 | 5 s | unmeasured | unmeasured | error |
| switch1 power restored | host1:eth1 → host2:bond0 | 5 s | unmeasured | unmeasured | error |
| switch1 power restored | host2:bond0 → host1:eth1 | 5 s | unmeasured | unmeasured | error |
| Power recovery | host1:eth1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Power recovery | host2:bond0 → host1:eth1 | 0 s | unmeasured | unmeasured | error |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -251.971 | switch2 log | interface,info ether3 link down |
| -251.971 | switch2 log | interface,info ether4 link down |
| -251.791 | switch2 log | bridge,stp ether2:0  learning |
| -251.791 | switch2 log | bridge,stp ether2:0  forwarding |
| -251.791 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| -251.791 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| -251.790 | switch2 log | interface,info access-switch link up |
| -251.785 | switch2 log | interface,info host2 link up |
| -251.776 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| -251.776 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| -251.776 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| -251.776 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -251.772 | switch2 log | bridge,stp host2:0  becomes Designated |
| -251.772 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -251.772 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| -251.772 | switch2 log | bridge,stp host2:0  learning |
| -251.772 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| -251.771 | switch2 log | bridge,stp host2:0  forwarding |
| -251.515 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -251.515 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -251.515 | switch1 log | bridge,stp access-switch:0  becomes Root |
| -251.515 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -251.515 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -251.515 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -251.515 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOT |
| -251.515 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| -251.515 | switch1 log | bridge,stp access-switch:0  learning |
| -251.515 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_RETIRED |
| -251.515 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -251.515 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| -251.515 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| -251.514 | access-switch log | bridge,stp uplink:0  becomes Designated |
| -251.514 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| -251.514 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| -251.514 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -251.514 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -251.514 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -251.514 | switch2 log | bridge,stp access-switch:0  becomes Root |
| -251.514 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -251.514 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -251.514 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -251.514 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOT |
| -251.514 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| -251.514 | access-switch log | bridge,stp ether4:0  becomes Designated |
| -251.514 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| -251.514 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_LEARN |
| -251.514 | access-switch log | bridge,stp ether4:0  learning |
| -251.514 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_FORWARD |
| -251.513 | switch2 log | bridge,stp access-switch:0  learning |
| -251.513 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_RETIRED |
| -251.513 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -251.513 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| -251.513 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| -251.513 | switch2 log | bridge,stp access-switch:0  forwarding |
| -251.513 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| -251.513 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -251.513 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| -251.513 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| -251.513 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| -251.512 | switch1 log | bridge,stp access-switch:0  forwarding |
| -251.512 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| -251.512 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -251.512 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| -251.512 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| -251.512 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -251.512 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| -251.512 | access-switch log | bridge,stp ether4:0  forwarding |
| -251.512 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -251.512 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| -251.121 | switch2 log | ssh,critical SSH host key regenerated: SHA256:9XlFEg5+uyt/4CJL2TYQzJ/MOkoYzbl3KPbGWxXwzos= |
| -250.969 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| -250.969 | switch2 log | interface,info ether4 link up (speed 10G, full duplex) |
| -250.801 | switch1 log | ssh,critical SSH host key regenerated: SHA256:pnCMGe99mwPR4NGC7V20S7FwMxr2ZLoaAoRV3rG47Ao= |
| -250.759 | switch2 log | bridge,warning "bridge" peer failed to sync fdb: 02:00:00:21:01:02 vid: 0 - possible vlan misconfiguration |
| -250.538 | access-switch log | ssh,critical SSH host key regenerated: SHA256:C0fAYOVqMDaZ46kbIURwo02F5mcmi37Sxs9QFQFjf0M= |
| -249.788 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -249.788 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -249.788 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| -249.547 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -249.546 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -249.546 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -249.546 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -249.546 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -249.546 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -249.546 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -249.546 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -249.546 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -249.546 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -249.546 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -249.546 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -249.546 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -249.115 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| -249.115 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| -248.785 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| -248.785 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| -247.545 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -247.544 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -247.544 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -247.544 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -247.544 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -247.544 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -247.544 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -247.544 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -247.544 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -247.544 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -247.544 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -247.544 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -247.544 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -245.542 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -245.542 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -245.542 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -245.542 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -245.542 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -245.542 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -245.542 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -245.542 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -245.542 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -245.542 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -245.542 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -245.542 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -245.542 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -243.540 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -243.540 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -243.540 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -243.540 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -243.540 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -243.540 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -243.540 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -243.539 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -243.539 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -243.539 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -243.539 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -243.539 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -243.539 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -241.544 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -241.544 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -241.544 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -241.544 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -241.544 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -241.544 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -241.544 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -241.544 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -241.544 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -241.544 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -241.544 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -241.544 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -241.544 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -239.542 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -239.542 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -239.542 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -239.542 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -239.542 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -239.542 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -239.542 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -239.542 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -239.542 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -239.541 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -239.541 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -239.541 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -239.541 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -237.540 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -237.539 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -237.539 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -237.539 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -237.539 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -237.539 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -237.539 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -237.539 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -237.539 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -237.539 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -237.539 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -237.539 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -237.539 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -235.545 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -235.545 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -235.545 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -235.545 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -235.545 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -235.544 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -235.544 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -235.544 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -235.544 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -235.544 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -235.544 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -235.544 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -235.544 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -233.543 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -233.542 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -233.542 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -233.542 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -233.542 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -233.542 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -233.542 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -233.542 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -233.542 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -233.542 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -233.542 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -233.542 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -233.542 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -231.544 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -231.543 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -231.543 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -231.543 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -231.543 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -231.543 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -231.543 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -231.543 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -231.543 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -231.543 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -231.543 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -231.543 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -231.543 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -229.541 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -229.541 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -229.541 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -229.541 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -229.541 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -229.541 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -229.541 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -229.541 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -229.541 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -229.541 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -229.541 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -229.541 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -229.541 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -227.539 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -227.539 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -227.539 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -227.539 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -227.539 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -227.539 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -227.539 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -227.539 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -227.539 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -227.539 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -227.539 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -227.538 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -227.538 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -225.538 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -225.537 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -225.537 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -225.537 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -225.537 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -225.537 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -225.537 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -225.537 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -225.537 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -225.537 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -225.537 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -225.537 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -225.537 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -223.535 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -223.535 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -223.535 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -223.535 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -223.535 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -223.535 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -223.535 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -223.535 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -223.535 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -223.535 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -223.535 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -223.535 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -223.535 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -221.533 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -221.533 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -221.533 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -221.533 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -221.533 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -221.533 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -221.533 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -221.533 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -221.533 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -221.533 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -221.532 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -221.532 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -221.532 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -219.527 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -219.527 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -219.527 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -219.527 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -219.527 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -219.527 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -219.527 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -219.527 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -219.527 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -219.527 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -219.527 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -219.527 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -219.527 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -217.525 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -217.525 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -217.525 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -217.525 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -217.525 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -217.525 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -217.525 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -217.525 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -217.525 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -217.525 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -217.525 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -217.525 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -217.525 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -215.521 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -215.520 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -215.520 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -215.520 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -215.520 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -215.520 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -215.520 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -215.520 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -215.520 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -215.520 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -215.520 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -215.520 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -215.520 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -213.518 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -213.518 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -213.518 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -213.518 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -213.518 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -213.518 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -213.518 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -213.518 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -213.518 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -213.518 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -213.518 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -213.518 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -213.518 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -211.516 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -211.516 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -211.516 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -211.516 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -211.516 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -211.516 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -211.516 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -211.516 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -211.516 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -211.516 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -211.516 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -211.516 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -211.516 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -209.508 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -209.508 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -209.508 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -209.508 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -209.508 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -209.508 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -209.508 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -209.508 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -209.508 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -209.508 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -209.508 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -209.508 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -209.508 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -207.507 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -207.507 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -207.507 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -207.507 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -207.507 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -207.507 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -207.507 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -207.507 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -207.507 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -207.507 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -207.507 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -207.506 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -207.506 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -205.505 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -205.505 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -205.505 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -205.505 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -205.505 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -205.505 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -205.505 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -205.504 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -205.504 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -205.504 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -205.504 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -205.504 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -205.504 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -203.502 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -203.502 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -203.502 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -203.502 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -203.502 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -203.502 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -203.502 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -203.502 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -203.502 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -203.502 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -203.502 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -203.502 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -203.502 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -201.500 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -201.500 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -201.500 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -201.500 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -201.500 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -201.500 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -201.500 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -201.500 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -201.500 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -201.500 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -201.500 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -201.500 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -201.500 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -199.500 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -199.500 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -199.500 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -199.500 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -199.500 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -199.500 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -199.500 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -199.500 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -199.500 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -199.500 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -199.500 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -199.500 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -199.500 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -197.498 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -197.498 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -197.498 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -197.498 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -197.498 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -197.498 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -197.498 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -197.497 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -197.497 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -197.497 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -197.497 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -197.497 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -197.497 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -195.496 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -195.495 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -195.495 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -195.495 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -195.495 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -195.495 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -195.495 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -195.495 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -195.495 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -195.495 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -195.495 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -195.495 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -195.495 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -193.494 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -193.494 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -193.494 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -193.494 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -193.494 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -193.494 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -193.494 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -193.494 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -193.494 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -193.494 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -193.494 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -193.494 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -193.494 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -191.492 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -191.492 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -191.492 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -191.492 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -191.492 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -191.492 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -191.492 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -191.492 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -191.492 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -191.492 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -191.492 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -191.492 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -191.492 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -189.490 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -189.490 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -189.490 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -189.490 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -189.490 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -189.490 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -189.490 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -189.490 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -189.490 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -189.490 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -189.490 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -189.490 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -189.490 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -187.487 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -187.487 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -187.487 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -187.487 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -187.487 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -187.487 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -187.487 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -187.487 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -187.487 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -187.487 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -187.487 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -187.487 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -187.487 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -185.486 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -185.485 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -185.485 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -185.485 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -185.485 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -185.485 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -185.485 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -185.485 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -185.485 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -185.485 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -185.485 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -185.485 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -185.485 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -183.477 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -183.477 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -183.477 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -183.477 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -183.477 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -183.477 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -183.477 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -183.477 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -183.477 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -183.477 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -183.477 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -183.477 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -183.477 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -181.476 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -181.475 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -181.475 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -181.475 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -181.475 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -181.475 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -181.475 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -181.475 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -181.475 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -181.475 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -181.475 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -181.475 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -181.475 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -179.473 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -179.473 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -179.473 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -179.473 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -179.473 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -179.473 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -179.473 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -179.473 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -179.473 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -179.473 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -179.473 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -179.473 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -179.473 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -177.472 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -177.471 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -177.471 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -177.471 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -177.471 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -177.471 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -177.471 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -177.471 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -177.471 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -177.471 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -177.471 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -177.471 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -177.471 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -175.469 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -175.469 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -175.469 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -175.469 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -175.469 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -175.469 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -175.469 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -175.469 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -175.469 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -175.469 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -175.469 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -175.469 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -175.469 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -173.467 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -173.467 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -173.467 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -173.467 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -173.467 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -173.467 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -173.467 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -173.467 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -173.467 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -173.466 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -173.466 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -173.466 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -173.466 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -171.460 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -171.460 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -171.460 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -171.460 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -171.460 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -171.460 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -171.460 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -171.459 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -171.459 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -171.459 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -171.459 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -171.459 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -171.459 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -169.458 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -169.457 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -169.457 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -169.457 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -169.457 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -169.457 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -169.457 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -169.457 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -169.457 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -169.457 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -169.457 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -169.457 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -169.457 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -167.453 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -167.453 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -167.453 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -167.453 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -167.453 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -167.453 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -167.453 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -167.453 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -167.453 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -167.453 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -167.452 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -167.452 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -167.452 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -165.451 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -165.450 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -165.450 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -165.450 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -165.450 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -165.450 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -165.450 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -165.450 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -165.450 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -165.450 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -165.450 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -165.450 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -165.450 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -163.449 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -163.448 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -163.448 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -163.448 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -163.448 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -163.448 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -163.448 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -163.448 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -163.448 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -163.448 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -163.448 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -163.448 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -163.448 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -161.448 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -161.448 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -161.448 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -161.448 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -161.448 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -161.448 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -161.448 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -161.448 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -161.448 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -161.448 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -161.448 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -161.448 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -161.448 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -159.446 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -159.446 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -159.446 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -159.446 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -159.446 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -159.446 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -159.446 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -159.446 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -159.446 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -159.446 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -159.446 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -159.446 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -159.446 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -157.444 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -157.444 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -157.444 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -157.444 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -157.444 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -157.444 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -157.444 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -157.444 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -157.443 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -157.443 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -157.443 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -157.443 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -157.443 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -155.444 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -155.443 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -155.443 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -155.443 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -155.443 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -155.443 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -155.443 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -155.443 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -155.443 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -155.443 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -155.443 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -155.443 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -155.443 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -153.441 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -153.441 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -153.441 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -153.441 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -153.441 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -153.441 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -153.441 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -153.441 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -153.441 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -153.441 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -153.441 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -153.441 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -153.441 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -151.443 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -151.443 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -151.443 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -151.443 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -151.443 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -151.443 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -151.443 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -151.443 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -151.443 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -151.443 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -151.443 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -151.443 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -151.443 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -149.441 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -149.441 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -149.441 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -149.441 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -149.441 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -149.441 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -149.441 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -149.441 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -149.441 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -149.441 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -149.441 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -149.441 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -149.441 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -147.439 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -147.438 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -147.438 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -147.438 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -147.438 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -147.438 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -147.438 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -147.438 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -147.438 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -147.438 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -147.438 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -147.438 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -147.438 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -145.439 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -145.439 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -145.439 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -145.439 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -145.439 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -145.439 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -145.439 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -145.439 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -145.439 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -145.439 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -145.439 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -145.439 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -145.439 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -143.437 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -143.437 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -143.437 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -143.437 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -143.437 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -143.437 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -143.437 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -143.436 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -143.436 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -143.436 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -143.436 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -143.436 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -143.436 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -141.435 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -141.435 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -141.435 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -141.435 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -141.435 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -141.435 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -141.435 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -141.434 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -141.434 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -141.434 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -141.434 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -141.434 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -141.434 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -139.433 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -139.432 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -139.432 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -139.432 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -139.432 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -139.432 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -139.432 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -139.432 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -139.432 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -139.432 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -139.432 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -139.432 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -139.432 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -137.430 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -137.430 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -137.430 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -137.430 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -137.430 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -137.430 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -137.430 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -137.430 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -137.430 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -137.430 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -137.430 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -137.430 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -137.430 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -135.428 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -135.428 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -135.428 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -135.428 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -135.428 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -135.427 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -135.427 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -135.427 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -135.427 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -135.427 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -135.427 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -135.427 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -135.427 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -133.426 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -133.425 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -133.425 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -133.425 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -133.425 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -133.425 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -133.425 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -133.425 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -133.425 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -133.425 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -133.425 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -133.425 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -133.425 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -131.423 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -131.423 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -131.423 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -131.423 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -131.423 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -131.423 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -131.423 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -131.423 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -131.423 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -131.423 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -131.423 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -131.423 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -131.423 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -129.420 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -129.420 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -129.420 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -129.420 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -129.420 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -129.420 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -129.420 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -129.420 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -129.420 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -129.420 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -129.420 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -129.420 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -129.420 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -127.418 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -127.418 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -127.418 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -127.418 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -127.418 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -127.418 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -127.418 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -127.418 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -127.418 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -127.418 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -127.418 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -127.418 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -127.418 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -125.416 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -125.416 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -125.416 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -125.416 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -125.416 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -125.416 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -125.416 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -125.415 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -125.415 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -125.415 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -125.415 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -125.415 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -125.415 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -123.408 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -123.408 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -123.408 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -123.408 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -123.408 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -123.408 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -123.408 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -123.408 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -123.408 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -123.408 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -123.408 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -123.408 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -123.408 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -123.113 | access-switch log | script,info networka access-uplink-member-loss end |
| -123.090 | switch1 log | script,info networka access-uplink-member-loss end |
| -123.059 | switch2 log | script,info networka access-uplink-member-loss end |
| -121.415 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -121.414 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -121.414 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -121.414 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -121.414 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -121.414 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -121.414 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -121.414 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -121.414 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -121.414 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -121.414 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -121.414 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -121.414 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -119.408 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -119.408 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -119.408 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -119.408 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -119.408 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -119.408 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -119.408 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -119.407 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -119.407 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -119.407 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -119.407 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -119.407 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -119.407 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -117.406 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -117.406 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -117.406 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -117.406 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -117.406 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -117.406 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -117.406 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -117.406 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -117.406 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -117.406 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -117.406 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -117.405 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -117.405 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -115.402 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -115.402 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -115.402 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -115.402 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -115.402 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -115.402 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -115.402 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -115.402 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -115.402 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -115.402 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -115.402 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -115.402 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -115.402 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -113.400 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -113.400 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -113.400 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -113.400 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -113.400 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -113.400 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -113.400 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -113.400 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -113.400 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -113.400 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -113.400 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -113.399 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -113.399 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -111.398 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -111.398 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -111.398 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -111.398 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -111.398 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -111.398 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -111.398 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -111.397 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -111.397 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -111.397 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -111.397 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -111.397 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -111.397 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -109.396 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -109.396 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -109.396 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -109.396 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -109.396 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -109.396 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -109.396 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -109.396 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -109.396 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -109.396 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -109.395 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -109.395 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -109.395 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -107.394 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -107.394 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -107.394 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -107.394 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -107.394 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -107.394 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -107.394 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -107.394 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -107.394 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -107.394 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -107.394 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -107.394 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -107.394 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -105.394 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -105.394 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -105.394 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -105.394 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -105.394 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -105.394 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -105.394 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -105.394 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -105.394 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -105.394 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -105.394 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -105.394 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -105.394 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -103.387 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -103.387 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -103.387 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -103.387 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -103.387 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -103.387 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -103.387 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -103.387 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -103.387 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -103.387 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -103.387 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -103.387 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -103.387 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -101.385 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -101.385 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -101.385 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -101.385 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -101.385 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -101.385 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -101.385 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -101.385 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -101.385 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -101.385 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -101.385 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -101.385 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -101.385 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -99.379 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -99.379 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -99.379 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -99.379 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -99.379 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -99.379 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -99.379 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -99.379 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -99.379 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -99.379 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -99.379 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -99.379 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -99.379 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -97.377 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -97.377 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -97.377 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -97.377 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -97.377 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -97.377 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -97.377 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -97.377 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -97.377 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -97.377 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -97.377 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -97.377 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -97.377 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -95.375 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -95.375 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -95.375 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -95.375 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -95.375 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -95.375 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -95.375 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -95.374 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -95.374 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -95.374 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -95.374 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -95.374 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -95.374 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -93.373 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -93.373 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -93.373 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -93.373 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -93.373 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -93.373 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -93.373 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -93.372 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -93.372 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -93.372 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -93.372 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -93.372 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -93.372 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -91.371 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -91.370 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -91.370 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -91.370 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -91.370 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -91.370 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -91.370 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -91.370 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -91.370 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -91.370 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -91.370 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -91.370 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -91.370 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -89.370 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -89.370 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -89.370 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -89.370 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -89.370 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -89.370 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -89.370 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -89.370 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -89.370 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -89.370 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -89.370 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -89.370 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -89.370 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -87.366 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -87.366 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -87.366 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -87.366 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -87.366 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -87.366 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -87.366 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -87.366 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -87.366 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -87.366 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -87.366 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -87.366 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -87.366 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -85.365 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -85.364 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -85.364 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -85.364 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -85.364 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -85.364 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -85.364 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -85.364 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -85.364 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -85.364 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -85.364 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -85.364 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -85.364 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -83.359 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -83.359 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -83.359 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -83.359 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -83.359 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -83.359 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -83.359 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -83.359 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -83.359 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -83.359 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -83.359 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -83.359 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -83.359 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -81.357 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -81.357 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -81.357 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -81.357 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -81.357 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -81.357 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -81.357 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -81.357 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -81.357 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -81.357 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -81.357 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -81.357 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -81.357 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -79.355 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -79.355 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -79.355 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -79.355 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -79.355 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -79.355 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -79.355 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -79.355 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -79.355 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -79.355 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -79.355 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -79.355 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -79.355 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -77.349 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -77.349 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -77.349 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -77.349 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -77.349 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -77.349 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -77.349 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -77.349 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -77.349 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -77.349 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -77.349 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -77.349 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -77.349 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -75.347 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -75.347 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -75.347 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -75.347 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -75.347 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -75.347 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -75.347 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -75.347 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -75.347 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -75.347 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -75.347 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -75.347 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -75.347 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -73.347 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -73.347 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -73.347 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -73.347 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -73.347 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -73.347 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -73.347 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -73.347 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -73.347 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -73.347 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -73.347 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -73.347 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -73.347 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -71.353 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -71.353 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -71.353 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -71.353 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -71.353 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -71.353 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -71.353 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -71.353 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -71.353 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -71.353 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -71.353 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -71.353 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -71.353 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -69.351 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -69.351 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -69.351 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -69.351 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -69.351 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -69.351 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -69.351 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -69.351 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -69.351 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -69.351 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -69.351 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -69.351 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -69.351 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -67.349 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -67.349 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -67.349 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -67.349 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -67.349 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -67.349 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -67.349 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -67.349 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -67.349 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -67.349 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -67.349 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -67.349 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -67.349 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -65.347 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -65.347 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -65.347 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -65.347 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -65.347 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -65.347 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -65.347 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -65.347 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -65.347 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -65.347 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -65.347 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -65.346 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -65.346 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -63.345 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -63.344 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -63.344 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -63.344 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -63.344 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -63.344 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -63.344 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -63.344 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -63.344 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -63.344 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -63.344 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -63.344 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -63.344 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -61.343 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -61.343 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -61.343 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -61.343 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -61.343 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -61.343 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -61.343 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -61.343 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -61.343 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -61.343 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -61.343 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -61.343 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -61.343 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -59.341 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -59.341 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -59.341 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -59.341 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -59.341 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -59.341 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -59.341 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -59.340 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -59.340 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -59.340 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -59.340 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -59.340 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -59.340 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -57.335 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -57.335 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -57.335 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -57.335 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -57.335 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -57.335 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -57.335 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -57.335 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -57.335 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -57.335 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -57.335 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -57.335 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -57.335 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -55.341 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -55.340 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -55.340 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -55.340 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -55.340 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -55.340 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -55.340 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -55.339 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -55.339 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -55.339 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -55.339 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -55.339 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -55.339 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -53.339 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -53.338 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -53.338 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -53.338 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -53.338 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -53.338 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -53.338 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -53.338 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -53.338 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -53.338 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -53.338 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -53.338 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -53.338 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -51.336 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -51.336 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -51.336 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -51.336 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -51.336 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -51.336 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -51.336 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -51.336 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -51.336 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -51.336 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -51.336 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -51.336 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -51.336 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -49.335 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -49.334 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -49.334 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -49.334 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -49.334 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -49.334 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -49.334 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -49.334 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -49.334 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -49.334 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -49.334 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -49.334 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -49.334 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -47.333 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -47.333 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -47.333 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -47.333 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -47.333 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -47.333 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -47.333 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -47.332 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -47.332 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -47.332 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -47.332 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -47.332 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -47.332 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -45.324 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -45.324 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -45.324 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -45.324 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -45.324 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -45.324 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -45.324 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -45.323 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -45.323 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -45.323 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -45.323 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -45.323 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -45.323 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -43.322 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -43.321 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -43.321 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -43.321 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -43.321 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -43.321 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -43.321 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -43.321 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -43.321 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -43.321 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -43.321 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -43.321 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -43.321 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -41.317 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -41.317 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -41.317 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -41.317 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -41.317 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -41.317 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -41.317 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -41.316 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -41.316 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -41.316 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -41.316 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -41.316 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -41.316 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -39.316 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -39.316 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -39.316 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -39.316 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -39.316 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -39.316 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -39.316 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -39.316 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -39.316 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -39.316 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -39.316 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -39.316 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -39.316 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -37.314 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -37.314 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -37.314 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -37.314 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -37.314 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -37.314 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -37.314 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -37.314 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -37.314 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -37.314 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -37.314 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -37.314 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -37.314 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -35.304 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -35.304 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -35.304 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -35.304 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -35.304 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -35.304 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -35.304 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -35.304 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -35.304 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -35.304 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -35.304 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -35.304 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -35.304 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -33.303 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -33.302 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -33.302 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -33.302 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -33.302 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -33.302 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -33.302 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -33.302 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -33.302 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -33.302 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -33.302 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -33.302 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -33.302 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -31.300 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -31.300 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -31.300 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -31.300 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -31.300 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -31.300 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -31.300 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -31.300 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -31.300 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -31.300 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -31.300 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -31.300 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -31.300 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -29.302 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -29.301 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -29.301 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -29.301 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -29.301 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -29.301 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -29.301 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -29.301 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -29.301 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -29.301 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -29.301 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -29.301 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -29.301 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -27.299 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -27.299 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -27.299 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -27.299 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -27.299 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -27.299 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -27.299 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -27.299 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -27.299 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -27.299 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -27.299 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -27.299 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -27.299 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -25.297 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -25.297 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -25.297 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -25.297 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -25.297 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -25.297 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -25.297 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -25.297 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -25.297 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -25.297 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -25.297 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -25.297 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -25.297 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -23.298 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -23.297 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -23.297 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -23.297 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -23.297 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -23.297 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -23.297 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -23.297 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -23.297 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -23.297 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -23.297 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -23.297 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -23.297 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.295 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -21.295 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -21.295 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -21.295 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.295 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -21.295 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -21.295 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.295 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -21.295 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -21.295 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.295 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -21.295 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -21.295 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -19.298 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -19.298 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -19.298 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -19.298 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -19.298 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -19.298 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -19.298 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -19.298 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -19.298 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -19.298 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -19.298 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -19.298 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -19.298 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.296 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -17.295 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -17.295 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -17.295 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.295 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -17.295 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -17.295 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.295 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -17.295 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -17.295 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.295 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -17.295 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -17.295 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -15.294 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -15.293 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -15.293 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -15.293 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -15.293 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -15.293 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -15.293 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -15.293 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -15.293 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -15.293 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -15.293 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -15.293 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -15.293 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -13.286 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -13.286 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -13.286 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -13.286 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -13.286 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -13.286 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -13.286 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -13.286 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -13.286 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -13.286 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -13.286 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -13.286 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -13.286 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -11.284 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -11.284 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -11.284 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -11.284 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -11.284 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -11.284 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -11.284 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -11.283 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -11.283 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -11.283 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -11.283 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -11.283 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -11.283 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -9.282 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -9.282 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -9.282 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -9.282 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -9.282 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -9.282 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -9.282 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -9.282 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -9.282 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -9.282 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -9.282 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -9.282 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -9.282 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -7.274 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -7.274 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -7.274 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -7.274 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -7.274 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -7.274 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -7.274 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -7.274 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -7.274 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -7.274 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -7.274 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -7.274 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -7.274 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -5.273 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -5.273 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -5.273 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -5.273 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -5.273 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -5.273 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -5.273 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -5.273 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -5.273 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -5.273 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -5.273 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -5.273 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -5.273 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -3.267 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -3.267 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -3.267 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -3.267 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -3.267 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -3.267 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -3.267 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -3.266 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -3.266 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -3.266 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -3.266 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -3.266 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -3.266 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.669 | access-switch log | script,info networka baseline end |
| -1.625 | switch1 log | script,info networka baseline end |
| -1.589 | switch2 log | script,info networka baseline end |
| -1.265 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -1.264 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -1.264 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -1.264 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.264 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -1.264 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -1.264 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.264 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -1.264 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -1.264 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.264 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -1.264 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -1.264 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.000 | test | primary-power-loss started in lab medium-mlag-rstp-access-root |
| 0.565 | state | lab state before the test, try 1: fail |
| 0.729 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.730 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.730 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 0.730 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.730 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 0.730 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 0.730 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.730 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.730 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 0.730 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.730 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 0.730 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 0.730 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 2.732 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.732 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.732 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 2.732 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 2.732 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 2.732 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 2.732 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 2.732 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.732 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 2.732 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 2.732 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 2.732 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 2.732 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 4.734 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.734 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.734 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.734 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 4.734 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 4.734 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 4.734 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 4.734 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.734 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.734 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 4.734 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 4.734 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 4.734 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.899 | state | lab state before the test, try 2: fail |
| 6.734 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.734 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.734 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 6.734 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 6.734 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 6.734 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 6.734 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 6.734 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.734 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 6.734 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 6.734 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 6.734 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 6.734 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 8.736 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.736 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.736 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 8.736 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 8.736 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 8.736 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 8.736 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 8.736 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.736 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 8.736 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 8.736 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 8.736 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 8.736 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 10.737 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.737 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.737 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 10.737 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 10.737 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 10.737 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 10.737 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 10.738 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.738 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 10.738 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 10.738 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 10.738 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 10.738 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 11.230 | state | lab state before the test, try 3: fail |
| 12.739 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.739 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.739 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 12.739 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 12.739 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 12.739 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 12.739 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 12.739 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.739 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 12.739 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 12.739 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 12.739 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 12.739 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 14.741 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.741 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.741 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 14.741 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 14.741 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 14.741 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.741 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 14.742 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.742 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 14.742 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 14.742 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 14.742 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.742 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.578 | state | lab state before the test, try 4: fail |
| 16.744 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.745 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.745 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 16.745 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.745 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 16.745 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 16.745 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.745 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.745 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 16.745 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.745 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 16.745 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 16.745 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 18.747 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.747 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.747 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 18.747 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 18.747 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 18.747 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 18.747 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 18.747 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.747 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 18.747 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 18.747 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 18.747 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 18.747 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 20.748 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.749 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.749 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 20.749 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 20.749 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 20.749 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 20.749 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 20.749 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.749 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 20.749 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 20.749 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 20.749 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 20.749 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.923 | state | lab state before the test, try 5: fail |
| 22.752 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.752 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.752 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 22.752 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 22.752 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 22.752 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 22.752 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 22.753 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.753 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 22.753 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 22.753 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 22.753 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 22.753 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 24.754 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.755 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.755 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 24.755 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 24.755 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 24.755 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 24.755 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 24.755 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.755 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 24.755 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 24.755 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 24.755 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 24.755 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 26.757 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.757 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.757 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 26.757 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 26.757 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 26.757 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 26.757 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 26.757 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.757 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 26.757 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 26.757 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 26.757 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 26.757 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 27.267 | state | lab state before the test, try 6: fail |
| 28.750 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.750 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.750 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 28.750 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 28.750 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 28.750 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 28.750 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 28.750 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.750 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 28.750 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 28.750 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 28.750 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 28.750 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.752 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.752 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.752 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 30.752 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.752 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 30.752 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 30.752 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.752 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.752 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 30.752 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.752 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 30.752 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 30.752 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.610 | state | lab state before the test, try 7: fail |
| 32.756 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.757 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.757 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 32.757 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.757 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 32.757 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 32.757 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.757 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.757 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 32.757 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.757 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 32.757 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 32.757 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 34.758 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.758 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.758 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 34.758 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 34.758 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 34.758 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 34.758 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 34.758 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.758 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 34.758 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 34.758 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 34.758 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 34.758 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.760 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.760 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.760 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 36.760 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.760 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 36.760 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 36.760 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.760 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.760 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 36.760 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.760 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 36.760 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 36.760 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 37.954 | state | lab state before the test, try 8: fail |
| 38.766 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.766 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.766 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 38.766 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.766 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 38.766 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 38.766 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.766 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.766 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 38.766 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.766 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 38.766 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 38.766 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.768 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.768 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.768 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 40.768 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.768 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 40.768 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 40.768 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.768 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.768 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 40.768 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.768 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 40.768 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 40.768 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.770 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.770 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.770 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 42.770 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.770 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 42.770 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 42.770 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.770 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.771 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 42.771 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.771 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 42.771 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 42.771 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 43.301 | state | lab state before the test, try 9: fail |
| 44.777 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.777 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.777 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 44.777 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 44.777 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 44.777 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 44.777 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 44.777 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.777 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 44.777 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 44.777 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 44.777 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 44.777 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.779 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.779 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.779 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 46.779 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.779 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 46.779 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 46.779 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.779 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.779 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 46.779 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.779 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 46.779 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 46.780 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.644 | state | lab state before the test, try 10: fail |
| 48.784 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.784 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.784 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.784 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.784 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 48.784 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 48.784 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.784 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.784 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.784 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.784 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 48.784 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 48.784 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 50.786 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.786 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.786 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 50.786 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 50.786 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 50.786 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 50.786 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 50.786 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.786 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 50.786 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 50.786 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 50.786 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 50.786 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.788 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.788 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.788 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 52.788 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.788 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 52.788 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 52.788 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.788 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.788 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 52.788 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.788 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 52.788 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 52.788 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 53.987 | state | lab state before the test, try 11: fail |
| 54.790 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 54.790 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 54.790 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 54.790 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.790 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 54.790 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 54.790 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.791 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 54.791 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 54.791 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.791 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 54.791 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 54.791 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.792 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 56.792 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 56.792 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 56.792 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.792 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 56.793 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 56.793 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.793 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 56.793 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 56.793 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.793 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 56.793 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 56.793 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.794 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 58.795 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 58.795 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 58.795 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.795 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 58.795 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 58.795 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.795 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 58.795 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 58.795 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.795 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 58.795 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 58.795 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 59.330 | state | lab state before the test, try 12: fail |
| 60.791 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 60.792 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 60.792 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 60.792 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 60.792 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 60.792 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 60.792 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 60.792 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 60.792 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 60.792 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 60.792 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 60.792 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 60.792 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.794 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 62.794 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 62.794 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 62.794 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.794 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 62.794 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 62.794 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.794 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 62.794 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 62.794 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.794 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 62.794 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 62.794 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.674 | state | lab state before the test, try 13: fail |
| 64.790 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 64.791 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 64.791 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 64.791 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.791 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 64.791 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 64.791 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.791 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 64.791 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 64.791 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.791 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 64.791 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 64.791 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 66.793 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 66.793 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 66.793 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 66.793 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 66.793 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 66.793 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 66.793 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 66.793 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 66.793 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 66.793 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 66.793 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 66.793 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 66.793 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.795 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 68.795 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 68.795 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 68.795 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.795 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 68.795 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 68.795 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.795 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 68.795 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 68.795 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.795 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 68.795 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 68.795 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.018 | state | lab state before the test, try 14: fail |
| 70.791 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 70.791 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 70.791 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 70.791 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.791 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 70.791 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 70.791 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.791 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 70.791 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 70.791 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.791 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 70.791 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 70.791 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.793 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 72.793 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 72.793 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 72.793 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.793 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 72.793 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 72.793 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.794 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 72.794 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 72.794 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.794 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 72.794 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 72.794 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.795 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 74.796 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 74.796 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 74.796 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.796 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 74.796 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 74.796 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.796 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 74.796 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 74.796 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.796 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 74.796 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 74.796 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 75.342 | state | lab state before the test, try 15: fail |
| 76.794 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 76.795 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 76.795 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 76.795 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 76.795 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 76.795 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 76.795 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 76.795 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 76.795 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 76.795 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 76.795 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 76.795 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 76.795 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.797 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 78.797 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 78.797 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 78.797 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.797 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 78.797 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 78.797 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.797 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 78.797 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 78.797 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.797 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 78.797 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 78.797 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.685 | state | lab state before the test, try 16: fail |
| 80.789 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 80.789 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 80.789 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 80.789 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.789 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 80.789 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 80.789 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.789 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 80.789 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 80.789 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.789 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 80.789 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 80.789 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 82.791 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 82.791 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 82.791 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 82.791 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 82.791 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 82.791 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 82.791 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 82.792 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 82.792 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 82.792 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 82.792 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 82.792 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 82.792 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 84.793 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 84.793 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 84.793 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 84.793 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 84.794 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 84.794 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 84.794 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 84.794 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 84.794 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 84.794 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 84.794 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 84.794 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 84.794 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.032 | state | lab state before the test, try 17: fail |
| 86.795 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 86.795 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 86.795 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 86.795 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.795 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 86.795 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 86.795 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.795 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 86.795 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 86.795 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.795 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 86.795 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 86.795 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 88.797 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 88.797 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 88.797 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 88.797 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 88.797 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 88.797 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 88.797 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 88.797 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 88.797 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 88.797 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 88.797 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 88.798 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 88.798 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 90.799 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 90.799 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 90.799 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 90.799 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 90.799 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 90.799 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 90.799 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 90.799 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 90.799 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 90.799 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 90.799 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 90.799 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 90.799 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 91.364 | state | lab state before the test, try 18: fail |
| 92.809 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 92.809 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 92.809 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 92.809 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 92.809 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 92.809 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 92.809 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 92.809 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 92.809 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 92.809 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 92.809 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 92.809 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 92.809 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 94.811 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 94.811 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 94.811 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 94.811 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 94.811 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 94.811 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 94.811 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 94.811 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 94.811 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 94.811 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 94.811 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 94.811 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 94.811 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.703 | state | lab state before the test, try 19: fail |
| 96.816 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 96.816 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 96.816 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 96.816 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.816 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 96.816 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 96.816 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.816 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 96.816 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 96.816 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.816 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 96.816 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 96.816 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 98.818 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 98.818 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 98.818 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 98.818 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 98.818 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 98.818 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 98.818 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 98.819 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 98.819 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 98.819 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 98.819 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 98.819 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 98.819 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 100.820 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 100.820 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 100.820 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 100.820 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 100.820 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 100.820 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 100.820 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 100.820 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 100.820 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 100.820 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 100.820 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 100.820 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 100.820 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.037 | state | lab state before the test, try 20: fail |
| 102.829 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 102.829 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 102.829 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 102.829 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.829 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 102.829 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 102.829 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.829 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 102.829 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 102.829 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.829 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 102.829 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 102.829 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 104.831 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 104.831 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 104.831 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 104.831 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 104.831 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 104.831 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 104.831 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 104.832 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 104.832 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 104.832 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 104.832 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 104.832 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 104.832 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 106.833 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 106.834 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 106.834 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 106.834 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 106.834 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 106.834 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 106.834 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 106.834 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 106.834 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 106.834 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 106.834 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 106.834 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 106.834 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 107.381 | state | lab state before the test, try 21: fail |
| 108.832 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 108.832 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 108.832 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 108.832 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 108.832 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 108.832 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 108.832 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 108.832 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 108.832 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 108.832 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 108.832 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 108.832 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 108.832 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 110.834 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 110.834 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 110.834 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 110.834 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 110.834 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 110.834 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 110.834 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 110.835 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 110.835 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 110.835 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 110.835 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 110.835 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 110.835 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.723 | state | lab state before the test, try 22: fail |
| 112.830 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 112.830 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 112.830 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 112.830 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.830 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 112.830 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 112.830 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.830 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 112.830 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 112.830 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.830 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 112.830 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 112.830 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 114.832 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 114.832 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 114.832 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 114.832 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 114.832 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 114.832 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 114.832 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 114.833 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 114.833 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 114.833 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 114.833 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 114.833 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 114.833 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 116.834 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 116.835 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 116.835 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 116.835 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 116.835 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 116.835 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 116.835 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 116.835 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 116.835 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 116.835 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 116.835 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 116.835 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 116.835 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.068 | state | lab state before the test, try 23: fail |
| 118.839 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 118.839 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 118.839 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 118.839 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.839 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 118.839 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 118.839 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.839 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 118.839 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 118.839 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.839 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 118.839 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 118.839 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 120.000 | state | start deadline of 120 s passed |
| 120.000 | stopped | captures and streams stopped |
| 120.001 | run error | The lab state checks did not pass within the 120 s start deadline |
| 120.022 | access-switch log | script,info networka primary-power-loss end |
| 120.056 | switch1 log | script,info networka primary-power-loss end |
| 120.097 | switch2 log | script,info networka primary-power-loss end |
| 120.099 | switch log | marker 'networka primary-power-loss end' written on access-switch, switch1, switch2 |
