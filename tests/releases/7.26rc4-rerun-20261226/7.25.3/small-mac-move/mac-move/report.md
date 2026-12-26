# PASS — mac-move

Move the active-backup host to the other switch and back without changing its MAC or IP address. Check the gratuitous ARP at the new TAP and unicast at the old TAP.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Mobile moves to switch2 | host1:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile moves to switch2 | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile moves to switch2 | mac-move-host:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile moves to switch2 | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile moves to switch2 | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile moves back to switch1 | host1:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile moves back to switch1 | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile moves back to switch1 | mac-move-host:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile moves back to switch1 | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile moves back to switch1 | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile recovery | host1:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile recovery | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile recovery | mac-move-host:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile recovery | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Mobile moves to switch2 state** · pass
- Both switches learned the MAC-move host on the new path. · pass

**Mobile moves back to switch1 state** · pass
- Both switches learned the MAC-move host on its original path. · pass

**Mobile moves to switch2** · pass

- The gratuitous ARP reached switch2:tap4 at 3.970 s from the start of the quiet window. switch1:tap4 saw 0 further unicast frames addressed to the host.

**Mobile moves back to switch1** · pass

- The gratuitous ARP reached switch1:tap4 at 7.985 s from the start of the quiet window. switch2:tap4 saw 0 further unicast frames addressed to the host.

**quiet window** · pass

- host1:bond0 → mac-move-host:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → mac-move-host:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- mac-move-host:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- mac-move-host:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → mac-move-host:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → mac-move-host:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- mac-move-host:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- mac-move-host:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 76 frames (38 from 52:54:00:7b:74:01, 38 from 52:54:00:97:7e:01), most in 10 s: 58, from 2.37807 s (quiet window), most in 1 s: 10 · pass.
- switch2:eth1 · 76 frames (38 from 52:54:00:7b:74:01, 38 from 52:54:00:97:7e:01), most in 10 s: 58, from 2.37807 s (quiet window), most in 1 s: 10 · pass.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.998 | test | mac-move started in lab small-mlag-mac-move |
| -0.471 | state | lab state before the test, try 1: pass |
| -0.445 | switch1 log | script,info networka mac-move start |
| -0.398 | switch2 log | script,info networka mac-move start |
| -0.395 | switch log | marker 'networka mac-move start' written on switch1, switch2 |
| -0.153 | state | check before the steps: pass |
| -0.153 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.153 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.071 | capture | started at host1:bond0 |
| -0.070 | capture | started at host2:bond0 |
| -0.070 | capture | started at mac-move-host:bond0 |
| -0.070 | capture | started at switch1:eth1 |
| -0.070 | capture | started at switch1:tap4 |
| -0.070 | capture | started at switch2:eth1 |
| -0.070 | capture | started at switch2:tap4 |
| -0.016 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.012 | host2-to-mac-move-host | started from host2:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.009 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.006 | mac-move-host-to-host2 | started from mac-move-host:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.965 | quiet window | clean |
| 3.965 | step | Mobile moves to switch2 |
| 3.968 | mobile host | mac-move-host:bond0 moves to eth2 |
| 7.980 | state | Mobile moves to switch2 pass |
| 7.980 | step | Mobile moves back to switch1 |
| 7.983 | mobile host | mac-move-host:bond0 moves to eth1 |
| 10.994 | state | Mobile moves back to switch1 pass |
| 10.994 | step | Mobile recovery |
| 13.994 | steps | last step ended |
| 14.866 | state | check after the steps: pass |
| 14.866 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 14.866 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 14.866 | streams | measurement ended; captures wait for final replies |
| 15.378 | stopped | captures and streams stopped |
| 15.403 | switch1 log | script,info networka mac-move end |
| 15.438 | switch2 log | script,info networka mac-move end |
| 15.449 | switch log | marker 'networka mac-move end' written on switch1, switch2 |
