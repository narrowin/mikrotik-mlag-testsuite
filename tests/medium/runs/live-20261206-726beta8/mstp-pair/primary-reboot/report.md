# FAIL — primary-reboot

Reboot switch1 in its checked MLAG primary role and measure both directions between host1 and host2.

- Step Reboot switch1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:eth1 → host2:bond0 | 5 s | 164 at one ping every 100 ms | 12.9081 to 13.1116 s | fail |
| Reboot switch1 | host2:bond0 → host1:eth1 | 5 s | 163 at one ping every 100 ms | 12.8947 to 13.0984 s | fail |
| Reboot recovery | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch1

Reboot switch1 · pass

- Uptime before dispatch was 64 s. The switch reported 17 s at +24.9028 s.
- Full lab state was pass at +27.0597 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.243 | test | primary-reboot started in lab medium-b8-mstp-pair |
| -2.253 | state | lab state before the test, try 1: pass |
| -2.221 | access-switch log | script,info networka primary-reboot start |
| -2.182 | switch1 log | script,info networka primary-reboot start |
| -2.133 | switch2 log | script,info networka primary-reboot start |
| -2.130 | switch log | marker 'networka primary-reboot start' written on access-switch, switch1, switch2 |
| -1.573 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| -1.571 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| -1.571 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| -0.114 | state | check before the steps: pass |
| -0.114 | state | All switches run 7.26beta8 and use lacp-strict=yes with min-links=1 on the RouterOS LACP bonds. pass |
| -0.114 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.114 | state | All three switches run MSTP. pass |
| -0.114 | state | The MLAG pair is the MSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.114 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.114 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.114 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.062 | capture | started at host1:eth1 |
| -0.061 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.424 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 0.425 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 0.425 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 2.431 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 2.433 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 2.433 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 3.957 | quiet window | clean |
| 3.958 | step | Baseline |
| 4.443 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 4.448 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 4.448 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 6.450 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 6.454 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 6.454 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 7.959 | step | Reboot switch1 |
| 8.474 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 8.477 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 8.477 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.499 | reboot | dispatching the reboot to switch1 |
| 8.564 | reboot | switch1 command returned: accepted |
| 8.945 | host1-to-host2 | 28 pings lost at one ping every 100 ms, traffic stopped for 2.809 to 3.021 s, reply absent at source |
| 8.963 | host2-to-host1 | 28 pings lost at one ping every 100 ms, traffic stopped for 2.819 to 3.027 s, request absent at destination |
| 14.289 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 14.290 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 14.290 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 20 |
| 14.292 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 20 |
| 14.293 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 14.293 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_DISCARD |
| 14.294 | switch2 log | bridge,stp access-switch:0  discarding |
| 14.295 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 14.324 | host1-to-host2 | 125 pings lost at one ping every 100 ms, traffic stopped for 12.908 to 13.112 s, request absent at destination |
| 14.344 | host2-to-host1 | 125 pings lost at one ping every 100 ms, traffic stopped for 12.895 to 13.098 s, request absent at destination |
| 15.364 | switch2 log | bridge,stp access-switch:0  learning |
| 16.294 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 20 |
| 16.301 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 20 |
| 16.301 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 16.301 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_DISCARD |
| 16.301 | switch2 log | bridge,stp access-switch:0  discarding |
| 17.362 | switch2 log | bridge,stp access-switch:0  learning |
| 18.301 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 20 |
| 18.301 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 20 |
| 18.301 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 18.301 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_DISCARD |
| 18.303 | switch2 log | bridge,stp access-switch:0  discarding |
| 19.367 | switch2 log | bridge,stp access-switch:0  learning |
| 20.307 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 20 |
| 20.307 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 20 |
| 20.307 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 20.307 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_DISCARD |
| 20.307 | switch2 log | bridge,stp access-switch:0  discarding |
| 21.386 | switch2 log | bridge,stp access-switch:0  learning |
| 22.313 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 20 |
| 22.314 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 20 |
| 22.314 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 22.314 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_DISCARD |
| 22.314 | switch2 log | bridge,stp access-switch:0  discarding |
| 22.507 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 23.373 | switch2 log | bridge,stp access-switch:0  learning |
| 24.318 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 20 |
| 24.321 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 20 |
| 24.321 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 24.321 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_DISCARD |
| 24.321 | switch2 log | bridge,stp access-switch:0  discarding |
| 25.384 | switch2 log | bridge,stp access-switch:0  learning |
| 26.322 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 20 |
| 26.323 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 20 |
| 26.324 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 26.324 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_DISCARD |
| 26.325 | switch2 log | bridge,stp access-switch:0  discarding |
| 26.484 | switch2 log | bridge,warning "bridge" peer disconnected |
| 26.485 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 26.492 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 26.492 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 26.496 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 26.496 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 26.496 | access-switch log | bridge,stp uplink:0  becomes Root |
| 26.496 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_PROPOSED |
| 26.496 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 26.496 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 26.496 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 20000 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 19 |
| 26.497 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 26.497 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 26.497 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210102 cistRemainingHops: 20 |
| 26.497 | switch2 log | bridge,warning "bridge" peer link down |
| 26.500 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210102 cistRemainingHops: 20 |
| 26.500 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 26.532 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 20000 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 19 |
| 26.536 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 26.537 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 26.539 | switch2 log | bridge,stp access-switch:0  learning |
| 26.539 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 26.540 | switch2 log | bridge,stp access-switch:0  forwarding |
| 26.562 | switch2 log | bridge,stp ether2:0  learning |
| 26.565 | switch2 log | bridge,stp ether2:0  forwarding |
| 26.565 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 26.565 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 26.565 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 26.565 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 26.565 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 26.565 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d2 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 26.584 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d2 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 26.585 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 26.588 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 26.588 | access-switch log | bridge,stp uplink:0  discarding |
| 26.598 | access-switch log | interface,info uplink link down |
| 26.625 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 26.627 | access-switch log | bridge,stp,debug uplink:0  fdb flush |
| 26.631 | access-switch log | bridge,stp,debug uplink:0  TCHANGE over |
| 26.633 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 26.636 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 26.668 | switch2 log | interface,info host2 link down |
| 26.890 | switch2 log | interface,info access-switch link down |
| 26.925 | access-switch log | interface,info uplink link up |
| 26.960 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 26.962 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| 26.963 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| 26.964 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 20 |
| 26.996 | switch2 log | interface,info host2 link up |
| 27.007 | switch2 log | bridge,stp host2:0  becomes Designated |
| 27.009 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 27.010 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 27.015 | switch2 log | bridge,stp host2:0  learning |
| 27.016 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 27.018 | switch2 log | bridge,stp host2:0  forwarding |
| 27.216 | switch2 log | interface,info access-switch link up |
| 27.226 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 27.227 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 27.228 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 27.230 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 27.235 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 27.237 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 27.237 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 27.237 | access-switch log | bridge,stp uplink:0  becomes Root |
| 27.237 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_PROPOSED |
| 27.237 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 27.238 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 27.238 | access-switch log | bridge,stp,debug uplink:0  role transition REROOT |
| 27.238 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_LEARN |
| 27.239 | access-switch log | bridge,stp uplink:0  learning |
| 27.239 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_RETIRED |
| 27.239 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_FORWARD |
| 27.247 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 20000 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 19 |
| 27.248 | access-switch log | bridge,stp uplink:0  forwarding |
| 27.248 | access-switch log | bridge,stp,debug uplink:0  role transition REROOTED |
| 27.248 | access-switch log | bridge,stp,debug uplink:0  TCHANGE start |
| 27.248 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 20000 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 19 |
| 27.248 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 27.251 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 27.255 | switch2 log | bridge,stp access-switch:0  learning |
| 27.259 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 27.261 | switch2 log | bridge,stp access-switch:0  forwarding |
| 27.261 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 27.261 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 27.262 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 27.263 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 27.263 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 27.277 | switch1 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 40000 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 19 |
| 27.279 | switch1 log | bridge,stp,debug ether2:0  rcv info InferiorRootAlternate |
| 28.333 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 20000 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 19 |
| 28.336 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 20000 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 19 |
| 28.338 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 28.338 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 28.342 | switch1 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 40000 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 19 |
| 28.343 | switch1 log | bridge,stp,debug ether2:0  rcv info InferiorRootAlternate |
| 28.382 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 28.385 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 28.385 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 28.741 | switch1 log | interface,info host2 link up |
| 28.773 | switch1 log | interface,info access-switch link up |
| 28.778 | switch1 log | bridge,stp host2:0  becomes Designated |
| 28.788 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 28.789 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 28.792 | switch1 log | bridge,stp host2:0  learning |
| 28.794 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 28.797 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 28.800 | switch1 log | bridge,stp host2:0  forwarding |
| 28.838 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 28.839 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 28.840 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 28.841 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 28.958 | host1-to-host2 | 11 pings lost at one ping every 100 ms, traffic stopped for 1.04 to 1.247 s, reply absent at source |
| 28.972 | host2-to-host1 | 10 pings lost at one ping every 100 ms, traffic stopped for 0.939 to 1.145 s, request absent at destination |
| 28.984 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 29.335 | access-switch log | bridge,stp,debug uplink:0  TCHANGE over |
| 29.381 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 29.382 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 29.985 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 29.987 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 29.987 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 29.987 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 29.987 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 20000 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 19 |
| 29.989 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 20000 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 19 |
| 29.990 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 29.993 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 20000 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 19 |
| 29.994 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 29.994 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 29.998 | switch1 log | bridge,stp access-switch:0  learning |
| 29.999 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 30.002 | switch1 log | bridge,stp access-switch:0  forwarding |
| 30.002 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 30.003 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 30.003 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 30.004 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 30.006 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 30.006 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.022 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 30.022 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 31.981 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 31.983 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 31.983 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 32.378 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 32.985 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 32.986 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 33.983 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 33.985 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 33.985 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 35.559 | recovery | full lab state after reboot of switch1: pass |
| 35.990 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 35.991 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 35.991 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 38.001 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 38.003 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 38.003 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 40.007 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 40.012 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 40.012 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 42.013 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 42.014 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 42.014 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 44.009 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 44.011 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 44.011 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 46.026 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 46.028 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 46.028 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 48.020 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 48.021 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 48.022 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 50.025 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 50.028 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 50.028 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 51.559 | step | Reboot recovery |
| 52.030 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 52.031 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 52.031 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 54.045 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 54.046 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 54.046 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 54.564 | steps | last step ended |
| 56.052 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 56.054 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 56.054 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 57.254 | state | check after the steps: pass |
| 57.254 | state | All switches run 7.26beta8 and use lacp-strict=yes with min-links=1 on the RouterOS LACP bonds. pass |
| 57.254 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 57.254 | state | All three switches run MSTP. pass |
| 57.254 | state | The MLAG pair is the MSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 57.254 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 57.254 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 57.254 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 57.255 | streams | measurement ended; captures wait for final replies |
| 57.760 | stopped | captures and streams stopped |
| 57.796 | access-switch log | script,info networka primary-reboot end |
| 57.850 | switch1 log | script,info networka primary-reboot end |
| 57.883 | switch2 log | script,info networka primary-reboot end |
| 57.885 | switch log | marker 'networka primary-reboot end' written on access-switch, switch1, switch2 |
