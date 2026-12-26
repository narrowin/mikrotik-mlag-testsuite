# FAIL — shared-mac

Send from one MAC through two MLAG bonds at once, host1 on its bond and host2 on its own, and count the MLAG sync frames the two switches exchange over the peer link.

- Frame-rate check peer-link-sync: switch1:eth1: 5076 frames in 10 s, above the limit of 300, switch2:eth1: 5076 frames in 10 s, above the limit of 300.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| One MAC on two MLAG bonds | host1:bond0 → host3:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| One MAC on two MLAG bonds | host2:shared-mac → host3:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.207995 s | pass |

**quiet window** · pass

- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:shared-mac → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:shared-mac → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Frame-rate check · peer-link-sync

**fail** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 7026 frames (3574 from 52:54:00:80:fe:01, 3452 from 52:54:00:d8:d6:01), most in 10 s: 5076, from 25.0671 s (One MAC on two MLAG bonds), most in 1 s: 2827 · fail: 5076 frames in 10 s, above the limit of 300.
- switch2:eth1 · 7026 frames (3574 from 52:54:00:80:fe:01, 3452 from 52:54:00:d8:d6:01), most in 10 s: 5076, from 25.0671 s (One MAC on two MLAG bonds), most in 1 s: 2827 · fail: 5076 frames in 10 s, above the limit of 300.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.055 | test | shared-mac started in lab small-shared-mac |
| -0.470 | state | lab state before the test, try 1: pass |
| -0.445 | switch1 log | script,info networka shared-mac start |
| -0.422 | switch2 log | script,info networka shared-mac start |
| -0.419 | switch log | marker 'networka shared-mac start' written on switch1, switch2 |
| -0.166 | state | check before the steps: pass |
| -0.166 | state | Both switches show MLAG connected. pass |
| -0.166 | state | Both switches run with spanning tree off. pass |
| -0.166 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.111 | capture | started at host3:bond0 |
| -0.111 | capture | started at switch1:eth1 |
| -0.111 | capture | started at switch2:eth1 |
| -0.061 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:shared-mac |
| -0.006 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host2-shared-mac-to-host3 | started from host2:shared-mac to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.035 | quiet window | clean |
| 4.035 | step | One MAC on two MLAG bonds |
| 33.804 | host2-shared-mac-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 34.035 | steps | last step ended |
| 34.922 | state | check after the steps: pass |
| 34.922 | state | Both switches show MLAG connected. pass |
| 34.922 | state | Both switches run with spanning tree off. pass |
| 34.922 | state | Both cables of every host are eligible in its LACP bond. pass |
| 34.923 | streams | measurement ended; captures wait for final replies |
| 35.434 | stopped | captures and streams stopped |
| 35.463 | switch1 log | script,info networka shared-mac end |
| 35.491 | switch2 log | script,info networka shared-mac end |
| 35.492 | switch log | marker 'networka shared-mac end' written on switch1, switch2 |
