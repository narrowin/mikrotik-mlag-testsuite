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
| -256.130 | access-switch log | bridge,stp uplink:0  becomes Designated |
| -256.130 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| -256.130 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| -256.130 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -256.129 | access-switch log | bridge,stp ether4:0  becomes Designated |
| -256.129 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| -256.129 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_LEARN |
| -256.128 | access-switch log | bridge,stp ether4:0  learning |
| -256.128 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_FORWARD |
| -256.128 | access-switch log | bridge,stp ether4:0  forwarding |
| -256.058 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -256.058 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| -256.058 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| -256.058 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| -256.058 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| -256.058 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -256.057 | switch1 log | bridge,stp host2:0  becomes Designated |
| -256.057 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -256.057 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| -256.057 | switch1 log | bridge,stp host2:0  learning |
| -256.057 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| -256.057 | switch1 log | bridge,stp host2:0  forwarding |
| -255.582 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| -255.582 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| -255.560 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| -255.560 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| -255.559 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| -255.559 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| -255.559 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| -255.559 | switch2 log | bridge,stp host2:0  becomes Designated |
| -255.559 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -255.559 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| -255.559 | switch2 log | bridge,stp host2:0  learning |
| -255.559 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| -255.558 | switch2 log | bridge,stp host2:0  forwarding |
| -254.153 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -254.152 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -254.152 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -254.152 | switch1 log | bridge,stp access-switch:0  becomes Root |
| -254.152 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -254.152 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -254.152 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -254.152 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOT |
| -254.152 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| -254.152 | switch1 log | bridge,stp access-switch:0  learning |
| -254.152 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_RETIRED |
| -254.152 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -254.152 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| -254.152 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| -254.151 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -254.151 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| -254.151 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -254.151 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -254.151 | switch2 log | bridge,stp access-switch:0  becomes Root |
| -254.151 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -254.151 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -254.151 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -254.151 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOT |
| -254.151 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| -254.151 | switch2 log | bridge,stp access-switch:0  learning |
| -254.151 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_RETIRED |
| -254.151 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -254.151 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| -254.151 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| -254.151 | switch1 log | bridge,stp access-switch:0  forwarding |
| -254.151 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| -254.151 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -254.151 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| -254.151 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| -254.151 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -254.150 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| -254.149 | switch2 log | bridge,stp access-switch:0  forwarding |
| -254.149 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| -254.149 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -254.149 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| -254.149 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| -254.149 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| -254.089 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -254.089 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -254.089 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| -253.088 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| -252.597 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| -252.147 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -252.146 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -252.146 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -252.146 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -252.146 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -252.146 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -252.146 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -252.146 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -252.146 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -252.146 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -252.146 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -252.146 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -252.146 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -252.146 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -252.146 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -252.095 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| -252.095 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x38 { LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -252.095 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x38 { LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -252.095 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| -251.595 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| -250.143 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -250.143 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -250.143 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -250.143 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -250.143 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -250.143 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -250.143 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -250.142 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -250.142 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -250.142 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -250.142 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -250.142 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -250.142 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -250.142 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -250.142 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -248.142 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -248.141 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -248.141 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -248.141 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -248.141 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -248.141 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -248.141 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -248.141 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -248.141 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -248.140 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -248.140 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -248.140 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -248.140 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -248.140 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -248.140 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -246.139 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -246.139 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -246.139 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -246.139 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -246.139 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -246.139 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -246.139 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -246.139 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -246.138 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -246.138 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -246.138 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -246.138 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -246.138 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -246.138 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -246.138 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -244.137 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -244.137 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -244.137 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -244.137 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -244.137 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -244.137 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -244.137 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -244.136 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -244.136 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -244.136 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -244.136 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -244.136 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -244.136 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -244.136 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -244.136 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -242.133 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -242.133 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -242.133 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -242.133 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -242.133 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -242.133 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -242.133 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -242.133 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -242.133 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -242.133 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -242.133 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -242.133 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -242.133 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -242.133 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -242.133 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -240.132 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -240.131 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -240.131 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -240.131 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -240.131 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -240.131 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -240.131 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -240.131 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -240.131 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -240.131 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -240.131 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -240.131 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -240.131 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -240.131 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -240.131 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -238.129 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -238.129 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -238.129 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -238.129 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -238.129 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -238.129 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -238.129 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -238.129 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -238.129 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -238.129 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -238.129 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -238.129 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -238.129 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -238.129 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -238.129 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -236.123 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -236.123 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -236.123 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -236.123 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -236.123 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -236.123 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -236.123 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -236.123 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -236.123 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -236.123 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -236.123 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -236.123 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -236.123 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -236.123 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -236.123 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -234.122 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -234.121 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -234.121 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -234.121 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -234.121 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -234.121 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -234.121 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -234.121 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -234.121 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -234.121 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -234.121 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -234.121 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -234.121 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -234.121 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -234.121 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -232.120 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -232.120 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -232.120 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -232.120 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -232.120 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -232.120 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -232.120 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -232.120 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -232.120 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -232.120 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -232.120 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -232.120 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -232.120 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -232.120 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -232.120 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -230.118 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -230.117 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -230.117 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -230.117 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -230.117 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -230.117 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -230.117 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -230.117 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -230.117 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -230.117 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -230.117 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -230.117 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -230.117 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -230.117 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -230.117 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -228.116 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -228.115 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -228.115 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -228.115 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -228.115 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -228.115 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -228.115 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -228.115 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -228.115 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -228.115 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -228.115 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -228.115 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -228.115 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -228.115 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -228.115 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -226.119 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -226.119 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -226.119 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -226.119 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -226.119 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -226.119 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -226.119 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -226.118 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -226.118 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -226.118 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -226.118 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -226.118 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -226.118 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -226.118 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -226.118 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -224.117 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -224.117 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -224.117 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -224.116 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -224.116 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -224.116 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -224.116 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -224.116 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -224.116 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -224.116 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -224.116 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -224.116 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -224.116 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -224.116 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -224.116 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -222.115 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -222.114 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -222.114 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -222.114 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -222.114 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -222.114 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -222.114 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -222.114 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -222.114 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -222.114 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -222.114 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -222.114 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -222.114 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -222.114 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -222.114 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -220.117 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -220.117 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -220.117 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -220.117 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -220.117 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -220.117 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -220.117 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -220.117 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -220.116 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -220.116 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -220.116 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -220.116 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -220.116 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -220.116 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -220.116 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -218.115 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -218.114 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -218.114 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -218.114 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -218.114 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -218.114 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -218.114 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -218.114 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -218.114 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -218.114 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -218.114 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -218.114 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -218.114 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -218.114 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -218.114 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -216.121 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -216.121 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -216.121 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -216.121 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -216.121 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -216.121 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -216.121 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -216.121 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -216.121 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -216.121 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -216.121 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -216.121 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -216.121 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -216.121 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -216.121 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -214.119 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -214.119 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -214.119 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -214.119 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -214.119 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -214.119 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -214.119 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -214.119 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -214.119 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -214.119 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -214.119 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -214.119 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -214.119 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -214.119 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -214.119 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -212.117 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -212.117 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -212.117 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -212.117 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -212.117 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -212.117 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -212.116 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -212.116 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -212.116 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -212.116 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -212.116 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -212.116 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -212.116 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -212.116 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -212.116 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -210.117 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -210.116 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -210.116 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -210.116 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -210.116 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -210.116 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -210.116 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -210.116 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -210.116 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -210.116 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -210.116 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -210.116 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -210.116 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -210.116 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -210.116 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -208.114 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -208.114 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -208.114 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -208.114 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -208.114 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -208.114 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -208.114 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -208.114 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -208.114 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -208.114 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -208.114 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -208.114 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -208.114 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -208.114 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -208.114 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -206.113 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -206.112 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -206.112 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -206.112 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -206.112 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -206.112 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -206.112 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -206.112 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -206.112 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -206.112 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -206.112 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -206.112 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -206.112 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -206.112 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -206.112 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -204.106 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -204.105 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -204.105 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -204.105 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -204.105 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -204.105 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -204.105 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -204.105 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -204.105 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -204.105 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -204.105 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -204.105 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -204.105 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -204.105 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -204.105 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -202.103 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -202.103 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -202.103 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -202.103 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -202.103 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -202.103 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -202.103 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -202.103 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -202.103 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -202.103 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -202.103 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -202.103 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -202.103 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -202.103 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -202.103 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -200.101 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -200.101 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -200.101 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -200.101 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -200.101 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -200.101 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -200.101 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -200.101 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -200.101 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -200.101 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -200.101 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -200.101 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -200.101 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -200.101 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -200.101 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -198.099 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -198.099 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -198.099 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -198.099 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -198.099 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -198.099 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -198.099 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -198.099 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -198.099 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -198.099 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -198.099 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -198.099 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -198.099 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -198.099 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -198.099 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -196.097 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -196.096 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -196.096 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -196.096 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -196.096 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -196.096 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -196.096 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -196.096 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -196.096 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -196.096 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -196.096 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -196.096 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -196.096 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -196.096 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -196.096 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -194.094 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -194.093 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -194.093 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -194.093 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -194.093 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -194.093 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -194.093 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -194.093 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -194.093 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -194.093 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -194.093 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -194.093 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -194.093 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -194.093 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -194.093 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -192.092 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -192.091 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -192.091 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -192.091 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -192.091 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -192.091 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -192.091 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -192.091 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -192.091 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -192.091 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -192.091 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -192.091 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -192.091 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -192.091 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -192.091 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -190.090 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -190.090 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -190.090 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -190.090 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -190.090 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -190.090 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -190.090 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -190.090 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -190.090 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -190.089 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -190.089 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -190.089 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -190.089 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -190.089 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -190.089 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -188.084 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -188.084 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -188.084 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -188.084 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -188.084 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -188.084 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -188.084 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -188.084 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -188.083 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -188.083 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -188.083 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -188.083 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -188.083 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -188.083 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -188.083 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -186.083 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -186.082 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -186.082 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -186.082 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -186.082 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -186.082 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -186.082 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -186.082 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -186.082 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -186.082 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -186.082 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -186.082 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -186.082 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -186.082 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -186.082 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -184.074 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -184.074 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -184.074 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -184.074 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -184.074 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -184.074 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -184.074 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -184.074 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -184.073 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -184.073 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -184.073 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -184.073 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -184.073 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -184.073 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -184.073 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -182.073 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -182.073 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -182.073 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -182.073 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -182.073 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -182.072 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -182.072 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -182.072 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -182.072 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -182.072 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -182.072 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -182.072 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -182.072 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -182.072 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -182.072 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -180.071 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -180.070 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -180.070 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -180.070 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -180.070 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -180.070 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -180.070 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -180.070 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -180.070 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -180.070 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -180.070 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -180.070 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -180.070 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -180.070 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -180.070 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -178.069 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -178.068 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -178.068 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -178.068 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -178.068 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -178.068 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -178.068 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -178.068 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -178.068 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -178.068 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -178.068 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -178.068 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -178.068 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -178.068 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -178.068 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -176.067 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -176.066 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -176.066 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -176.066 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -176.066 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -176.066 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -176.066 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -176.066 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -176.066 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -176.066 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -176.066 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -176.066 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -176.065 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -176.065 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -176.065 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -174.064 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -174.064 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -174.064 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -174.064 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -174.064 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -174.064 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -174.064 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -174.064 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -174.064 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -174.064 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -174.064 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -174.064 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -174.064 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -174.064 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -174.064 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -172.071 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -172.070 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -172.070 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -172.070 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -172.070 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -172.070 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -172.070 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -172.070 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -172.070 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -172.070 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -172.070 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -172.070 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -172.070 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -172.070 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -172.070 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -170.069 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -170.068 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -170.068 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -170.068 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -170.068 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -170.068 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -170.068 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -170.068 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -170.068 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -170.068 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -170.068 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -170.068 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -170.068 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -170.068 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -170.068 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -168.071 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -168.071 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -168.071 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -168.071 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -168.071 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -168.071 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -168.070 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -168.070 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -168.070 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -168.070 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -168.070 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -168.070 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -168.070 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -168.070 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -168.070 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -166.069 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -166.068 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -166.068 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -166.068 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -166.068 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -166.068 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -166.068 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -166.068 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -166.068 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -166.068 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -166.068 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -166.068 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -166.068 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -166.068 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -166.068 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -164.067 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -164.066 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -164.066 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -164.066 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -164.066 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -164.066 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -164.066 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -164.066 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -164.066 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -164.066 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -164.066 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -164.066 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -164.066 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -164.066 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -164.066 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -162.067 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -162.067 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -162.067 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -162.067 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -162.067 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -162.067 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -162.067 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -162.067 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -162.067 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -162.067 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -162.067 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -162.067 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -162.067 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -162.066 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -162.066 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -160.065 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -160.065 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -160.065 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -160.064 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -160.064 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -160.064 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -160.064 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -160.064 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -160.064 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -160.064 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -160.064 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -160.064 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -160.064 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -160.064 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -160.064 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -158.063 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -158.063 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -158.063 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -158.063 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -158.063 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -158.063 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -158.063 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -158.063 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -158.062 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -158.062 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -158.062 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -158.062 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -158.062 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -158.062 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -158.062 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -156.058 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -156.057 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -156.057 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -156.057 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -156.057 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -156.057 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -156.057 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -156.057 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -156.057 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -156.057 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -156.057 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -156.057 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -156.057 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -156.057 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -156.057 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -154.056 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -154.055 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -154.055 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -154.055 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -154.055 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -154.055 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -154.055 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -154.055 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -154.055 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -154.055 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -154.055 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -154.055 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -154.055 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -154.055 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -154.055 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -152.054 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -152.054 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -152.054 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -152.054 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -152.054 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -152.054 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -152.054 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -152.054 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -152.054 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -152.054 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -152.054 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -152.054 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -152.054 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -152.054 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -152.054 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -150.053 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -150.053 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -150.053 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -150.053 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -150.053 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -150.053 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -150.053 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -150.053 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -150.052 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -150.052 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -150.052 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -150.052 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -150.052 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -150.052 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -150.052 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -148.051 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -148.051 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -148.051 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -148.051 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -148.051 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -148.051 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -148.050 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -148.050 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -148.050 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -148.050 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -148.050 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -148.050 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -148.050 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -148.050 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -148.050 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -146.051 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -146.050 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -146.050 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -146.050 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -146.050 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -146.050 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -146.050 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -146.050 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -146.050 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -146.050 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -146.050 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -146.050 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -146.050 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -146.050 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -146.050 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -144.049 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -144.048 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -144.048 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -144.048 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -144.048 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -144.048 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -144.048 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -144.048 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -144.048 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -144.048 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -144.048 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -144.048 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -144.048 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -144.048 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -144.048 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -142.046 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -142.046 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -142.046 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -142.046 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -142.046 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -142.046 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -142.046 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -142.046 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -142.046 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -142.046 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -142.046 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -142.046 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -142.046 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -142.045 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -142.045 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -140.046 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -140.045 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -140.045 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -140.045 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -140.045 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -140.045 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -140.045 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -140.045 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -140.045 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -140.045 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -140.045 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -140.045 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -140.045 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -140.045 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -140.045 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -138.044 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -138.043 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -138.043 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -138.043 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -138.043 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -138.043 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -138.043 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -138.043 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -138.043 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -138.043 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -138.043 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -138.043 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -138.043 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -138.043 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -138.043 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -136.037 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -136.037 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -136.037 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -136.037 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -136.037 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -136.037 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -136.037 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -136.037 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -136.037 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -136.037 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -136.037 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -136.037 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -136.037 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -136.037 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -136.037 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -134.035 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -134.035 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -134.035 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -134.035 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -134.035 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -134.035 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -134.035 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -134.035 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -134.035 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -134.035 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -134.035 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -134.035 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -134.035 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -134.035 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -134.035 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -132.034 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -132.033 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -132.033 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -132.033 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -132.033 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -132.033 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -132.033 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -132.033 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -132.033 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -132.033 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -132.033 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -132.033 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -132.033 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -132.033 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -132.033 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -130.031 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -130.031 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -130.031 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -130.031 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -130.031 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -130.030 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -130.030 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -130.030 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -130.030 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -130.030 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -130.030 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -130.030 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -130.030 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -130.030 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -130.030 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -128.029 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -128.028 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -128.028 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -128.028 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -128.028 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -128.028 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -128.028 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -128.028 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -128.028 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -128.028 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -128.028 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -128.028 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -128.028 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -128.028 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -128.028 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -126.026 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -126.026 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -126.026 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -126.026 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -126.026 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -126.026 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -126.026 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -126.026 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -126.026 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -126.026 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -126.026 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -126.026 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -126.026 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -126.026 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -126.025 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -124.032 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -124.031 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -124.031 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -124.031 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -124.031 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -124.031 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -124.031 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -124.031 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -124.031 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -124.031 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -124.031 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -124.031 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -124.031 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -124.031 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -124.031 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -123.583 | access-switch log | script,info networka access-uplink-member-loss end |
| -123.546 | switch1 log | script,info networka access-uplink-member-loss end |
| -123.515 | switch2 log | script,info networka access-uplink-member-loss end |
| -122.025 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -122.024 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -122.024 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -122.024 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -122.024 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -122.024 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -122.024 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -122.024 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -122.024 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -122.024 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -122.024 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -122.024 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -122.024 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -122.024 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -122.024 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -120.029 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -120.029 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -120.029 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -120.029 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -120.029 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -120.029 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -120.029 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -120.029 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -120.029 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -120.029 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -120.029 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -120.029 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -120.029 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -120.028 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -120.028 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -118.027 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -118.026 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -118.026 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -118.026 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -118.026 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -118.026 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -118.026 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -118.026 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -118.026 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -118.026 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -118.026 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -118.026 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -118.026 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -118.026 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -118.026 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -116.028 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -116.028 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -116.028 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -116.028 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -116.028 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -116.028 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -116.028 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -116.028 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -116.028 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -116.028 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -116.028 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -116.028 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -116.028 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -116.028 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -116.028 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -114.026 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -114.026 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -114.026 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -114.026 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -114.026 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -114.026 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -114.026 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -114.026 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -114.026 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -114.026 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -114.026 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -114.026 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -114.026 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -114.026 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -114.026 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -112.024 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -112.023 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -112.023 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -112.023 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -112.023 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -112.023 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -112.023 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -112.023 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -112.023 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -112.023 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -112.023 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -112.023 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -112.023 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -112.023 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -112.023 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -110.014 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -110.014 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -110.014 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -110.014 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -110.014 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -110.014 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -110.014 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -110.014 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -110.014 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -110.014 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -110.014 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -110.014 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -110.014 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -110.014 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -110.014 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -108.013 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -108.013 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -108.013 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -108.013 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -108.013 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -108.013 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -108.013 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -108.013 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -108.013 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -108.013 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -108.013 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -108.013 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -108.013 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -108.012 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -108.012 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -106.011 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -106.011 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -106.011 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -106.011 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -106.011 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -106.011 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -106.011 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -106.011 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -106.010 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -106.010 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -106.010 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -106.010 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -106.010 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -106.010 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -106.010 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -104.005 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -104.004 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -104.004 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -104.004 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -104.004 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -104.004 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -104.004 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -104.004 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -104.004 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -104.004 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -104.004 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -104.004 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -104.004 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -104.004 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -104.004 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -102.003 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -102.003 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -102.003 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -102.003 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -102.003 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -102.003 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -102.003 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -102.003 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -102.003 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -102.003 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -102.003 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -102.003 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -102.003 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -102.003 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -102.003 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -99.995 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -99.994 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -99.994 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -99.994 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -99.994 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -99.994 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -99.994 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -99.994 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -99.994 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -99.994 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -99.994 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -99.994 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -99.994 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -99.994 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -99.994 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -97.993 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -97.993 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -97.993 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -97.993 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -97.993 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -97.993 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -97.993 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -97.993 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -97.993 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -97.993 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -97.993 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -97.993 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -97.993 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -97.993 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -97.993 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -95.991 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -95.991 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -95.991 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -95.991 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -95.991 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -95.991 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -95.991 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -95.991 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -95.990 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -95.990 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -95.990 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -95.990 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -95.990 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -95.990 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -95.990 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -93.992 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -93.992 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -93.992 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -93.992 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -93.992 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -93.992 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -93.992 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -93.992 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -93.991 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -93.991 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -93.991 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -93.991 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -93.991 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -93.991 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -93.991 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -91.990 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -91.989 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -91.989 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -91.989 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -91.989 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -91.989 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -91.989 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -91.989 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -91.989 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -91.989 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -91.989 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -91.989 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -91.989 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -91.989 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -91.989 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -89.988 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -89.987 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -89.987 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -89.987 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -89.987 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -89.987 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -89.987 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -89.987 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -89.987 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -89.987 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -89.987 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -89.987 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -89.987 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -89.987 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -89.987 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -87.985 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -87.985 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -87.985 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -87.985 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -87.985 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -87.985 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -87.985 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -87.985 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -87.985 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -87.985 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -87.985 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -87.985 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -87.985 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -87.985 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -87.985 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -85.984 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -85.983 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -85.983 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -85.983 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -85.983 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -85.983 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -85.983 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -85.983 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -85.983 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -85.983 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -85.983 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -85.983 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -85.983 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -85.983 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -85.983 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -83.974 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -83.974 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -83.974 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -83.974 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -83.974 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -83.974 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -83.974 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -83.974 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -83.974 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -83.974 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -83.974 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -83.974 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -83.974 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -83.974 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -83.974 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -81.982 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -81.982 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -81.982 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -81.982 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -81.982 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -81.982 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -81.982 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -81.982 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -81.982 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -81.982 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -81.982 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -81.982 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -81.982 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -81.982 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -81.982 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -79.980 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -79.980 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -79.980 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -79.980 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -79.980 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -79.980 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -79.980 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -79.980 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -79.979 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -79.979 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -79.979 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -79.979 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -79.979 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -79.979 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -79.979 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -77.981 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -77.980 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -77.980 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -77.980 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -77.980 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -77.980 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -77.980 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -77.980 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -77.980 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -77.980 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -77.980 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -77.980 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -77.980 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -77.980 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -77.980 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -75.979 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -75.978 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -75.978 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -75.978 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -75.978 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -75.978 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -75.978 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -75.978 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -75.978 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -75.978 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -75.978 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -75.978 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -75.978 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -75.978 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -75.978 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -73.976 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -73.976 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -73.976 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -73.976 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -73.976 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -73.976 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -73.976 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -73.976 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -73.976 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -73.976 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -73.976 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -73.976 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -73.976 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -73.976 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -73.976 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -71.981 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -71.981 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -71.981 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -71.981 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -71.981 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -71.981 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -71.981 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -71.981 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -71.980 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -71.980 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -71.980 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -71.980 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -71.980 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -71.980 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -71.980 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -69.979 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -69.979 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -69.979 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -69.979 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -69.979 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -69.978 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -69.978 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -69.978 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -69.978 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -69.978 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -69.978 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -69.978 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -69.978 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -69.978 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -69.978 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -67.982 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -67.982 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -67.982 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -67.982 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -67.982 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -67.982 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -67.982 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -67.982 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -67.981 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -67.981 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -67.981 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -67.981 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -67.981 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -67.981 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -67.981 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -65.981 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -65.980 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -65.980 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -65.980 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -65.980 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -65.980 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -65.980 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -65.980 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -65.980 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -65.980 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -65.980 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -65.980 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -65.980 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -65.980 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -65.980 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -63.978 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -63.978 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -63.978 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -63.978 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -63.978 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -63.978 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -63.978 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -63.978 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -63.978 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -63.978 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -63.978 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -63.978 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -63.978 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -63.978 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -63.978 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -61.974 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -61.974 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -61.974 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -61.974 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -61.974 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -61.974 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -61.974 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -61.974 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -61.973 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -61.973 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -61.973 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -61.973 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -61.973 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -61.973 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -61.973 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -59.972 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -59.972 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -59.972 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -59.972 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -59.972 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -59.972 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -59.972 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -59.972 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -59.972 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -59.972 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -59.972 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -59.972 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -59.972 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -59.972 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -59.972 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -57.970 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -57.970 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -57.970 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -57.970 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -57.970 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -57.970 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -57.970 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -57.970 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -57.970 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -57.970 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -57.970 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -57.970 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -57.970 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -57.970 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -57.970 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -55.969 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -55.969 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -55.969 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -55.969 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -55.969 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -55.969 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -55.969 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -55.969 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -55.969 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -55.969 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -55.969 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -55.969 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -55.969 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -55.969 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -55.969 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -53.967 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -53.967 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -53.967 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -53.967 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -53.967 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -53.967 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -53.967 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -53.967 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -53.967 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -53.967 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -53.967 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -53.967 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -53.967 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -53.967 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -53.967 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -51.972 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -51.971 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -51.971 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -51.971 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -51.971 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -51.971 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -51.971 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -51.971 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -51.971 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -51.971 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -51.971 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -51.971 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -51.971 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -51.971 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -51.971 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -49.962 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -49.962 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -49.962 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -49.962 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -49.962 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -49.962 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -49.962 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -49.962 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -49.962 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -49.962 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -49.962 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -49.962 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -49.962 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -49.962 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -49.962 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -47.960 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -47.960 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -47.960 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -47.960 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -47.960 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -47.960 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -47.960 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -47.960 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -47.960 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -47.960 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -47.960 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -47.960 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -47.960 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -47.960 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -47.960 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -45.962 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -45.962 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -45.962 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -45.962 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -45.962 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -45.962 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -45.962 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -45.962 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -45.962 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -45.962 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -45.962 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -45.962 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -45.962 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -45.962 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -45.962 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -43.960 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -43.960 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -43.960 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -43.960 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -43.960 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -43.960 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -43.960 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -43.960 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -43.959 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -43.959 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -43.959 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -43.959 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -43.959 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -43.959 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -43.959 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -41.958 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -41.958 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -41.958 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -41.958 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -41.958 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -41.957 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -41.957 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -41.957 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -41.957 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -41.957 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -41.957 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -41.957 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -41.957 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -41.957 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -41.957 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -39.954 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -39.953 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -39.953 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -39.953 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -39.953 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -39.953 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -39.953 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -39.953 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -39.953 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -39.953 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -39.953 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -39.953 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -39.953 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -39.953 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -39.953 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -37.951 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -37.951 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -37.951 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -37.951 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -37.951 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -37.951 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -37.951 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -37.951 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -37.951 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -37.951 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -37.951 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -37.951 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -37.951 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -37.951 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -37.951 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -35.945 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -35.945 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -35.945 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -35.945 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -35.945 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -35.945 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -35.945 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -35.945 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -35.944 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -35.944 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -35.944 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -35.944 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -35.944 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -35.944 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -35.944 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -33.944 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -33.943 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -33.943 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -33.943 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -33.943 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -33.943 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -33.943 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -33.943 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -33.943 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -33.943 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -33.943 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -33.943 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -33.943 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -33.943 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -33.943 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -31.941 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -31.941 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -31.941 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -31.941 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -31.941 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -31.941 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -31.941 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -31.941 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -31.941 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -31.941 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -31.941 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -31.941 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -31.941 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -31.941 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -31.941 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -29.936 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -29.936 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -29.936 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -29.936 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -29.936 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -29.936 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -29.936 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -29.936 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -29.936 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -29.936 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -29.936 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -29.936 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -29.936 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -29.936 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -29.936 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -27.934 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -27.934 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -27.934 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -27.934 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -27.934 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -27.934 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -27.934 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -27.934 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -27.933 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -27.933 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -27.933 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -27.933 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -27.933 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -27.933 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -27.933 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -25.933 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -25.932 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -25.932 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -25.932 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -25.932 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -25.932 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -25.932 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -25.932 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -25.932 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -25.932 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -25.932 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -25.932 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -25.932 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -25.932 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -25.932 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -23.934 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -23.933 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -23.933 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -23.933 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -23.933 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -23.933 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -23.933 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -23.933 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -23.933 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -23.933 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -23.933 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -23.933 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -23.933 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -23.933 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -23.933 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.931 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -21.931 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -21.931 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -21.931 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.931 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -21.931 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -21.931 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -21.931 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.931 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -21.931 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.931 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.931 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -21.931 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -21.931 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.931 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -19.933 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -19.933 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -19.933 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -19.933 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -19.933 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -19.933 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -19.933 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -19.933 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -19.933 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -19.933 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -19.933 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -19.933 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -19.933 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -19.933 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -19.933 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.928 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -17.928 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -17.928 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -17.928 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.928 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -17.928 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -17.928 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.928 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.927 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -17.927 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -17.927 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.927 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -17.927 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -17.927 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.927 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -15.926 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -15.925 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -15.925 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -15.925 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -15.925 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -15.925 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -15.925 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -15.925 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -15.925 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -15.925 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -15.925 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -15.925 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -15.925 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -15.925 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -15.925 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -13.925 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -13.924 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -13.924 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -13.924 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -13.924 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -13.924 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -13.924 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -13.924 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -13.924 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -13.924 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -13.924 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -13.924 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -13.924 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -13.924 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -13.924 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -11.923 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -11.922 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -11.922 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -11.922 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -11.922 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -11.922 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -11.922 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -11.922 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -11.922 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -11.922 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -11.922 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -11.922 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -11.922 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -11.922 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -11.922 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -9.920 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -9.920 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -9.920 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -9.920 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -9.920 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -9.920 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -9.920 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -9.920 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -9.920 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -9.920 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -9.920 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -9.920 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -9.920 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -9.920 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -9.920 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -7.914 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -7.914 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -7.914 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -7.914 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -7.914 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -7.914 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -7.914 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -7.914 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -7.914 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -7.914 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -7.914 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -7.914 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -7.914 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -7.914 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -7.914 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -5.913 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -5.912 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -5.912 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -5.912 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -5.912 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -5.912 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -5.912 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -5.912 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -5.912 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -5.912 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -5.912 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -5.912 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -5.912 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -5.912 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -5.912 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -3.907 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -3.907 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -3.907 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -3.907 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -3.907 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -3.907 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -3.907 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -3.907 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -3.906 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -3.906 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -3.906 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -3.906 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -3.906 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -3.906 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -3.906 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.906 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -1.906 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -1.906 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -1.906 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.906 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -1.906 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -1.906 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.906 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.905 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -1.905 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -1.905 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.905 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -1.905 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -1.905 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.905 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.889 | access-switch log | script,info networka baseline end |
| -1.851 | switch1 log | script,info networka baseline end |
| -1.805 | switch2 log | script,info networka baseline end |
| 0.000 | test | primary-power-loss started in lab medium-mlag-rstp-access-root |
| 0.095 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.096 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.096 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 0.096 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.096 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 0.096 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 0.096 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.096 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.099 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.099 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 0.099 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.099 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 0.099 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 0.099 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.099 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.641 | state | lab state before the test, try 1: fail |
| 2.091 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.091 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.091 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 2.091 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 2.091 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 2.091 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 2.091 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 2.091 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 2.092 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.092 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 2.092 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 2.092 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 2.092 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 2.092 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 2.092 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 4.093 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.094 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.094 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.094 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 4.094 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 4.094 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 4.094 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 4.094 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 4.094 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.094 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.094 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 4.094 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 4.094 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 4.094 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 4.094 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.977 | state | lab state before the test, try 2: fail |
| 6.095 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.096 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.096 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 6.096 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 6.096 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 6.096 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 6.096 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 6.096 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 6.096 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.096 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 6.096 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 6.096 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 6.096 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 6.096 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 6.096 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 8.097 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.098 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.098 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 8.098 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 8.098 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 8.098 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 8.098 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 8.098 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.098 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 8.098 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 8.098 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 8.098 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 8.098 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 8.098 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 8.098 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 10.099 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.100 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.100 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 10.100 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 10.100 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 10.100 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 10.100 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 10.100 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 10.100 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.100 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 10.100 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 10.100 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 10.100 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 10.100 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 10.100 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 11.305 | state | lab state before the test, try 3: fail |
| 12.104 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.104 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.104 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 12.104 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 12.104 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 12.104 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 12.104 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 12.104 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 12.104 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.104 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 12.104 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 12.104 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 12.104 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 12.104 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 12.104 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 14.106 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.106 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.106 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 14.106 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 14.106 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 14.106 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.106 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 14.106 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 14.106 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.106 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 14.106 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 14.106 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 14.106 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.106 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 14.106 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.107 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.108 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.108 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 16.108 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.108 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 16.108 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 16.108 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.108 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.108 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.108 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 16.108 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.108 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 16.108 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 16.108 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.108 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.644 | state | lab state before the test, try 4: fail |
| 18.109 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.109 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.109 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 18.109 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 18.109 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 18.109 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 18.109 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 18.109 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 18.109 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.109 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 18.109 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 18.109 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 18.109 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 18.109 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 18.109 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 20.111 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.111 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.111 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 20.111 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 20.111 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 20.111 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 20.111 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 20.111 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 20.111 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.111 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 20.111 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 20.111 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 20.111 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 20.111 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 20.111 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.986 | state | lab state before the test, try 5: fail |
| 22.107 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.108 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.108 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 22.108 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 22.108 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 22.108 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 22.108 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 22.108 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 22.108 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.108 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 22.108 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 22.108 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 22.108 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 22.108 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 22.108 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 24.109 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.110 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.110 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 24.110 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 24.110 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 24.110 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 24.110 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 24.110 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.110 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 24.110 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 24.110 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 24.110 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 24.110 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 24.110 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 24.110 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 26.112 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.112 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.112 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 26.112 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 26.112 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 26.112 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 26.112 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 26.112 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 26.112 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.112 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 26.112 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 26.112 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 26.112 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 26.112 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 26.112 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 27.313 | state | lab state before the test, try 6: fail |
| 28.110 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.111 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.111 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 28.111 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 28.111 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 28.111 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 28.111 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 28.111 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 28.111 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.111 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 28.111 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 28.111 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 28.111 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 28.111 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 28.111 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.112 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.113 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.113 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 30.113 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.113 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 30.113 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 30.113 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.113 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.113 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.113 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 30.113 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.113 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 30.113 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 30.113 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.113 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.115 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.115 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.115 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 32.115 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.115 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 32.115 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 32.115 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.115 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.115 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.115 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 32.115 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.115 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 32.115 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 32.115 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.115 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.649 | state | lab state before the test, try 7: fail |
| 34.115 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.116 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.116 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 34.116 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 34.116 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 34.116 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 34.116 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 34.116 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 34.116 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.116 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 34.116 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 34.116 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 34.116 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 34.116 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 34.116 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.117 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.117 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.117 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 36.117 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.117 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 36.117 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 36.117 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.117 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.118 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.118 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 36.118 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.118 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 36.118 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 36.118 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.118 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.007 | state | lab state before the test, try 8: fail |
| 38.117 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.118 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.118 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 38.118 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.118 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 38.118 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 38.118 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.118 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.118 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.118 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 38.118 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.118 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 38.118 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 38.118 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.118 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.119 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.120 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.120 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 40.120 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.120 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 40.120 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 40.120 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.120 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.120 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.120 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 40.120 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.120 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 40.120 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 40.120 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.120 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.122 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.122 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.122 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 42.122 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.122 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 42.122 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 42.122 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.122 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.122 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.122 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 42.122 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.122 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 42.123 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 42.123 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.123 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 43.355 | state | lab state before the test, try 9: fail |
| 44.116 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.116 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.116 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 44.116 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 44.116 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 44.116 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 44.116 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 44.116 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 44.117 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.117 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 44.117 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 44.117 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 44.117 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 44.117 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 44.117 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.118 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.118 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.118 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 46.118 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.118 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 46.118 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 46.118 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.118 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.118 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.118 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 46.118 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.118 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 46.118 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 46.118 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.118 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.120 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.121 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.121 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.121 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.121 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 48.121 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 48.121 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.121 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.121 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.121 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.121 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.121 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 48.121 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 48.121 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.121 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.703 | state | lab state before the test, try 10: fail |
| 50.118 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.119 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.119 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 50.119 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 50.119 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 50.119 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 50.119 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 50.119 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 50.119 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.119 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 50.119 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 50.119 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 50.119 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 50.119 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 50.119 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.121 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.121 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.121 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 52.121 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.121 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 52.121 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 52.121 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.121 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.121 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.121 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 52.122 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.122 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 52.122 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 52.122 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.122 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.050 | state | lab state before the test, try 11: fail |
| 54.121 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 54.121 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 54.121 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 54.121 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.121 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 54.121 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 54.121 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.121 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 54.121 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.121 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 54.121 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.121 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 54.121 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 54.121 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.121 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.123 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 56.123 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 56.123 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 56.123 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.123 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 56.123 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 56.123 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.123 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.123 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 56.123 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 56.123 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.123 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 56.123 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 56.123 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.123 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.125 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 58.125 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 58.125 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 58.125 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.125 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 58.125 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 58.125 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.125 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.126 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 58.126 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 58.126 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.126 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 58.126 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 58.126 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.126 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 59.398 | state | lab state before the test, try 12: fail |
| 60.124 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 60.124 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 60.124 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 60.124 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 60.124 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 60.124 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 60.124 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 60.124 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 60.125 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 60.125 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 60.125 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 60.125 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 60.125 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 60.125 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 60.125 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.126 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 62.126 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 62.126 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 62.126 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.126 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 62.126 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 62.126 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.126 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.126 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 62.126 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 62.126 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.126 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 62.127 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 62.127 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.127 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.128 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 64.128 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 64.128 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 64.128 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.128 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 64.128 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 64.128 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.128 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.129 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 64.129 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 64.129 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.129 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 64.129 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 64.129 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.129 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.736 | state | lab state before the test, try 13: fail |
| 66.134 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 66.134 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 66.134 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 66.134 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 66.134 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 66.134 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 66.134 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 66.134 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 66.135 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 66.135 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 66.135 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 66.135 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 66.135 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 66.135 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 66.135 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.135 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 68.136 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 68.136 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 68.136 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.136 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 68.136 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 68.136 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.136 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.136 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 68.136 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 68.136 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.136 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 68.136 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 68.136 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.136 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.092 | state | lab state before the test, try 14: fail |
| 70.138 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 70.138 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 70.138 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 70.138 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.138 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 70.138 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 70.138 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.138 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.138 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 70.138 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 70.138 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.138 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 70.138 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 70.139 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.139 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.140 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 72.140 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 72.140 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 72.140 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.140 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 72.141 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 72.141 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.141 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.141 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 72.141 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 72.141 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.141 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 72.141 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 72.141 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.141 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.142 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 74.143 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 74.143 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 74.143 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.143 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 74.143 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 74.143 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.143 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.143 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 74.143 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 74.143 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.143 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 74.143 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 74.143 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.143 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 75.438 | state | lab state before the test, try 15: fail |
| 76.144 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 76.144 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 76.144 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 76.144 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 76.144 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 76.144 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 76.144 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 76.144 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 76.144 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 76.144 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 76.144 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 76.144 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 76.144 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 76.144 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 76.144 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.145 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 78.146 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 78.146 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 78.146 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.146 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 78.146 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 78.146 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.146 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.146 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 78.146 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 78.146 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.146 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 78.146 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 78.146 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.146 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.147 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 80.148 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 80.148 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 80.148 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.148 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 80.148 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 80.148 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.148 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.148 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 80.148 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 80.148 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.148 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 80.148 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 80.148 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.148 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.785 | state | lab state before the test, try 16: fail |
| 82.151 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 82.151 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 82.151 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 82.151 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 82.151 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 82.151 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 82.151 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 82.151 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 82.151 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 82.151 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 82.151 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 82.151 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 82.151 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 82.152 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 82.152 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 84.153 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 84.153 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 84.153 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 84.153 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 84.153 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 84.153 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 84.154 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 84.154 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 84.154 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 84.154 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 84.154 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 84.154 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 84.154 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 84.154 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 84.154 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.132 | state | lab state before the test, try 17: fail |
| 86.149 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 86.149 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 86.149 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 86.149 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.149 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 86.149 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 86.149 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.149 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.149 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 86.149 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 86.149 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.149 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 86.149 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 86.149 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.149 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 88.151 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 88.152 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 88.152 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 88.152 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 88.152 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 88.152 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 88.152 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 88.152 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 88.152 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 88.152 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 88.152 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 88.152 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 88.152 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 88.152 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 88.152 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 90.153 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 90.154 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 90.154 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 90.154 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 90.154 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 90.154 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 90.154 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 90.154 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 90.154 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 90.154 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 90.154 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 90.154 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 90.154 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 90.154 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 90.154 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 91.480 | state | lab state before the test, try 18: fail |
| 92.150 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 92.150 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 92.150 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 92.150 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 92.150 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 92.150 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 92.150 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 92.150 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 92.150 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 92.150 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 92.150 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 92.150 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 92.150 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 92.150 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 92.150 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 94.152 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 94.152 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 94.152 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 94.152 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 94.152 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 94.152 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 94.152 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 94.152 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 94.153 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 94.153 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 94.153 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 94.153 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 94.153 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 94.153 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 94.153 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.154 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 96.154 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 96.154 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 96.154 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.154 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 96.154 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 96.155 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.155 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.155 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 96.155 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 96.155 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.155 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 96.155 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 96.155 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.155 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.820 | state | lab state before the test, try 19: fail |
| 98.154 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 98.155 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 98.155 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 98.155 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 98.155 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 98.155 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 98.155 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 98.155 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 98.155 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 98.155 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 98.155 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 98.155 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 98.155 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 98.155 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 98.155 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 100.156 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 100.156 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 100.156 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 100.156 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 100.156 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 100.156 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 100.156 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 100.156 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 100.157 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 100.157 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 100.157 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 100.157 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 100.157 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 100.157 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 100.157 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.158 | state | lab state before the test, try 20: fail |
| 102.163 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 102.163 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 102.163 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 102.163 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.163 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 102.163 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 102.163 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.163 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.163 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 102.163 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 102.163 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.163 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 102.163 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 102.163 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.163 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 104.164 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 104.165 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 104.165 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 104.165 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 104.165 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 104.165 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 104.165 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 104.165 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 104.165 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 104.165 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 104.165 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 104.165 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 104.165 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 104.165 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 104.165 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 106.166 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 106.166 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 106.167 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 106.167 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 106.167 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 106.167 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 106.167 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 106.167 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 106.167 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 106.167 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 106.167 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 106.167 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 106.167 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 106.167 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 106.167 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 107.487 | state | lab state before the test, try 21: fail |
| 108.171 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 108.171 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 108.171 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 108.171 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 108.171 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 108.171 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 108.171 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 108.171 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 108.171 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 108.171 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 108.171 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 108.171 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 108.171 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 108.171 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 108.171 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 110.173 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 110.173 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 110.173 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 110.173 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 110.173 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 110.173 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 110.173 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 110.173 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 110.173 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 110.173 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 110.173 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 110.173 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 110.173 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 110.173 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 110.173 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.175 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 112.175 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 112.175 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 112.175 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.175 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 112.175 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 112.175 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.175 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.175 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 112.176 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 112.176 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.176 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 112.176 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 112.176 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.176 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.825 | state | lab state before the test, try 22: fail |
| 114.180 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 114.180 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 114.181 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 114.181 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 114.181 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 114.181 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 114.181 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 114.181 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 114.181 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 114.181 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 114.181 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 114.181 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 114.181 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 114.181 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 114.181 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 116.182 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 116.182 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 116.182 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 116.182 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 116.182 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 116.182 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 116.183 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 116.183 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 116.183 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 116.183 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 116.183 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 116.183 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 116.183 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 116.183 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 116.183 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.173 | state | lab state before the test, try 23: fail |
| 118.182 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 118.182 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 118.182 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 118.182 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.182 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 118.182 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 118.182 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.182 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.182 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 118.182 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 118.182 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.182 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 118.182 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 118.182 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.182 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 120.000 | state | start deadline of 120 s passed |
| 120.001 | stopped | captures and streams stopped |
| 120.001 | run error | The lab state checks did not pass within the 120 s start deadline |
| 120.022 | access-switch log | script,info networka primary-power-loss end |
| 120.059 | switch1 log | script,info networka primary-power-loss end |
| 120.090 | switch2 log | script,info networka primary-power-loss end |
| 120.091 | switch log | marker 'networka primary-power-loss end' written on access-switch, switch1, switch2 |
