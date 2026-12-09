# PASS — mac-age-relearn

Silence the active-backup host beyond the bridge ageing interval and measure how quickly flooding stops once its first frame returns.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Mobile learned | host1:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile learned | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile learned | mac-move-host:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile learned | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile learned | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile silent | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile sends again | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile recovery | host1:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile recovery | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile recovery | mac-move-host:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile recovery | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

## Intentional interruptions

These measured interruptions include deliberate host silence or power loss at a host. The combined interruption limits remain in force; they are not failover limits for a path that should stay available. Recovery is checked separately below.

| Step | Stream | Cause | Combined limit | Total lost pings | Longest measured interruption | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| Mobile silent | host1:bond0 → mac-move-host:bond0 | Host silence | 26 s | 241 at one ping every 100 ms | 24.96 to 25.168 s | pass |
| Mobile silent | host2:bond0 → mac-move-host:bond0 | Host silence | 26 s | 241 at one ping every 100 ms | 24.96 to 25.168 s | pass |
| Mobile silent | mac-move-host:bond0 → host1:bond0 | Host silence | 26 s | 248 at one ping every 100 ms | 24.928 to 25.1409 s | pass |
| Mobile silent | mac-move-host:bond0 → host2:bond0 | Host silence | 26 s | 248 at one ping every 100 ms | 24.928 to 25.136 s | pass |
| Mobile sends again | host1:bond0 → mac-move-host:bond0 | Host silence | 26 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile sends again | host2:bond0 → mac-move-host:bond0 | Host silence | 26 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile sends again | mac-move-host:bond0 → host1:bond0 | Host silence | 26 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile sends again | mac-move-host:bond0 → host2:bond0 | Host silence | 26 s | 0 at one ping every 100 ms | 0 s | pass |

## Recovery and state checks

**Mobile learned state** · pass
- Both switches use the ten-second ageing profile and know the MAC address of the MAC-move host. · pass

**Mobile silent state** · pass
- Neither switch holds the MAC address of the MAC-move host during the silence. · pass

**Mobile sends again state** · pass
- Both switches relearned the MAC address of the MAC-move host on the original path. · pass

**Mobile sends again** · pass

- The deliberate silence lasted 25.014 s. The first host frame reached a switch TAP at 33.140 s from the start of the quiet window.
- The relearning limit is 1 s from that first returning host frame, for delivery and the end of unknown-unicast flooding.
- host1:bond0 → mac-move-host:bond0 · first reply 0.025 s after the first host frame.
- host2:bond0 → mac-move-host:bond0 · first reply 0.024 s after the first host frame.
- mac-move-host:bond0 → host1:bond0 · first reply 0.001 s after the first host frame.
- mac-move-host:bond0 → host2:bond0 · first reply 0.000 s after the first host frame.
- host1:bond0 → mac-move-host:bond0 · 145 frames flooded while the host was silent, no flood after its first frame.
- host2:bond0 → mac-move-host:bond0 · 145 frames flooded while the host was silent, no flood after its first frame.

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

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.480 | test | mac-age-relearn started in lab small-mlag-mac-move |
| -0.935 | state | lab state before the test, try 1: pass |
| -0.905 | switch1 log | script,info networka mac-age-relearn start |
| -0.879 | switch2 log | script,info networka mac-age-relearn start |
| -0.877 | switch log | marker 'networka mac-age-relearn start' written on switch1, switch2 |
| -0.153 | state | check before the steps: pass |
| -0.153 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.153 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.070 | capture | started at host1:bond0 |
| -0.070 | capture | started at host1:eth1 |
| -0.070 | capture | started at host1:eth2 |
| -0.070 | capture | started at host2:bond0 |
| -0.070 | capture | started at host2:eth1 |
| -0.070 | capture | started at host2:eth2 |
| -0.070 | capture | started at mac-move-host:bond0 |
| -0.070 | capture | started at switch1:tap4 |
| -0.069 | capture | started at switch2:tap4 |
| -0.016 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.012 | host2-to-mac-move-host | started from host2:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.009 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.005 | mac-move-host-to-host2 | started from mac-move-host:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.003 | quiet window | clean |
| 4.003 | step | Mobile learned |
| 8.059 | state | Mobile learned pass |
| 8.059 | step | Mobile silent |
| 8.086 | mobile host | mac-move-host:bond0 egress filters installed on both members |
| 8.100 | host1-to-mac-move-host | 241 pings lost at one ping every 100 ms, traffic stopped for 24.96 to 25.168 s, reply absent at source |
| 8.100 | host2-to-mac-move-host | 241 pings lost at one ping every 100 ms, traffic stopped for 24.96 to 25.168 s, reply absent at source |
| 8.108 | mac-move-host-to-host1 | 248 pings lost at one ping every 100 ms, traffic stopped for 24.928 to 25.141 s, request absent at destination |
| 8.108 | mac-move-host-to-host2 | 248 pings lost at one ping every 100 ms, traffic stopped for 24.928 to 25.136 s, request absent at destination |
| 33.097 | state | Mobile silent pass |
| 33.097 | step | Mobile sends again |
| 33.124 | mobile host | mac-move-host:bond0 egress filters removed |
| 38.136 | state | Mobile sends again pass |
| 38.136 | step | Mobile recovery |
| 41.137 | steps | last step ended |
| 42.463 | state | check after the steps: pass |
| 42.463 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 42.463 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 42.463 | streams | measurement ended; captures wait for final replies |
| 42.976 | stopped | captures and streams stopped |
| 43.014 | switch1 log | script,info networka mac-age-relearn end |
| 43.042 | switch2 log | script,info networka mac-age-relearn end |
| 43.044 | switch log | marker 'networka mac-age-relearn end' written on switch1, switch2 |
