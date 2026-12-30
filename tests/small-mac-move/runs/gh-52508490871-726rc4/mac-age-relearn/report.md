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
| Mobile learned | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile silent | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile silent | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile sends again | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile sends again | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile recovery | host1:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile recovery | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile recovery | mac-move-host:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile recovery | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Mobile recovery | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

## Intentional interruptions

These measured interruptions include deliberate host silence or power loss at a host. The combined interruption limits remain in force; they are not failover limits for a path that should stay available. Recovery is checked separately below.

| Step | Stream | Cause | Combined limit | Total lost pings | Longest measured interruption | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| Mobile silent | host1:bond0 → mac-move-host:bond0 | Host silence | 26 s | 241 at one ping every 100 ms | 24.96 to 25.168 s | pass |
| Mobile silent | host2:bond0 → mac-move-host:bond0 | Host silence | 26 s | 241 at one ping every 100 ms | 24.96 to 25.168 s | pass |
| Mobile silent | mac-move-host:bond0 → host1:bond0 | Host silence | 26 s | 248 at one ping every 100 ms | 24.92 to 25.128 s | pass |
| Mobile silent | mac-move-host:bond0 → host2:bond0 | Host silence | 26 s | 248 at one ping every 100 ms | 24.92 to 25.128 s | pass |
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

- The deliberate silence lasted 25.007 s. The first host frame reached a switch TAP at 33.130 s from the start of the quiet window.
- The relearning limit is 1 s from that first returning host frame, for delivery and the end of unknown-unicast flooding.
- host1:bond0 → mac-move-host:bond0 · first reply 0.032 s after the first host frame.
- host2:bond0 → mac-move-host:bond0 · first reply 0.040 s after the first host frame.
- mac-move-host:bond0 → host1:bond0 · first reply 0.000 s after the first host frame.
- mac-move-host:bond0 → host2:bond0 · first reply 0.000 s after the first host frame.
- host1:bond0 → mac-move-host:bond0 · 145 frames flooded while the host was silent, no flood after its first frame.
- host2:bond0 → mac-move-host:bond0 · 145 frames flooded while the host was silent, no flood after its first frame.

**quiet window** · pass

- host1:bond0 → mac-move-host:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → mac-move-host:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- mac-move-host:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- mac-move-host:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → mac-move-host:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → mac-move-host:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- mac-move-host:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- mac-move-host:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Path check · Mobile learned

**pass**
- host1-to-mac-move-host requests at host1:eth1 · 39 of 39 delivered pings.
- host1-to-mac-move-host requests at mac-move-host:eth1 · 39 of 39 delivered pings.
- host1-to-mac-move-host replies at host1:eth1 · 39 of 39 delivered pings.
- host1-to-mac-move-host replies at mac-move-host:eth1 · 39 of 39 delivered pings.
- host2-to-mac-move-host requests at host2:eth1 · 39 of 39 delivered pings.
- host2-to-mac-move-host requests at mac-move-host:eth1 · 39 of 39 delivered pings.
- host2-to-mac-move-host replies at host2:eth1 · 39 of 39 delivered pings.
- host2-to-mac-move-host replies at mac-move-host:eth1 · 39 of 39 delivered pings.
- mac-move-host-to-host1 requests at host1:eth1 · 39 of 39 delivered pings.
- mac-move-host-to-host1 requests at mac-move-host:eth1 · 39 of 39 delivered pings.
- mac-move-host-to-host1 replies at host1:eth1 · 39 of 39 delivered pings.
- mac-move-host-to-host1 replies at mac-move-host:eth1 · 39 of 39 delivered pings.
- mac-move-host-to-host2 requests at host2:eth1 · 39 of 39 delivered pings.
- mac-move-host-to-host2 requests at mac-move-host:eth1 · 39 of 39 delivered pings.
- mac-move-host-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- mac-move-host-to-host2 replies at mac-move-host:eth1 · 39 of 39 delivered pings.
- host1-to-host2 requests at host1:eth1 · 38 of 38 delivered pings.
- host1-to-host2 requests at host2:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at host1:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 requests at host1:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 replies at host1:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 replies at host2:eth2 · 38 of 38 delivered pings.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 218 frames (109 from 52:54:00:70:0f:01, 109 from 52:54:00:99:55:01), most in 10 s: 60, from 0.322048 s (quiet window), most in 1 s: 20 · pass.
- switch2:eth1 · 218 frames (109 from 52:54:00:70:0f:01, 109 from 52:54:00:99:55:01), most in 10 s: 60, from 0.322054 s (quiet window), most in 1 s: 20 · pass.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.946 | test | mac-age-relearn started in lab small-mlag-mac-move |
| -0.466 | state | lab state before the test, try 1: pass |
| -0.429 | switch1 log | script,info networka mac-age-relearn start |
| -0.385 | switch2 log | script,info networka mac-age-relearn start |
| -0.380 | switch log | marker 'networka mac-age-relearn start' written on switch1, switch2 |
| -0.143 | state | check before the steps: pass |
| -0.143 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.143 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.116 | capture | started at host1:bond0 |
| -0.116 | capture | started at host1:eth1 |
| -0.116 | capture | started at host1:eth2 |
| -0.116 | capture | started at host1:via-switch2 |
| -0.065 | capture | started at host2:bond0 |
| -0.065 | capture | started at host2:eth1 |
| -0.065 | capture | started at host2:eth2 |
| -0.065 | capture | started at mac-move-host:bond0 |
| -0.065 | capture | started at mac-move-host:eth1 |
| -0.065 | capture | started at switch1:eth1 |
| -0.065 | capture | started at switch1:tap4 |
| -0.065 | capture | started at switch2:eth1 |
| -0.065 | capture | started at switch2:tap4 |
| -0.013 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.010 | host2-to-mac-move-host | started from host2:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.008 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.006 | mac-move-host-to-host2 | started from mac-move-host:bond0 to host2:bond0 at 10.110.0.12 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.960 | quiet window | clean |
| 3.960 | step | Mobile learned |
| 8.008 | state | Mobile learned pass |
| 8.008 | step | Mobile silent |
| 8.098 | host1-to-mac-move-host | 241 pings lost at one ping every 100 ms, traffic stopped for 24.96 to 25.168 s, reply absent at source; lost requests seen at host1:eth1 241 of 241, host1:eth2 0 of 241, host2:eth1 145 of 241, host2:eth2 0 of 241, mac-move-host:eth1 241 of 241; lost replies seen at host1:eth1 0 of 241, host1:eth2 0 of 241, host2:eth1 0 of 241, host2:eth2 0 of 241, mac-move-host:eth1 0 of 241 |
| 8.103 | mobile host | mac-move-host:bond0 egress filters installed on both members |
| 8.106 | host2-to-mac-move-host | 241 pings lost at one ping every 100 ms, traffic stopped for 24.96 to 25.168 s, reply absent at source; lost requests seen at host1:eth1 145 of 241, host1:eth2 0 of 241, host2:eth1 241 of 241, host2:eth2 0 of 241, mac-move-host:eth1 241 of 241; lost replies seen at host1:eth1 0 of 241, host1:eth2 0 of 241, host2:eth1 0 of 241, host2:eth2 0 of 241, mac-move-host:eth1 0 of 241 |
| 8.106 | mac-move-host-to-host1 | 248 pings lost at one ping every 100 ms, traffic stopped for 24.92 to 25.128 s, request absent at destination; lost requests seen at host1:eth1 0 of 248, host1:eth2 0 of 248, host2:eth1 0 of 248, host2:eth2 0 of 248, mac-move-host:eth1 0 of 248 |
| 8.106 | mac-move-host-to-host2 | 248 pings lost at one ping every 100 ms, traffic stopped for 24.92 to 25.128 s, request absent at destination; lost requests seen at host1:eth1 0 of 248, host1:eth2 0 of 248, host2:eth1 0 of 248, host2:eth2 0 of 248, mac-move-host:eth1 0 of 248 |
| 33.108 | state | Mobile silent pass |
| 33.108 | step | Mobile sends again |
| 33.127 | mobile host | mac-move-host:bond0 egress filters removed |
| 38.132 | state | Mobile sends again pass |
| 38.132 | step | Mobile recovery |
| 41.132 | steps | last step ended |
| 42.006 | state | check after the steps: pass |
| 42.006 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 42.006 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 42.006 | streams | measurement ended; captures wait for final replies |
| 42.522 | stopped | captures and streams stopped |
| 42.544 | switch1 log | script,info networka mac-age-relearn end |
| 42.574 | switch2 log | script,info networka mac-age-relearn end |
| 42.579 | switch log | marker 'networka mac-age-relearn end' written on switch1, switch2 |
