# FAIL — shared-mac

Send from one MAC through two MLAG bonds at once, host1 on its bond and host2 on its own, and count the MLAG sync frames the two switches exchange over the peer link.

- The quiet window was not clean, so no cable was changed: host1-to-host3 delivered 27 of at least 26 pings, 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, 0 duplicated; host2-shared-mac-to-host3 delivered 11 of at least 26 pings, 17 pings lost at one ping every 100 ms, traffic stopped for at least 0.416 s, 0 duplicated
- Frame-rate check peer-link-sync: switch1:eth1: 7977 frames in 10 s, above the limit of 300, switch2:eth1: 7999 frames in 10 s, above the limit of 300.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| One MAC on two MLAG bonds | host1:bond0 → host3:bond0 | 5 s | unmeasured | unmeasured | error |
| One MAC on two MLAG bonds | host2:shared-mac → host3:bond0 | 5 s | unmeasured | unmeasured | error |

## Frame-rate check · peer-link-sync

**fail** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 7977 frames (3993 from 52:54:00:71:7b:01, 3984 from 52:54:00:8b:7a:01), most in 10 s: 7977, from -0.002639 s (before the quiet window), most in 1 s: 3490 · fail: 7977 frames in 10 s, above the limit of 300.
- switch2:eth1 · 7999 frames (4000 from 52:54:00:71:7b:01, 3999 from 52:54:00:8b:7a:01), most in 10 s: 7999, from -0.002634 s (before the quiet window), most in 1 s: 3512 · fail: 7999 frames in 10 s, above the limit of 300.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.104 | test | shared-mac started in lab small-shared-mac |
| -0.511 | state | lab state before the test, try 1: pass |
| -0.476 | switch1 log | script,info networka shared-mac start |
| -0.431 | switch2 log | script,info networka shared-mac start |
| -0.426 | switch log | marker 'networka shared-mac start' written on switch1, switch2 |
| -0.164 | state | check before the steps: pass |
| -0.164 | state | Both switches show MLAG connected. pass |
| -0.164 | state | Both switches run with spanning tree off. pass |
| -0.164 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:shared-mac |
| -0.060 | capture | started at host3:bond0 |
| -0.059 | capture | started at switch1:eth1 |
| -0.059 | capture | started at switch2:eth1 |
| -0.006 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host2-shared-mac-to-host3 | started from host2:shared-mac to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.018 | quiet window | not clean: host1-to-host3 delivered 27 of at least 26 pings, 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, 0 duplicated; host2-shared-mac-to-host3 delivered 11 of at least 26 pings, 17 pings lost at one ping every 100 ms, traffic stopped for at least 0.416 s, 0 duplicated |
| 4.018 | streams | measurement ended; captures wait for final replies |
| 4.532 | stopped | captures and streams stopped |
| 4.553 | switch1 log | script,info networka shared-mac end |
| 4.575 | switch2 log | script,info networka shared-mac end |
| 4.577 | switch log | marker 'networka shared-mac end' written on switch1, switch2 |
