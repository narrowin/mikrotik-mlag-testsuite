# PASS — member-flap-repeat

Flap the cable from host1 to switch1 five times. Measure each flap and check that the streams that do not cross this cable keep delivering.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Flap 1 down | host1:bond0 → mac-move-host:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208017 s | pass |
| Flap 1 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 down | mac-move-host:bond0 → host1:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208058 s | pass |
| Flap 1 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 down | host1:bond0 → host2:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.207002 s | pass |
| Flap 1 up | host1:bond0 → mac-move-host:bond0 | 3 s | 25 at one ping every 100 ms | 2.49603 to 2.70305 s | pass |
| Flap 1 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 up | mac-move-host:bond0 → host1:bond0 | 3 s | 25 at one ping every 100 ms | 2.49983 to 2.70389 s | pass |
| Flap 1 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 up | host1:bond0 → host2:bond0 | 3 s | 25 at one ping every 100 ms | 2.49602 to 2.70301 s | pass |
| Flap 2 down | host1:bond0 → mac-move-host:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 down | mac-move-host:bond0 → host1:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 down | host1:bond0 → host2:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.209009 s | pass |
| Flap 2 up | host1:bond0 → mac-move-host:bond0 | 3 s | 25 at one ping every 100 ms | 2.49606 to 2.70399 s | pass |
| Flap 2 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 up | mac-move-host:bond0 → host1:bond0 | 3 s | 25 at one ping every 100 ms | 2.49603 to 2.70304 s | pass |
| Flap 2 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 up | host1:bond0 → host2:bond0 | 3 s | 25 at one ping every 100 ms | 2.495 to 2.70402 s | pass |
| Flap 3 down | host1:bond0 → mac-move-host:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208008 s | pass |
| Flap 3 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 3 down | mac-move-host:bond0 → host1:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208962 s | pass |
| Flap 3 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 3 down | host1:bond0 → host2:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.209007 s | pass |
| Flap 3 up | host1:bond0 → mac-move-host:bond0 | 3 s | 24 at one ping every 100 ms | 2.39203 to 2.60001 s | pass |
| Flap 3 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 3 up | mac-move-host:bond0 → host1:bond0 | 3 s | 24 at one ping every 100 ms | 2.39213 to 2.60001 s | pass |
| Flap 3 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 3 up | host1:bond0 → host2:bond0 | 3 s | 24 at one ping every 100 ms | 2.392 to 2.59999 s | pass |
| Flap 4 down | host1:bond0 → mac-move-host:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 down | mac-move-host:bond0 → host1:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 down | host1:bond0 → host2:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 up | host1:bond0 → mac-move-host:bond0 | 3 s | 24 at one ping every 100 ms | 2.39586 to 2.6 s | pass |
| Flap 4 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 up | mac-move-host:bond0 → host1:bond0 | 3 s | 24 at one ping every 100 ms | 2.39201 to 2.59999 s | pass |
| Flap 4 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 up | host1:bond0 → host2:bond0 | 3 s | 24 at one ping every 100 ms | 2.39188 to 2.60004 s | pass |
| Flap 5 down | host1:bond0 → mac-move-host:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 down | mac-move-host:bond0 → host1:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 down | host1:bond0 → host2:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 up | host1:bond0 → mac-move-host:bond0 | 3 s | 24 at one ping every 100 ms | 2.39195 to 2.60003 s | pass |
| Flap 5 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 up | mac-move-host:bond0 → host1:bond0 | 3 s | 24 at one ping every 100 ms | 2.39189 to 2.599 s | pass |
| Flap 5 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 up | host1:bond0 → host2:bond0 | 3 s | 24 at one ping every 100 ms | 2.392 to 2.60001 s | pass |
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
- switch1 · 80 samples across 11 steps, longest interval 0.350187 s.
- switch2 · 80 samples across 11 steps, longest interval 0.350134 s.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.9276 to 33.9634 s, switch2 -0.87523 to 33.995 s | must\_not heartbeat timeout | pass | not logged |
| Flap 1 down | switch1 3.9621 to 4.9788 s | must ether3 link down | pass | 2026-12-09T17:40:23.405135+00:00 switch1 interface,info ether3 link down |
| Flap 1 up | switch1 4.9788 to 7.99267 s | must ether3 link up | pass | 2026-12-09T17:40:24.406043+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Flap 2 down | switch1 7.99267 to 9.00631 s | must ether3 link down | pass | 2026-12-09T17:40:27.406839+00:00 switch1 interface,info ether3 link down |
| Flap 2 up | switch1 9.00631 to 12.0196 s | must ether3 link up | pass | 2026-12-09T17:40:28.407259+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Flap 3 down | switch1 12.0196 to 13.0329 s | must ether3 link down | pass | 2026-12-09T17:40:31.408225+00:00 switch1 interface,info ether3 link down |
| Flap 3 up | switch1 13.0329 to 16.0459 s | must ether3 link up | pass | 2026-12-09T17:40:32.409053+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Flap 4 down | switch1 16.0459 to 17.0592 s | must ether3 link down | pass | 2026-12-09T17:40:35.409571+00:00 switch1 interface,info ether3 link down |
| Flap 4 up | switch1 17.0592 to 20.0746 s | must ether3 link up | pass | 2026-12-09T17:40:36.419144+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Flap 5 down | switch1 20.0746 to 21.0888 s | must ether3 link down | pass | 2026-12-09T17:40:39.411078+00:00 switch1 interface,info ether3 link down |
| Flap 5 up | switch1 21.0888 to 29.1033 s | must ether3 link up | pass | 2026-12-09T17:40:40.411325+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.464 | test | member-flap-repeat started in lab small-mlag-mac-move |
| -0.961 | state | lab state before the test, try 1: pass |
| -0.928 | switch1 log | script,info networka member-flap-repeat start |
| -0.875 | switch2 log | script,info networka member-flap-repeat start |
| -0.875 | switch log | marker 'networka member-flap-repeat start' written on switch1, switch2 |
| -0.118 | state | check before the steps: pass |
| -0.118 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.118 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.064 | capture | started at host1:bond0 |
| -0.064 | capture | started at host1:eth1 |
| -0.064 | capture | started at host2:bond0 |
| -0.064 | capture | started at mac-move-host:bond0 |
| -0.064 | capture | started at switch1:eth2 |
| -0.011 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.008 | host2-to-mac-move-host | started from host2:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.006 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.004 | mac-move-host-to-host2 | started from mac-move-host:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.961 | quiet window | clean |
| 3.961 | state | watching bridge host entries on switch1, switch2 |
| 3.962 | step | Flap 1 down |
| 3.977 | cable | host1:eth1 set down |
| 3.979 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 4.050 | host1-to-mac-move-host | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 4.050 | mac-move-host-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 4.058 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 4.084 | switch1 log | interface,info host1 link down |
| 4.594 | switch1 log | interface,info ether3 link down |
| 4.979 | step | Flap 1 up |
| 4.990 | cable | host1:eth1 set up |
| 4.992 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 5.074 | switch1 log | interface,info host1 link up |
| 5.086 | mac-move-host-to-host1 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.5 to 2.704 s, request absent at destination |
| 5.090 | host1-to-mac-move-host | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.703 s, reply absent at source |
| 5.098 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.703 s, reply absent at source |
| 5.595 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 7.993 | step | Flap 2 down |
| 8.004 | cable | host1:eth1 set down |
| 8.006 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 8.010 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 8.045 | switch1 log | interface,info host1 link down |
| 8.596 | switch1 log | interface,info ether3 link down |
| 9.006 | step | Flap 2 up |
| 9.017 | cable | host1:eth1 set up |
| 9.019 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 9.034 | switch1 log | interface,info host1 link up |
| 9.042 | host1-to-mac-move-host | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source |
| 9.042 | mac-move-host-to-host1 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.703 s, request absent at destination |
| 9.051 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.495 to 2.704 s, reply absent at source |
| 9.597 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 12.020 | step | Flap 3 down |
| 12.031 | cable | host1:eth1 set down |
| 12.033 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 12.058 | mac-move-host-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination |
| 12.058 | host1-to-mac-move-host | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 12.066 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 12.115 | switch1 log | interface,info host1 link down |
| 12.598 | switch1 log | interface,info ether3 link down |
| 13.033 | step | Flap 3 up |
| 13.044 | cable | host1:eth1 set up |
| 13.046 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 13.104 | switch1 log | interface,info host1 link up |
| 13.202 | host1-to-mac-move-host | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source, request absent at destination |
| 13.202 | mac-move-host-to-host1 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, request absent at destination |
| 13.210 | host1-to-host2 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source, request absent at destination |
| 13.598 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 16.046 | step | Flap 4 down |
| 16.057 | cable | host1:eth1 set down |
| 16.059 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 16.075 | switch1 log | interface,info host1 link down |
| 16.599 | switch1 log | interface,info ether3 link down |
| 17.059 | step | Flap 4 up |
| 17.072 | cable | host1:eth1 set up |
| 17.074 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 17.175 | switch1 log | interface,info host1 link up |
| 17.254 | host1-to-mac-move-host | 24 pings lost at one ping every 100 ms, traffic stopped for 2.396 to 2.6 s, reply absent at source, request absent at destination |
| 17.258 | mac-move-host-to-host1 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, request absent at destination |
| 17.266 | host1-to-host2 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source, request absent at destination |
| 17.608 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 20.075 | step | Flap 5 down |
| 20.086 | cable | host1:eth1 set down |
| 20.088 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 20.145 | switch1 log | interface,info host1 link down |
| 20.600 | switch1 log | interface,info ether3 link down |
| 21.089 | step | Flap 5 up |
| 21.101 | cable | host1:eth1 set up |
| 21.103 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 21.134 | switch1 log | interface,info host1 link up |
| 21.210 | host1-to-mac-move-host | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source, request absent at destination |
| 21.210 | mac-move-host-to-host1 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.599 s, request absent at destination |
| 21.218 | host1-to-host2 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source, request absent at destination |
| 21.601 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.103 | step | Flap recovery |
| 32.104 | state | bridge host-entry sampling stopped |
| 32.104 | steps | last step ended |
| 33.417 | state | check after the steps: pass |
| 33.417 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 33.417 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 33.417 | streams | measurement ended; captures wait for final replies |
| 33.931 | stopped | captures and streams stopped |
| 33.963 | switch1 log | script,info networka member-flap-repeat end |
| 33.995 | switch2 log | script,info networka member-flap-repeat end |
| 33.997 | switch log | marker 'networka member-flap-repeat end' written on switch1, switch2 |
