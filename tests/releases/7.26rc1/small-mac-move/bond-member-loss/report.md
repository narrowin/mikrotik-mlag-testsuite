# PASS — bond-member-loss

Withdraw the cable between host1 and switch1, then measure delivery while it returns to the LACP bond.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Host1 cable to switch1 down | host1:bond0 → mac-move-host:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.207037 s | pass |
| Host1 cable to switch1 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host1 cable to switch1 down | mac-move-host:bond0 → host1:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.207038 s | pass |
| Host1 cable to switch1 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host1 cable to switch1 down | host1:bond0 → host2:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.207996 s | pass |
| Host1 cable to switch1 back | host1:bond0 → mac-move-host:bond0 | 3 s | 26 at one ping every 100 ms | 2.60001 to 2.80701 s | pass |
| Host1 cable to switch1 back | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host1 cable to switch1 back | mac-move-host:bond0 → host1:bond0 | 3 s | 26 at one ping every 100 ms | 2.60003 to 2.80685 s | pass |
| Host1 cable to switch1 back | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host1 cable to switch1 back | host1:bond0 → host2:bond0 | 3 s | 26 at one ping every 100 ms | 2.60383 to 2.80801 s | pass |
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

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.886441 to 25.0352 s, switch2 -0.851401 to 25.0678 s | must\_not heartbeat timeout | pass | not logged |
| Host1 cable to switch1 down | switch1 4.03489 to 12.0902 s | must ether3 link down | pass | 2026-12-07T21:06:42.002072+00:00 switch1 interface,info ether3 link down |
| Host1 cable to switch1 back | switch1 12.0902 to 20.1776 s | must ether3 link up | pass | 2026-12-07T21:06:50.018677+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.458 | test | bond-member-loss started in lab small-mlag-mac-move |
| -0.920 | state | lab state before the test, try 1: pass |
| -0.886 | switch1 log | script,info networka bond-member-loss start |
| -0.851 | switch2 log | script,info networka bond-member-loss start |
| -0.850 | switch log | marker 'networka bond-member-loss start' written on switch1, switch2 |
| -0.125 | state | check before the steps: pass |
| -0.125 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.125 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.069 | capture | started at host1:bond0 |
| -0.069 | capture | started at host1:eth1 |
| -0.069 | capture | started at host2:bond0 |
| -0.069 | capture | started at mac-move-host:bond0 |
| -0.069 | capture | started at switch1:eth2 |
| -0.015 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.012 | host2-to-mac-move-host | started from host2:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.008 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.005 | mac-move-host-to-host2 | started from mac-move-host:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.035 | quiet window | clean |
| 4.035 | step | Host1 cable to switch1 down |
| 4.059 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 4.062 | cable | host1:eth1 set down |
| 4.065 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 3 ms |
| 4.147 | host1-to-mac-move-host | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 4.147 | mac-move-host-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination |
| 4.155 | switch1 log | interface,info host1 link down |
| 4.520 | switch1 log | interface,info ether3 link down |
| 12.090 | state | Host1 cable to switch1 down pass |
| 12.090 | step | Host1 cable to switch1 back |
| 12.106 | cable | host1:eth1 set up |
| 12.109 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 3 ms |
| 12.185 | switch1 log | interface,info host1 link up |
| 12.259 | host1-to-mac-move-host | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.807 s, reply absent at source |
| 12.259 | mac-move-host-to-host1 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.807 s, request absent at destination |
| 12.264 | host1-to-host2 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.604 to 2.808 s, reply absent at source |
| 12.537 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 20.178 | state | Host1 cable to switch1 back pass |
| 20.178 | step | Cable recovery |
| 23.178 | steps | last step ended |
| 24.493 | state | check after the steps: pass |
| 24.493 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 24.493 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 24.493 | streams | measurement ended; captures wait for final replies |
| 25.006 | stopped | captures and streams stopped |
| 25.035 | switch1 log | script,info networka bond-member-loss end |
| 25.068 | switch2 log | script,info networka bond-member-loss end |
| 25.072 | switch log | marker 'networka bond-member-loss end' written on switch1, switch2 |
