# FAIL — secondary-reboot

Reboot switch2 in its checked MLAG secondary role and measure both directions between host1 and host2.

- The devices showed a state other than the expected one on try 23, the last before the 120 s start deadline: access-switch bridge\_port: expected {"forwarding": true}, observed {"forwarding": false}.
- The state before the test was not checked.
- The run stopped before the switch log window started, so the log rules are not judged.
- The run stopped: The lab state checks did not pass within the 120 s start deadline

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Baseline | host2:bond0 → host1:eth1 | 0 s | unmeasured | unmeasured | error |
| Reboot switch2 | host1:eth1 → host2:bond0 | 5 s | unmeasured | unmeasured | error |
| Reboot switch2 | host2:bond0 → host1:eth1 | 5 s | unmeasured | unmeasured | error |
| Reboot recovery | host1:eth1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Reboot recovery | host2:bond0 → host1:eth1 | 0 s | unmeasured | unmeasured | error |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -616.630 | switch2 log | interface,info ether3 link down |
| -616.630 | switch2 log | interface,info ether4 link down |
| -616.451 | switch2 log | bridge,stp ether2:0  learning |
| -616.451 | switch2 log | bridge,stp ether2:0  forwarding |
| -616.451 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| -616.451 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| -616.450 | switch2 log | interface,info access-switch link up |
| -616.445 | switch2 log | interface,info host2 link up |
| -616.436 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| -616.436 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| -616.436 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| -616.436 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -616.432 | switch2 log | bridge,stp host2:0  becomes Designated |
| -616.432 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -616.432 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| -616.432 | switch2 log | bridge,stp host2:0  learning |
| -616.432 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| -616.431 | switch2 log | bridge,stp host2:0  forwarding |
| -616.174 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -616.174 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -616.174 | switch1 log | bridge,stp access-switch:0  becomes Root |
| -616.174 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -616.174 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -616.174 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -616.174 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOT |
| -616.174 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| -616.174 | switch1 log | bridge,stp access-switch:0  learning |
| -616.174 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_RETIRED |
| -616.174 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -616.174 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| -616.174 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| -616.174 | access-switch log | bridge,stp uplink:0  becomes Designated |
| -616.174 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| -616.174 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| -616.174 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -616.174 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -616.173 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -616.173 | switch2 log | bridge,stp access-switch:0  becomes Root |
| -616.173 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -616.173 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -616.173 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -616.173 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOT |
| -616.173 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| -616.173 | access-switch log | bridge,stp ether4:0  becomes Designated |
| -616.173 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| -616.173 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_LEARN |
| -616.173 | access-switch log | bridge,stp ether4:0  learning |
| -616.173 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_FORWARD |
| -616.172 | switch2 log | bridge,stp access-switch:0  learning |
| -616.172 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_RETIRED |
| -616.172 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -616.172 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| -616.172 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| -616.172 | switch2 log | bridge,stp access-switch:0  forwarding |
| -616.172 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| -616.172 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -616.172 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| -616.172 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| -616.172 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| -616.172 | switch1 log | bridge,stp access-switch:0  forwarding |
| -616.172 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| -616.172 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -616.172 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| -616.172 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| -616.172 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -616.172 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| -616.172 | access-switch log | bridge,stp ether4:0  forwarding |
| -616.171 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -616.171 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| -615.781 | switch2 log | ssh,critical SSH host key regenerated: SHA256:9XlFEg5+uyt/4CJL2TYQzJ/MOkoYzbl3KPbGWxXwzos= |
| -615.629 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| -615.629 | switch2 log | interface,info ether4 link up (speed 10G, full duplex) |
| -615.461 | switch1 log | ssh,critical SSH host key regenerated: SHA256:pnCMGe99mwPR4NGC7V20S7FwMxr2ZLoaAoRV3rG47Ao= |
| -615.419 | switch2 log | bridge,warning "bridge" peer failed to sync fdb: 02:00:00:21:01:02 vid: 0 - possible vlan misconfiguration |
| -615.198 | access-switch log | ssh,critical SSH host key regenerated: SHA256:C0fAYOVqMDaZ46kbIURwo02F5mcmi37Sxs9QFQFjf0M= |
| -614.448 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -614.447 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -614.447 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| -614.206 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -614.206 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -614.206 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -614.206 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -614.206 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -614.206 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -614.206 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -614.206 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -614.206 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -614.206 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -614.206 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -614.206 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -614.206 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -613.775 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| -613.775 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| -613.445 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| -613.445 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| -612.204 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -612.204 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -612.204 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -612.204 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -612.204 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -612.204 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -612.204 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -612.204 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -612.204 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -612.204 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -612.204 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -612.204 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -612.204 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -610.202 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -610.202 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -610.202 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -610.202 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -610.202 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -610.202 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -610.202 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -610.201 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -610.201 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -610.201 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -610.201 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -610.201 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -610.201 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -608.199 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -608.199 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -608.199 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -608.199 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -608.199 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -608.199 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -608.199 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -608.199 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -608.199 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -608.199 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -608.199 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -608.199 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -608.199 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -606.204 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -606.204 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -606.204 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -606.204 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -606.204 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -606.204 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -606.204 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -606.203 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -606.203 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -606.203 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -606.203 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -606.203 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -606.203 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -604.202 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -604.201 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -604.201 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -604.201 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -604.201 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -604.201 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -604.201 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -604.201 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -604.201 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -604.201 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -604.201 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -604.201 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -604.201 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -602.199 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -602.199 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -602.199 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -602.199 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -602.199 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -602.199 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -602.199 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -602.199 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -602.199 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -602.199 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -602.199 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -602.199 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -602.199 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -600.204 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -600.204 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -600.204 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -600.204 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -600.204 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -600.204 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -600.204 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -600.204 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -600.204 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -600.204 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -600.204 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -600.204 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -600.204 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -598.202 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -598.202 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -598.202 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -598.202 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -598.202 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -598.202 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -598.202 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -598.202 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -598.202 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -598.202 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -598.202 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -598.202 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -598.202 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -596.203 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -596.203 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -596.203 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -596.203 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -596.203 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -596.203 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -596.203 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -596.203 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -596.203 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -596.203 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -596.203 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -596.203 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -596.203 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -594.201 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -594.201 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -594.201 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -594.201 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -594.201 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -594.201 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -594.201 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -594.200 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -594.200 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -594.200 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -594.200 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -594.200 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -594.200 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -592.199 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -592.198 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -592.198 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -592.198 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -592.198 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -592.198 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -592.198 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -592.198 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -592.198 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -592.198 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -592.198 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -592.198 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -592.198 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -590.197 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -590.197 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -590.197 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -590.197 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -590.197 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -590.197 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -590.197 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -590.197 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -590.197 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -590.197 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -590.197 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -590.197 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -590.197 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -588.195 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -588.195 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -588.195 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -588.195 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -588.195 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -588.194 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -588.194 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -588.194 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -588.194 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -588.194 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -588.194 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -588.194 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -588.194 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -586.193 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -586.192 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -586.192 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -586.192 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -586.192 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -586.192 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -586.192 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -586.192 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -586.192 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -586.192 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -586.192 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -586.192 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -586.192 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -584.187 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -584.187 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -584.187 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -584.187 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -584.187 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -584.187 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -584.187 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -584.187 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -584.187 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -584.187 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -584.187 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -584.187 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -584.187 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -582.185 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -582.184 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -582.184 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -582.184 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -582.184 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -582.184 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -582.184 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -582.184 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -582.184 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -582.184 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -582.184 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -582.184 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -582.184 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -580.180 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -580.180 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -580.180 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -580.180 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -580.180 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -580.180 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -580.180 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -580.180 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -580.180 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -580.180 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -580.180 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -580.180 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -580.180 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -578.178 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -578.178 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -578.178 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -578.178 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -578.178 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -578.178 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -578.178 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -578.177 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -578.177 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -578.177 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -578.177 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -578.177 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -578.177 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -576.176 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -576.175 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -576.175 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -576.175 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -576.175 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -576.175 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -576.175 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -576.175 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -576.175 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -576.175 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -576.175 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -576.175 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -576.175 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -574.168 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -574.168 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -574.168 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -574.168 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -574.168 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -574.168 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -574.168 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -574.168 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -574.168 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -574.168 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -574.168 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -574.168 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -574.168 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -572.167 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -572.166 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -572.166 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -572.166 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -572.166 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -572.166 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -572.166 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -572.166 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -572.166 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -572.166 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -572.166 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -572.166 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -572.166 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -570.165 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -570.164 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -570.164 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -570.164 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -570.164 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -570.164 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -570.164 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -570.164 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -570.164 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -570.164 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -570.164 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -570.164 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -570.164 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -568.162 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -568.162 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -568.162 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -568.162 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -568.162 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -568.162 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -568.162 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -568.162 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -568.162 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -568.162 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -568.162 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -568.162 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -568.162 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -566.160 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -566.159 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -566.159 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -566.159 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -566.159 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -566.159 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -566.159 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -566.159 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -566.159 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -566.159 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -566.159 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -566.159 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -566.159 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -564.160 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -564.160 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -564.160 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -564.160 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -564.160 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -564.160 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -564.160 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -564.159 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -564.159 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -564.159 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -564.159 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -564.159 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -564.159 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -562.158 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -562.157 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -562.157 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -562.157 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -562.157 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -562.157 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -562.157 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -562.157 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -562.157 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -562.157 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -562.157 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -562.157 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -562.157 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -560.155 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -560.155 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -560.155 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -560.155 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -560.155 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -560.155 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -560.155 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -560.155 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -560.155 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -560.155 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -560.155 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -560.155 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -560.155 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -558.154 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -558.154 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -558.154 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -558.154 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -558.154 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -558.154 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -558.154 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -558.154 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -558.154 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -558.154 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -558.154 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -558.153 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -558.153 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -556.152 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -556.151 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -556.151 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -556.151 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -556.151 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -556.151 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -556.151 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -556.151 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -556.151 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -556.151 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -556.151 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -556.151 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -556.151 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -554.150 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -554.149 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -554.149 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -554.149 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -554.149 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -554.149 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -554.149 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -554.149 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -554.149 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -554.149 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -554.149 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -554.149 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -554.149 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -552.147 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -552.147 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -552.147 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -552.147 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -552.147 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -552.147 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -552.147 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -552.147 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -552.147 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -552.147 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -552.147 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -552.147 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -552.147 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -550.145 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -550.145 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -550.145 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -550.145 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -550.145 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -550.145 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -550.145 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -550.145 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -550.145 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -550.145 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -550.145 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -550.145 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -550.145 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -548.137 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -548.137 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -548.137 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -548.137 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -548.137 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -548.137 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -548.137 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -548.136 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -548.136 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -548.136 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -548.136 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -548.136 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -548.136 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -546.135 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -546.135 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -546.135 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -546.135 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -546.135 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -546.135 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -546.135 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -546.135 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -546.135 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -546.135 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -546.135 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -546.135 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -546.135 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -544.133 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -544.133 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -544.133 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -544.133 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -544.133 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -544.133 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -544.133 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -544.132 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -544.132 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -544.132 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -544.132 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -544.132 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -544.132 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -542.131 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -542.131 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -542.131 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -542.131 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -542.131 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -542.131 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -542.131 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -542.131 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -542.131 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -542.131 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -542.131 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -542.131 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -542.131 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -540.129 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -540.129 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -540.129 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -540.129 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -540.129 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -540.129 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -540.129 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -540.128 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -540.128 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -540.128 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -540.128 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -540.128 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -540.128 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -538.127 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -538.126 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -538.126 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -538.126 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -538.126 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -538.126 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -538.126 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -538.126 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -538.126 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -538.126 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -538.126 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -538.126 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -538.126 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -536.120 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -536.119 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -536.119 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -536.119 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -536.119 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -536.119 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -536.119 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -536.119 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -536.119 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -536.119 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -536.119 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -536.119 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -536.119 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -534.117 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -534.117 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -534.117 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -534.117 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -534.117 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -534.117 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -534.117 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -534.117 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -534.117 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -534.117 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -534.117 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -534.117 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -534.117 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -532.113 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -532.112 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -532.112 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -532.112 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -532.112 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -532.112 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -532.112 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -532.112 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -532.112 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -532.112 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -532.112 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -532.112 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -532.112 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -530.110 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -530.110 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -530.110 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -530.110 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -530.110 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -530.110 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -530.110 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -530.110 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -530.110 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -530.110 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -530.110 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -530.110 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -530.110 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -528.108 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -528.108 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -528.108 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -528.108 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -528.108 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -528.108 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -528.108 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -528.108 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -528.108 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -528.108 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -528.108 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -528.108 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -528.108 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -526.108 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -526.108 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -526.108 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -526.108 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -526.108 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -526.108 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -526.108 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -526.107 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -526.107 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -526.107 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -526.107 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -526.107 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -526.107 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -524.106 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -524.105 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -524.105 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -524.105 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -524.105 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -524.105 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -524.105 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -524.105 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -524.105 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -524.105 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -524.105 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -524.105 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -524.105 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -522.104 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -522.103 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -522.103 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -522.103 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -522.103 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -522.103 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -522.103 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -522.103 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -522.103 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -522.103 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -522.103 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -522.103 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -522.103 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -520.103 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -520.103 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -520.103 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -520.103 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -520.103 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -520.103 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -520.103 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -520.103 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -520.103 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -520.103 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -520.103 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -520.103 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -520.103 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -518.101 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -518.101 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -518.101 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -518.101 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -518.101 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -518.101 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -518.101 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -518.101 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -518.101 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -518.101 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -518.101 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -518.101 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -518.101 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -516.103 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -516.103 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -516.103 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -516.103 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -516.103 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -516.103 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -516.103 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -516.102 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -516.102 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -516.102 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -516.102 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -516.102 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -516.102 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -514.101 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -514.100 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -514.100 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -514.100 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -514.100 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -514.100 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -514.100 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -514.100 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -514.100 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -514.100 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -514.100 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -514.100 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -514.100 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -512.098 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -512.098 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -512.098 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -512.098 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -512.098 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -512.098 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -512.098 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -512.098 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -512.098 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -512.098 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -512.098 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -512.098 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -512.098 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -510.099 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -510.098 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -510.098 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -510.098 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -510.098 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -510.098 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -510.098 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -510.098 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -510.098 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -510.098 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -510.098 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -510.098 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -510.098 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -508.096 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -508.096 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -508.096 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -508.096 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -508.096 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -508.096 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -508.096 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -508.096 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -508.096 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -508.096 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -508.096 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -508.096 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -508.096 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -506.094 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -506.094 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -506.094 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -506.094 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -506.094 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -506.094 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -506.094 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -506.094 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -506.094 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -506.094 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -506.094 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -506.094 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -506.094 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -504.092 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -504.092 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -504.092 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -504.092 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -504.092 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -504.092 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -504.092 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -504.092 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -504.092 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -504.092 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -504.092 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -504.092 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -504.092 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -502.090 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -502.089 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -502.089 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -502.089 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -502.089 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -502.089 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -502.089 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -502.089 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -502.089 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -502.089 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -502.089 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -502.089 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -502.089 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -500.087 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -500.087 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -500.087 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -500.087 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -500.087 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -500.087 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -500.087 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -500.087 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -500.087 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -500.087 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -500.087 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -500.087 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -500.087 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -498.085 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -498.085 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -498.085 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -498.085 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -498.085 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -498.085 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -498.085 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -498.085 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -498.085 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -498.085 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -498.085 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -498.085 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -498.085 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -496.083 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -496.083 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -496.083 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -496.083 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -496.083 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -496.083 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -496.083 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -496.082 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -496.082 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -496.082 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -496.082 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -496.082 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -496.082 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -494.080 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -494.080 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -494.080 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -494.080 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -494.080 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -494.080 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -494.080 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -494.080 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -494.080 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -494.080 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -494.080 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -494.080 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -494.080 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -492.078 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -492.077 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -492.077 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -492.077 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -492.077 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -492.077 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -492.077 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -492.077 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -492.077 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -492.077 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -492.077 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -492.077 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -492.077 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -490.076 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -490.075 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -490.075 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -490.075 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -490.075 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -490.075 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -490.075 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -490.075 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -490.075 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -490.075 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -490.075 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -490.075 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -490.075 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -488.068 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -488.068 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -488.068 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -488.068 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -488.068 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -488.068 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -488.068 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -488.067 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -488.067 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -488.067 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -488.067 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -488.067 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -488.067 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -487.773 | access-switch log | script,info networka access-uplink-member-loss end |
| -487.749 | switch1 log | script,info networka access-uplink-member-loss end |
| -487.719 | switch2 log | script,info networka access-uplink-member-loss end |
| -486.074 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -486.074 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -486.074 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -486.074 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -486.074 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -486.074 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -486.073 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -486.073 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -486.073 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -486.073 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -486.073 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -486.073 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -486.073 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -484.068 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -484.067 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -484.067 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -484.067 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -484.067 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -484.067 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -484.067 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -484.067 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -484.067 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -484.067 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -484.067 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -484.067 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -484.067 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -482.065 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -482.065 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -482.065 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -482.065 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -482.065 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -482.065 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -482.065 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -482.065 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -482.065 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -482.065 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -482.065 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -482.065 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -482.065 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -480.062 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -480.062 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -480.062 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -480.062 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -480.062 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -480.061 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -480.061 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -480.061 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -480.061 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -480.061 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -480.061 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -480.061 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -480.061 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -478.060 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -478.059 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -478.059 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -478.059 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -478.059 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -478.059 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -478.059 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -478.059 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -478.059 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -478.059 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -478.059 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -478.059 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -478.059 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -476.057 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -476.057 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -476.057 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -476.057 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -476.057 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -476.057 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -476.057 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -476.057 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -476.057 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -476.057 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -476.057 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -476.057 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -476.057 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -474.056 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -474.055 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -474.055 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -474.055 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -474.055 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -474.055 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -474.055 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -474.055 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -474.055 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -474.055 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -474.055 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -474.055 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -474.055 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -472.054 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -472.053 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -472.053 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -472.053 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -472.053 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -472.053 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -472.053 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -472.053 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -472.053 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -472.053 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -472.053 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -472.053 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -472.053 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -470.054 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -470.054 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -470.054 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -470.054 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -470.054 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -470.054 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -470.054 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -470.054 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -470.054 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -470.054 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -470.054 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -470.054 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -470.054 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -468.047 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -468.047 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -468.047 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -468.047 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -468.047 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -468.047 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -468.047 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -468.046 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -468.046 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -468.046 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -468.046 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -468.046 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -468.046 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -466.045 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -466.044 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -466.044 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -466.044 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -466.044 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -466.044 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -466.044 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -466.044 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -466.044 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -466.044 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -466.044 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -466.044 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -466.044 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -464.039 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -464.039 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -464.039 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -464.039 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -464.039 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -464.039 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -464.039 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -464.038 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -464.038 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -464.038 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -464.038 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -464.038 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -464.038 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -462.037 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -462.036 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -462.036 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -462.036 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -462.036 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -462.036 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -462.036 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -462.036 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -462.036 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -462.036 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -462.036 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -462.036 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -462.036 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -460.035 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -460.034 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -460.034 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -460.034 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -460.034 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -460.034 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -460.034 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -460.034 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -460.034 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -460.034 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -460.034 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -460.034 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -460.034 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -458.033 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -458.032 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -458.032 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -458.032 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -458.032 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -458.032 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -458.032 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -458.032 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -458.032 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -458.032 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -458.032 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -458.032 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -458.032 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -456.030 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -456.030 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -456.030 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -456.030 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -456.030 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -456.030 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -456.030 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -456.030 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -456.030 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -456.030 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -456.030 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -456.030 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -456.030 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -454.030 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -454.030 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -454.030 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -454.030 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -454.029 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -454.029 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -454.029 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -454.029 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -454.029 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -454.029 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -454.029 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -454.029 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -454.029 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -452.026 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -452.025 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -452.025 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -452.025 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -452.025 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -452.025 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -452.025 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -452.025 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -452.025 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -452.025 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -452.025 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -452.025 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -452.025 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -450.024 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -450.024 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -450.024 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -450.024 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -450.024 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -450.024 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -450.024 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -450.024 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -450.024 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -450.024 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -450.024 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -450.024 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -450.024 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -448.019 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -448.019 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -448.019 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -448.019 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -448.019 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -448.019 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -448.019 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -448.019 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -448.019 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -448.019 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -448.019 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -448.019 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -448.019 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -446.017 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -446.017 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -446.017 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -446.017 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -446.017 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -446.016 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -446.016 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -446.016 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -446.016 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -446.016 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -446.016 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -446.016 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -446.016 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -444.015 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -444.014 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -444.014 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -444.014 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -444.014 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -444.014 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -444.014 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -444.014 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -444.014 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -444.014 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -444.014 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -444.014 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -444.014 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -442.009 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -442.009 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -442.009 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -442.009 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -442.009 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -442.009 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -442.009 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -442.009 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -442.009 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -442.009 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -442.009 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -442.009 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -442.009 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -440.007 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -440.007 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -440.007 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -440.007 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -440.007 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -440.007 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -440.007 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -440.006 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -440.006 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -440.006 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -440.006 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -440.006 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -440.006 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -438.007 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -438.007 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -438.007 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -438.007 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -438.007 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -438.007 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -438.007 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -438.006 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -438.006 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -438.006 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -438.006 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -438.006 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -438.006 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -436.013 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -436.013 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -436.013 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -436.013 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -436.013 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -436.013 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -436.013 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -436.012 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -436.012 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -436.012 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -436.012 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -436.012 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -436.012 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -434.011 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -434.011 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -434.011 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -434.011 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -434.011 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -434.010 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -434.010 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -434.010 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -434.010 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -434.010 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -434.010 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -434.010 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -434.010 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -432.009 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -432.009 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -432.009 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -432.009 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -432.009 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -432.009 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -432.009 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -432.008 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -432.008 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -432.008 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -432.008 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -432.008 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -432.008 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -430.007 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -430.006 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -430.006 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -430.006 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -430.006 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -430.006 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -430.006 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -430.006 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -430.006 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -430.006 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -430.006 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -430.006 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -430.006 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -428.004 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -428.004 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -428.004 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -428.004 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -428.004 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -428.004 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -428.004 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -428.004 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -428.004 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -428.004 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -428.004 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -428.004 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -428.004 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -426.003 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -426.002 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -426.002 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -426.002 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -426.002 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -426.002 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -426.002 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -426.002 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -426.002 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -426.002 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -426.002 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -426.002 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -426.002 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -424.001 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -424.000 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -424.000 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -424.000 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -424.000 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -424.000 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -424.000 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -424.000 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -424.000 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -424.000 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -424.000 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -424.000 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -424.000 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -421.995 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -421.994 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -421.994 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -421.994 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -421.994 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -421.994 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -421.994 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -421.994 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -421.994 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -421.994 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -421.994 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -421.994 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -421.994 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -420.001 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -420.000 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -420.000 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -420.000 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -420.000 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -420.000 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -420.000 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -419.999 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -419.999 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -419.999 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -419.999 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -419.999 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -419.999 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -417.998 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -417.998 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -417.998 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -417.998 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -417.998 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -417.998 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -417.998 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -417.998 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -417.998 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -417.998 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -417.998 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -417.998 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -417.998 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -415.996 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -415.996 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -415.996 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -415.996 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -415.996 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -415.996 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -415.996 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -415.995 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -415.995 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -415.995 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -415.995 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -415.995 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -415.995 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -413.994 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -413.994 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -413.994 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -413.994 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -413.994 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -413.994 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -413.994 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -413.994 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -413.994 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -413.994 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -413.994 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -413.994 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -413.994 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -411.993 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -411.992 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -411.992 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -411.992 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -411.992 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -411.992 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -411.992 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -411.992 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -411.992 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -411.992 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -411.992 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -411.992 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -411.992 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -409.984 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -409.983 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -409.983 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -409.983 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -409.983 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -409.983 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -409.983 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -409.983 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -409.983 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -409.983 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -409.983 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -409.983 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -409.983 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -407.981 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -407.981 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -407.981 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -407.981 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -407.981 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -407.981 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -407.981 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -407.981 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -407.981 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -407.981 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -407.981 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -407.981 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -407.981 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -405.976 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -405.976 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -405.976 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -405.976 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -405.976 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -405.976 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -405.976 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -405.976 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -405.976 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -405.976 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -405.976 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -405.976 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -405.976 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -403.976 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -403.976 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -403.976 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -403.976 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -403.976 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -403.976 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -403.976 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -403.975 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -403.975 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -403.975 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -403.975 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -403.975 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -403.975 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -401.974 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -401.974 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -401.974 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -401.974 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -401.974 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -401.973 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -401.973 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -401.973 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -401.973 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -401.973 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -401.973 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -401.973 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -401.973 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -399.964 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -399.964 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -399.964 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -399.964 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -399.964 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -399.964 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -399.964 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -399.963 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -399.963 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -399.963 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -399.963 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -399.963 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -399.963 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -397.962 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -397.962 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -397.962 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -397.962 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -397.962 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -397.962 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -397.962 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -397.962 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -397.962 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -397.962 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -397.962 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -397.962 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -397.962 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -395.960 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -395.960 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -395.960 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -395.960 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -395.960 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -395.960 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -395.960 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -395.959 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -395.959 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -395.959 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -395.959 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -395.959 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -395.959 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -393.961 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -393.961 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -393.961 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -393.961 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -393.961 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -393.961 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -393.961 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -393.961 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -393.961 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -393.961 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -393.961 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -393.961 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -393.961 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -391.959 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -391.959 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -391.959 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -391.959 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -391.959 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -391.959 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -391.959 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -391.958 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -391.958 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -391.958 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -391.958 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -391.958 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -391.958 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -389.957 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -389.957 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -389.957 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -389.957 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -389.957 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -389.956 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -389.956 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -389.956 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -389.956 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -389.956 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -389.956 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -389.956 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -389.956 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -387.957 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -387.957 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -387.957 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -387.957 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -387.957 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -387.957 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -387.957 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -387.957 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -387.957 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -387.957 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -387.957 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -387.957 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -387.957 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -385.955 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -385.955 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -385.955 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -385.955 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -385.955 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -385.955 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -385.955 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -385.954 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -385.954 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -385.954 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -385.954 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -385.954 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -385.954 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -383.958 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -383.957 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -383.957 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -383.957 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -383.957 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -383.957 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -383.957 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -383.957 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -383.957 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -383.957 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -383.957 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -383.957 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -383.957 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -381.955 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -381.955 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -381.955 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -381.955 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -381.955 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -381.955 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -381.955 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -381.955 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -381.955 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -381.955 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -381.955 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -381.955 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -381.955 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -379.953 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -379.953 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -379.953 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -379.953 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -379.953 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -379.953 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -379.953 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -379.953 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -379.953 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -379.953 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -379.953 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -379.953 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -379.953 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -377.946 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -377.946 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -377.946 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -377.946 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -377.946 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -377.946 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -377.946 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -377.945 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -377.945 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -377.945 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -377.945 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -377.945 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -377.945 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -375.944 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -375.943 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -375.943 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -375.943 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -375.943 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -375.943 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -375.943 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -375.943 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -375.943 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -375.943 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -375.943 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -375.943 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -375.943 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -373.942 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -373.942 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -373.942 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -373.942 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -373.942 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -373.942 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -373.942 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -373.941 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -373.941 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -373.941 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -373.941 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -373.941 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -373.941 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -371.934 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -371.934 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -371.934 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -371.934 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -371.934 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -371.934 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -371.934 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -371.934 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -371.934 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -371.934 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -371.934 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -371.934 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -371.934 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -369.933 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -369.932 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -369.932 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -369.932 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -369.932 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -369.932 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -369.932 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -369.932 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -369.932 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -369.932 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -369.932 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -369.932 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -369.932 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -367.926 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -367.926 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -367.926 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -367.926 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -367.926 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -367.926 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -367.926 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -367.926 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -367.926 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -367.926 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -367.926 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -367.926 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -367.926 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -366.328 | access-switch log | script,info networka baseline end |
| -366.285 | switch1 log | script,info networka baseline end |
| -366.249 | switch2 log | script,info networka baseline end |
| -365.924 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -365.924 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -365.924 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -365.924 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -365.924 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -365.924 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -365.924 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -365.924 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -365.924 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -365.924 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -365.924 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -365.924 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -365.924 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -363.930 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -363.930 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -363.930 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -363.930 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -363.930 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -363.930 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -363.930 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -363.930 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -363.930 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -363.930 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -363.930 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -363.930 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -363.930 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -361.928 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -361.928 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -361.928 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -361.928 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -361.928 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -361.928 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -361.928 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -361.927 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -361.927 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -361.927 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -361.927 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -361.927 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -361.927 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -359.926 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -359.926 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -359.926 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -359.926 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -359.926 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -359.926 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -359.926 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -359.925 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -359.925 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -359.925 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -359.925 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -359.925 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -359.925 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -357.926 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -357.925 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -357.925 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -357.925 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -357.925 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -357.925 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -357.925 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -357.925 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -357.925 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -357.925 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -357.925 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -357.925 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -357.925 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -355.924 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -355.923 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -355.923 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -355.923 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -355.923 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -355.923 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -355.923 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -355.923 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -355.923 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -355.923 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -355.923 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -355.923 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -355.923 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -353.922 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -353.922 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -353.922 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -353.922 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -353.922 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -353.922 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -353.922 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -353.922 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -353.922 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -353.922 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -353.922 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -353.922 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -353.922 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -351.921 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -351.920 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -351.920 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -351.920 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -351.920 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -351.920 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -351.920 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -351.920 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -351.920 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -351.920 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -351.920 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -351.920 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -351.920 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -349.919 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -349.918 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -349.918 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -349.918 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -349.918 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -349.918 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -349.918 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -349.918 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -349.918 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -349.918 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -349.918 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -349.918 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -349.918 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -347.915 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -347.915 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -347.915 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -347.915 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -347.915 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -347.915 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -347.915 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -347.915 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -347.915 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -347.915 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -347.915 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -347.915 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -347.915 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -345.913 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -345.913 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -345.913 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -345.913 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -345.913 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -345.913 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -345.913 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -345.912 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -345.912 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -345.912 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -345.912 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -345.912 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -345.912 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -343.911 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -343.911 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -343.911 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -343.911 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -343.911 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -343.911 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -343.911 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -343.911 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -343.911 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -343.911 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -343.911 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -343.911 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -343.911 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -341.907 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -341.907 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -341.907 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -341.907 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -341.907 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -341.907 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -341.907 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -341.907 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -341.907 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -341.907 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -341.907 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -341.907 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -341.907 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -339.905 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -339.905 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -339.905 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -339.905 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -339.905 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -339.905 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -339.905 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -339.905 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -339.905 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -339.905 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -339.905 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -339.905 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -339.905 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -337.903 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -337.903 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -337.903 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -337.903 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -337.903 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -337.903 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -337.903 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -337.903 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -337.903 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -337.902 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -337.902 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -337.902 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -337.902 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -335.910 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -335.909 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -335.909 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -335.909 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -335.909 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -335.909 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -335.909 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -335.909 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -335.909 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -335.909 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -335.909 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -335.909 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -335.909 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -333.908 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -333.908 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -333.908 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -333.908 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -333.907 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -333.907 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -333.907 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -333.907 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -333.907 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -333.907 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -333.907 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -333.907 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -333.907 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -331.903 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -331.903 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -331.903 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -331.903 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -331.903 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -331.903 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -331.903 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -331.903 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -331.903 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -331.903 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -331.903 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -331.903 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -331.903 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -329.902 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -329.902 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -329.902 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -329.902 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -329.902 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -329.902 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -329.902 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -329.902 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -329.902 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -329.902 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -329.902 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -329.902 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -329.902 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -327.900 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -327.900 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -327.900 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -327.900 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -327.900 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -327.900 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -327.900 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -327.899 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -327.899 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -327.899 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -327.899 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -327.899 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -327.899 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -325.894 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -325.894 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -325.894 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -325.894 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -325.894 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -325.893 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -325.893 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -325.893 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -325.893 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -325.893 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -325.893 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -325.893 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -325.893 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -323.892 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -323.892 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -323.892 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -323.892 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -323.892 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -323.892 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -323.892 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -323.891 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -323.891 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -323.891 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -323.891 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -323.891 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -323.891 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -321.890 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -321.889 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -321.889 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -321.889 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -321.889 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -321.889 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -321.889 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -321.889 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -321.889 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -321.889 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -321.889 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -321.889 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -321.889 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -319.883 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -319.882 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -319.882 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -319.882 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -319.882 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -319.882 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -319.882 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -319.882 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -319.882 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -319.882 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -319.882 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -319.882 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -319.882 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -317.881 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -317.880 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -317.880 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -317.880 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -317.880 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -317.880 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -317.880 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -317.880 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -317.880 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -317.880 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -317.880 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -317.880 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -317.880 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -315.876 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -315.876 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -315.876 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -315.876 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -315.876 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -315.876 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -315.876 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -315.875 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -315.875 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -315.875 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -315.875 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -315.875 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -315.875 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -313.874 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -313.873 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -313.873 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -313.873 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -313.873 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -313.873 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -313.873 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -313.873 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -313.873 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -313.873 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -313.873 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -313.873 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -313.873 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -311.872 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -311.871 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -311.871 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -311.871 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -311.871 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -311.871 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -311.871 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -311.871 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -311.871 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -311.871 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -311.871 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -311.871 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -311.871 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -309.870 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -309.869 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -309.869 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -309.869 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -309.869 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -309.869 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -309.869 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -309.869 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -309.869 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -309.869 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -309.869 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -309.869 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -309.869 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -307.867 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -307.867 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -307.867 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -307.867 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -307.867 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -307.867 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -307.867 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -307.867 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -307.867 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -307.867 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -307.867 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -307.867 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -307.867 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -305.865 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -305.865 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -305.865 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -305.865 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -305.865 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -305.865 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -305.865 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -305.865 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -305.865 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -305.865 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -305.865 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -305.865 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -305.865 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -303.868 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -303.868 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -303.868 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -303.868 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -303.868 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -303.868 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -303.868 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -303.868 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -303.868 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -303.868 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -303.868 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -303.868 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -303.868 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -301.866 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -301.866 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -301.866 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -301.866 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -301.866 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -301.866 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -301.866 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -301.865 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -301.865 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -301.865 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -301.865 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -301.865 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -301.865 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -299.869 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -299.869 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -299.869 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -299.869 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -299.869 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -299.869 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -299.869 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -299.869 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -299.869 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -299.869 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -299.869 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -299.869 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -299.869 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -297.867 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -297.867 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -297.867 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -297.867 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -297.867 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -297.867 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -297.867 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -297.866 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -297.866 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -297.866 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -297.866 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -297.866 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -297.866 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -295.865 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -295.864 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -295.864 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -295.864 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -295.864 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -295.864 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -295.864 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -295.864 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -295.864 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -295.864 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -295.864 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -295.864 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -295.864 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -293.869 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -293.869 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -293.869 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -293.869 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -293.869 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -293.869 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -293.869 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -293.868 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -293.868 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -293.868 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -293.868 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -293.868 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -293.868 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -291.867 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -291.866 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -291.866 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -291.866 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -291.866 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -291.866 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -291.866 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -291.866 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -291.866 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -291.866 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -291.866 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -291.866 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -291.866 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -289.864 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -289.864 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -289.864 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -289.864 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -289.864 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -289.864 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -289.864 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -289.864 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -289.864 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -289.864 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -289.864 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -289.864 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -289.864 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -287.865 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -287.865 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -287.865 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -287.865 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -287.865 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -287.865 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -287.865 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -287.865 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -287.865 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -287.865 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -287.865 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -287.865 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -287.865 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -285.863 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -285.863 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -285.863 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -285.863 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -285.863 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -285.863 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -285.863 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -285.863 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -285.863 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -285.863 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -285.863 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -285.863 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -285.862 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -283.871 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -283.871 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -283.871 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -283.871 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -283.871 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -283.870 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -283.870 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -283.870 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -283.870 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -283.870 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -283.870 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -283.870 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -283.870 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -281.869 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -281.868 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -281.868 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -281.868 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -281.868 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -281.868 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -281.868 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -281.868 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -281.868 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -281.868 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -281.868 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -281.868 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -281.868 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -279.866 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -279.866 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -279.866 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -279.866 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -279.866 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -279.866 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -279.866 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -279.866 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -279.866 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -279.866 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -279.866 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -279.866 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -279.866 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -277.865 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -277.865 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -277.865 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -277.865 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -277.865 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -277.865 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -277.865 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -277.865 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -277.865 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -277.865 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -277.865 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -277.864 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -277.864 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -275.863 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -275.862 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -275.862 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -275.862 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -275.862 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -275.862 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -275.862 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -275.862 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -275.862 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -275.862 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -275.862 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -275.862 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -275.862 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -273.861 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -273.861 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -273.861 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -273.861 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -273.861 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -273.861 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -273.861 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -273.860 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -273.860 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -273.860 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -273.860 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -273.860 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -273.860 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -271.851 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -271.851 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -271.851 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -271.851 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -271.851 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -271.851 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -271.851 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -271.851 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -271.851 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -271.851 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -271.851 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -271.850 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -271.850 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -269.849 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -269.848 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -269.848 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -269.848 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -269.848 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -269.848 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -269.848 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -269.848 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -269.848 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -269.848 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -269.848 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -269.848 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -269.848 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -267.844 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -267.844 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -267.844 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -267.844 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -267.843 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -267.843 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -267.843 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -267.843 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -267.843 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -267.843 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -267.843 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -267.843 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -267.843 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -265.841 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -265.841 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -265.841 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -265.841 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -265.841 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -265.841 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -265.841 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -265.841 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -265.841 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -265.841 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -265.841 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -265.841 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -265.841 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -263.840 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -263.839 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -263.839 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -263.839 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -263.839 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -263.839 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -263.839 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -263.839 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -263.839 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -263.839 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -263.839 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -263.839 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -263.839 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -261.831 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -261.831 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -261.831 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -261.831 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -261.831 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -261.830 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -261.830 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -261.830 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -261.830 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -261.830 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -261.830 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -261.830 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -261.830 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -259.828 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -259.828 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -259.828 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -259.828 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -259.828 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -259.828 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -259.828 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -259.828 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -259.828 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -259.828 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -259.828 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -259.828 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -259.828 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -257.826 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -257.826 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -257.826 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -257.826 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -257.826 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -257.826 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -257.826 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -257.826 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -257.826 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -257.826 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -257.826 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -257.826 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -257.826 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -255.828 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -255.828 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -255.828 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -255.828 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -255.828 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -255.827 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -255.827 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -255.827 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -255.827 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -255.827 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -255.827 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -255.827 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -255.827 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -253.826 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -253.825 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -253.825 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -253.825 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -253.825 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -253.825 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -253.825 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -253.825 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -253.825 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -253.825 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -253.825 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -253.825 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -253.825 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -251.830 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -251.830 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -251.830 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -251.830 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -251.830 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -251.829 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -251.829 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -251.829 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -251.829 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -251.829 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -251.829 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -251.829 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -251.829 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -249.828 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -249.827 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -249.827 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -249.827 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -249.827 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -249.827 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -249.827 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -249.827 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -249.827 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -249.827 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -249.827 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -249.827 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -249.827 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -247.825 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -247.825 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -247.825 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -247.825 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -247.825 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -247.825 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -247.825 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -247.825 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -247.825 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -247.825 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -247.825 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -247.825 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -247.825 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -245.821 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -245.821 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -245.821 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -245.821 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -245.821 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -245.821 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -245.821 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -245.820 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -245.820 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -245.820 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -245.820 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -245.820 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -245.820 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -244.638 | access-switch log | script,info networka primary-power-loss end |
| -244.604 | switch1 log | script,info networka primary-power-loss end |
| -244.562 | switch2 log | script,info networka primary-power-loss end |
| -243.815 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -243.815 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -243.815 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -243.815 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -243.815 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -243.815 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -243.815 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -243.814 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -243.814 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -243.814 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -243.814 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -243.814 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -243.814 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -241.812 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -241.811 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -241.811 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -241.811 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -241.811 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -241.811 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -241.811 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -241.811 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -241.811 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -241.811 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -241.811 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -241.811 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -241.811 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -239.810 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -239.810 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -239.810 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -239.810 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -239.810 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -239.810 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -239.810 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -239.810 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -239.810 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -239.810 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -239.810 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -239.810 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -239.810 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -237.808 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -237.808 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -237.808 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -237.808 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -237.808 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -237.808 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -237.808 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -237.807 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -237.807 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -237.807 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -237.807 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -237.807 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -237.807 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -235.807 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -235.807 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -235.807 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -235.807 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -235.807 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -235.807 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -235.807 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -235.807 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -235.807 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -235.807 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -235.807 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -235.807 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -235.807 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -233.805 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -233.804 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -233.804 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -233.804 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -233.804 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -233.804 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -233.804 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -233.804 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -233.804 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -233.804 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -233.804 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -233.804 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -233.804 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -231.806 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -231.805 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -231.805 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -231.805 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -231.805 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -231.805 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -231.805 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -231.805 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -231.805 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -231.805 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -231.805 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -231.805 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -231.805 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -229.803 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -229.803 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -229.803 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -229.803 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -229.803 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -229.803 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -229.803 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -229.803 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -229.803 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -229.803 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -229.803 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -229.803 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -229.803 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -227.801 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -227.801 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -227.801 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -227.801 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -227.801 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -227.801 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -227.801 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -227.801 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -227.801 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -227.801 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -227.801 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -227.801 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -227.801 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -225.806 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -225.806 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -225.806 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -225.806 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -225.806 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -225.806 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -225.806 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -225.806 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -225.806 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -225.806 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -225.806 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -225.806 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -225.806 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -223.804 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -223.804 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -223.804 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -223.804 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -223.804 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -223.804 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -223.804 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -223.803 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -223.803 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -223.803 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -223.803 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -223.803 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -223.803 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -221.802 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -221.801 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -221.801 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -221.801 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -221.801 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -221.801 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -221.801 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -221.801 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -221.801 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -221.801 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -221.801 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -221.801 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -221.801 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -219.807 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -219.807 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -219.807 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -219.807 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -219.807 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -219.807 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -219.807 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -219.807 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -219.807 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -219.807 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -219.807 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -219.807 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -219.807 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -217.805 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -217.805 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -217.805 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -217.805 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -217.805 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -217.804 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -217.804 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -217.804 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -217.804 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -217.804 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -217.804 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -217.804 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -217.804 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -215.809 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -215.809 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -215.809 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -215.809 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -215.809 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -215.809 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -215.809 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -215.809 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -215.809 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -215.809 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -215.809 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -215.809 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -215.809 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -213.807 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -213.807 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -213.807 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -213.807 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -213.807 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -213.807 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -213.807 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -213.807 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -213.807 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -213.807 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -213.807 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -213.807 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -213.807 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -211.805 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -211.805 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -211.805 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -211.805 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -211.805 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -211.805 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -211.805 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -211.804 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -211.804 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -211.804 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -211.804 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -211.804 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -211.804 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -209.808 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -209.808 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -209.808 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -209.808 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -209.808 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -209.808 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -209.808 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -209.808 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -209.808 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -209.808 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -209.808 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -209.808 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -209.808 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -207.806 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -207.806 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -207.806 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -207.806 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -207.806 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -207.806 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -207.806 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -207.806 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -207.806 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -207.806 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -207.806 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -207.805 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -207.805 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -205.804 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -205.804 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -205.804 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -205.804 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -205.804 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -205.803 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -205.803 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -205.803 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -205.803 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -205.803 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -205.803 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -205.803 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -205.803 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -203.807 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -203.807 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -203.807 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -203.807 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -203.807 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -203.807 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -203.807 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -203.807 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -203.807 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -203.807 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -203.807 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -203.807 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -203.807 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -201.805 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -201.805 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -201.805 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -201.805 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -201.805 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -201.805 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -201.805 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -201.804 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -201.804 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -201.804 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -201.804 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -201.804 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -201.804 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -199.803 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -199.803 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -199.803 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -199.803 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -199.803 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -199.803 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -199.803 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -199.802 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -199.802 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -199.802 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -199.802 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -199.802 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -199.802 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -197.801 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -197.800 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -197.800 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -197.800 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -197.800 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -197.800 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -197.800 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -197.800 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -197.800 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -197.800 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -197.800 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -197.800 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -197.800 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -195.798 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -195.798 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -195.798 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -195.798 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -195.798 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -195.798 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -195.798 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -195.798 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -195.798 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -195.798 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -195.798 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -195.798 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -195.798 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -193.791 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -193.790 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -193.790 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -193.790 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -193.790 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -193.790 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -193.790 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -193.790 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -193.790 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -193.790 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -193.790 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -193.790 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -193.790 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -191.789 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -191.789 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -191.789 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -191.789 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -191.789 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -191.789 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -191.789 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -191.789 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -191.789 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -191.789 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -191.789 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -191.789 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -191.789 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -189.787 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -189.787 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -189.787 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -189.787 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -189.787 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -189.787 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -189.787 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -189.787 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -189.787 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -189.787 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -189.787 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -189.787 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -189.786 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -187.779 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -187.779 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -187.779 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -187.779 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -187.779 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -187.779 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -187.779 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -187.779 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -187.779 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -187.779 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -187.779 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -187.779 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -187.779 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -185.777 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -185.777 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -185.777 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -185.777 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -185.777 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -185.777 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -185.777 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -185.777 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -185.777 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -185.777 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -185.777 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -185.776 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -185.776 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -183.778 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -183.778 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -183.778 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -183.778 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -183.778 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -183.778 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -183.778 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -183.778 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -183.778 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -183.778 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -183.778 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -183.778 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -183.778 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -181.776 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -181.776 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -181.776 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -181.776 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -181.776 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -181.776 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -181.776 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -181.776 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -181.776 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -181.776 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -181.776 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -181.776 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -181.776 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -179.774 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -179.774 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -179.774 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -179.774 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -179.774 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -179.774 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -179.774 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -179.773 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -179.773 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -179.773 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -179.773 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -179.773 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -179.773 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -177.772 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -177.772 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -177.772 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -177.772 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -177.772 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -177.772 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -177.772 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -177.772 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -177.772 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -177.772 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -177.772 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -177.772 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -177.772 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -175.770 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -175.770 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -175.770 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -175.770 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -175.770 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -175.769 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -175.769 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -175.769 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -175.769 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -175.769 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -175.769 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -175.769 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -175.769 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -173.768 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -173.768 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -173.768 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -173.768 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -173.768 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -173.768 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -173.768 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -173.768 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -173.768 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -173.768 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -173.768 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -173.768 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -173.768 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -171.760 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -171.760 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -171.760 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -171.760 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -171.760 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -171.760 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -171.760 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -171.760 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -171.760 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -171.760 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -171.760 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -171.760 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -171.760 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -169.759 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -169.759 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -169.759 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -169.759 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -169.759 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -169.759 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -169.759 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -169.758 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -169.758 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -169.758 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -169.758 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -169.758 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -169.758 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -167.756 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -167.756 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -167.756 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -167.756 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -167.756 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -167.755 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -167.755 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -167.755 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -167.755 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -167.755 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -167.755 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -167.755 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -167.755 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -165.754 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -165.753 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -165.753 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -165.753 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -165.753 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -165.753 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -165.753 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -165.753 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -165.753 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -165.753 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -165.753 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -165.753 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -165.753 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -163.751 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -163.751 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -163.751 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -163.751 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -163.751 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -163.751 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -163.751 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -163.751 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -163.751 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -163.751 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -163.751 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -163.751 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -163.751 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -161.754 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -161.754 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -161.754 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -161.754 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -161.754 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -161.754 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -161.754 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -161.754 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -161.754 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -161.754 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -161.754 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -161.754 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -161.754 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -159.752 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -159.752 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -159.752 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -159.752 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -159.752 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -159.752 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -159.752 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -159.751 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -159.751 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -159.751 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -159.751 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -159.751 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -159.751 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -157.750 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -157.749 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -157.749 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -157.749 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -157.749 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -157.749 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -157.749 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -157.749 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -157.749 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -157.749 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -157.749 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -157.749 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -157.749 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -155.755 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -155.755 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -155.755 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -155.755 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -155.755 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -155.755 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -155.755 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -155.755 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -155.755 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -155.755 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -155.755 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -155.755 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -155.755 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -153.753 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -153.753 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -153.753 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -153.753 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -153.753 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -153.753 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -153.753 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -153.753 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -153.753 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -153.753 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -153.753 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -153.753 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -153.753 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -151.752 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -151.752 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -151.752 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -151.752 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -151.752 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -151.752 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -151.752 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -151.752 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -151.752 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -151.752 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -151.752 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -151.752 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -151.752 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -149.750 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -149.750 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -149.750 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -149.750 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -149.750 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -149.750 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -149.750 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -149.750 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -149.750 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -149.750 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -149.750 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -149.750 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -149.750 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -147.749 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -147.748 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -147.748 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -147.748 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -147.748 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -147.748 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -147.748 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -147.748 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -147.748 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -147.748 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -147.748 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -147.748 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -147.748 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -145.741 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -145.741 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -145.741 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -145.741 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -145.741 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -145.741 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -145.741 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -145.741 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -145.741 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -145.741 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -145.741 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -145.741 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -145.741 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -143.739 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -143.739 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -143.739 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -143.739 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -143.739 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -143.739 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -143.739 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -143.739 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -143.739 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -143.739 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -143.739 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -143.738 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -143.738 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -141.737 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -141.737 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -141.737 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -141.737 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -141.737 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -141.737 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -141.737 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -141.737 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -141.737 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -141.737 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -141.737 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -141.737 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -141.737 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -139.733 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -139.733 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -139.733 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -139.733 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -139.733 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -139.733 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -139.733 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -139.733 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -139.733 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -139.733 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -139.733 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -139.733 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -139.732 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -137.731 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -137.730 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -137.730 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -137.730 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -137.730 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -137.730 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -137.730 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -137.730 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -137.730 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -137.730 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -137.730 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -137.730 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -137.730 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -135.734 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -135.733 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -135.733 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -135.733 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -135.733 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -135.733 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -135.733 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -135.733 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -135.733 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -135.733 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -135.733 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -135.733 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -135.733 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -133.731 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -133.731 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -133.731 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -133.731 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -133.731 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -133.731 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -133.731 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -133.731 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -133.731 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -133.731 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -133.731 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -133.731 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -133.731 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -131.729 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -131.729 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -131.729 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -131.729 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -131.729 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -131.729 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -131.729 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -131.729 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -131.729 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -131.729 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -131.729 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -131.728 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -131.728 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -129.731 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -129.731 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -129.731 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -129.731 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -129.731 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -129.731 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -129.731 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -129.731 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -129.731 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -129.731 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -129.731 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -129.730 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -129.730 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -127.729 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -127.728 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -127.728 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -127.728 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -127.728 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -127.728 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -127.728 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -127.728 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -127.728 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -127.728 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -127.728 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -127.728 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -127.728 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -125.727 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -125.727 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -125.727 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -125.727 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -125.727 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -125.727 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -125.727 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -125.727 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -125.727 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -125.727 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -125.727 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -125.727 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -125.727 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -123.719 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -123.718 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -123.718 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -123.718 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -123.718 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -123.718 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -123.718 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -123.718 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -123.718 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -123.718 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -123.718 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -123.718 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -123.718 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -123.132 | access-switch log | script,info networka primary-reboot end |
| -123.089 | switch1 log | script,info networka primary-reboot end |
| -123.057 | switch2 log | script,info networka primary-reboot end |
| -121.711 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -121.711 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -121.711 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -121.711 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -121.711 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -121.711 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -121.711 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -121.711 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -121.711 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -121.711 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -121.711 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -121.711 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -121.711 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -119.709 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -119.709 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -119.709 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -119.709 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -119.709 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -119.709 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -119.709 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -119.709 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -119.709 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -119.709 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -119.709 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -119.709 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -119.709 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -117.707 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -117.707 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -117.707 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -117.707 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -117.707 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -117.707 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -117.707 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -117.707 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -117.707 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -117.707 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -117.707 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -117.707 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -117.706 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -115.703 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -115.703 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -115.703 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -115.703 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -115.703 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -115.703 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -115.703 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -115.703 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -115.703 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -115.703 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -115.703 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -115.703 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -115.703 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -113.701 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -113.701 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -113.701 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -113.701 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -113.701 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -113.701 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -113.701 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -113.700 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -113.700 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -113.700 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -113.700 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -113.700 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -113.700 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -111.699 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -111.698 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -111.698 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -111.698 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -111.698 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -111.698 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -111.698 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -111.698 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -111.698 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -111.698 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -111.698 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -111.698 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -111.698 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -109.696 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -109.696 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -109.696 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -109.696 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -109.696 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -109.696 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -109.696 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -109.695 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -109.695 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -109.695 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -109.695 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -109.695 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -109.695 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -107.694 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -107.693 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -107.693 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -107.693 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -107.693 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -107.693 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -107.693 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -107.693 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -107.693 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -107.693 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -107.693 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -107.693 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -107.693 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -105.691 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -105.691 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -105.691 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -105.691 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -105.691 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -105.691 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -105.691 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -105.691 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -105.691 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -105.691 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -105.691 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -105.691 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -105.691 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -103.696 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -103.695 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -103.695 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -103.695 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -103.695 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -103.695 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -103.695 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -103.695 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -103.695 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -103.695 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -103.695 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -103.695 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -103.695 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -101.693 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -101.693 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -101.693 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -101.693 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -101.693 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -101.693 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -101.693 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -101.693 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -101.693 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -101.693 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -101.693 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -101.693 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -101.693 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -99.691 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -99.691 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -99.691 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -99.691 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -99.691 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -99.691 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -99.691 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -99.691 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -99.691 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -99.691 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -99.691 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -99.691 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -99.691 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -97.689 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -97.689 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -97.689 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -97.689 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -97.689 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -97.689 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -97.689 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -97.689 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -97.689 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -97.689 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -97.689 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -97.689 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -97.689 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -95.688 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -95.687 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -95.687 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -95.687 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -95.687 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -95.687 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -95.687 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -95.687 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -95.687 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -95.687 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -95.687 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -95.687 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -95.687 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -93.686 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -93.686 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -93.686 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -93.686 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -93.686 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -93.686 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -93.686 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -93.686 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -93.686 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -93.686 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -93.686 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -93.686 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -93.686 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -91.684 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -91.684 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -91.684 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -91.684 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -91.684 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -91.684 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -91.684 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -91.684 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -91.684 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -91.684 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -91.684 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -91.684 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -91.684 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -89.682 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -89.682 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -89.682 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -89.682 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -89.682 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -89.682 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -89.682 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -89.682 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -89.681 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -89.681 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -89.681 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -89.681 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -89.681 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -87.684 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -87.684 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -87.684 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -87.684 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -87.684 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -87.684 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -87.684 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -87.684 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -87.684 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -87.684 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -87.684 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -87.684 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -87.684 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -85.682 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -85.682 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -85.682 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -85.682 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -85.682 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -85.682 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -85.682 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -85.682 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -85.682 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -85.682 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -85.682 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -85.682 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -85.682 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -83.686 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -83.685 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -83.685 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -83.685 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -83.685 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -83.685 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -83.685 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -83.685 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -83.685 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -83.685 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -83.685 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -83.685 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -83.685 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -81.683 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -81.683 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -81.683 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -81.683 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -81.683 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -81.683 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -81.683 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -81.683 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -81.683 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -81.683 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -81.683 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -81.683 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -81.683 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -79.681 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -79.681 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -79.681 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -79.681 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -79.681 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -79.681 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -79.681 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -79.681 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -79.681 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -79.681 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -79.681 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -79.681 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -79.681 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -77.678 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -77.678 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -77.678 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -77.678 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -77.678 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -77.678 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -77.678 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -77.677 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -77.677 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -77.677 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -77.677 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -77.677 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -77.677 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -75.676 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -75.676 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -75.676 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -75.676 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -75.676 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -75.676 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -75.676 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -75.676 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -75.676 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -75.676 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -75.676 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -75.676 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -75.676 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -73.674 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -73.674 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -73.674 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -73.674 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -73.674 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -73.674 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -73.674 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -73.674 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -73.674 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -73.674 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -73.674 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -73.674 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -73.674 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -71.674 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -71.673 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -71.673 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -71.673 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -71.673 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -71.673 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -71.673 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -71.673 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -71.673 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -71.673 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -71.673 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -71.673 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -71.673 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -69.671 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -69.671 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -69.671 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -69.671 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -69.671 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -69.671 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -69.671 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -69.671 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -69.671 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -69.671 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -69.671 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -69.671 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -69.671 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -67.675 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -67.674 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -67.674 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -67.674 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -67.674 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -67.674 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -67.674 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -67.674 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -67.674 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -67.674 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -67.674 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -67.674 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -67.674 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -65.672 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -65.672 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -65.672 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -65.672 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -65.672 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -65.672 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -65.672 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -65.672 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -65.672 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -65.672 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -65.672 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -65.672 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -65.672 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -63.670 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -63.670 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -63.670 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -63.670 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -63.670 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -63.670 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -63.670 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -63.670 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -63.670 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -63.670 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -63.670 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -63.670 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -63.670 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -61.672 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -61.671 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -61.671 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -61.671 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -61.671 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -61.671 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -61.671 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -61.671 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -61.671 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -61.671 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -61.671 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -61.671 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -61.671 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -59.669 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -59.669 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -59.669 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -59.669 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -59.669 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -59.669 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -59.669 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -59.669 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -59.669 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -59.669 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -59.669 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -59.669 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -59.669 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -57.667 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -57.667 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -57.667 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -57.667 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -57.667 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -57.667 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -57.667 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -57.667 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -57.667 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -57.667 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -57.667 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -57.667 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -57.667 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -55.665 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -55.665 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -55.665 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -55.665 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -55.665 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -55.665 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -55.665 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -55.665 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -55.665 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -55.665 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -55.665 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -55.665 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -55.665 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -53.663 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -53.663 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -53.663 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -53.663 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -53.663 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -53.663 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -53.663 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -53.663 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -53.663 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -53.663 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -53.663 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -53.663 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -53.663 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -51.657 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -51.657 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -51.657 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -51.657 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -51.657 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -51.657 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -51.657 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -51.657 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -51.657 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -51.657 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -51.657 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -51.657 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -51.657 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -49.656 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -49.655 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -49.655 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -49.655 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -49.655 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -49.655 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -49.655 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -49.655 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -49.655 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -49.655 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -49.655 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -49.655 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -49.655 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -47.653 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -47.653 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -47.653 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -47.653 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -47.653 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -47.653 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -47.653 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -47.653 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -47.653 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -47.653 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -47.653 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -47.653 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -47.653 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -45.647 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -45.647 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -45.647 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -45.647 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -45.647 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -45.647 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -45.647 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -45.647 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -45.647 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -45.647 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -45.647 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -45.647 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -45.647 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -43.646 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -43.645 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -43.645 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -43.645 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -43.645 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -43.645 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -43.645 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -43.645 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -43.645 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -43.645 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -43.645 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -43.645 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -43.645 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -41.643 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -41.643 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -41.643 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -41.643 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -41.643 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -41.643 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -41.643 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -41.643 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -41.643 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -41.643 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -41.643 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -41.643 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -41.643 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -39.644 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -39.644 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -39.644 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -39.644 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -39.644 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -39.644 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -39.644 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -39.644 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -39.644 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -39.644 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -39.644 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -39.644 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -39.644 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -37.642 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -37.642 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -37.642 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -37.642 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -37.642 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -37.642 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -37.642 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -37.642 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -37.642 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -37.642 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -37.642 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -37.642 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -37.642 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -35.638 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -35.638 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -35.638 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -35.638 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -35.638 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -35.638 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -35.638 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -35.638 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -35.638 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -35.638 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -35.638 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -35.638 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -35.638 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -33.636 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -33.636 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -33.636 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -33.636 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -33.636 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -33.636 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -33.636 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -33.636 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -33.636 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -33.636 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -33.636 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -33.636 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -33.636 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -31.634 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -31.634 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -31.634 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -31.634 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -31.634 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -31.634 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -31.634 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -31.634 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -31.634 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -31.634 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -31.634 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -31.634 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -31.634 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -29.633 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -29.632 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -29.632 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -29.632 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -29.632 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -29.632 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -29.632 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -29.632 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -29.632 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -29.632 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -29.632 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -29.632 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -29.632 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -27.630 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -27.630 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -27.630 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -27.630 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -27.630 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -27.630 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -27.630 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -27.630 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -27.630 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -27.630 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -27.630 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -27.630 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -27.630 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -25.628 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -25.628 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -25.628 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -25.628 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -25.628 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -25.628 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -25.628 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -25.628 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -25.628 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -25.628 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -25.628 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -25.628 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -25.628 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -23.631 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -23.631 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -23.631 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -23.631 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -23.631 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -23.631 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -23.631 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -23.631 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -23.631 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -23.631 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -23.631 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -23.631 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -23.631 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.629 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -21.629 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -21.629 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -21.629 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.629 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -21.629 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -21.629 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.628 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -21.628 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -21.628 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.628 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -21.628 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -21.628 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -19.628 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -19.628 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -19.628 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -19.628 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -19.628 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -19.628 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -19.628 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -19.628 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -19.628 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -19.628 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -19.628 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -19.628 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -19.628 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.626 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -17.626 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -17.626 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -17.626 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.626 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -17.626 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -17.626 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.626 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -17.626 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -17.626 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.626 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -17.626 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -17.626 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -15.624 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -15.624 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -15.624 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -15.624 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -15.624 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -15.624 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -15.624 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -15.623 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -15.623 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -15.623 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -15.623 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -15.623 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -15.623 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -13.617 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -13.617 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -13.617 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -13.617 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -13.617 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -13.617 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -13.617 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -13.616 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -13.616 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -13.616 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -13.616 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -13.616 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -13.616 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -11.615 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -11.615 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -11.615 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -11.615 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -11.615 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -11.615 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -11.615 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -11.614 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -11.614 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -11.614 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -11.614 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -11.614 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -11.614 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -9.613 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -9.612 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -9.612 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -9.612 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -9.612 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -9.612 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -9.612 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -9.612 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -9.612 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -9.612 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -9.612 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -9.612 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -9.612 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -7.614 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -7.614 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -7.614 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -7.614 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -7.614 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -7.614 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -7.614 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -7.614 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -7.614 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -7.614 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -7.614 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -7.614 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -7.614 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -5.612 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -5.612 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -5.612 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -5.612 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -5.612 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -5.612 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -5.612 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -5.612 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -5.612 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -5.612 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -5.612 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -5.612 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -5.612 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -3.611 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -3.611 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -3.611 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -3.611 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -3.611 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -3.611 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -3.611 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -3.611 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -3.611 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -3.611 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -3.611 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -3.611 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -3.611 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.609 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -1.609 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -1.609 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -1.609 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.609 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -1.609 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -1.609 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.609 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -1.609 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -1.609 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.609 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -1.609 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -1.609 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.540 | access-switch log | script,info networka secondary-power-loss end |
| -1.510 | switch1 log | script,info networka secondary-power-loss end |
| -1.482 | switch2 log | script,info networka secondary-power-loss end |
| 0.000 | test | secondary-reboot started in lab medium-mlag-rstp-access-root |
| 0.392 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.393 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.393 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 0.393 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.393 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 0.393 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 0.393 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.393 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.393 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 0.393 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.393 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 0.393 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 0.393 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.565 | state | lab state before the test, try 1: fail |
| 2.388 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.388 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.388 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 2.388 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 2.388 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 2.388 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 2.388 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 2.388 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.388 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 2.388 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 2.388 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 2.388 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 2.388 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 4.390 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.390 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.390 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.390 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 4.390 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 4.390 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 4.390 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 4.390 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.390 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.390 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 4.390 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 4.390 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 4.390 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.919 | state | lab state before the test, try 2: fail |
| 6.392 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.392 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.392 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 6.392 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 6.392 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 6.392 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 6.392 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 6.392 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.392 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 6.392 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 6.392 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 6.392 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 6.392 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 8.394 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.394 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.394 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 8.394 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 8.394 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 8.394 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 8.394 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 8.394 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.394 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 8.394 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 8.394 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 8.394 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 8.394 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 10.395 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.396 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.396 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 10.396 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 10.396 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 10.396 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 10.396 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 10.396 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.396 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 10.396 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 10.396 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 10.396 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 10.396 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 11.262 | state | lab state before the test, try 3: fail |
| 12.400 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.400 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.400 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 12.400 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 12.400 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 12.400 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 12.400 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 12.401 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.401 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 12.401 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 12.401 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 12.401 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 12.401 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 14.402 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.403 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.403 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 14.403 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 14.403 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 14.403 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.403 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 14.403 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.403 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 14.403 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 14.403 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 14.403 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.403 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.395 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.395 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.395 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 16.395 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.395 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 16.395 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 16.395 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.395 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.395 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 16.395 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.395 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 16.396 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 16.396 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.605 | state | lab state before the test, try 4: fail |
| 18.404 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.404 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.404 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 18.404 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 18.404 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 18.404 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 18.404 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 18.404 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.404 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 18.404 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 18.404 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 18.404 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 18.404 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 20.406 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.406 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.406 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 20.406 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 20.406 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 20.406 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 20.406 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 20.406 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.406 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 20.406 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 20.406 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 20.406 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 20.406 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.958 | state | lab state before the test, try 5: fail |
| 22.408 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.408 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.408 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 22.408 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 22.408 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 22.408 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 22.408 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 22.408 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.408 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 22.408 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 22.408 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 22.408 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 22.408 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 24.410 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.410 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.410 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 24.410 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 24.410 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 24.410 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 24.410 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 24.411 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.411 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 24.411 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 24.411 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 24.411 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 24.411 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 26.412 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.413 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.413 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 26.413 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 26.413 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 26.413 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 26.413 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 26.413 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.413 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 26.413 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 26.413 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 26.413 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 26.413 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 27.304 | state | lab state before the test, try 6: fail |
| 28.410 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.410 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.410 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 28.410 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 28.410 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 28.411 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 28.411 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 28.411 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.411 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 28.411 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 28.411 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 28.411 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 28.411 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.412 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.413 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.413 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 30.413 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.413 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 30.413 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 30.413 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.413 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.413 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 30.413 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.413 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 30.413 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 30.413 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.412 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.412 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.412 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 32.412 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.412 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.412 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 32.412 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 32.412 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.412 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 32.412 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 32.412 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.412 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 32.413 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.626 | state | lab state before the test, try 7: fail |
| 34.407 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.407 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.407 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 34.407 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 34.407 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 34.407 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 34.407 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 34.407 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.407 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 34.407 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 34.407 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 34.407 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 34.407 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.409 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.409 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.409 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 36.409 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.409 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 36.409 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 36.409 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.410 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.410 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 36.410 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.410 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 36.410 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 36.410 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 37.961 | state | lab state before the test, try 8: fail |
| 38.409 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.409 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.409 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 38.409 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.409 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 38.409 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 38.409 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.410 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.410 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 38.410 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.410 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 38.410 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 38.410 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.411 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.412 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.412 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 40.412 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.412 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 40.412 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 40.412 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.412 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.412 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 40.412 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.412 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 40.412 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 40.412 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.414 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.414 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.414 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 42.414 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.414 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 42.414 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 42.414 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.414 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.414 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 42.414 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.414 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 42.414 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 42.414 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 43.286 | state | lab state before the test, try 9: fail |
| 44.412 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.412 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.412 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 44.412 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 44.412 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 44.412 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 44.412 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 44.412 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.412 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 44.412 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 44.412 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 44.412 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 44.412 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.414 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.414 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.414 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 46.414 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.414 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 46.414 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 46.414 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.415 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.415 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 46.415 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.415 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 46.415 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 46.415 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.424 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.425 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.425 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.425 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.425 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 48.425 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 48.425 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.425 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.425 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.425 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.425 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 48.425 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 48.425 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.619 | state | lab state before the test, try 10: fail |
| 50.435 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.435 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.435 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 50.435 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 50.435 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 50.435 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 50.435 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 50.436 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.436 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 50.436 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 50.436 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 50.436 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 50.436 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.437 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.438 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.438 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 52.438 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.438 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 52.438 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 52.438 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.438 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.438 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 52.438 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.438 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 52.438 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 52.438 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 53.963 | state | lab state before the test, try 11: fail |
| 54.439 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 54.439 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 54.439 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 54.439 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.439 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 54.439 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 54.439 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.439 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 54.439 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 54.439 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.439 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 54.439 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 54.439 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.441 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 56.441 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 56.441 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 56.441 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.441 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 56.441 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 56.441 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.441 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 56.441 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 56.442 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.442 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 56.442 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 56.442 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.443 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 58.444 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 58.444 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 58.444 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.444 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 58.444 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 58.444 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.444 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 58.444 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 58.444 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.444 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 58.444 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 58.444 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 59.311 | state | lab state before the test, try 12: fail |
| 60.439 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 60.439 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 60.439 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 60.439 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 60.439 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 60.439 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 60.439 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 60.440 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 60.440 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 60.440 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 60.440 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 60.440 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 60.440 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.441 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 62.442 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 62.442 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 62.442 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.442 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 62.442 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 62.442 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.442 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 62.442 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 62.442 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.442 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 62.442 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 62.442 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.436 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 64.437 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 64.437 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 64.437 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.437 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 64.437 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 64.437 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.437 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 64.437 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 64.437 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.437 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 64.437 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 64.437 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.657 | state | lab state before the test, try 13: fail |
| 66.445 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 66.445 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 66.445 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 66.445 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 66.445 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 66.445 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 66.445 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 66.445 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 66.445 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 66.445 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 66.445 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 66.445 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 66.445 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.446 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 68.447 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 68.447 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 68.447 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.447 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 68.447 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 68.447 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.447 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 68.447 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 68.447 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.447 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 68.447 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 68.447 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 69.990 | state | lab state before the test, try 14: fail |
| 70.454 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 70.454 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 70.454 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 70.454 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.454 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 70.454 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 70.454 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.454 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 70.454 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 70.454 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.454 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 70.454 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 70.454 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.455 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 72.456 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 72.456 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 72.456 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.456 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 72.456 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 72.456 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.456 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 72.456 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 72.456 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.456 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 72.456 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 72.456 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.458 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 74.458 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 74.458 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 74.458 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.458 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 74.458 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 74.458 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.458 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 74.458 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 74.458 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.458 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 74.458 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 74.458 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 75.344 | state | lab state before the test, try 15: fail |
| 76.459 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 76.459 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 76.459 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 76.459 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 76.459 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 76.460 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 76.460 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 76.460 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 76.460 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 76.460 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 76.460 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 76.460 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 76.460 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.461 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 78.462 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 78.462 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 78.462 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.462 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 78.462 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 78.462 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.462 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 78.462 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 78.462 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.462 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 78.462 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 78.462 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.455 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 80.456 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 80.456 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 80.456 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.456 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 80.456 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 80.456 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.456 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 80.456 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 80.456 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.456 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 80.456 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 80.456 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.687 | state | lab state before the test, try 16: fail |
| 82.462 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 82.462 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 82.462 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 82.462 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 82.462 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 82.462 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 82.462 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 82.462 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 82.462 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 82.462 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 82.462 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 82.462 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 82.462 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 84.464 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 84.464 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 84.464 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 84.464 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 84.464 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 84.464 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 84.464 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 84.465 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 84.465 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 84.465 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 84.465 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 84.465 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 84.465 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.021 | state | lab state before the test, try 17: fail |
| 86.463 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 86.464 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 86.464 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 86.464 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.464 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 86.464 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 86.464 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.464 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 86.464 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 86.464 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.464 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 86.464 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 86.464 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 88.465 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 88.466 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 88.466 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 88.466 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 88.466 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 88.466 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 88.466 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 88.466 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 88.466 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 88.466 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 88.466 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 88.466 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 88.466 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 90.467 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 90.467 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 90.467 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 90.467 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 90.467 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 90.467 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 90.467 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 90.468 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 90.468 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 90.468 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 90.468 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 90.468 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 90.468 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 91.354 | state | lab state before the test, try 18: fail |
| 92.468 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 92.468 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 92.468 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 92.468 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 92.468 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 92.468 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 92.468 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 92.468 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 92.468 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 92.468 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 92.468 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 92.468 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 92.468 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 94.470 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 94.470 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 94.470 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 94.470 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 94.470 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 94.470 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 94.470 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 94.470 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 94.470 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 94.470 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 94.470 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 94.470 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 94.470 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.467 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 96.467 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 96.467 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 96.467 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.467 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 96.467 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 96.467 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.467 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 96.467 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 96.467 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.467 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 96.467 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 96.467 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.696 | state | lab state before the test, try 19: fail |
| 98.475 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 98.475 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 98.475 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 98.475 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 98.475 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 98.475 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 98.475 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 98.475 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 98.475 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 98.475 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 98.475 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 98.475 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 98.475 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 100.476 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 100.476 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 100.476 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 100.476 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 100.476 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 100.476 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 100.476 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 100.477 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 100.477 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 100.477 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 100.477 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 100.477 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 100.477 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.030 | state | lab state before the test, try 20: fail |
| 102.483 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 102.483 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 102.483 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 102.483 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.483 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 102.483 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 102.483 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.483 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 102.483 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 102.483 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.483 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 102.483 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 102.483 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 104.485 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 104.485 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 104.485 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 104.485 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 104.485 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 104.485 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 104.485 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 104.485 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 104.485 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 104.485 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 104.485 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 104.485 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 104.485 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 106.486 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 106.487 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 106.487 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 106.487 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 106.487 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 106.487 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 106.487 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 106.487 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 106.487 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 106.487 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 106.487 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 106.487 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 106.487 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 107.365 | state | lab state before the test, try 21: fail |
| 108.496 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 108.496 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 108.496 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 108.496 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 108.496 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 108.496 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 108.496 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 108.497 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 108.497 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 108.497 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 108.497 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 108.497 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 108.497 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 110.498 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 110.499 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 110.499 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 110.499 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 110.499 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 110.499 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 110.499 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 110.499 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 110.499 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 110.499 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 110.499 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 110.499 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 110.499 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.504 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 112.504 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 112.504 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 112.504 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.504 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 112.504 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 112.504 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.504 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 112.504 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 112.504 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.504 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 112.504 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 112.504 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.712 | state | lab state before the test, try 22: fail |
| 114.497 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 114.498 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 114.498 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 114.498 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 114.498 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 114.498 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 114.498 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 114.498 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 114.498 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 114.498 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 114.498 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 114.498 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 114.498 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 116.500 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 116.500 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 116.500 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 116.500 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 116.500 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 116.500 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 116.500 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 116.500 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 116.500 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 116.500 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 116.500 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 116.500 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 116.500 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.046 | state | lab state before the test, try 23: fail |
| 118.506 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 118.506 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 118.506 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 118.506 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.506 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 118.506 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 118.506 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.506 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 118.506 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 118.506 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.506 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 118.506 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 118.506 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 120.000 | state | start deadline of 120 s passed |
| 120.000 | stopped | captures and streams stopped |
| 120.001 | run error | The lab state checks did not pass within the 120 s start deadline |
| 120.040 | access-switch log | script,info networka secondary-reboot end |
| 120.065 | switch1 log | script,info networka secondary-reboot end |
| 120.103 | switch2 log | script,info networka secondary-reboot end |
| 120.109 | switch log | marker 'networka secondary-reboot end' written on access-switch, switch1, switch2 |
