# PASS — member-flap-repeat

Flap the cable from host1 to switch1 five times. Measure each flap and check that the streams that do not cross this cable keep delivering.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Flap 1 down | host1:bond0 → mac-move-host:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 down | mac-move-host:bond0 → host1:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 down | host1:bond0 → host2:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 up | host1:bond0 → mac-move-host:bond0 | 3 s | 25 at one ping every 100 ms | 2.49601 to 2.70402 s | pass |
| Flap 1 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 up | mac-move-host:bond0 → host1:bond0 | 3 s | 25 at one ping every 100 ms | 2.49604 to 2.70399 s | pass |
| Flap 1 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 up | host1:bond0 → host2:bond0 | 3 s | 25 at one ping every 100 ms | 2.49602 to 2.70294 s | pass |
| Flap 2 down | host1:bond0 → mac-move-host:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208016 s | pass |
| Flap 2 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 down | mac-move-host:bond0 → host1:bond0 | 3 s | 2 at one ping every 100 ms | 0.104021 to 0.312006 s | pass |
| Flap 2 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 down | host1:bond0 → host2:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208032 s | pass |
| Flap 2 up | host1:bond0 → mac-move-host:bond0 | 3 s | 23 at one ping every 100 ms | 2.28803 to 2.49604 s | pass |
| Flap 2 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 up | mac-move-host:bond0 → host1:bond0 | 3 s | 23 at one ping every 100 ms | 2.28799 to 2.49602 s | pass |
| Flap 2 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 up | host1:bond0 → host2:bond0 | 3 s | 23 at one ping every 100 ms | 2.28799 to 2.49503 s | pass |
| Flap 3 down | host1:bond0 → mac-move-host:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208003 s | pass |
| Flap 3 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 3 down | mac-move-host:bond0 → host1:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.207997 s | pass |
| Flap 3 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 3 down | host1:bond0 → host2:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.207991 s | pass |
| Flap 3 up | host1:bond0 → mac-move-host:bond0 | 3 s | 25 at one ping every 100 ms | 2.49603 to 2.70402 s | pass |
| Flap 3 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 3 up | mac-move-host:bond0 → host1:bond0 | 3 s | 25 at one ping every 100 ms | 2.497 to 2.70403 s | pass |
| Flap 3 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 3 up | host1:bond0 → host2:bond0 | 3 s | 25 at one ping every 100 ms | 2.49601 to 2.70395 s | pass |
| Flap 4 down | host1:bond0 → mac-move-host:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208029 s | pass |
| Flap 4 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 down | mac-move-host:bond0 → host1:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208003 s | pass |
| Flap 4 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 down | host1:bond0 → host2:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.20703 s | pass |
| Flap 4 up | host1:bond0 → mac-move-host:bond0 | 3 s | 25 at one ping every 100 ms | 2.496 to 2.70401 s | pass |
| Flap 4 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 up | mac-move-host:bond0 → host1:bond0 | 3 s | 25 at one ping every 100 ms | 2.49504 to 2.70402 s | pass |
| Flap 4 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 up | host1:bond0 → host2:bond0 | 3 s | 25 at one ping every 100 ms | 2.49599 to 2.704 s | pass |
| Flap 5 down | host1:bond0 → mac-move-host:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.20803 s | pass |
| Flap 5 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 down | mac-move-host:bond0 → host1:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208021 s | pass |
| Flap 5 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 down | host1:bond0 → host2:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208004 s | pass |
| Flap 5 up | host1:bond0 → mac-move-host:bond0 | 3 s | 23 at one ping every 100 ms | 2.28802 to 2.49987 s | pass |
| Flap 5 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 up | mac-move-host:bond0 → host1:bond0 | 3 s | 24 at one ping every 100 ms | 2.39201 to 2.60005 s | pass |
| Flap 5 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 up | host1:bond0 → host2:bond0 | 3 s | 24 at one ping every 100 ms | 2.39202 to 2.60003 s | pass |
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
- switch1 · 80 samples across 11 steps, longest interval 0.350145 s.
- switch2 · 80 samples across 11 steps, longest interval 0.35016 s.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.877135 to 34.1055 s, switch2 -0.853234 to 34.1328 s | must\_not heartbeat timeout | pass | not logged |
| Flap 1 down | switch1 4.04407 to 5.06872 s | must ether3 link down | pass | 2026-12-09T18:48:45.987321+00:00 switch1 interface,info ether3 link down |
| Flap 1 up | switch1 5.06872 to 8.08754 s | must ether3 link up | pass | 2026-12-09T18:48:46.987322+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Flap 2 down | switch1 8.08754 to 9.10701 s | must ether3 link down | pass | 2026-12-09T18:48:49.989492+00:00 switch1 interface,info ether3 link down |
| Flap 2 up | switch1 9.10701 to 12.1327 s | must ether3 link up | pass | 2026-12-09T18:48:50.980671+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Flap 3 down | switch1 12.1327 to 13.1528 s | must ether3 link down | pass | 2026-12-09T18:48:53.989217+00:00 switch1 interface,info ether3 link down |
| Flap 3 up | switch1 13.1528 to 16.1724 s | must ether3 link up | pass | 2026-12-09T18:48:54.988626+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Flap 4 down | switch1 16.1724 to 17.1927 s | must ether3 link down | pass | 2026-12-09T18:48:57.989329+00:00 switch1 interface,info ether3 link down |
| Flap 4 up | switch1 17.1927 to 20.2117 s | must ether3 link up | pass | 2026-12-09T18:48:58.983044+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Flap 5 down | switch1 20.2117 to 21.2315 s | must ether3 link down | pass | 2026-12-09T18:49:01.987788+00:00 switch1 interface,info ether3 link down |
| Flap 5 up | switch1 21.2315 to 29.2497 s | must ether3 link up | pass | 2026-12-09T18:49:02.980770+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -36.452 | test | member-flap-repeat started in lab small-mlag-mac-move |
| -0.898 | state | lab state before the test, try 1: pass |
| -0.877 | switch1 log | script,info networka member-flap-repeat start |
| -0.853 | switch2 log | script,info networka member-flap-repeat start |
| -0.853 | switch log | marker 'networka member-flap-repeat start' written on switch1, switch2 |
| -0.127 | state | check before the steps: pass |
| -0.127 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.127 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.071 | capture | started at host1:bond0 |
| -0.071 | capture | started at host1:eth1 |
| -0.071 | capture | started at host2:bond0 |
| -0.071 | capture | started at mac-move-host:bond0 |
| -0.071 | capture | started at switch1:eth2 |
| -0.016 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.013 | host2-to-mac-move-host | started from host2:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.009 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.006 | mac-move-host-to-host2 | started from mac-move-host:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.043 | quiet window | clean |
| 4.043 | state | watching bridge host entries on switch1, switch2 |
| 4.044 | step | Flap 1 down |
| 4.066 | cable | host1:eth1 set down |
| 4.068 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 3 ms |
| 4.136 | switch1 log | interface,info host1 link down |
| 4.487 | switch1 log | interface,info ether3 link down |
| 5.069 | step | Flap 1 up |
| 5.085 | cable | host1:eth1 set up |
| 5.087 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 3 ms |
| 5.126 | switch1 log | interface,info host1 link up |
| 5.182 | host1-to-mac-move-host | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source, request absent at destination |
| 5.190 | mac-move-host-to-host1 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, request absent at destination |
| 5.198 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.703 s, reply absent at source, request absent at destination |
| 5.487 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 8.088 | step | Flap 2 down |
| 8.102 | mac-move-host-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination |
| 8.104 | cable | host1:eth1 set down |
| 8.107 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 3 ms |
| 8.111 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 8.198 | host1-to-mac-move-host | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 8.206 | switch1 log | interface,info host1 link down |
| 8.489 | switch1 log | interface,info ether3 link down |
| 9.107 | step | Flap 2 up |
| 9.129 | cable | host1:eth1 set up |
| 9.133 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 3 ms |
| 9.197 | switch1 log | interface,info host1 link up |
| 9.238 | host1-to-mac-move-host | 23 pings lost at one ping every 100 ms, traffic stopped for 2.288 to 2.496 s, reply absent at source, request absent at destination |
| 9.246 | mac-move-host-to-host1 | 23 pings lost at one ping every 100 ms, traffic stopped for 2.288 to 2.496 s, request absent at destination |
| 9.254 | host1-to-host2 | 23 pings lost at one ping every 100 ms, traffic stopped for 2.288 to 2.495 s, reply absent at source, request absent at destination |
| 9.481 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 12.133 | step | Flap 3 down |
| 12.150 | cable | host1:eth1 set down |
| 12.150 | host1-to-mac-move-host | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 12.153 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 3 ms |
| 12.158 | mac-move-host-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 12.166 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 12.166 | switch1 log | interface,info host1 link down |
| 12.489 | switch1 log | interface,info ether3 link down |
| 13.153 | step | Flap 3 up |
| 13.169 | cable | host1:eth1 set up |
| 13.172 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 3 ms |
| 13.267 | switch1 log | interface,info host1 link up |
| 13.294 | host1-to-mac-move-host | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source |
| 13.302 | mac-move-host-to-host1 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.497 to 2.704 s, request absent at destination |
| 13.310 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source |
| 13.489 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 16.172 | step | Flap 4 down |
| 16.189 | cable | host1:eth1 set down |
| 16.192 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 3 ms |
| 16.206 | host1-to-mac-move-host | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 16.214 | mac-move-host-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 16.222 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 16.237 | switch1 log | interface,info host1 link down |
| 16.489 | switch1 log | interface,info ether3 link down |
| 17.193 | step | Flap 4 up |
| 17.209 | cable | host1:eth1 set up |
| 17.211 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 3 ms |
| 17.227 | switch1 log | interface,info host1 link up |
| 17.246 | host1-to-mac-move-host | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source |
| 17.255 | mac-move-host-to-host1 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.495 to 2.704 s, request absent at destination |
| 17.262 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source |
| 17.483 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 20.212 | step | Flap 5 down |
| 20.228 | cable | host1:eth1 set down |
| 20.231 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 3 ms |
| 20.262 | host1-to-mac-move-host | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 20.270 | mac-move-host-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 20.279 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 20.307 | switch1 log | interface,info host1 link down |
| 20.488 | switch1 log | interface,info ether3 link down |
| 21.232 | step | Flap 5 up |
| 21.247 | cable | host1:eth1 set up |
| 21.250 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 3 ms |
| 21.297 | switch1 log | interface,info host1 link up |
| 21.310 | mac-move-host-to-host1 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, request absent at destination |
| 21.318 | host1-to-host2 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source |
| 21.406 | host1-to-mac-move-host | 23 pings lost at one ping every 100 ms, traffic stopped for 2.288 to 2.5 s, reply absent at source |
| 21.481 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.250 | step | Flap recovery |
| 32.250 | state | bridge host-entry sampling stopped |
| 32.251 | steps | last step ended |
| 33.560 | state | check after the steps: pass |
| 33.560 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 33.560 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 33.560 | streams | measurement ended; captures wait for final replies |
| 34.073 | stopped | captures and streams stopped |
| 34.106 | switch1 log | script,info networka member-flap-repeat end |
| 34.133 | switch2 log | script,info networka member-flap-repeat end |
| 34.139 | switch log | marker 'networka member-flap-repeat end' written on switch1, switch2 |
