# FAIL — shared-mac

Send from one MAC through two MLAG bonds at once, host1 on its bond and host2 on its own, and count the MLAG sync frames the two switches exchange over the peer link.

- After the steps, host2-shared-mac-to-host3: 3 pings lost in total at one ping every 100 ms, longest measured outage 0 to 0.234575 s, 0 duplicated.
- Frame-rate check peer-link-sync: switch1:eth1: 5175 frames in 10 s, above the limit of 300, switch2:eth1: 5175 frames in 10 s, above the limit of 300.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| One MAC on two MLAG bonds | host1:bond0 → host3:bond0 | 5 s | 8 at one ping every 100 ms | 0.21751 to 0.550869 s | pass |
| One MAC on two MLAG bonds | host2:shared-mac → host3:bond0 | 5 s | 23 at one ping every 100 ms | 0.213656 to 0.418005 s | pass |

**quiet window** · pass

- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:shared-mac → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · fail

- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:shared-mac → host3:bond0 · 3 pings lost in total at one ping every 100 ms, longest measured outage 0 to 0.234575 s · 0 duplicates

## Frame-rate check · peer-link-sync

**fail** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 11278 frames (5635 from 52:54:00:f5:05:01, 5643 from 52:54:00:f5:06:01), most in 10 s: 5175, from 8.73768 s (One MAC on two MLAG bonds), most in 1 s: 1117 · fail: 5175 frames in 10 s, above the limit of 300.
- switch2:eth1 · 11279 frames (5636 from 52:54:00:f5:05:01, 5643 from 52:54:00:f5:06:01), most in 10 s: 5175, from 8.73769 s (One MAC on two MLAG bonds), most in 1 s: 1117 · fail: 5175 frames in 10 s, above the limit of 300.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.316 | test | shared-mac started in lab shortdup1 |
| -0.493 | state | lab state before the test, try 1: pass |
| -0.453 | switch1 log | script,info networka shared-mac start |
| -0.398 | switch2 log | script,info networka shared-mac start |
| -0.392 | switch log | marker 'networka shared-mac start' written on switch1, switch2 |
| -0.118 | state | check before the steps: pass |
| -0.118 | state | Both switches show MLAG connected. pass |
| -0.118 | state | Both switches run with spanning tree off. pass |
| -0.118 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.062 | capture | started at host1:bond0 |
| -0.062 | capture | started at host2:shared-mac |
| -0.061 | capture | started at host3:bond0 |
| -0.061 | capture | started at switch1:eth1 |
| -0.061 | capture | started at switch2:eth1 |
| -0.004 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host2-shared-mac-to-host3 | started from host2:shared-mac to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.923 | quiet window | clean |
| 3.923 | step | One MAC on two MLAG bonds |
| 9.048 | host2-shared-mac-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.214 s, reply absent at source |
| 9.768 | host2-shared-mac-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.203 s, reply absent at source |
| 12.754 | host2-shared-mac-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.217 s, reply absent at source |
| 13.779 | host2-shared-mac-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 14.496 | host2-shared-mac-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.203 s, reply absent at source |
| 15.108 | host2-shared-mac-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.213 s, reply absent at source |
| 17.873 | host2-shared-mac-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.202 s, reply absent at source |
| 19.085 | host2-shared-mac-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 19.724 | host2-shared-mac-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.106 to 0.314 s, reply absent at source |
| 21.051 | host2-shared-mac-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.211 s, reply absent at source |
| 22.180 | host2-shared-mac-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 22.314 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 23.499 | host2-shared-mac-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 23.748 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 24.522 | host2-shared-mac-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.214 to 0.418 s, reply absent at source |
| 25.097 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.21 s, reply absent at source |
| 25.649 | host2-shared-mac-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.203 s, reply absent at source |
| 28.701 | host1-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.218 to 0.551 s, reply absent at source |
| 29.841 | host2-shared-mac-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.204 s, reply absent at source |
| 30.145 | host2-shared-mac-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.211 s, reply absent at source |
| 30.986 | host2-shared-mac-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.211 s, reply absent at source |
| 31.167 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 31.601 | host2-shared-mac-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.202 s, reply absent at source |
| 31.780 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.211 s, reply absent at source |
| 33.339 | host2-shared-mac-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 33.748 | host2-shared-mac-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.206 s, reply absent at source |
| 33.925 | steps | last step ended |
| 34.465 | host2-shared-mac-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.215 s, reply absent at source |
| 34.902 | host2-shared-mac-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.235 s, reply absent at source |
| 35.779 | host2-shared-mac-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 36.005 | state | check after the steps: pass |
| 36.005 | state | Both switches show MLAG connected. pass |
| 36.005 | state | Both switches run with spanning tree off. pass |
| 36.005 | state | Both cables of every host are eligible in its LACP bond. pass |
| 36.005 | streams | measurement ended; captures wait for final replies |
| 36.521 | stopped | captures and streams stopped |
| 36.571 | switch1 log | script,info networka shared-mac end |
| 36.635 | switch2 log | script,info networka shared-mac end |
| 36.651 | switch log | marker 'networka shared-mac end' written on switch1, switch2 |
