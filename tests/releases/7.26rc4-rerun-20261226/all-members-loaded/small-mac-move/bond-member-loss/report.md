# PASS — bond-member-loss

Withdraw the cable between host1 and switch1, then measure delivery while it returns to the LACP bond.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Host1 cable to switch1 down | host1:bond0 → mac-move-host:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Host1 cable to switch1 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host1 cable to switch1 down | mac-move-host:bond0 → host1:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Host1 cable to switch1 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host1 cable to switch1 down | host1:bond0 → host2:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Host1 cable to switch1 down | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host1 cable to switch1 back | host1:bond0 → mac-move-host:bond0 | 3 s | 25 at one ping every 100 ms | 2.49599 to 2.704 s | pass |
| Host1 cable to switch1 back | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host1 cable to switch1 back | mac-move-host:bond0 → host1:bond0 | 3 s | 25 at one ping every 100 ms | 2.49504 to 2.70302 s | pass |
| Host1 cable to switch1 back | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host1 cable to switch1 back | host1:bond0 → host2:bond0 | 3 s | 25 at one ping every 100 ms | 2.49601 to 2.70301 s | pass |
| Host1 cable to switch1 back | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable recovery | host1:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable recovery | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable recovery | mac-move-host:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable recovery | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable recovery | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Host1 cable to switch1 down state** · pass
- The switch sees no carrier on the withdrawn port. · pass

**Host1 cable to switch1 back state** · pass
- The switch sees carrier on the returned port and its LACP member is working. · pass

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

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 116 frames (58 from 52:54:00:eb:01:01, 58 from 52:54:00:f0:f5:01), most in 10 s: 50, from 0.348459 s (quiet window), most in 1 s: 10 · pass.
- switch2:eth1 · 116 frames (58 from 52:54:00:eb:01:01, 58 from 52:54:00:f0:f5:01), most in 10 s: 50, from 0.348453 s (quiet window), most in 1 s: 10 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.410554 to 24.6394 s, switch2 -0.382178 to 24.6804 s | must\_not heartbeat timeout | pass | not logged |
| Host1 cable to switch1 down | switch1 4.04942 to 12.1177 s | must ether3 link down | pass | 2026-12-26T13:05:25.076384+00:00 switch1 interface,info ether3 link down |
| Host1 cable to switch1 back | switch1 12.1177 to 20.2211 s | must ether3 link up | pass | 2026-12-26T13:05:33.075200+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -41.267 | test | bond-member-loss started in lab small-mlag-mac-move |
| -5.905 | state | lab state before the test, try 1: error |
| -0.451 | state | lab state before the test, try 2: pass |
| -0.411 | switch1 log | script,info networka bond-member-loss start |
| -0.382 | switch2 log | script,info networka bond-member-loss start |
| -0.376 | switch log | marker 'networka bond-member-loss start' written on switch1, switch2 |
| -0.126 | state | check before the steps: pass |
| -0.126 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.126 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.069 | capture | started at host1:bond0 |
| -0.069 | capture | started at host1:eth1 |
| -0.069 | capture | started at host1:via-switch2 |
| -0.068 | capture | started at host2:bond0 |
| -0.068 | capture | started at mac-move-host:bond0 |
| -0.068 | capture | started at switch1:eth1 |
| -0.068 | capture | started at switch1:eth2 |
| -0.068 | capture | started at switch2:eth1 |
| -0.015 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.012 | host2-to-mac-move-host | started from host2:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.009 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.007 | mac-move-host-to-host2 | started from mac-move-host:bond0 to host2:bond0 at 10.110.0.12 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.049 | quiet window | clean |
| 4.049 | step | Host1 cable to switch1 down |
| 4.070 | cable | host1:eth1 set down |
| 4.072 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 4.147 | switch1 log | interface,info host1 link down |
| 4.288 | switch1 log | interface,info ether3 link down |
| 12.118 | state | Host1 cable to switch1 down pass |
| 12.118 | step | Host1 cable to switch1 back |
| 12.130 | cable | host1:eth1 set up |
| 12.132 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 12.177 | switch1 log | interface,info host1 link up |
| 12.263 | host1-to-mac-move-host | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source, request absent at destination |
| 12.264 | mac-move-host-to-host1 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.495 to 2.703 s, request absent at destination |
| 12.271 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.703 s, reply absent at source, request absent at destination |
| 12.287 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 20.221 | state | Host1 cable to switch1 back pass |
| 20.221 | step | Cable recovery |
| 23.221 | steps | last step ended |
| 24.093 | state | check after the steps: pass |
| 24.093 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 24.093 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 24.093 | streams | measurement ended; captures wait for final replies |
| 24.606 | stopped | captures and streams stopped |
| 24.639 | switch1 log | script,info networka bond-member-loss end |
| 24.680 | switch2 log | script,info networka bond-member-loss end |
| 24.682 | switch log | marker 'networka bond-member-loss end' written on switch1, switch2 |
