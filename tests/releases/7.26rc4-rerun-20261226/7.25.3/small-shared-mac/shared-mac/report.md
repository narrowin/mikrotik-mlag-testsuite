# FAIL — shared-mac

Send from one MAC through two MLAG bonds at once, host1 on its bond and host2 on its own, and count the MLAG sync frames the two switches exchange over the peer link.

- Frame-rate check peer-link-sync: switch1:eth1: 784 frames in 10 s, above the limit of 300, switch2:eth1: 784 frames in 10 s, above the limit of 300.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| One MAC on two MLAG bonds | host1:bond0 → host3:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| One MAC on two MLAG bonds | host2:shared-mac → host3:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:shared-mac → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:shared-mac → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Frame-rate check · peer-link-sync

**fail** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 2704 frames (1352 from 52:54:00:06:86:01, 1352 from 52:54:00:9e:74:01), most in 10 s: 784, from -0.002054 s (before the quiet window), most in 1 s: 84 · fail: 784 frames in 10 s, above the limit of 300.
- switch2:eth1 · 2704 frames (1352 from 52:54:00:06:86:01, 1352 from 52:54:00:9e:74:01), most in 10 s: 784, from -0.002051 s (before the quiet window), most in 1 s: 84 · fail: 784 frames in 10 s, above the limit of 300.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.960 | test | shared-mac started in lab small-shared-mac |
| -0.426 | state | lab state before the test, try 1: pass |
| -0.396 | switch1 log | script,info networka shared-mac start |
| -0.366 | switch2 log | script,info networka shared-mac start |
| -0.360 | switch log | marker 'networka shared-mac start' written on switch1, switch2 |
| -0.111 | state | check before the steps: pass |
| -0.111 | state | Both switches show MLAG connected. pass |
| -0.111 | state | Both switches run with spanning tree off. pass |
| -0.111 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:shared-mac |
| -0.058 | capture | started at host3:bond0 |
| -0.058 | capture | started at switch1:eth1 |
| -0.058 | capture | started at switch2:eth1 |
| -0.005 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host2-shared-mac-to-host3 | started from host2:shared-mac to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.902 | quiet window | clean |
| 3.902 | step | One MAC on two MLAG bonds |
| 33.902 | steps | last step ended |
| 34.784 | state | check after the steps: pass |
| 34.784 | state | Both switches show MLAG connected. pass |
| 34.784 | state | Both switches run with spanning tree off. pass |
| 34.784 | state | Both cables of every host are eligible in its LACP bond. pass |
| 34.784 | streams | measurement ended; captures wait for final replies |
| 35.299 | stopped | captures and streams stopped |
| 35.323 | switch1 log | script,info networka shared-mac end |
| 35.359 | switch2 log | script,info networka shared-mac end |
| 35.359 | switch log | marker 'networka shared-mac end' written on switch1, switch2 |
