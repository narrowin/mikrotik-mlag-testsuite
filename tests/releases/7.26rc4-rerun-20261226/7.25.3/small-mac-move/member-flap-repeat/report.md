# PASS — member-flap-repeat

Flap the cable from host1 to switch1 five times. Measure each flap and check that the streams that do not cross this cable keep delivering.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Flap 1 down | host1:bond0 → mac-move-host:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208 s | pass |
| Flap 1 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 down | mac-move-host:bond0 → host1:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 down | host1:bond0 → host2:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 up | host1:bond0 → mac-move-host:bond0 | 3 s | 23 at one ping every 100 ms | 2.28703 to 2.49605 s | pass |
| Flap 1 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 up | mac-move-host:bond0 → host1:bond0 | 3 s | 23 at one ping every 100 ms | 2.28701 to 2.49602 s | pass |
| Flap 1 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 up | host1:bond0 → host2:bond0 | 3 s | 23 at one ping every 100 ms | 2.28801 to 2.49496 s | pass |
| Flap 2 down | host1:bond0 → mac-move-host:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 down | mac-move-host:bond0 → host1:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 down | host1:bond0 → host2:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 up | host1:bond0 → mac-move-host:bond0 | 3 s | 25 at one ping every 100 ms | 2.49701 to 2.704 s | pass |
| Flap 2 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 up | mac-move-host:bond0 → host1:bond0 | 3 s | 25 at one ping every 100 ms | 2.49603 to 2.704 s | pass |
| Flap 2 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 up | host1:bond0 → host2:bond0 | 3 s | 24 at one ping every 100 ms | 2.392 to 2.6 s | pass |
| Flap 3 down | host1:bond0 → mac-move-host:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.207993 s | pass |
| Flap 3 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 3 down | mac-move-host:bond0 → host1:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208004 s | pass |
| Flap 3 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 3 down | host1:bond0 → host2:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208018 s | pass |
| Flap 3 up | host1:bond0 → mac-move-host:bond0 | 3 s | 25 at one ping every 100 ms | 2.49601 to 2.70403 s | pass |
| Flap 3 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 3 up | mac-move-host:bond0 → host1:bond0 | 3 s | 25 at one ping every 100 ms | 2.495 to 2.70403 s | pass |
| Flap 3 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 3 up | host1:bond0 → host2:bond0 | 3 s | 24 at one ping every 100 ms | 2.39195 to 2.60001 s | pass |
| Flap 4 down | host1:bond0 → mac-move-host:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.209031 s | pass |
| Flap 4 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 down | mac-move-host:bond0 → host1:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208005 s | pass |
| Flap 4 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 down | host1:bond0 → host2:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.207997 s | pass |
| Flap 4 up | host1:bond0 → mac-move-host:bond0 | 3 s | 26 at one ping every 100 ms | 2.60001 to 2.80702 s | pass |
| Flap 4 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 up | mac-move-host:bond0 → host1:bond0 | 3 s | 26 at one ping every 100 ms | 2.60002 to 2.80799 s | pass |
| Flap 4 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 up | host1:bond0 → host2:bond0 | 3 s | 26 at one ping every 100 ms | 2.599 to 2.808 s | pass |
| Flap 5 down | host1:bond0 → mac-move-host:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.207044 s | pass |
| Flap 5 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 down | mac-move-host:bond0 → host1:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208004 s | pass |
| Flap 5 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 down | host1:bond0 → host2:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208001 s | pass |
| Flap 5 up | host1:bond0 → mac-move-host:bond0 | 3 s | 27 at one ping every 100 ms | 2.703 to 2.91101 s | pass |
| Flap 5 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 up | mac-move-host:bond0 → host1:bond0 | 3 s | 27 at one ping every 100 ms | 2.70402 to 2.91202 s | pass |
| Flap 5 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 up | host1:bond0 → host2:bond0 | 3 s | 26 at one ping every 100 ms | 2.59902 to 2.80902 s | pass |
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

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 178 frames (89 from 52:54:00:7b:74:01, 89 from 52:54:00:97:7e:01), most in 10 s: 62, from 3.83354 s (quiet window), most in 1 s: 12 · pass.
- switch2:eth1 · 178 frames (89 from 52:54:00:7b:74:01, 89 from 52:54:00:97:7e:01), most in 10 s: 62, from 3.83354 s (quiet window), most in 1 s: 12 · pass.

## Bridge host entries

**pass**
- switch1 · 79 samples across 11 steps, longest interval 0.350154 s.
- switch2 · 79 samples across 11 steps, longest interval 0.350172 s.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.425031 to 33.663 s, switch2 -0.382607 to 33.6981 s | must\_not heartbeat timeout | pass | not logged |
| Flap 1 down | switch1 4.04166 to 5.06451 s | must ether3 link down | pass | 2026-12-26T12:30:21.730858+00:00 switch1 interface,info ether3 link down |
| Flap 1 up | switch1 5.06451 to 8.08393 s | must ether3 link up | pass | 2026-12-26T12:30:22.730471+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Flap 2 down | switch1 8.08393 to 9.10153 s | must ether3 link down | pass | 2026-12-26T12:30:25.729117+00:00 switch1 interface,info ether3 link down |
| Flap 2 up | switch1 9.10153 to 12.1205 s | must ether3 link up | pass | 2026-12-26T12:30:26.724254+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Flap 3 down | switch1 12.1205 to 13.1392 s | must ether3 link down | pass | 2026-12-26T12:30:29.730573+00:00 switch1 interface,info ether3 link down |
| Flap 3 up | switch1 13.1392 to 16.1604 s | must ether3 link up | pass | 2026-12-26T12:30:30.728230+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Flap 4 down | switch1 16.1604 to 17.1798 s | must ether3 link down | pass | 2026-12-26T12:30:33.723153+00:00 switch1 interface,info ether3 link down |
| Flap 4 up | switch1 17.1798 to 20.199 s | must ether3 link up | pass | 2026-12-26T12:30:34.722283+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Flap 5 down | switch1 20.199 to 21.2147 s | must ether3 link down | pass | 2026-12-26T12:30:38.726930+00:00 switch1 interface,info ether3 link down |
| Flap 5 up | switch1 21.2147 to 29.2308 s | must ether3 link up | pass | 2026-12-26T12:30:39.727844+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.981 | test | member-flap-repeat started in lab small-mlag-mac-move |
| -0.453 | state | lab state before the test, try 1: pass |
| -0.425 | switch1 log | script,info networka member-flap-repeat start |
| -0.383 | switch2 log | script,info networka member-flap-repeat start |
| -0.377 | switch log | marker 'networka member-flap-repeat start' written on switch1, switch2 |
| -0.126 | state | check before the steps: pass |
| -0.126 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.126 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.070 | capture | started at host1:bond0 |
| -0.070 | capture | started at host1:eth1 |
| -0.070 | capture | started at host2:bond0 |
| -0.070 | capture | started at mac-move-host:bond0 |
| -0.070 | capture | started at switch1:eth1 |
| -0.070 | capture | started at switch1:eth2 |
| -0.070 | capture | started at switch2:eth1 |
| -0.015 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.011 | host2-to-mac-move-host | started from host2:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.008 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.005 | mac-move-host-to-host2 | started from mac-move-host:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.040 | quiet window | clean |
| 4.041 | state | watching bridge host entries on switch1, switch2 |
| 4.042 | step | Flap 1 down |
| 4.061 | cable | host1:eth1 set down |
| 4.064 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 3 ms |
| 4.139 | switch1 log | interface,info host1 link down |
| 4.140 | host1-to-mac-move-host | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 4.203 | switch1 log | interface,info ether3 link down |
| 5.065 | step | Flap 1 up |
| 5.081 | cable | host1:eth1 set up |
| 5.084 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 3 ms |
| 5.129 | switch1 log | interface,info host1 link up |
| 5.184 | host1-to-mac-move-host | 23 pings lost at one ping every 100 ms, traffic stopped for 2.287 to 2.496 s, reply absent at source |
| 5.192 | mac-move-host-to-host1 | 23 pings lost at one ping every 100 ms, traffic stopped for 2.287 to 2.496 s, request absent at destination |
| 5.199 | host1-to-host2 | 23 pings lost at one ping every 100 ms, traffic stopped for 2.288 to 2.495 s, reply absent at source |
| 5.202 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 8.084 | step | Flap 2 down |
| 8.098 | cable | host1:eth1 set down |
| 8.099 | switch1 log | interface,info host1 link down |
| 8.101 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 3 ms |
| 8.201 | switch1 log | interface,info ether3 link down |
| 9.102 | step | Flap 2 up |
| 9.117 | cable | host1:eth1 set up |
| 9.120 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 3 ms |
| 9.196 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 9.199 | switch1 log | interface,info host1 link up |
| 9.239 | host1-to-mac-move-host | 25 pings lost at one ping every 100 ms, traffic stopped for 2.497 to 2.704 s, reply absent at source |
| 9.247 | mac-move-host-to-host1 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, request absent at destination |
| 9.255 | host1-to-host2 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source |
| 12.120 | step | Flap 3 down |
| 12.136 | cable | host1:eth1 set down |
| 12.139 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 3 ms |
| 12.151 | host1-to-mac-move-host | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 12.160 | mac-move-host-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 12.167 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 12.169 | switch1 log | interface,info host1 link down |
| 12.202 | switch1 log | interface,info ether3 link down |
| 13.139 | step | Flap 3 up |
| 13.157 | cable | host1:eth1 set up |
| 13.160 | switch1 log | interface,info host1 link up |
| 13.160 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 3 ms |
| 13.191 | host1-to-mac-move-host | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source |
| 13.200 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 13.200 | mac-move-host-to-host1 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.495 to 2.704 s, request absent at destination |
| 13.208 | host1-to-host2 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source |
| 16.160 | step | Flap 4 down |
| 16.176 | cable | host1:eth1 set down |
| 16.180 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 3 ms |
| 16.195 | switch1 log | interface,info ether3 link down |
| 16.207 | host1-to-mac-move-host | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 16.215 | mac-move-host-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 16.223 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 16.240 | switch1 log | interface,info host1 link down |
| 17.180 | step | Flap 4 up |
| 17.194 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 17.196 | cable | host1:eth1 set up |
| 17.199 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 3 ms |
| 17.230 | switch1 log | interface,info host1 link up |
| 17.247 | host1-to-mac-move-host | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.807 s, reply absent at source, request absent at destination |
| 17.255 | mac-move-host-to-host1 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.808 s, request absent at destination |
| 17.264 | host1-to-host2 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.599 to 2.808 s, reply absent at source, request absent at destination |
| 20.199 | step | Flap 5 down |
| 20.212 | cable | host1:eth1 set down |
| 20.215 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 20.263 | host1-to-mac-move-host | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 20.271 | mac-move-host-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 20.279 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 20.310 | switch1 log | interface,info host1 link down |
| 21.199 | switch1 log | interface,info ether3 link down |
| 21.215 | step | Flap 5 up |
| 21.228 | cable | host1:eth1 set up |
| 21.231 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 21.300 | switch1 log | interface,info host1 link up |
| 21.304 | host1-to-mac-move-host | 27 pings lost at one ping every 100 ms, traffic stopped for 2.703 to 2.911 s, reply absent at source |
| 21.311 | mac-move-host-to-host1 | 27 pings lost at one ping every 100 ms, traffic stopped for 2.704 to 2.912 s, request absent at destination |
| 21.320 | host1-to-host2 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.599 to 2.809 s, reply absent at source |
| 22.199 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.231 | step | Flap recovery |
| 32.231 | state | bridge host-entry sampling stopped |
| 32.232 | steps | last step ended |
| 33.121 | state | check after the steps: pass |
| 33.121 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 33.121 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 33.121 | streams | measurement ended; captures wait for final replies |
| 33.635 | stopped | captures and streams stopped |
| 33.663 | switch1 log | script,info networka member-flap-repeat end |
| 33.698 | switch2 log | script,info networka member-flap-repeat end |
| 33.701 | switch log | marker 'networka member-flap-repeat end' written on switch1, switch2 |
