# FAIL — secondary-power-loss

Withdraw all data links of switch2 in its checked MLAG secondary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between host1 and host2, plus one stream that crosses switch2 and one that crosses switch1 only, with their paths proven first.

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
| switch2 power lost | host1:eth1 → host2:bond0 | 5 s | unmeasured | unmeasured | error |
| switch2 power lost | host2:bond0 → host1:eth1 | 5 s | unmeasured | unmeasured | error |
| switch2 power lost | host1:via-switch1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| switch2 power lost | host1:via-switch2 → host2:bond0 | 5 s | unmeasured | unmeasured | error |
| switch2 power restored | host1:eth1 → host2:bond0 | 5 s | unmeasured | unmeasured | error |
| switch2 power restored | host2:bond0 → host1:eth1 | 5 s | unmeasured | unmeasured | error |
| switch2 power restored | host1:via-switch1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| switch2 power restored | host1:via-switch2 → host2:bond0 | 5 s | unmeasured | unmeasured | error |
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
| -500.031 | access-switch log | bridge,stp uplink:0  becomes Designated |
| -500.031 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| -500.031 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| -500.031 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -500.029 | access-switch log | bridge,stp ether4:0  becomes Designated |
| -500.029 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| -500.029 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_LEARN |
| -500.029 | access-switch log | bridge,stp ether4:0  learning |
| -500.029 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_FORWARD |
| -500.029 | access-switch log | bridge,stp ether4:0  forwarding |
| -499.959 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -499.959 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| -499.958 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| -499.958 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| -499.958 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| -499.958 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -499.958 | switch1 log | bridge,stp host2:0  becomes Designated |
| -499.958 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -499.958 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| -499.957 | switch1 log | bridge,stp host2:0  learning |
| -499.957 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| -499.957 | switch1 log | bridge,stp host2:0  forwarding |
| -499.482 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| -499.482 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| -499.460 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| -499.460 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| -499.459 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| -499.459 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| -499.459 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| -499.459 | switch2 log | bridge,stp host2:0  becomes Designated |
| -499.459 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -499.459 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| -499.459 | switch2 log | bridge,stp host2:0  learning |
| -499.459 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| -499.459 | switch2 log | bridge,stp host2:0  forwarding |
| -498.053 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -498.053 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -498.052 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -498.052 | switch1 log | bridge,stp access-switch:0  becomes Root |
| -498.052 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -498.052 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -498.052 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -498.052 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOT |
| -498.052 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| -498.052 | switch1 log | bridge,stp access-switch:0  learning |
| -498.052 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_RETIRED |
| -498.052 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -498.052 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| -498.052 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| -498.052 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -498.052 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| -498.051 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -498.051 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -498.051 | switch2 log | bridge,stp access-switch:0  becomes Root |
| -498.051 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -498.051 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -498.051 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -498.051 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOT |
| -498.051 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| -498.051 | switch2 log | bridge,stp access-switch:0  learning |
| -498.051 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_RETIRED |
| -498.051 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -498.051 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| -498.051 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| -498.051 | switch1 log | bridge,stp access-switch:0  forwarding |
| -498.051 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| -498.051 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -498.051 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| -498.051 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| -498.051 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -498.050 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| -498.049 | switch2 log | bridge,stp access-switch:0  forwarding |
| -498.049 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| -498.049 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -498.049 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| -498.049 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| -498.049 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| -497.990 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -497.989 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -497.989 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| -496.988 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| -496.498 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| -496.047 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -496.047 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -496.047 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -496.047 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -496.047 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -496.047 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -496.047 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -496.047 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -496.046 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -496.046 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -496.046 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -496.046 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -496.046 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -496.046 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -496.046 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -495.996 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| -495.996 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x38 { LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -495.996 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x38 { LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -495.996 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| -495.495 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| -494.043 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -494.043 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -494.043 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -494.043 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -494.043 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -494.043 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -494.043 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -494.043 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -494.043 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -494.043 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -494.043 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -494.043 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -494.042 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -494.042 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -494.042 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -492.042 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -492.042 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -492.041 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -492.041 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -492.041 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -492.041 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -492.041 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -492.041 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -492.041 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -492.041 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -492.041 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -492.041 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -492.041 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -492.041 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -492.040 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -490.040 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -490.039 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -490.039 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -490.039 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -490.039 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -490.039 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -490.039 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -490.039 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -490.039 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -490.039 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -490.038 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -490.038 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -490.038 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -490.038 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -490.038 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -488.037 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -488.037 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -488.037 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -488.037 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -488.037 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -488.037 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -488.037 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -488.037 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -488.036 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -488.036 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -488.036 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -488.036 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -488.036 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -488.036 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -488.036 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -486.034 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -486.034 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -486.034 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -486.034 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -486.034 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -486.033 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -486.033 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -486.033 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -486.033 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -486.033 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -486.033 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -486.033 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -486.033 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -486.033 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -486.033 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -484.032 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -484.032 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -484.032 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -484.032 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -484.032 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -484.032 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -484.031 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -484.031 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -484.031 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -484.031 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -484.031 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -484.031 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -484.031 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -484.031 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -484.031 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -482.030 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -482.029 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -482.029 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -482.029 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -482.029 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -482.029 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -482.029 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -482.029 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -482.029 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -482.029 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -482.029 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -482.029 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -482.029 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -482.029 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -482.029 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -480.024 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -480.023 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -480.023 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -480.023 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -480.023 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -480.023 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -480.023 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -480.023 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -480.023 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -480.023 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -480.023 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -480.023 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -480.023 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -480.023 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -480.023 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -478.022 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -478.021 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -478.021 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -478.021 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -478.021 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -478.021 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -478.021 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -478.021 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -478.021 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -478.021 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -478.021 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -478.021 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -478.021 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -478.021 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -478.021 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -476.021 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -476.020 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -476.020 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -476.020 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -476.020 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -476.020 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -476.020 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -476.020 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -476.020 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -476.020 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -476.020 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -476.020 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -476.020 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -476.020 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -476.020 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -474.018 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -474.018 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -474.018 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -474.018 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -474.018 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -474.018 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -474.018 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -474.018 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -474.018 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -474.018 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -474.018 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -474.018 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -474.018 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -474.018 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -474.018 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -472.016 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -472.016 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -472.016 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -472.016 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -472.016 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -472.016 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -472.016 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -472.016 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -472.016 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -472.016 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -472.016 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -472.016 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -472.016 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -472.016 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -472.016 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -470.019 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -470.019 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -470.019 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -470.019 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -470.019 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -470.019 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -470.019 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -470.019 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -470.019 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -470.019 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -470.019 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -470.019 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -470.019 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -470.019 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -470.019 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -468.017 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -468.017 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -468.017 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -468.017 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -468.017 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -468.017 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -468.017 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -468.017 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -468.017 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -468.017 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -468.017 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -468.016 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -468.016 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -468.016 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -468.016 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -466.015 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -466.014 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -466.014 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -466.014 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -466.014 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -466.014 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -466.014 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -466.014 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -466.014 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -466.014 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -466.014 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -466.014 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -466.014 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -466.014 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -466.014 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -464.017 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -464.017 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -464.017 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -464.017 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -464.017 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -464.017 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -464.017 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -464.017 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -464.017 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -464.017 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -464.017 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -464.017 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -464.017 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -464.017 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -464.017 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -462.015 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -462.015 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -462.015 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -462.015 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -462.015 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -462.015 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -462.015 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -462.015 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -462.014 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -462.014 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -462.014 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -462.014 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -462.014 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -462.014 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -462.014 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -460.022 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -460.021 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -460.021 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -460.021 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -460.021 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -460.021 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -460.021 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -460.021 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -460.021 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -460.021 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -460.021 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -460.021 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -460.021 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -460.021 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -460.021 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -458.020 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -458.019 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -458.019 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -458.019 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -458.019 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -458.019 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -458.019 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -458.019 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -458.019 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -458.019 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -458.019 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -458.019 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -458.019 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -458.019 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -458.019 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -456.017 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -456.017 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -456.017 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -456.017 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -456.017 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -456.017 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -456.017 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -456.017 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -456.017 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -456.017 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -456.017 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -456.017 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -456.017 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -456.017 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -456.017 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -454.017 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -454.017 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -454.017 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -454.017 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -454.017 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -454.017 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -454.016 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -454.016 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -454.016 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -454.016 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -454.016 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -454.016 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -454.016 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -454.016 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -454.016 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -452.015 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -452.014 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -452.014 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -452.014 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -452.014 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -452.014 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -452.014 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -452.014 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -452.014 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -452.014 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -452.014 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -452.014 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -452.014 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -452.014 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -452.014 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -450.013 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -450.013 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -450.013 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -450.013 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -450.013 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -450.013 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -450.013 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -450.013 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -450.013 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -450.013 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -450.012 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -450.012 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -450.012 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -450.012 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -450.012 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -448.006 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -448.006 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -448.006 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -448.006 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -448.005 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -448.005 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -448.005 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -448.005 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -448.005 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -448.005 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -448.005 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -448.005 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -448.005 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -448.005 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -448.005 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -446.004 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -446.003 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -446.003 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -446.003 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -446.003 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -446.003 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -446.003 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -446.003 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -446.003 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -446.003 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -446.003 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -446.003 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -446.003 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -446.003 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -446.003 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -444.002 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -444.001 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -444.001 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -444.001 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -444.001 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -444.001 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -444.001 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -444.001 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -444.001 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -444.001 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -444.001 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -444.001 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -444.001 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -444.001 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -444.001 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -442.000 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -441.999 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -441.999 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -441.999 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -441.999 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -441.999 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -441.999 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -441.999 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -441.999 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -441.999 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -441.999 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -441.999 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -441.999 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -441.999 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -441.999 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -439.997 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -439.997 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -439.997 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -439.997 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -439.997 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -439.997 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -439.997 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -439.997 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -439.997 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -439.997 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -439.997 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -439.997 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -439.997 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -439.996 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -439.996 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -437.994 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -437.994 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -437.994 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -437.994 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -437.994 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -437.994 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -437.994 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -437.994 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -437.994 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -437.994 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -437.994 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -437.994 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -437.994 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -437.994 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -437.994 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -435.992 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -435.992 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -435.992 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -435.992 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -435.992 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -435.992 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -435.992 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -435.992 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -435.992 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -435.992 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -435.992 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -435.992 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -435.992 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -435.991 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -435.991 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -433.990 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -433.990 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -433.990 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -433.990 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -433.990 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -433.990 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -433.990 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -433.990 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -433.990 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -433.990 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -433.990 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -433.990 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -433.990 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -433.990 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -433.989 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -431.984 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -431.984 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -431.984 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -431.984 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -431.984 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -431.984 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -431.984 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -431.984 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -431.984 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -431.984 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -431.984 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -431.984 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -431.984 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -431.984 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -431.984 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -429.983 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -429.983 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -429.983 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -429.983 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -429.983 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -429.983 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -429.983 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -429.983 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -429.983 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -429.983 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -429.983 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -429.983 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -429.983 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -429.983 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -429.983 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -427.974 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -427.974 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -427.974 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -427.974 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -427.974 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -427.974 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -427.974 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -427.974 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -427.974 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -427.974 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -427.974 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -427.974 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -427.974 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -427.974 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -427.974 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -425.973 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -425.973 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -425.973 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -425.973 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -425.973 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -425.973 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -425.973 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -425.973 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -425.973 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -425.973 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -425.973 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -425.972 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -425.972 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -425.972 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -425.972 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -423.971 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -423.971 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -423.971 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -423.971 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -423.971 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -423.971 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -423.970 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -423.970 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -423.970 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -423.970 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -423.970 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -423.970 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -423.970 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -423.970 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -423.970 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -421.969 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -421.969 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -421.969 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -421.969 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -421.969 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -421.969 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -421.969 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -421.969 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -421.968 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -421.968 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -421.968 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -421.968 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -421.968 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -421.968 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -421.968 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -419.967 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -419.966 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -419.966 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -419.966 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -419.966 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -419.966 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -419.966 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -419.966 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -419.966 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -419.966 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -419.966 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -419.966 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -419.966 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -419.966 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -419.966 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -417.965 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -417.964 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -417.964 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -417.964 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -417.964 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -417.964 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -417.964 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -417.964 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -417.964 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -417.964 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -417.964 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -417.964 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -417.964 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -417.964 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -417.964 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -415.971 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -415.971 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -415.971 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -415.971 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -415.971 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -415.971 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -415.971 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -415.971 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -415.971 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -415.971 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -415.971 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -415.971 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -415.971 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -415.970 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -415.970 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -413.969 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -413.969 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -413.969 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -413.969 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -413.969 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -413.969 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -413.969 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -413.969 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -413.968 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -413.968 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -413.968 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -413.968 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -413.968 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -413.968 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -413.968 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -411.971 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -411.971 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -411.971 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -411.971 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -411.971 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -411.971 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -411.971 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -411.971 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -411.971 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -411.971 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -411.971 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -411.971 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -411.971 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -411.971 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -411.971 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -409.969 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -409.969 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -409.969 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -409.969 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -409.969 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -409.969 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -409.969 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -409.969 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -409.969 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -409.969 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -409.969 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -409.969 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -409.969 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -409.969 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -409.969 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -407.967 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -407.967 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -407.967 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -407.967 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -407.967 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -407.967 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -407.966 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -407.966 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -407.966 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -407.966 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -407.966 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -407.966 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -407.966 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -407.966 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -407.966 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -405.967 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -405.967 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -405.967 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -405.967 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -405.967 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -405.967 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -405.967 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -405.967 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -405.967 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -405.967 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -405.967 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -405.967 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -405.967 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -405.967 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -405.967 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -403.965 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -403.965 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -403.965 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -403.965 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -403.965 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -403.965 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -403.965 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -403.965 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -403.964 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -403.964 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -403.964 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -403.964 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -403.964 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -403.964 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -403.964 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -401.963 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -401.963 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -401.963 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -401.963 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -401.963 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -401.963 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -401.963 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -401.963 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -401.963 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -401.963 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -401.963 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -401.963 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -401.963 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -401.963 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -401.963 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -399.958 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -399.958 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -399.958 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -399.958 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -399.958 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -399.958 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -399.958 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -399.958 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -399.957 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -399.957 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -399.957 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -399.957 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -399.957 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -399.957 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -399.957 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -397.956 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -397.956 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -397.956 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -397.956 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -397.956 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -397.955 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -397.955 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -397.955 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -397.955 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -397.955 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -397.955 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -397.955 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -397.955 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -397.955 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -397.955 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -395.955 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -395.954 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -395.954 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -395.954 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -395.954 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -395.954 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -395.954 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -395.954 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -395.954 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -395.954 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -395.954 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -395.954 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -395.954 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -395.954 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -395.954 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -393.953 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -393.953 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -393.953 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -393.953 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -393.953 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -393.953 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -393.953 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -393.953 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -393.953 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -393.953 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -393.953 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -393.953 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -393.953 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -393.953 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -393.953 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -391.951 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -391.951 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -391.951 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -391.951 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -391.951 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -391.951 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -391.951 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -391.951 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -391.951 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -391.951 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -391.951 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -391.951 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -391.951 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -391.951 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -391.951 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -389.951 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -389.950 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -389.950 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -389.950 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -389.950 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -389.950 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -389.950 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -389.950 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -389.950 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -389.950 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -389.950 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -389.950 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -389.950 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -389.950 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -389.950 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -387.949 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -387.948 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -387.948 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -387.948 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -387.948 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -387.948 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -387.948 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -387.948 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -387.948 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -387.948 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -387.948 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -387.948 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -387.948 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -387.948 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -387.948 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -385.947 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -385.946 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -385.946 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -385.946 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -385.946 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -385.946 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -385.946 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -385.946 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -385.946 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -385.946 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -385.946 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -385.946 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -385.946 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -385.946 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -385.946 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -383.946 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -383.946 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -383.946 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -383.946 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -383.946 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -383.946 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -383.946 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -383.946 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -383.945 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -383.945 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -383.945 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -383.945 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -383.945 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -383.945 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -383.945 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -381.944 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -381.943 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -381.943 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -381.943 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -381.943 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -381.943 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -381.943 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -381.943 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -381.943 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -381.943 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -381.943 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -381.943 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -381.943 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -381.943 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -381.943 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -379.938 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -379.937 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -379.937 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -379.937 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -379.937 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -379.937 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -379.937 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -379.937 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -379.937 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -379.937 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -379.937 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -379.937 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -379.937 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -379.937 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -379.937 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -377.936 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -377.935 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -377.935 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -377.935 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -377.935 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -377.935 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -377.935 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -377.935 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -377.935 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -377.935 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -377.935 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -377.935 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -377.935 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -377.935 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -377.935 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -375.934 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -375.933 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -375.933 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -375.933 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -375.933 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -375.933 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -375.933 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -375.933 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -375.933 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -375.933 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -375.933 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -375.933 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -375.933 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -375.933 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -375.933 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -373.931 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -373.931 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -373.931 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -373.931 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -373.931 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -373.931 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -373.931 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -373.931 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -373.931 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -373.931 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -373.931 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -373.931 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -373.931 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -373.931 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -373.931 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -371.929 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -371.928 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -371.928 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -371.928 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -371.928 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -371.928 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -371.928 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -371.928 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -371.928 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -371.928 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -371.928 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -371.928 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -371.928 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -371.928 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -371.928 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -369.927 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -369.926 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -369.926 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -369.926 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -369.926 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -369.926 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -369.926 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -369.926 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -369.926 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -369.926 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -369.926 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -369.926 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -369.926 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -369.926 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -369.926 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -367.932 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -367.932 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -367.932 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -367.932 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -367.932 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -367.932 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -367.932 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -367.932 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -367.931 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -367.931 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -367.931 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -367.931 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -367.931 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -367.931 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -367.931 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -367.483 | access-switch log | script,info networka access-uplink-member-loss end |
| -367.446 | switch1 log | script,info networka access-uplink-member-loss end |
| -367.416 | switch2 log | script,info networka access-uplink-member-loss end |
| -365.925 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -365.924 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -365.924 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -365.924 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -365.924 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -365.924 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -365.924 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -365.924 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -365.924 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -365.924 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -365.924 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -365.924 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -365.924 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -365.924 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -365.924 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -363.929 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -363.929 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -363.929 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -363.929 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -363.929 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -363.929 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -363.929 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -363.929 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -363.929 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -363.929 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -363.929 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -363.929 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -363.929 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -363.929 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -363.929 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -361.927 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -361.927 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -361.927 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -361.926 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -361.926 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -361.926 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -361.926 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -361.926 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -361.926 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -361.926 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -361.926 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -361.926 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -361.926 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -361.926 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -361.926 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -359.929 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -359.928 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -359.928 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -359.928 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -359.928 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -359.928 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -359.928 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -359.928 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -359.928 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -359.928 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -359.928 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -359.928 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -359.928 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -359.928 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -359.928 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -357.926 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -357.926 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -357.926 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -357.926 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -357.926 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -357.926 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -357.926 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -357.926 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -357.926 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -357.926 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -357.926 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -357.926 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -357.926 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -357.926 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -357.926 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -355.924 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -355.924 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -355.924 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -355.924 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -355.924 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -355.924 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -355.924 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -355.924 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -355.924 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -355.924 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -355.924 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -355.924 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -355.924 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -355.923 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -355.923 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -353.915 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -353.914 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -353.914 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -353.914 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -353.914 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -353.914 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -353.914 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -353.914 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -353.914 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -353.914 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -353.914 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -353.914 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -353.914 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -353.914 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -353.914 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -351.913 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -351.913 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -351.913 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -351.913 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -351.913 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -351.913 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -351.913 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -351.913 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -351.913 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -351.913 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -351.913 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -351.913 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -351.913 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -351.913 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -351.913 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -349.911 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -349.911 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -349.911 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -349.911 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -349.911 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -349.911 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -349.911 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -349.911 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -349.911 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -349.911 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -349.911 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -349.911 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -349.910 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -349.910 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -349.910 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -347.905 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -347.905 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -347.905 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -347.905 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -347.905 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -347.905 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -347.904 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -347.904 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -347.904 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -347.904 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -347.904 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -347.904 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -347.904 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -347.904 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -347.904 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -345.903 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -345.903 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -345.903 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -345.903 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -345.903 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -345.903 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -345.903 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -345.903 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -345.903 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -345.903 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -345.903 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -345.903 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -345.903 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -345.903 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -345.903 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -343.895 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -343.895 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -343.895 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -343.895 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -343.895 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -343.895 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -343.895 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -343.895 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -343.894 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -343.894 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -343.894 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -343.894 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -343.894 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -343.894 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -343.894 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -341.893 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -341.893 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -341.893 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -341.893 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -341.893 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -341.893 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -341.893 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -341.893 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -341.893 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -341.893 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -341.893 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -341.893 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -341.893 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -341.893 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -341.893 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -339.891 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -339.891 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -339.891 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -339.891 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -339.891 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -339.891 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -339.891 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -339.891 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -339.891 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -339.891 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -339.891 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -339.891 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -339.891 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -339.891 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -339.891 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -337.892 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -337.892 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -337.892 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -337.892 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -337.892 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -337.892 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -337.892 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -337.892 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -337.892 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -337.892 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -337.892 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -337.892 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -337.892 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -337.892 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -337.892 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -335.890 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -335.890 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -335.890 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -335.890 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -335.890 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -335.890 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -335.890 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -335.890 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -335.889 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -335.889 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -335.889 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -335.889 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -335.889 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -335.889 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -335.889 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -333.888 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -333.888 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -333.888 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -333.887 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -333.887 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -333.887 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -333.887 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -333.887 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -333.887 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -333.887 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -333.887 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -333.887 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -333.887 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -333.887 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -333.887 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -331.886 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -331.885 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -331.885 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -331.885 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -331.885 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -331.885 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -331.885 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -331.885 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -331.885 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -331.885 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -331.885 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -331.885 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -331.885 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -331.885 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -331.885 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -329.884 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -329.884 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -329.884 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -329.884 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -329.884 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -329.884 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -329.884 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -329.884 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -329.883 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -329.883 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -329.883 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -329.883 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -329.883 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -329.883 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -329.883 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -327.874 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -327.874 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -327.874 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -327.874 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -327.874 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -327.874 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -327.874 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -327.874 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -327.874 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -327.874 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -327.874 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -327.874 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -327.874 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -327.874 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -327.874 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -325.883 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -325.882 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -325.882 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -325.882 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -325.882 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -325.882 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -325.882 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -325.882 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -325.882 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -325.882 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -325.882 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -325.882 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -325.882 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -325.882 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -325.882 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -323.880 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -323.880 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -323.880 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -323.880 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -323.880 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -323.880 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -323.880 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -323.880 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -323.880 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -323.880 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -323.880 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -323.880 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -323.880 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -323.880 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -323.880 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -321.881 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -321.881 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -321.881 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -321.881 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -321.881 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -321.881 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -321.881 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -321.881 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -321.881 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -321.881 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -321.881 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -321.881 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -321.881 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -321.880 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -321.880 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -319.879 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -319.879 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -319.879 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -319.879 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -319.879 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -319.879 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -319.879 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -319.879 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -319.878 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -319.878 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -319.878 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -319.878 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -319.878 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -319.878 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -319.878 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -317.877 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -317.876 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -317.876 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -317.876 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -317.876 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -317.876 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -317.876 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -317.876 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -317.876 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -317.876 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -317.876 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -317.876 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -317.876 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -317.876 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -317.876 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -315.881 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -315.881 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -315.881 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -315.881 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -315.881 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -315.881 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -315.881 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -315.881 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -315.881 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -315.881 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -315.881 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -315.881 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -315.881 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -315.881 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -315.881 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -313.879 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -313.879 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -313.879 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -313.879 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -313.879 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -313.879 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -313.879 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -313.879 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -313.879 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -313.879 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -313.879 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -313.879 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -313.878 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -313.878 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -313.878 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -311.882 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -311.882 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -311.882 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -311.882 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -311.882 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -311.882 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -311.882 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -311.882 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -311.882 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -311.882 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -311.882 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -311.882 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -311.882 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -311.881 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -311.881 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -309.881 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -309.880 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -309.880 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -309.880 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -309.880 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -309.880 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -309.880 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -309.880 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -309.880 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -309.880 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -309.880 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -309.880 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -309.880 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -309.880 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -309.880 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -307.879 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -307.878 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -307.878 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -307.878 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -307.878 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -307.878 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -307.878 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -307.878 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -307.878 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -307.878 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -307.878 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -307.878 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -307.878 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -307.878 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -307.878 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -305.874 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -305.874 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -305.874 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -305.874 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -305.874 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -305.874 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -305.874 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -305.874 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -305.874 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -305.874 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -305.874 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -305.874 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -305.874 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -305.874 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -305.874 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -303.873 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -303.872 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -303.872 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -303.872 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -303.872 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -303.872 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -303.872 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -303.872 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -303.872 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -303.872 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -303.872 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -303.872 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -303.872 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -303.872 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -303.872 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -301.871 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -301.870 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -301.870 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -301.870 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -301.870 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -301.870 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -301.870 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -301.870 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -301.870 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -301.870 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -301.870 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -301.870 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -301.870 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -301.870 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -301.870 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -299.870 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -299.869 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -299.869 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -299.869 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -299.869 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -299.869 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -299.869 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -299.869 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -299.869 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -299.869 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -299.869 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -299.869 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -299.869 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -299.869 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -299.869 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -297.867 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -297.867 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -297.867 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -297.867 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -297.867 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -297.867 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -297.867 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -297.867 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -297.867 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -297.867 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -297.867 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -297.867 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -297.867 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -297.867 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -297.867 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -295.872 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -295.872 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -295.872 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -295.872 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -295.872 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -295.872 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -295.872 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -295.872 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -295.871 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -295.871 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -295.871 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -295.871 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -295.871 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -295.871 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -295.871 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -293.863 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -293.862 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -293.862 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -293.862 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -293.862 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -293.862 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -293.862 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -293.862 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -293.862 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -293.862 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -293.862 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -293.862 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -293.862 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -293.862 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -293.862 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -291.860 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -291.860 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -291.860 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -291.860 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -291.860 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -291.860 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -291.860 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -291.860 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -291.860 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -291.860 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -291.860 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -291.860 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -291.860 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -291.860 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -291.860 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -289.863 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -289.862 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -289.862 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -289.862 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -289.862 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -289.862 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -289.862 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -289.862 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -289.862 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -289.862 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -289.862 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -289.862 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -289.862 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -289.862 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -289.862 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -287.860 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -287.860 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -287.860 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -287.860 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -287.860 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -287.860 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -287.860 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -287.860 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -287.860 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -287.860 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -287.860 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -287.860 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -287.860 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -287.860 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -287.860 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -285.858 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -285.858 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -285.858 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -285.858 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -285.858 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -285.858 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -285.858 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -285.858 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -285.858 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -285.858 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -285.858 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -285.857 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -285.857 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -285.857 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -285.857 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -283.854 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -283.853 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -283.853 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -283.853 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -283.853 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -283.853 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -283.853 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -283.853 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -283.853 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -283.853 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -283.853 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -283.853 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -283.853 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -283.853 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -283.853 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -281.852 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -281.851 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -281.851 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -281.851 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -281.851 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -281.851 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -281.851 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -281.851 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -281.851 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -281.851 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -281.851 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -281.851 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -281.851 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -281.851 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -281.851 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -279.846 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -279.845 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -279.845 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -279.845 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -279.845 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -279.845 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -279.845 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -279.845 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -279.845 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -279.844 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -279.844 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -279.844 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -279.844 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -279.844 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -279.844 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -277.844 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -277.844 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -277.844 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -277.844 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -277.843 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -277.843 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -277.843 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -277.843 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -277.843 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -277.843 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -277.843 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -277.843 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -277.843 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -277.843 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -277.843 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -275.842 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -275.841 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -275.841 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -275.841 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -275.841 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -275.841 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -275.841 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -275.841 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -275.841 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -275.841 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -275.841 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -275.841 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -275.841 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -275.841 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -275.841 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -273.837 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -273.836 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -273.836 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -273.836 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -273.836 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -273.836 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -273.836 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -273.836 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -273.836 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -273.836 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -273.836 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -273.836 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -273.836 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -273.836 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -273.836 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -271.834 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -271.834 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -271.834 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -271.834 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -271.834 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -271.834 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -271.834 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -271.834 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -271.834 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -271.834 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -271.834 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -271.834 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -271.834 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -271.834 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -271.834 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -269.833 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -269.833 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -269.833 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -269.833 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -269.833 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -269.833 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -269.832 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -269.832 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -269.832 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -269.832 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -269.832 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -269.832 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -269.832 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -269.832 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -269.832 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -267.834 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -267.834 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -267.834 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -267.834 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -267.834 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -267.834 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -267.834 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -267.834 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -267.833 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -267.833 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -267.833 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -267.833 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -267.833 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -267.833 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -267.833 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -265.832 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -265.831 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -265.831 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -265.831 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -265.831 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -265.831 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -265.831 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -265.831 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -265.831 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -265.831 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -265.831 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -265.831 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -265.831 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -265.831 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -265.831 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -263.834 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -263.833 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -263.833 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -263.833 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -263.833 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -263.833 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -263.833 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -263.833 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -263.833 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -263.833 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -263.833 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -263.833 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -263.833 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -263.833 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -263.833 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -261.828 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -261.828 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -261.828 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -261.828 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -261.828 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -261.828 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -261.828 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -261.828 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -261.828 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -261.828 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -261.828 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -261.828 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -261.828 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -261.828 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -261.828 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -259.826 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -259.826 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -259.826 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -259.826 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -259.826 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -259.826 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -259.826 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -259.826 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -259.826 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -259.825 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -259.825 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -259.825 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -259.825 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -259.825 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -259.825 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -257.825 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -257.825 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -257.825 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -257.824 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -257.824 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -257.824 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -257.824 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -257.824 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -257.824 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -257.824 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -257.824 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -257.824 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -257.824 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -257.824 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -257.824 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -255.823 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -255.822 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -255.822 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -255.822 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -255.822 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -255.822 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -255.822 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -255.822 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -255.822 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -255.822 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -255.822 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -255.822 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -255.822 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -255.822 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -255.822 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -253.821 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -253.820 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -253.820 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -253.820 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -253.820 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -253.820 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -253.820 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -253.820 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -253.820 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -253.820 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -253.820 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -253.820 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -253.820 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -253.820 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -253.820 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -251.815 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -251.814 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -251.814 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -251.814 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -251.814 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -251.814 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -251.814 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -251.814 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -251.814 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -251.814 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -251.814 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -251.814 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -251.814 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -251.814 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -251.814 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -249.813 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -249.813 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -249.813 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -249.813 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -249.813 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -249.813 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -249.813 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -249.813 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -249.812 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -249.812 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -249.812 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -249.812 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -249.812 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -249.812 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -249.812 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -247.807 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -247.807 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -247.807 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -247.807 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -247.807 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -247.807 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -247.807 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -247.807 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -247.807 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -247.807 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -247.807 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -247.807 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -247.807 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -247.807 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -247.807 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -245.806 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -245.806 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -245.806 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -245.806 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -245.806 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -245.806 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -245.806 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -245.806 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -245.806 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -245.806 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -245.806 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -245.806 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -245.806 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -245.806 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -245.806 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -245.789 | access-switch log | script,info networka baseline end |
| -245.752 | switch1 log | script,info networka baseline end |
| -245.705 | switch2 log | script,info networka baseline end |
| -243.806 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -243.805 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -243.805 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -243.805 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -243.805 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -243.805 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -243.805 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -243.805 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -243.802 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -243.802 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -243.802 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -243.802 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -243.802 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -243.802 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -243.802 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -241.809 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -241.809 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -241.809 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -241.809 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -241.809 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -241.809 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -241.809 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -241.809 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -241.809 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -241.809 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -241.809 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -241.809 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -241.809 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -241.809 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -241.809 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -239.807 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -239.807 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -239.807 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -239.806 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -239.806 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -239.806 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -239.806 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -239.806 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -239.806 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -239.806 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -239.806 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -239.806 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -239.806 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -239.806 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -239.806 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -237.805 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -237.805 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -237.805 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -237.805 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -237.805 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -237.805 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -237.805 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -237.805 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -237.804 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -237.804 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -237.804 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -237.804 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -237.804 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -237.804 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -237.804 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -235.803 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -235.803 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -235.803 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -235.803 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -235.803 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -235.803 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -235.803 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -235.803 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -235.802 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -235.802 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -235.802 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -235.802 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -235.802 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -235.802 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -235.802 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -233.801 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -233.801 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -233.801 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -233.801 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -233.801 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -233.801 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -233.801 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -233.801 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -233.800 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -233.800 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -233.800 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -233.800 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -233.800 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -233.800 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -233.800 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -231.797 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -231.796 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -231.796 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -231.796 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -231.796 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -231.796 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -231.796 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -231.796 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -231.796 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -231.796 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -231.796 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -231.796 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -231.796 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -231.796 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -231.796 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -229.795 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -229.794 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -229.794 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -229.794 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -229.794 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -229.794 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -229.794 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -229.794 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -229.794 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -229.794 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -229.794 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -229.794 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -229.794 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -229.794 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -229.794 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -227.793 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -227.793 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -227.793 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -227.793 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -227.793 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -227.793 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -227.793 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -227.793 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -227.793 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -227.792 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -227.792 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -227.792 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -227.792 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -227.792 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -227.792 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -225.792 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -225.791 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -225.791 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -225.791 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -225.791 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -225.791 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -225.791 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -225.791 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -225.791 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -225.791 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -225.791 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -225.791 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -225.791 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -225.791 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -225.791 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -223.790 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -223.789 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -223.789 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -223.789 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -223.789 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -223.789 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -223.789 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -223.789 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -223.789 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -223.789 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -223.789 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -223.789 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -223.789 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -223.789 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -223.789 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -221.793 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -221.793 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -221.793 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -221.793 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -221.793 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -221.793 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -221.793 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -221.793 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -221.793 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -221.792 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -221.792 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -221.792 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -221.792 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -221.792 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -221.792 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -219.791 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -219.790 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -219.790 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -219.790 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -219.790 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -219.790 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -219.790 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -219.790 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -219.790 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -219.790 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -219.790 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -219.790 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -219.790 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -219.790 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -219.790 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -217.789 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -217.788 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -217.788 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -217.788 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -217.788 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -217.788 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -217.788 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -217.788 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -217.788 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -217.788 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -217.788 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -217.788 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -217.788 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -217.788 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -217.788 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -215.790 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -215.790 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -215.790 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -215.790 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -215.790 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -215.790 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -215.790 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -215.790 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -215.790 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -215.790 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -215.790 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -215.790 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -215.789 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -215.789 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -215.789 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -213.788 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -213.788 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -213.788 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -213.787 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -213.787 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -213.787 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -213.787 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -213.787 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -213.787 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -213.787 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -213.787 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -213.787 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -213.787 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -213.787 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -213.787 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -211.786 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -211.785 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -211.785 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -211.785 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -211.785 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -211.785 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -211.785 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -211.785 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -211.785 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -211.785 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -211.785 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -211.785 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -211.785 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -211.785 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -211.785 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -209.785 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -209.784 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -209.784 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -209.784 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -209.784 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -209.784 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -209.784 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -209.784 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -209.784 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -209.784 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -209.784 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -209.784 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -209.784 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -209.784 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -209.784 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -207.783 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -207.783 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -207.783 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -207.783 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -207.783 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -207.783 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -207.783 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -207.783 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -207.783 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -207.783 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -207.783 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -207.783 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -207.783 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -207.783 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -207.783 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -205.783 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -205.783 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -205.783 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -205.783 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -205.783 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -205.783 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -205.783 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -205.783 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -205.782 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -205.782 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -205.782 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -205.782 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -205.782 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -205.782 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -205.782 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -203.781 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -203.781 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -203.781 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -203.781 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -203.781 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -203.781 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -203.780 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -203.780 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -203.780 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -203.780 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -203.780 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -203.780 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -203.780 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -203.780 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -203.780 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -201.779 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -201.778 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -201.778 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -201.778 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -201.778 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -201.778 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -201.778 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -201.778 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -201.778 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -201.778 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -201.778 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -201.778 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -201.778 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -201.778 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -201.778 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -199.784 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -199.784 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -199.784 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -199.784 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -199.784 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -199.784 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -199.784 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -199.784 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -199.784 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -199.784 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -199.784 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -199.784 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -199.784 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -199.784 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -199.784 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -197.782 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -197.782 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -197.782 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -197.782 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -197.782 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -197.782 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -197.782 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -197.782 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -197.782 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -197.782 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -197.782 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -197.782 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -197.782 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -197.782 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -197.782 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -195.780 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -195.780 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -195.780 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -195.780 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -195.780 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -195.780 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -195.780 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -195.780 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -195.780 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -195.780 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -195.780 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -195.780 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -195.780 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -195.780 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -195.780 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -193.782 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -193.781 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -193.781 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -193.781 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -193.781 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -193.781 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -193.781 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -193.781 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -193.781 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -193.781 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -193.781 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -193.781 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -193.781 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -193.781 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -193.781 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -191.780 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -191.779 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -191.779 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -191.779 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -191.779 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -191.779 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -191.779 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -191.779 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -191.779 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -191.779 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -191.779 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -191.779 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -191.779 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -191.779 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -191.779 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -189.780 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -189.779 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -189.779 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -189.779 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -189.779 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -189.779 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -189.779 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -189.779 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -189.779 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -189.779 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -189.779 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -189.779 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -189.779 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -189.779 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -189.779 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -187.778 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -187.777 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -187.777 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -187.777 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -187.777 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -187.777 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -187.777 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -187.777 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -187.777 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -187.777 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -187.777 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -187.777 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -187.777 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -187.777 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -187.777 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -185.775 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -185.775 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -185.775 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -185.775 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -185.775 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -185.775 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -185.775 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -185.775 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -185.775 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -185.775 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -185.775 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -185.775 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -185.775 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -185.775 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -185.775 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -183.776 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -183.776 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -183.776 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -183.776 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -183.776 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -183.776 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -183.776 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -183.776 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -183.776 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -183.776 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -183.776 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -183.776 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -183.776 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -183.776 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -183.776 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -181.774 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -181.774 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -181.774 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -181.774 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -181.774 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -181.774 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -181.774 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -181.774 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -181.774 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -181.774 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -181.774 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -181.774 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -181.774 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -181.774 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -181.774 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -179.772 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -179.772 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -179.772 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -179.772 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -179.772 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -179.772 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -179.772 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -179.772 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -179.772 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -179.772 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -179.772 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -179.772 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -179.772 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -179.772 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -179.772 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -177.766 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -177.766 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -177.766 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -177.766 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -177.766 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -177.766 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -177.766 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -177.766 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -177.766 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -177.766 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -177.766 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -177.766 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -177.766 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -177.766 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -177.766 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -175.765 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -175.765 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -175.765 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -175.765 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -175.765 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -175.765 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -175.765 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -175.765 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -175.764 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -175.764 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -175.764 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -175.764 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -175.764 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -175.764 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -175.764 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -173.762 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -173.762 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -173.762 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -173.762 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -173.762 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -173.762 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -173.762 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -173.762 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -173.762 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -173.762 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -173.762 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -173.762 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -173.762 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -173.762 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -173.762 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -171.760 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -171.760 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -171.760 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -171.760 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -171.760 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -171.760 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -171.760 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -171.760 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -171.760 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -171.760 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -171.760 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -171.760 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -171.760 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -171.760 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -171.760 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -169.758 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -169.758 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -169.758 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -169.758 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -169.758 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -169.758 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -169.758 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -169.758 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -169.758 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -169.758 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -169.758 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -169.758 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -169.758 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -169.757 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -169.757 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -167.757 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -167.756 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -167.756 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -167.756 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -167.756 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -167.756 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -167.756 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -167.756 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -167.756 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -167.756 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -167.756 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -167.756 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -167.756 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -167.756 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -167.756 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -165.755 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -165.755 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -165.755 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -165.755 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -165.755 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -165.755 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -165.755 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -165.755 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -165.754 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -165.754 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -165.754 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -165.754 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -165.754 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -165.754 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -165.754 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -163.753 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -163.753 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -163.752 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -163.752 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -163.752 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -163.752 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -163.752 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -163.752 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -163.752 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -163.752 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -163.752 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -163.752 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -163.752 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -163.752 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -163.752 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -161.749 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -161.749 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -161.749 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -161.749 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -161.749 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -161.749 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -161.749 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -161.749 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -161.749 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -161.749 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -161.749 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -161.749 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -161.749 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -161.749 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -161.749 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -159.747 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -159.747 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -159.747 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -159.747 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -159.747 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -159.747 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -159.747 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -159.747 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -159.747 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -159.747 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -159.747 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -159.747 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -159.747 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -159.747 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -159.747 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -157.751 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -157.751 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -157.751 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -157.751 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -157.751 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -157.751 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -157.751 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -157.751 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -157.751 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -157.751 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -157.751 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -157.751 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -157.751 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -157.751 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -157.751 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -155.749 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -155.749 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -155.749 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -155.749 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -155.749 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -155.749 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -155.749 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -155.749 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -155.749 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -155.749 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -155.749 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -155.749 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -155.749 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -155.749 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -155.749 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -153.747 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -153.747 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -153.747 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -153.747 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -153.747 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -153.747 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -153.747 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -153.747 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -153.746 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -153.746 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -153.746 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -153.746 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -153.746 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -153.746 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -153.746 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -151.750 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -151.750 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -151.750 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -151.750 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -151.750 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -151.750 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -151.750 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -151.750 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -151.750 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -151.750 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -151.750 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -151.750 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -151.750 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -151.750 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -151.750 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -149.748 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -149.748 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -149.748 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -149.748 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -149.748 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -149.748 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -149.748 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -149.748 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -149.748 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -149.748 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -149.748 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -149.748 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -149.748 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -149.748 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -149.748 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -147.746 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -147.746 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -147.746 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -147.746 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -147.746 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -147.746 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -147.746 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -147.746 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -147.746 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -147.745 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -147.745 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -147.745 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -147.745 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -147.745 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -147.745 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -145.746 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -145.746 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -145.746 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -145.746 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -145.745 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -145.745 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -145.745 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -145.745 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -145.745 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -145.745 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -145.745 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -145.745 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -145.745 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -145.745 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -145.745 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -143.744 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -143.744 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -143.744 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -143.744 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -143.744 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -143.744 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -143.744 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -143.744 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -143.744 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -143.744 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -143.744 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -143.744 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -143.744 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -143.744 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -143.744 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -141.738 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -141.737 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -141.737 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -141.737 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -141.737 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -141.737 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -141.737 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -141.737 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -141.737 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -141.737 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -141.737 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -141.737 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -141.737 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -141.737 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -141.737 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -139.736 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -139.735 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -139.735 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -139.735 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -139.735 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -139.735 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -139.735 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -139.735 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -139.735 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -139.735 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -139.735 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -139.735 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -139.735 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -139.735 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -139.735 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -137.734 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -137.734 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -137.734 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -137.734 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -137.734 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -137.734 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -137.734 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -137.734 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -137.733 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -137.733 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -137.733 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -137.733 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -137.733 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -137.733 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -137.733 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -135.730 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -135.729 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -135.729 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -135.729 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -135.729 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -135.729 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -135.729 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -135.729 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -135.729 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -135.729 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -135.729 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -135.729 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -135.729 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -135.729 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -135.729 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -133.727 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -133.727 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -133.727 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -133.727 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -133.727 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -133.727 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -133.727 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -133.727 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -133.727 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -133.727 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -133.727 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -133.727 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -133.727 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -133.727 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -133.727 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -131.725 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -131.725 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -131.725 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -131.725 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -131.725 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -131.725 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -131.725 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -131.725 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -131.725 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -131.725 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -131.725 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -131.725 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -131.725 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -131.725 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -131.725 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -129.720 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -129.720 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -129.720 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -129.720 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -129.720 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -129.720 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -129.720 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -129.720 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -129.719 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -129.719 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -129.719 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -129.719 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -129.719 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -129.719 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -129.719 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -127.718 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -127.718 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -127.718 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -127.718 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -127.718 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -127.718 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -127.718 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -127.718 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -127.718 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -127.718 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -127.718 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -127.718 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -127.718 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -127.717 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -127.717 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -125.719 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -125.718 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -125.718 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -125.718 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -125.718 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -125.718 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -125.718 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -125.718 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -125.718 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -125.718 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -125.718 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -125.718 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -125.718 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -125.718 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -125.718 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -123.878 | access-switch log | script,info networka primary-power-loss end |
| -123.841 | switch1 log | script,info networka primary-power-loss end |
| -123.811 | switch2 log | script,info networka primary-power-loss end |
| -123.724 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -123.724 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -123.724 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -123.724 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -123.724 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -123.724 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -123.724 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -123.724 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -123.724 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -123.724 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -123.724 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -123.724 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -123.724 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -123.724 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -123.724 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -121.722 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -121.722 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -121.722 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -121.722 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -121.722 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -121.722 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -121.722 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -121.722 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -121.722 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -121.722 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -121.722 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -121.722 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -121.722 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -121.722 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -121.722 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -119.722 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -119.721 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -119.721 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -119.721 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -119.721 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -119.721 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -119.721 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -119.721 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -119.721 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -119.721 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -119.721 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -119.721 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -119.721 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -119.721 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -119.721 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -117.720 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -117.720 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -117.720 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -117.720 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -117.720 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -117.720 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -117.720 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -117.720 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -117.719 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -117.719 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -117.719 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -117.719 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -117.719 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -117.719 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -117.719 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -115.725 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -115.725 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -115.725 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -115.725 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -115.725 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -115.725 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -115.725 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -115.725 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -115.724 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -115.724 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -115.724 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -115.724 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -115.724 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -115.724 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -115.724 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -113.723 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -113.723 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -113.723 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -113.723 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -113.723 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -113.723 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -113.722 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -113.722 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -113.722 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -113.722 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -113.722 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -113.722 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -113.722 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -113.722 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -113.722 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -111.722 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -111.721 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -111.721 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -111.721 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -111.721 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -111.721 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -111.721 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -111.721 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -111.721 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -111.721 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -111.721 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -111.721 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -111.721 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -111.721 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -111.721 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -109.719 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -109.719 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -109.719 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -109.719 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -109.719 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -109.719 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -109.719 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -109.719 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -109.719 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -109.719 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -109.719 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -109.719 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -109.719 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -109.719 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -109.719 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -107.717 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -107.717 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -107.717 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -107.717 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -107.717 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -107.717 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -107.717 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -107.717 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -107.717 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -107.717 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -107.717 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -107.717 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -107.717 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -107.717 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -107.717 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -105.716 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -105.715 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -105.715 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -105.715 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -105.715 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -105.715 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -105.715 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -105.715 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -105.715 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -105.715 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -105.715 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -105.715 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -105.715 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -105.715 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -105.715 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -103.706 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -103.705 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -103.705 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -103.705 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -103.705 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -103.705 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -103.705 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -103.705 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -103.705 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -103.705 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -103.705 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -103.705 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -103.705 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -103.705 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -103.705 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -101.703 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -101.703 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -101.703 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -101.703 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -101.703 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -101.703 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -101.703 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -101.703 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -101.703 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -101.703 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -101.703 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -101.703 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -101.703 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -101.703 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -101.703 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -99.700 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -99.699 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -99.699 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -99.699 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -99.699 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -99.699 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -99.699 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -99.699 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -99.699 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -99.699 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -99.699 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -99.699 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -99.699 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -99.699 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -99.699 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -97.697 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -97.697 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -97.697 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -97.697 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -97.697 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -97.697 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -97.697 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -97.697 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -97.697 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -97.697 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -97.697 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -97.697 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -97.697 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -97.697 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -97.697 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -95.696 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -95.695 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -95.695 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -95.695 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -95.695 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -95.695 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -95.695 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -95.695 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -95.695 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -95.695 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -95.695 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -95.695 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -95.695 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -95.695 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -95.695 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -93.687 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -93.686 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -93.686 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -93.686 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -93.686 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -93.686 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -93.686 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -93.686 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -93.686 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -93.686 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -93.686 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -93.686 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -93.686 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -93.686 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -93.686 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -91.685 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -91.684 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -91.684 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -91.684 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -91.684 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -91.684 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -91.684 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -91.684 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -91.684 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -91.684 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -91.684 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -91.684 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -91.684 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -91.684 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -91.684 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -89.683 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -89.682 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -89.682 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -89.682 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -89.682 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -89.682 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -89.682 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -89.682 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -89.682 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -89.682 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -89.682 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -89.682 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -89.682 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -89.682 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -89.682 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -87.677 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -87.677 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -87.677 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -87.677 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -87.677 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -87.676 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -87.676 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -87.676 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -87.676 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -87.676 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -87.676 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -87.676 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -87.676 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -87.676 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -87.676 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -85.675 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -85.674 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -85.674 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -85.674 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -85.674 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -85.674 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -85.674 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -85.674 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -85.674 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -85.674 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -85.674 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -85.674 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -85.674 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -85.674 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -85.674 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -83.672 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -83.671 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -83.671 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -83.671 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -83.671 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -83.671 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -83.671 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -83.671 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -83.671 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -83.671 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -83.671 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -83.671 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -83.671 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -83.671 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -83.671 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -81.669 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -81.669 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -81.669 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -81.669 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -81.669 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -81.669 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -81.669 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -81.669 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -81.669 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -81.669 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -81.669 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -81.669 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -81.669 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -81.669 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -81.669 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -79.667 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -79.667 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -79.667 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -79.667 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -79.667 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -79.667 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -79.667 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -79.667 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -79.667 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -79.667 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -79.667 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -79.667 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -79.667 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -79.667 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -79.667 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -77.673 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -77.673 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -77.673 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -77.673 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -77.673 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -77.673 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -77.673 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -77.673 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -77.673 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -77.673 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -77.672 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -77.672 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -77.672 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -77.672 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -77.672 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -75.671 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -75.671 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -75.671 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -75.671 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -75.671 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -75.671 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -75.670 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -75.670 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -75.670 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -75.670 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -75.670 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -75.670 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -75.670 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -75.670 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -75.670 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -73.669 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -73.669 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -73.669 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -73.669 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -73.669 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -73.669 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -73.669 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -73.669 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -73.668 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -73.668 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -73.668 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -73.668 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -73.668 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -73.668 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -73.668 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -71.666 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -71.666 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -71.666 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -71.666 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -71.666 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -71.666 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -71.666 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -71.666 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -71.666 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -71.666 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -71.666 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -71.666 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -71.666 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -71.665 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -71.665 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -69.664 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -69.664 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -69.664 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -69.664 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -69.664 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -69.664 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -69.664 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -69.664 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -69.663 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -69.663 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -69.663 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -69.663 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -69.663 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -69.663 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -69.663 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -67.663 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -67.663 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -67.663 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -67.663 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -67.662 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -67.662 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -67.662 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -67.662 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -67.662 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -67.662 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -67.662 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -67.662 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -67.662 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -67.662 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -67.662 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -65.661 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -65.660 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -65.660 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -65.660 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -65.660 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -65.660 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -65.660 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -65.660 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -65.660 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -65.660 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -65.660 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -65.660 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -65.660 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -65.660 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -65.660 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -63.658 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -63.658 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -63.658 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -63.658 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -63.658 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -63.658 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -63.658 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -63.658 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -63.658 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -63.658 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -63.658 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -63.658 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -63.658 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -63.658 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -63.658 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -61.662 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -61.662 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -61.662 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -61.662 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -61.662 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -61.662 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -61.662 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -61.662 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -61.662 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -61.662 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -61.662 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -61.662 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -61.662 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -61.661 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -61.661 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -59.660 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -59.659 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -59.659 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -59.659 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -59.659 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -59.659 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -59.659 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -59.659 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -59.659 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -59.659 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -59.659 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -59.659 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -59.659 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -59.659 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -59.659 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -57.658 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -57.658 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -57.658 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -57.658 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -57.658 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -57.658 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -57.657 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -57.657 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -57.657 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -57.657 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -57.657 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -57.657 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -57.657 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -57.657 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -57.657 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -55.656 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -55.656 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -55.656 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -55.656 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -55.656 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -55.656 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -55.656 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -55.656 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -55.656 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -55.656 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -55.656 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -55.656 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -55.656 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -55.656 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -55.656 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -53.654 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -53.654 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -53.654 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -53.654 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -53.654 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -53.654 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -53.654 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -53.654 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -53.653 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -53.653 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -53.653 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -53.653 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -53.653 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -53.653 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -53.653 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -51.647 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -51.647 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -51.647 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -51.647 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -51.647 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -51.647 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -51.647 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -51.647 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -51.647 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -51.647 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -51.647 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -51.647 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -51.647 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -51.647 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -51.647 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -49.646 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -49.646 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -49.646 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -49.646 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -49.646 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -49.646 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -49.646 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -49.646 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -49.646 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -49.646 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -49.646 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -49.646 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -49.646 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -49.646 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -49.646 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -47.644 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -47.644 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -47.644 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -47.644 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -47.644 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -47.644 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -47.644 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -47.644 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -47.644 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -47.643 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -47.643 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -47.643 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -47.643 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -47.643 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -47.643 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -45.641 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -45.641 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -45.641 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -45.641 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -45.641 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -45.641 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -45.641 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -45.641 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -45.640 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -45.640 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -45.640 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -45.640 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -45.640 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -45.640 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -45.640 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -43.639 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -43.639 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -43.639 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -43.639 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -43.639 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -43.638 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -43.638 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -43.638 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -43.638 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -43.638 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -43.638 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -43.638 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -43.638 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -43.638 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -43.638 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -41.637 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -41.636 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -41.636 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -41.636 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -41.636 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -41.636 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -41.636 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -41.636 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -41.636 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -41.636 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -41.636 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -41.636 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -41.636 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -41.636 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -41.636 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -39.634 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -39.634 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -39.634 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -39.634 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -39.634 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -39.634 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -39.634 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -39.634 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -39.634 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -39.634 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -39.634 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -39.634 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -39.634 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -39.634 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -39.634 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -37.632 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -37.632 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -37.632 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -37.632 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -37.632 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -37.632 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -37.632 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -37.632 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -37.631 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -37.631 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -37.631 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -37.631 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -37.631 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -37.631 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -37.631 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -35.627 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -35.627 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -35.627 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -35.627 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -35.627 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -35.627 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -35.627 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -35.627 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -35.627 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -35.627 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -35.627 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -35.627 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -35.627 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -35.627 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -35.627 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -33.625 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -33.625 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -33.625 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -33.625 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -33.625 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -33.625 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -33.625 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -33.625 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -33.625 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -33.625 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -33.625 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -33.625 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -33.625 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -33.625 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -33.625 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -31.623 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -31.623 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -31.623 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -31.623 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -31.623 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -31.623 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -31.623 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -31.623 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -31.621 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -31.621 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -31.621 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -31.621 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -31.621 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -31.621 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -31.621 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -29.619 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -29.619 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -29.619 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -29.619 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -29.619 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -29.619 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -29.619 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -29.619 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -29.619 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -29.619 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -29.619 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -29.619 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -29.619 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -29.619 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -29.619 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -27.617 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -27.617 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -27.617 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -27.617 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -27.617 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -27.617 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -27.617 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -27.617 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -27.616 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -27.616 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -27.616 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -27.616 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -27.616 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -27.616 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -27.616 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -25.615 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -25.615 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -25.615 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -25.615 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -25.615 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -25.615 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -25.615 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -25.615 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -25.615 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -25.615 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -25.615 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -25.615 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -25.615 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -25.614 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -25.614 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -23.613 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -23.613 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -23.613 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -23.613 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -23.613 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -23.613 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -23.613 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -23.613 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -23.613 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -23.613 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -23.613 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -23.613 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -23.613 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -23.613 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -23.613 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.611 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -21.610 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -21.609 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -21.609 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.608 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -21.608 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -21.608 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -21.608 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.608 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.608 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -21.608 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.608 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -21.608 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -21.608 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.608 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -19.608 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -19.607 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -19.607 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -19.607 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -19.607 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -19.607 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -19.607 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -19.607 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -19.607 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -19.607 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -19.607 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -19.607 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -19.607 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -19.607 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -19.607 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.606 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -17.606 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -17.606 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -17.606 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.606 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -17.606 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -17.606 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.606 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.606 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -17.606 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -17.606 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.606 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -17.606 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -17.606 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.606 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -15.604 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -15.604 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -15.604 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -15.604 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -15.604 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -15.604 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -15.604 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -15.604 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -15.604 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -15.604 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -15.604 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -15.604 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -15.604 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -15.604 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -15.604 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -13.599 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -13.598 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -13.598 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -13.598 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -13.598 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -13.598 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -13.598 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -13.598 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -13.598 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -13.598 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -13.598 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -13.598 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -13.598 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -13.598 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -13.598 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -11.596 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -11.596 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -11.596 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -11.596 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -11.596 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -11.596 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -11.596 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -11.596 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -11.596 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -11.596 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -11.596 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -11.596 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -11.596 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -11.596 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -11.596 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -9.594 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -9.594 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -9.594 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -9.594 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -9.594 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -9.594 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -9.594 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -9.594 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -9.594 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -9.594 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -9.594 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -9.594 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -9.594 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -9.594 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -9.594 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -7.589 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -7.589 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -7.589 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -7.589 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -7.589 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -7.589 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -7.589 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -7.589 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -7.589 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -7.589 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -7.589 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -7.589 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -7.589 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -7.589 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -7.589 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -5.587 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -5.587 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -5.587 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -5.587 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -5.587 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -5.587 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -5.587 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -5.587 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -5.587 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -5.587 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -5.587 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -5.587 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -5.587 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -5.587 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -5.587 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -3.578 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -3.578 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -3.578 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -3.578 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -3.578 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -3.578 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -3.578 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -3.578 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -3.578 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -3.578 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -3.578 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -3.577 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -3.577 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -3.577 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -3.577 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.909 | access-switch log | script,info networka primary-reboot end |
| -1.883 | switch1 log | script,info networka primary-reboot end |
| -1.855 | switch2 log | script,info networka primary-reboot end |
| -1.574 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -1.573 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -1.573 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -1.573 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -1.573 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -1.573 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.573 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -1.573 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -1.573 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.573 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.573 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.573 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -1.573 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -1.573 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.573 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.000 | test | secondary-power-loss started in lab medium-mlag-rstp-access-root |
| 0.428 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.429 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.429 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 0.429 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.429 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.429 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 0.429 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 0.429 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.429 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.429 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 0.429 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.429 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 0.429 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 0.429 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.429 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.652 | state | lab state before the test, try 1: fail |
| 2.433 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.434 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.434 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 2.434 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 2.434 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 2.434 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 2.434 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 2.434 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 2.434 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.434 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 2.434 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 2.434 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 2.434 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 2.434 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 2.434 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 4.436 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.436 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.436 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.436 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 4.436 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 4.436 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 4.436 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 4.436 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 4.436 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.436 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.436 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 4.436 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 4.436 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 4.436 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 4.436 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 6.010 | state | lab state before the test, try 2: fail |
| 6.441 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.441 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.441 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 6.441 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 6.441 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 6.441 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 6.441 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 6.441 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 6.441 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.441 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 6.441 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 6.441 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 6.441 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 6.441 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 6.441 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 8.443 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.443 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.443 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 8.443 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 8.443 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 8.443 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 8.443 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 8.443 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 8.443 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.443 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 8.443 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 8.443 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 8.443 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 8.443 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 8.443 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 10.444 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.445 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.445 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 10.445 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 10.445 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 10.445 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 10.445 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 10.445 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 10.445 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.445 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 10.445 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 10.445 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 10.445 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 10.445 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 10.445 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 11.347 | state | lab state before the test, try 3: fail |
| 12.451 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.451 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.451 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 12.451 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 12.451 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 12.451 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 12.451 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 12.451 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 12.451 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.451 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 12.451 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 12.451 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 12.451 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 12.451 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 12.451 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 14.453 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.453 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.453 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 14.453 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 14.453 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 14.453 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.453 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 14.453 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 14.453 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.453 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 14.453 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 14.453 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 14.453 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.453 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 14.453 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.459 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.459 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.459 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 16.459 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.459 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 16.459 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 16.459 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.459 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.459 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.459 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 16.459 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.459 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 16.459 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 16.460 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.460 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.704 | state | lab state before the test, try 4: fail |
| 18.454 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.455 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.455 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 18.455 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 18.455 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 18.455 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 18.455 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 18.455 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 18.455 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.455 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 18.455 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 18.455 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 18.455 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 18.455 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 18.455 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 20.456 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.457 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.457 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 20.457 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 20.457 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 20.457 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 20.457 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 20.457 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 20.457 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.457 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 20.457 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 20.457 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 20.457 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 20.457 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 20.457 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 22.026 | state | lab state before the test, try 5: fail |
| 22.456 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.457 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.457 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 22.457 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 22.457 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 22.457 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 22.457 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 22.457 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 22.457 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.457 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 22.457 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 22.457 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 22.457 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 22.457 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 22.457 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 24.459 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.459 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.459 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 24.459 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 24.459 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 24.459 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 24.459 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 24.459 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 24.459 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.459 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 24.459 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 24.459 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 24.459 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 24.459 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 24.459 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 26.461 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.461 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.461 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 26.461 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 26.461 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 26.461 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 26.461 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 26.461 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 26.461 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.461 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 26.461 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 26.461 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 26.461 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 26.461 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 26.461 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 27.354 | state | lab state before the test, try 6: fail |
| 28.462 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.462 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.462 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 28.462 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 28.462 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 28.462 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 28.462 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 28.462 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 28.463 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.463 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 28.463 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 28.463 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 28.463 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 28.463 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 28.463 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.463 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.464 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.464 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 30.464 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.464 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 30.464 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 30.464 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.464 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.464 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.464 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 30.464 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.464 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 30.464 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 30.464 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.464 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.471 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.471 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.471 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 32.471 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.471 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 32.471 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 32.471 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.471 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.471 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.471 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 32.471 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.471 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 32.471 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 32.471 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.471 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.700 | state | lab state before the test, try 7: fail |
| 34.468 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.468 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.468 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 34.468 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 34.468 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 34.468 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 34.468 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 34.468 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 34.468 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.468 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 34.468 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 34.469 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 34.469 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 34.469 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 34.469 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.470 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.470 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.470 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 36.470 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.470 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 36.470 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 36.470 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.470 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.471 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.471 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 36.471 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.471 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 36.471 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 36.471 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.471 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.035 | state | lab state before the test, try 8: fail |
| 38.472 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.472 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.472 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 38.472 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.472 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 38.472 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 38.473 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.473 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.473 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.473 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 38.473 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.473 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 38.473 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 38.473 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.473 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.474 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.475 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.475 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 40.475 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.475 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 40.475 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 40.475 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.475 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.475 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.475 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 40.475 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.475 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 40.475 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 40.475 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.475 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.476 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.477 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.477 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 42.477 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.477 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 42.477 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 42.477 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.477 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.477 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.477 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 42.477 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.477 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 42.477 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 42.477 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.477 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 43.374 | state | lab state before the test, try 9: fail |
| 44.482 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.482 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.482 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 44.482 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 44.482 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 44.482 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 44.482 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 44.482 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 44.482 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.482 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 44.482 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 44.482 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 44.482 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 44.482 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 44.482 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.483 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.483 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.483 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 46.483 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.483 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 46.483 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 46.483 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.483 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.484 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.484 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 46.484 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.484 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 46.484 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 46.484 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.484 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.484 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.484 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.484 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.484 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.484 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 48.484 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 48.484 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.484 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.485 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.485 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.485 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.485 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 48.485 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 48.485 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.485 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.723 | state | lab state before the test, try 10: fail |
| 50.491 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.492 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.492 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 50.492 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 50.492 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 50.492 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 50.492 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 50.492 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 50.492 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.492 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 50.492 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 50.492 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 50.492 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 50.492 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 50.492 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.493 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.493 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.493 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 52.493 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.493 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 52.493 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 52.493 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.493 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.494 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.494 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 52.494 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.494 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 52.494 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 52.494 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.494 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.061 | state | lab state before the test, try 11: fail |
| 54.497 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 54.497 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 54.497 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 54.497 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.497 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 54.497 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 54.498 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.498 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.498 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 54.498 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 54.498 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.498 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 54.498 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 54.498 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.498 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.499 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 56.500 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 56.500 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 56.500 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.500 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 56.500 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 56.500 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.500 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.500 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 56.500 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 56.500 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.500 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 56.500 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 56.500 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.500 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.501 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 58.502 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 58.502 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 58.502 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.502 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 58.502 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 58.502 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.502 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.502 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 58.502 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 58.502 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.502 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 58.502 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 58.502 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.502 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 59.407 | state | lab state before the test, try 12: fail |
| 60.500 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 60.501 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 60.501 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 60.501 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 60.501 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 60.501 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 60.501 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 60.501 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 60.501 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 60.501 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 60.501 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 60.501 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 60.501 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 60.501 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 60.501 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.502 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 62.503 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 62.503 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 62.503 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.503 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 62.503 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 62.503 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.503 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.503 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 62.503 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 62.503 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.503 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 62.503 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 62.503 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.503 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.508 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 64.508 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 64.508 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 64.508 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.508 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 64.508 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 64.508 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.508 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.508 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 64.508 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 64.508 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.508 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 64.508 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 64.508 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.508 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.763 | state | lab state before the test, try 13: fail |
| 66.509 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 66.510 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 66.510 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 66.510 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 66.510 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 66.510 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 66.510 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 66.510 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 66.510 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 66.510 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 66.510 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 66.510 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 66.510 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 66.510 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 66.510 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.512 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 68.512 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 68.512 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 68.512 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.512 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 68.512 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 68.512 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.512 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.512 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 68.512 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 68.512 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.512 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 68.512 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 68.512 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.512 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.101 | state | lab state before the test, try 14: fail |
| 70.521 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 70.521 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 70.521 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 70.521 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.521 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 70.521 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 70.521 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.521 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.521 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 70.521 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 70.521 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.521 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 70.521 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 70.521 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.521 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.523 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 72.523 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 72.523 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 72.523 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.523 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 72.523 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 72.523 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.523 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.523 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 72.523 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 72.523 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.523 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 72.523 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 72.523 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.523 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.525 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 74.525 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 74.525 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 74.526 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.526 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 74.526 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 74.526 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 74.526 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 74.526 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.526 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.526 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 74.526 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 74.526 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.526 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.526 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 75.438 | state | lab state before the test, try 15: fail |
| 76.525 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 76.526 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 76.526 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 76.526 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 76.526 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 76.526 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 76.526 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 76.526 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 76.526 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 76.526 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 76.526 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 76.526 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 76.526 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 76.526 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 76.526 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.528 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 78.528 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 78.528 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 78.528 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.528 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 78.528 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 78.528 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.528 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.528 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 78.528 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 78.528 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.528 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 78.528 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 78.528 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.528 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.531 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 80.531 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 80.531 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 80.531 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.531 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 80.531 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 80.531 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.531 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.532 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 80.532 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 80.532 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.532 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 80.532 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 80.532 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.532 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.785 | state | lab state before the test, try 16: fail |
| 82.529 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 82.530 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 82.530 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 82.530 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 82.530 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 82.530 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 82.530 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 82.530 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 82.530 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 82.530 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 82.530 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 82.530 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 82.530 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 82.530 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 82.530 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 84.532 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 84.532 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 84.532 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 84.532 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 84.532 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 84.532 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 84.532 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 84.532 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 84.532 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 84.532 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 84.532 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 84.532 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 84.532 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 84.532 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 84.532 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.142 | state | lab state before the test, try 17: fail |
| 86.533 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 86.533 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 86.533 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 86.533 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.533 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 86.533 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 86.533 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.533 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.533 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 86.533 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 86.533 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.533 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 86.533 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 86.533 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.533 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 88.535 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 88.535 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 88.535 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 88.535 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 88.535 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 88.535 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 88.535 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 88.535 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 88.535 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 88.535 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 88.535 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 88.535 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 88.535 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 88.536 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 88.536 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 90.537 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 90.538 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 90.538 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 90.538 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 90.538 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 90.538 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 90.538 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 90.538 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 90.538 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 90.538 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 90.538 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 90.538 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 90.538 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 90.538 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 90.538 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 91.479 | state | lab state before the test, try 18: fail |
| 92.534 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 92.535 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 92.535 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 92.535 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 92.535 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 92.535 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 92.535 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 92.535 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 92.535 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 92.535 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 92.535 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 92.535 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 92.535 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 92.535 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 92.535 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 94.536 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 94.537 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 94.537 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 94.537 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 94.537 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 94.537 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 94.537 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 94.537 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 94.537 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 94.537 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 94.537 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 94.537 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 94.537 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 94.537 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 94.537 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.540 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 96.540 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 96.540 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 96.540 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.540 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 96.540 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 96.540 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.540 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.540 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 96.540 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 96.540 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.540 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 96.540 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 96.540 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.540 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.825 | state | lab state before the test, try 19: fail |
| 98.535 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 98.536 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 98.536 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 98.536 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 98.536 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 98.536 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 98.536 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 98.536 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 98.536 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 98.536 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 98.536 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 98.536 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 98.536 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 98.536 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 98.536 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 100.538 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 100.538 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 100.538 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 100.538 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 100.538 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 100.538 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 100.538 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 100.538 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 100.538 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 100.538 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 100.538 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 100.538 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 100.539 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 100.539 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 100.539 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.173 | state | lab state before the test, try 20: fail |
| 102.541 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 102.542 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 102.542 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 102.542 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.542 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 102.542 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 102.542 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.542 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.542 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 102.542 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 102.542 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.542 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 102.542 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 102.542 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.542 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 104.543 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 104.543 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 104.543 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 104.543 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 104.543 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 104.543 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 104.543 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 104.543 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 104.543 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 104.543 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 104.543 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 104.543 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 104.543 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 104.543 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 104.543 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 106.545 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 106.545 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 106.545 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 106.545 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 106.545 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 106.545 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 106.545 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 106.545 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 106.545 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 106.545 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 106.545 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 106.545 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 106.545 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 106.546 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 106.546 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 107.509 | state | lab state before the test, try 21: fail |
| 108.547 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 108.547 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 108.547 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 108.547 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 108.547 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 108.547 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 108.547 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 108.548 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 108.548 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 108.548 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 108.548 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 108.548 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 108.548 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 108.548 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 108.548 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 110.549 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 110.549 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 110.549 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 110.549 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 110.549 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 110.549 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 110.549 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 110.549 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 110.549 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 110.549 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 110.549 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 110.550 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 110.550 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 110.550 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 110.550 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.550 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 112.550 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 112.550 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 112.550 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.550 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 112.550 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 112.550 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.550 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.551 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 112.551 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 112.551 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.551 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 112.551 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 112.551 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.551 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.846 | state | lab state before the test, try 22: fail |
| 114.545 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 114.545 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 114.545 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 114.545 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 114.545 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 114.545 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 114.545 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 114.545 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 114.546 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 114.546 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 114.546 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 114.546 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 114.546 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 114.546 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 114.546 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 116.547 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 116.548 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 116.548 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 116.548 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 116.548 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 116.548 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 116.548 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 116.548 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 116.548 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 116.548 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 116.548 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 116.548 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 116.548 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 116.548 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 116.548 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.183 | state | lab state before the test, try 23: fail |
| 118.552 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 118.552 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 118.552 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 118.552 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.552 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 118.552 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 118.552 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.552 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.552 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 118.552 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 118.552 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.552 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 118.552 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 118.552 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.552 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 120.000 | state | start deadline of 120 s passed |
| 120.000 | stopped | captures and streams stopped |
| 120.001 | run error | The lab state checks did not pass within the 120 s start deadline |
| 120.041 | access-switch log | script,info networka secondary-power-loss end |
| 120.064 | switch1 log | script,info networka secondary-power-loss end |
| 120.087 | switch2 log | script,info networka secondary-power-loss end |
| 120.088 | switch log | marker 'networka secondary-power-loss end' written on access-switch, switch1, switch2 |
