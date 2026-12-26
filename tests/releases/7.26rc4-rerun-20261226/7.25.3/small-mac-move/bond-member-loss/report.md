# PASS — bond-member-loss

Withdraw the cable between host1 and switch1, then measure delivery while it returns to the LACP bond.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Host1 cable to switch1 down | host1:bond0 → mac-move-host:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208027 s | pass |
| Host1 cable to switch1 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host1 cable to switch1 down | mac-move-host:bond0 → host1:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208012 s | pass |
| Host1 cable to switch1 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host1 cable to switch1 down | host1:bond0 → host2:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.207037 s | pass |
| Host1 cable to switch1 back | host1:bond0 → mac-move-host:bond0 | 3 s | 25 at one ping every 100 ms | 2.49597 to 2.70406 s | pass |
| Host1 cable to switch1 back | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host1 cable to switch1 back | mac-move-host:bond0 → host1:bond0 | 3 s | 25 at one ping every 100 ms | 2.496 to 2.70403 s | pass |
| Host1 cable to switch1 back | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host1 cable to switch1 back | host1:bond0 → host2:bond0 | 3 s | 25 at one ping every 100 ms | 2.49603 to 2.70402 s | pass |
| Cable recovery | host1:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable recovery | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable recovery | mac-move-host:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable recovery | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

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

**after the steps** · pass

- host1:bond0 → mac-move-host:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → mac-move-host:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- mac-move-host:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- mac-move-host:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 120 frames (60 from 52:54:00:7b:74:01, 60 from 52:54:00:97:7e:01), most in 10 s: 52, from 11.0854 s (Host1 cable to switch1 down), most in 1 s: 8 · pass.
- switch2:eth1 · 120 frames (60 from 52:54:00:7b:74:01, 60 from 52:54:00:97:7e:01), most in 10 s: 52, from 11.0854 s (Host1 cable to switch1 down), most in 1 s: 8 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.415734 to 24.6741 s, switch2 -0.379953 to 24.7026 s | must\_not heartbeat timeout | pass | not logged |
| Host1 cable to switch1 down | switch1 4.08012 to 12.1553 s | must ether3 link down | pass | 2026-12-26T12:29:02.710536+00:00 switch1 interface,info ether3 link down |
| Host1 cable to switch1 back | switch1 12.1553 to 20.2635 s | must ether3 link up | pass | 2026-12-26T12:29:10.711641+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.982 | test | bond-member-loss started in lab small-mlag-mac-move |
| -0.449 | state | lab state before the test, try 1: pass |
| -0.416 | switch1 log | script,info networka bond-member-loss start |
| -0.380 | switch2 log | script,info networka bond-member-loss start |
| -0.378 | switch log | marker 'networka bond-member-loss start' written on switch1, switch2 |
| -0.127 | state | check before the steps: pass |
| -0.127 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.127 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.069 | capture | started at host1:bond0 |
| -0.069 | capture | started at host1:eth1 |
| -0.069 | capture | started at host2:bond0 |
| -0.069 | capture | started at mac-move-host:bond0 |
| -0.069 | capture | started at switch1:eth1 |
| -0.069 | capture | started at switch1:eth2 |
| -0.069 | capture | started at switch2:eth1 |
| -0.015 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.011 | host2-to-mac-move-host | started from host2:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.008 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.005 | mac-move-host-to-host2 | started from mac-move-host:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.080 | quiet window | clean |
| 4.080 | step | Host1 cable to switch1 down |
| 4.106 | cable | host1:eth1 set down |
| 4.109 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 3 ms |
| 4.144 | host1-to-mac-move-host | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 4.152 | mac-move-host-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 4.160 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 4.186 | switch1 log | interface,info host1 link down |
| 4.431 | switch1 log | interface,info ether3 link down |
| 12.155 | state | Host1 cable to switch1 down pass |
| 12.155 | step | Host1 cable to switch1 back |
| 12.171 | cable | host1:eth1 set up |
| 12.175 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 3 ms |
| 12.216 | switch1 log | interface,info host1 link up |
| 12.256 | host1-to-mac-move-host | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source |
| 12.264 | mac-move-host-to-host1 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, request absent at destination |
| 12.272 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source |
| 12.432 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 20.263 | state | Host1 cable to switch1 back pass |
| 20.263 | step | Cable recovery |
| 23.264 | steps | last step ended |
| 24.136 | state | check after the steps: pass |
| 24.136 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 24.136 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 24.136 | streams | measurement ended; captures wait for final replies |
| 24.650 | stopped | captures and streams stopped |
| 24.674 | switch1 log | script,info networka bond-member-loss end |
| 24.703 | switch2 log | script,info networka bond-member-loss end |
| 24.705 | switch log | marker 'networka bond-member-loss end' written on switch1, switch2 |
