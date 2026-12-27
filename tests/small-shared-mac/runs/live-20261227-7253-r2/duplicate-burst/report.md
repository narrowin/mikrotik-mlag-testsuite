# FAIL — duplicate-burst

Let host2 send 96 UDP datagrams within about 1 s from host1's MAC through its own MLAG bond and then nothing more from that MAC, and count the MLAG sync frames on the peer link for the 160 s after it.

- Step Only host1 sends from its MAC is fail.
- Frame-rate check peer-link-sync: switch1:eth1: 10799 frames in 10 s, above the limit of 300, switch2:eth1: 10799 frames in 10 s, above the limit of 300.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| host2 sends 96 datagrams from host1's MAC | host1:bond0 → host3:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.205329 s | pass |
| Only host1 sends from its MAC | host1:bond0 → host3:bond0 | 0 s | 13 at one ping every 100 ms | 0.107491 to 0.323039 s | fail |

**quiet window** · pass

- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## host2 sends 96 datagrams from host1's MAC

**pass**
- Destination capture · 0 lost, 0 duplicates.
- host2:eth1 · 12 flows, 96 packets, 1056 UDP payload bytes, 100%.
- host2:eth2 · 0 flows, 0 packets, 0 UDP payload bytes, 0%.

## Frame-rate check · peer-link-sync

**fail** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 54246 frames (27758 from 52:54:00:f5:02:01, 26488 from 52:54:00:f5:06:01), most in 10 s: 10799, from 4.15687 s (host2 sends 96 datagrams from host1's MAC), most in 1 s: 1508 · fail: 10799 frames in 10 s, above the limit of 300.
- switch2:eth1 · 54246 frames (27758 from 52:54:00:f5:02:01, 26488 from 52:54:00:f5:06:01), most in 10 s: 10799, from 4.15688 s (host2 sends 96 datagrams from host1's MAC), most in 1 s: 1508 · fail: 10799 frames in 10 s, above the limit of 300.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.337 | test | duplicate-burst started in lab shortdup1 |
| -0.491 | state | lab state before the test, try 1: pass |
| -0.443 | switch1 log | script,info networka duplicate-burst start |
| -0.399 | switch2 log | script,info networka duplicate-burst start |
| -0.394 | switch log | marker 'networka duplicate-burst start' written on switch1, switch2 |
| -0.127 | state | check before the steps: pass |
| -0.127 | state | Both switches show MLAG connected. pass |
| -0.127 | state | Both switches run with spanning tree off. pass |
| -0.127 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.120 | capture | started at host1:bond0 |
| -0.119 | capture | started at host2:eth1 |
| -0.119 | capture | started at host2:eth2 |
| -0.119 | capture | started at host2:shared-mac |
| -0.066 | capture | started at host3:bond0 |
| -0.066 | capture | started at switch1:eth1 |
| -0.066 | capture | started at switch2:eth1 |
| -0.007 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.786 | quiet window | clean |
| 3.786 | step | host2 sends 96 datagrams from host1's MAC |
| 14.223 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.205 s, reply absent at source |
| 14.875 | step | Only host1 sends from its MAC |
| 26.548 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 44.562 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 60.237 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 95.099 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.221 s, reply absent at source |
| 104.170 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 114.415 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 119.015 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 124.229 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 126.351 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.247 s, reply absent at source |
| 128.971 | switch1 log | bridge,warning MLAG: remote heartbeat timeout |
| 132.187 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.107 to 0.323 s, reply absent at source |
| 133.225 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.201 s, reply absent at source |
| 133.971 | switch1 log | bridge,warning MLAG: remote heartbeat timeout |
| 134.665 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.217 s, reply absent at source |
| 139.024 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 149.832 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.201 s, reply absent at source |
| 153.976 | switch1 log | bridge,warning MLAG: remote heartbeat timeout |
| 158.980 | switch1 log | bridge,warning MLAG: remote heartbeat timeout |
| 164.884 | steps | last step ended |
| 165.901 | state | check after the steps: pass |
| 165.901 | state | Both switches show MLAG connected. pass |
| 165.901 | state | Both switches run with spanning tree off. pass |
| 165.901 | state | Both cables of every host are eligible in its LACP bond. pass |
| 165.901 | streams | measurement ended; captures wait for final replies |
| 166.413 | stopped | captures and streams stopped |
| 166.462 | switch1 log | script,info networka duplicate-burst end |
| 166.544 | switch2 log | script,info networka duplicate-burst end |
| 166.554 | switch log | marker 'networka duplicate-burst end' written on switch1, switch2 |
