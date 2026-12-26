# PASS — bond-member-loss

Withdraw the cable between host1 and switch1, then measure delivery while it returns to the LACP bond.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Host1 cable to switch1 down | host1:bond0 → mac-move-host:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208039 s | pass |
| Host1 cable to switch1 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host1 cable to switch1 down | mac-move-host:bond0 → host1:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.211424 s | pass |
| Host1 cable to switch1 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host1 cable to switch1 down | host1:bond0 → host2:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Host1 cable to switch1 back | host1:bond0 → mac-move-host:bond0 | 3 s | 25 at one ping every 100 ms | 2.49602 to 2.70405 s | pass |
| Host1 cable to switch1 back | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host1 cable to switch1 back | mac-move-host:bond0 → host1:bond0 | 3 s | 25 at one ping every 100 ms | 2.49587 to 2.70402 s | pass |
| Host1 cable to switch1 back | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host1 cable to switch1 back | host1:bond0 → host2:bond0 | 3 s | 25 at one ping every 100 ms | 2.496 to 2.70401 s | pass |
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
- switch1:eth1 · 118 frames (59 from 52:54:00:94:99:01, 59 from 52:54:00:a3:ea:01), most in 10 s: 52, from 3.49319 s (quiet window), most in 1 s: 10 · pass.
- switch2:eth1 · 118 frames (59 from 52:54:00:94:99:01, 59 from 52:54:00:a3:ea:01), most in 10 s: 52, from 3.4932 s (quiet window), most in 1 s: 10 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.413906 to 24.6154 s, switch2 -0.38396 to 24.6414 s | must\_not heartbeat timeout | pass | not logged |
| Host1 cable to switch1 down | switch1 4.02715 to 12.1021 s | must ether3 link down | pass | 2026-12-26T11:33:13.362343+00:00 switch1 interface,info ether3 link down |
| Host1 cable to switch1 back | switch1 12.1021 to 20.2095 s | must ether3 link up | pass | 2026-12-26T11:33:21.378402+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.016 | test | bond-member-loss started in lab small-mlag-mac-move |
| -0.456 | state | lab state before the test, try 1: pass |
| -0.414 | switch1 log | script,info networka bond-member-loss start |
| -0.384 | switch2 log | script,info networka bond-member-loss start |
| -0.380 | switch log | marker 'networka bond-member-loss start' written on switch1, switch2 |
| -0.127 | state | check before the steps: pass |
| -0.127 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.127 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.070 | capture | started at host1:bond0 |
| -0.070 | capture | started at host1:eth1 |
| -0.070 | capture | started at host2:bond0 |
| -0.070 | capture | started at mac-move-host:bond0 |
| -0.069 | capture | started at switch1:eth1 |
| -0.069 | capture | started at switch1:eth2 |
| -0.069 | capture | started at switch2:eth1 |
| -0.015 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.012 | host2-to-mac-move-host | started from host2:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.008 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.005 | mac-move-host-to-host2 | started from mac-move-host:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.027 | quiet window | clean |
| 4.027 | step | Host1 cable to switch1 down |
| 4.043 | host1-to-mac-move-host | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 4.051 | mac-move-host-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.211 s, request absent at destination |
| 4.053 | cable | host1:eth1 set down |
| 4.055 | switch1 log | interface,info host1 link down |
| 4.056 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 3 ms |
| 4.882 | switch1 log | interface,info ether3 link down |
| 12.102 | state | Host1 cable to switch1 down pass |
| 12.102 | step | Host1 cable to switch1 back |
| 12.117 | cable | host1:eth1 set up |
| 12.120 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 3 ms |
| 12.195 | switch1 log | interface,info host1 link up |
| 12.259 | host1-to-mac-move-host | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source |
| 12.267 | mac-move-host-to-host1 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, request absent at destination |
| 12.275 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source |
| 12.898 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 20.209 | state | Host1 cable to switch1 back pass |
| 20.209 | step | Cable recovery |
| 23.210 | steps | last step ended |
| 24.075 | state | check after the steps: pass |
| 24.075 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 24.075 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 24.075 | streams | measurement ended; captures wait for final replies |
| 24.587 | stopped | captures and streams stopped |
| 24.615 | switch1 log | script,info networka bond-member-loss end |
| 24.641 | switch2 log | script,info networka bond-member-loss end |
| 24.642 | switch log | marker 'networka bond-member-loss end' written on switch1, switch2 |
