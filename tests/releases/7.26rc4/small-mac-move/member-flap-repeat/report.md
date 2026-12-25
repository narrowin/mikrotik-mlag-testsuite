# PASS — member-flap-repeat

Flap the cable from host1 to switch1 five times. Measure each flap and check that the streams that do not cross this cable keep delivering.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Flap 1 down | host1:bond0 → mac-move-host:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.20795 s | pass |
| Flap 1 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 down | mac-move-host:bond0 → host1:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208008 s | pass |
| Flap 1 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 down | host1:bond0 → host2:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.207013 s | pass |
| Flap 1 up | host1:bond0 → mac-move-host:bond0 | 3 s | 25 at one ping every 100 ms | 2.496 to 2.70305 s | pass |
| Flap 1 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 up | mac-move-host:bond0 → host1:bond0 | 3 s | 25 at one ping every 100 ms | 2.496 to 2.70404 s | pass |
| Flap 1 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 up | host1:bond0 → host2:bond0 | 3 s | 24 at one ping every 100 ms | 2.392 to 2.60003 s | pass |
| Flap 2 down | host1:bond0 → mac-move-host:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208127 s | pass |
| Flap 2 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 down | mac-move-host:bond0 → host1:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208127 s | pass |
| Flap 2 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 down | host1:bond0 → host2:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208094 s | pass |
| Flap 2 up | host1:bond0 → mac-move-host:bond0 | 3 s | 26 at one ping every 100 ms | 2.60021 to 2.80704 s | pass |
| Flap 2 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 up | mac-move-host:bond0 → host1:bond0 | 3 s | 26 at one ping every 100 ms | 2.60005 to 2.80801 s | pass |
| Flap 2 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 up | host1:bond0 → host2:bond0 | 3 s | 25 at one ping every 100 ms | 2.49606 to 2.70781 s | pass |
| Flap 3 down | host1:bond0 → mac-move-host:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.207996 s | pass |
| Flap 3 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 3 down | mac-move-host:bond0 → host1:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.207997 s | pass |
| Flap 3 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 3 down | host1:bond0 → host2:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.207879 s | pass |
| Flap 3 up | host1:bond0 → mac-move-host:bond0 | 3 s | 25 at one ping every 100 ms | 2.49613 to 2.70395 s | pass |
| Flap 3 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 3 up | mac-move-host:bond0 → host1:bond0 | 3 s | 25 at one ping every 100 ms | 2.49593 to 2.70404 s | pass |
| Flap 3 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 3 up | host1:bond0 → host2:bond0 | 3 s | 25 at one ping every 100 ms | 2.49605 to 2.70393 s | pass |
| Flap 4 down | host1:bond0 → mac-move-host:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 down | mac-move-host:bond0 → host1:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 down | host1:bond0 → host2:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 up | host1:bond0 → mac-move-host:bond0 | 3 s | 23 at one ping every 100 ms | 2.28707 to 2.49602 s | pass |
| Flap 4 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 up | mac-move-host:bond0 → host1:bond0 | 3 s | 23 at one ping every 100 ms | 2.28806 to 2.49602 s | pass |
| Flap 4 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 up | host1:bond0 → host2:bond0 | 3 s | 24 at one ping every 100 ms | 2.39205 to 2.60004 s | pass |
| Flap 5 down | host1:bond0 → mac-move-host:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 down | mac-move-host:bond0 → host1:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 down | host1:bond0 → host2:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.207968 s | pass |
| Flap 5 up | host1:bond0 → mac-move-host:bond0 | 3 s | 24 at one ping every 100 ms | 2.39105 to 2.59908 s | pass |
| Flap 5 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 up | mac-move-host:bond0 → host1:bond0 | 3 s | 24 at one ping every 100 ms | 2.39105 to 2.59908 s | pass |
| Flap 5 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 up | host1:bond0 → host2:bond0 | 3 s | 24 at one ping every 100 ms | 2.392 to 2.59919 s | pass |
| Flap recovery | host1:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap recovery | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap recovery | mac-move-host:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap recovery | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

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

## Bridge host entries

**pass**
- switch1 · 79 samples across 11 steps, longest interval 0.350221 s.
- switch2 · 79 samples across 11 steps, longest interval 0.350318 s.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.394539 to 33.5157 s, switch2 -0.367342 to 33.5566 s | must\_not heartbeat timeout | pass | not logged |
| Flap 1 down | switch1 3.94884 to 4.96489 s | must ether3 link down | pass | 2026-12-25T04:32:30.432946+00:00 switch1 interface,info ether3 link down |
| Flap 1 up | switch1 4.96489 to 7.97832 s | must ether3 link up | pass | 2026-12-25T04:32:31.432860+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Flap 2 down | switch1 7.97832 to 8.99213 s | must ether3 link down | pass | 2026-12-25T04:32:34.434242+00:00 switch1 interface,info ether3 link down |
| Flap 2 up | switch1 8.99213 to 12.0057 s | must ether3 link up | pass | 2026-12-25T04:32:35.434582+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Flap 3 down | switch1 12.0057 to 13.0201 s | must ether3 link down | pass | 2026-12-25T04:32:38.435233+00:00 switch1 interface,info ether3 link down |
| Flap 3 up | switch1 13.0201 to 16.034 s | must ether3 link up | pass | 2026-12-25T04:32:39.436069+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Flap 4 down | switch1 16.034 to 17.0478 s | must ether3 link down | pass | 2026-12-25T04:32:42.436633+00:00 switch1 interface,info ether3 link down |
| Flap 4 up | switch1 17.0478 to 20.0615 s | must ether3 link up | pass | 2026-12-25T04:32:43.437121+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Flap 5 down | switch1 20.0615 to 21.0751 s | must ether3 link down | pass | 2026-12-25T04:32:46.438074+00:00 switch1 interface,info ether3 link down |
| Flap 5 up | switch1 21.0751 to 29.0887 s | must ether3 link up | pass | 2026-12-25T04:32:47.439056+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.931 | test | member-flap-repeat started in lab small-mlag-mac-move |
| -0.417 | state | lab state before the test, try 1: pass |
| -0.395 | switch1 log | script,info networka member-flap-repeat start |
| -0.367 | switch2 log | script,info networka member-flap-repeat start |
| -0.360 | switch log | marker 'networka member-flap-repeat start' written on switch1, switch2 |
| -0.119 | state | check before the steps: pass |
| -0.119 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.119 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.065 | capture | started at host1:bond0 |
| -0.065 | capture | started at host1:eth1 |
| -0.065 | capture | started at host2:bond0 |
| -0.065 | capture | started at mac-move-host:bond0 |
| -0.065 | capture | started at switch1:eth2 |
| -0.011 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.008 | host2-to-mac-move-host | started from host2:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.006 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.003 | mac-move-host-to-host2 | started from mac-move-host:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.948 | quiet window | clean |
| 3.948 | state | watching bridge host entries on switch1, switch2 |
| 3.949 | step | Flap 1 down |
| 3.963 | cable | host1:eth1 set down |
| 3.965 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 4.050 | mac-move-host-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 4.050 | host1-to-mac-move-host | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 4.058 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 4.069 | switch1 log | interface,info host1 link down |
| 4.702 | switch1 log | interface,info ether3 link down |
| 4.965 | step | Flap 1 up |
| 4.976 | cable | host1:eth1 set up |
| 4.978 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 5.060 | switch1 log | interface,info host1 link up |
| 5.090 | mac-move-host-to-host1 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, request absent at destination |
| 5.090 | host1-to-mac-move-host | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.703 s, reply absent at source |
| 5.098 | host1-to-host2 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source |
| 5.702 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 7.978 | step | Flap 2 down |
| 7.990 | cable | host1:eth1 set down |
| 7.992 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 8.002 | host1-to-mac-move-host | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 8.003 | mac-move-host-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 8.010 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 8.030 | switch1 log | interface,info host1 link down |
| 8.703 | switch1 log | interface,info ether3 link down |
| 8.992 | step | Flap 2 up |
| 9.004 | cable | host1:eth1 set up |
| 9.005 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 9.020 | switch1 log | interface,info host1 link up |
| 9.042 | host1-to-mac-move-host | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.807 s, reply absent at source |
| 9.042 | mac-move-host-to-host1 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.808 s, request absent at destination |
| 9.050 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.708 s, reply absent at source |
| 9.703 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 12.006 | step | Flap 3 down |
| 12.018 | cable | host1:eth1 set down |
| 12.020 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 12.058 | host1-to-mac-move-host | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 12.058 | mac-move-host-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 12.066 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 12.100 | switch1 log | interface,info host1 link down |
| 12.704 | switch1 log | interface,info ether3 link down |
| 13.020 | step | Flap 3 up |
| 13.032 | cable | host1:eth1 set up |
| 13.034 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 13.090 | switch1 log | interface,info host1 link up |
| 13.098 | host1-to-mac-move-host | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source |
| 13.098 | mac-move-host-to-host1 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, request absent at destination |
| 13.106 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source |
| 13.705 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 16.034 | step | Flap 4 down |
| 16.045 | cable | host1:eth1 set down |
| 16.048 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 16.060 | switch1 log | interface,info host1 link down |
| 16.706 | switch1 log | interface,info ether3 link down |
| 17.048 | step | Flap 4 up |
| 17.059 | cable | host1:eth1 set up |
| 17.061 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 17.160 | switch1 log | interface,info host1 link up |
| 17.162 | host1-to-host2 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source |
| 17.258 | mac-move-host-to-host1 | 23 pings lost at one ping every 100 ms, traffic stopped for 2.288 to 2.496 s, request absent at destination |
| 17.259 | host1-to-mac-move-host | 23 pings lost at one ping every 100 ms, traffic stopped for 2.287 to 2.496 s, reply absent at source |
| 17.706 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 20.061 | step | Flap 5 down |
| 20.073 | cable | host1:eth1 set down |
| 20.074 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 20.075 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 20.130 | switch1 log | interface,info host1 link down |
| 20.707 | switch1 log | interface,info ether3 link down |
| 21.075 | step | Flap 5 up |
| 21.086 | cable | host1:eth1 set up |
| 21.088 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 21.120 | switch1 log | interface,info host1 link up |
| 21.211 | mac-move-host-to-host1 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.391 to 2.599 s, request absent at destination |
| 21.211 | host1-to-mac-move-host | 24 pings lost at one ping every 100 ms, traffic stopped for 2.391 to 2.599 s, reply absent at source, request absent at destination |
| 21.218 | host1-to-host2 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.599 s, reply absent at source, request absent at destination |
| 21.708 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.089 | step | Flap recovery |
| 32.089 | state | bridge host-entry sampling stopped |
| 32.090 | steps | last step ended |
| 32.974 | state | check after the steps: pass |
| 32.974 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 32.974 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 32.974 | streams | measurement ended; captures wait for final replies |
| 33.493 | stopped | captures and streams stopped |
| 33.516 | switch1 log | script,info networka member-flap-repeat end |
| 33.557 | switch2 log | script,info networka member-flap-repeat end |
| 33.564 | switch log | marker 'networka member-flap-repeat end' written on switch1, switch2 |
