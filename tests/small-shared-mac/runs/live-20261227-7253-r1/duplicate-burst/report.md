# ERROR — duplicate-burst

Let host2 send 96 UDP datagrams within about 1 s from host1's MAC through its own MLAG bond and then nothing more from that MAC, and count the MLAG sync frames on the peer link for the 160 s after it.

- host2 sends 96 datagrams from host1's MAC: Source captures do not prove every UDP packet was sent once at host2:shared-mac.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| host2 sends 96 datagrams from host1's MAC | host1:bond0 → host3:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Only host1 sends from its MAC | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## host2 sends 96 datagrams from host1's MAC

**error**

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 726 frames (363 from 52:54:00:f5:05:01, 363 from 52:54:00:f5:06:01), most in 10 s: 50, from 71.3035 s (Only host1 sends from its MAC), most in 1 s: 12 · pass.
- switch2:eth1 · 726 frames (363 from 52:54:00:f5:05:01, 363 from 52:54:00:f5:06:01), most in 10 s: 50, from 71.3035 s (Only host1 sends from its MAC), most in 1 s: 12 · pass.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.730 | test | duplicate-burst started in lab shortdup1 |
| -0.506 | state | lab state before the test, try 1: pass |
| -0.456 | switch1 log | script,info networka duplicate-burst start |
| -0.394 | switch2 log | script,info networka duplicate-burst start |
| -0.391 | switch log | marker 'networka duplicate-burst start' written on switch1, switch2 |
| -0.128 | state | check before the steps: pass |
| -0.128 | state | Both switches show MLAG connected. pass |
| -0.128 | state | Both switches run with spanning tree off. pass |
| -0.128 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.066 | capture | started at host1:bond0 |
| -0.066 | capture | started at host2:eth1 |
| -0.066 | capture | started at host2:eth2 |
| -0.065 | capture | started at host2:shared-mac |
| -0.065 | capture | started at host3:bond0 |
| -0.065 | capture | started at switch1:eth1 |
| -0.065 | capture | started at switch2:eth1 |
| -0.004 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.848 | quiet window | clean |
| 3.848 | step | host2 sends 96 datagrams from host1's MAC |
| 15.028 | step | Only host1 sends from its MAC |
| 165.037 | steps | last step ended |
| 165.935 | state | check after the steps: pass |
| 165.935 | state | Both switches show MLAG connected. pass |
| 165.935 | state | Both switches run with spanning tree off. pass |
| 165.935 | state | Both cables of every host are eligible in its LACP bond. pass |
| 165.935 | streams | measurement ended; captures wait for final replies |
| 166.442 | stopped | captures and streams stopped |
| 166.474 | switch1 log | script,info networka duplicate-burst end |
| 166.518 | switch2 log | script,info networka duplicate-burst end |
| 166.524 | switch log | marker 'networka duplicate-burst end' written on switch1, switch2 |
