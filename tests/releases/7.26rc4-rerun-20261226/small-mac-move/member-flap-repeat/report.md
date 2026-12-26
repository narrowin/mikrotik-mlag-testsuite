# PASS — member-flap-repeat

Flap the cable from host1 to switch1 five times. Measure each flap and check that the streams that do not cross this cable keep delivering.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Flap 1 down | host1:bond0 → mac-move-host:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.207998 s | pass |
| Flap 1 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 down | mac-move-host:bond0 → host1:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.207998 s | pass |
| Flap 1 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 down | host1:bond0 → host2:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.20799 s | pass |
| Flap 1 up | host1:bond0 → mac-move-host:bond0 | 3 s | 26 at one ping every 100 ms | 2.59904 to 2.80903 s | pass |
| Flap 1 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 up | mac-move-host:bond0 → host1:bond0 | 3 s | 26 at one ping every 100 ms | 2.59901 to 2.80802 s | pass |
| Flap 1 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 up | host1:bond0 → host2:bond0 | 3 s | 26 at one ping every 100 ms | 2.60002 to 2.80801 s | pass |
| Flap 2 down | host1:bond0 → mac-move-host:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208004 s | pass |
| Flap 2 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 down | mac-move-host:bond0 → host1:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.207999 s | pass |
| Flap 2 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 down | host1:bond0 → host2:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208015 s | pass |
| Flap 2 up | host1:bond0 → mac-move-host:bond0 | 3 s | 24 at one ping every 100 ms | 2.39204 to 2.60002 s | pass |
| Flap 2 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 up | mac-move-host:bond0 → host1:bond0 | 3 s | 24 at one ping every 100 ms | 2.39202 to 2.60004 s | pass |
| Flap 2 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 up | host1:bond0 → host2:bond0 | 3 s | 24 at one ping every 100 ms | 2.39201 to 2.60002 s | pass |
| Flap 3 down | host1:bond0 → mac-move-host:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.207966 s | pass |
| Flap 3 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 3 down | mac-move-host:bond0 → host1:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208992 s | pass |
| Flap 3 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 3 down | host1:bond0 → host2:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208001 s | pass |
| Flap 3 up | host1:bond0 → mac-move-host:bond0 | 3 s | 25 at one ping every 100 ms | 2.49601 to 2.704 s | pass |
| Flap 3 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 3 up | mac-move-host:bond0 → host1:bond0 | 3 s | 25 at one ping every 100 ms | 2.49701 to 2.70399 s | pass |
| Flap 3 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 3 up | host1:bond0 → host2:bond0 | 3 s | 25 at one ping every 100 ms | 2.4989 to 2.70399 s | pass |
| Flap 4 down | host1:bond0 → mac-move-host:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 down | mac-move-host:bond0 → host1:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 down | host1:bond0 → host2:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 up | host1:bond0 → mac-move-host:bond0 | 3 s | 24 at one ping every 100 ms | 2.39205 to 2.60005 s | pass |
| Flap 4 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 up | mac-move-host:bond0 → host1:bond0 | 3 s | 24 at one ping every 100 ms | 2.39203 to 2.6035 s | pass |
| Flap 4 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 up | host1:bond0 → host2:bond0 | 3 s | 24 at one ping every 100 ms | 2.39202 to 2.60001 s | pass |
| Flap 5 down | host1:bond0 → mac-move-host:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 down | mac-move-host:bond0 → host1:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 down | host1:bond0 → host2:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 up | host1:bond0 → mac-move-host:bond0 | 3 s | 24 at one ping every 100 ms | 2.392 to 2.60003 s | pass |
| Flap 5 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 up | mac-move-host:bond0 → host1:bond0 | 3 s | 24 at one ping every 100 ms | 2.392 to 2.59994 s | pass |
| Flap 5 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 up | host1:bond0 → host2:bond0 | 3 s | 24 at one ping every 100 ms | 2.39201 to 2.60003 s | pass |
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
- switch1:eth1 · 170 frames (85 from 52:54:00:94:99:01, 85 from 52:54:00:a3:ea:01), most in 10 s: 58, from 7.98467 s (Flap 1 up), most in 1 s: 12 · pass.
- switch2:eth1 · 170 frames (85 from 52:54:00:94:99:01, 85 from 52:54:00:a3:ea:01), most in 10 s: 58, from 7.98468 s (Flap 1 up), most in 1 s: 12 · pass.

## Bridge host entries

**pass**
- switch1 · 79 samples across 11 steps, longest interval 0.350363 s.
- switch2 · 79 samples across 11 steps, longest interval 0.350348 s.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.44189 to 33.6402 s, switch2 -0.394599 to 33.6731 s | must\_not heartbeat timeout | pass | not logged |
| Flap 1 down | switch1 4.01947 to 5.04335 s | must ether3 link down | pass | 2026-12-26T11:34:32.433108+00:00 switch1 interface,info ether3 link down |
| Flap 1 up | switch1 5.04335 to 8.06133 s | must ether3 link up | pass | 2026-12-26T11:34:33.433386+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Flap 2 down | switch1 8.06133 to 9.07998 s | must ether3 link down | pass | 2026-12-26T11:34:36.438818+00:00 switch1 interface,info ether3 link down |
| Flap 2 up | switch1 9.07998 to 12.098 s | must ether3 link up | pass | 2026-12-26T11:34:37.437070+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Flap 3 down | switch1 12.098 to 13.1165 s | must ether3 link down | pass | 2026-12-26T11:34:40.435525+00:00 switch1 interface,info ether3 link down |
| Flap 3 up | switch1 13.1165 to 16.1383 s | must ether3 link up | pass | 2026-12-26T11:34:41.438609+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Flap 4 down | switch1 16.1383 to 17.1571 s | must ether3 link down | pass | 2026-12-26T11:34:44.439132+00:00 switch1 interface,info ether3 link down |
| Flap 4 up | switch1 17.1571 to 20.1754 s | must ether3 link up | pass | 2026-12-26T11:34:45.447473+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Flap 5 down | switch1 20.1754 to 21.1943 s | must ether3 link down | pass | 2026-12-26T11:34:48.439114+00:00 switch1 interface,info ether3 link down |
| Flap 5 up | switch1 21.1943 to 29.2128 s | must ether3 link up | pass | 2026-12-26T11:34:49.439377+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.032 | test | member-flap-repeat started in lab small-mlag-mac-move |
| -0.479 | state | lab state before the test, try 1: pass |
| -0.442 | switch1 log | script,info networka member-flap-repeat start |
| -0.395 | switch2 log | script,info networka member-flap-repeat start |
| -0.393 | switch log | marker 'networka member-flap-repeat start' written on switch1, switch2 |
| -0.130 | state | check before the steps: pass |
| -0.130 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.130 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.071 | capture | started at host1:bond0 |
| -0.071 | capture | started at host1:eth1 |
| -0.070 | capture | started at host2:bond0 |
| -0.070 | capture | started at mac-move-host:bond0 |
| -0.070 | capture | started at switch1:eth1 |
| -0.070 | capture | started at switch1:eth2 |
| -0.070 | capture | started at switch2:eth1 |
| -0.016 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.012 | host2-to-mac-move-host | started from host2:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.008 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.005 | mac-move-host-to-host2 | started from mac-move-host:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.018 | quiet window | clean |
| 4.019 | state | watching bridge host entries on switch1, switch2 |
| 4.019 | step | Flap 1 down |
| 4.040 | cable | host1:eth1 set down |
| 4.043 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 3 ms |
| 4.045 | host1-to-mac-move-host | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 4.053 | mac-move-host-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 4.053 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 4.075 | switch1 log | interface,info host1 link down |
| 4.442 | switch1 log | interface,info ether3 link down |
| 5.043 | step | Flap 1 up |
| 5.058 | cable | host1:eth1 set up |
| 5.061 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 3 ms |
| 5.065 | switch1 log | interface,info host1 link up |
| 5.086 | host1-to-mac-move-host | 26 pings lost at one ping every 100 ms, traffic stopped for 2.599 to 2.809 s, reply absent at source, request absent at destination |
| 5.093 | host1-to-host2 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.808 s, reply absent at source, request absent at destination |
| 5.094 | mac-move-host-to-host1 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.599 to 2.808 s, request absent at destination |
| 5.443 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 8.061 | step | Flap 2 down |
| 8.077 | cable | host1:eth1 set down |
| 8.080 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 3 ms |
| 8.101 | host1-to-mac-move-host | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 8.109 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 8.109 | mac-move-host-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 8.145 | switch1 log | interface,info host1 link down |
| 8.448 | switch1 log | interface,info ether3 link down |
| 9.080 | step | Flap 2 up |
| 9.095 | cable | host1:eth1 set up |
| 9.098 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 3 ms |
| 9.135 | switch1 log | interface,info host1 link up |
| 9.141 | host1-to-mac-move-host | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source |
| 9.149 | mac-move-host-to-host1 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, request absent at destination |
| 9.150 | host1-to-host2 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source |
| 9.446 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 12.098 | step | Flap 3 down |
| 12.113 | cable | host1:eth1 set down |
| 12.116 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 3 ms |
| 12.157 | host1-to-mac-move-host | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 12.165 | mac-move-host-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination |
| 12.165 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 12.215 | switch1 log | interface,info host1 link down |
| 12.445 | switch1 log | interface,info ether3 link down |
| 13.116 | step | Flap 3 up |
| 13.135 | cable | host1:eth1 set up |
| 13.138 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 3 ms |
| 13.206 | switch1 log | interface,info host1 link up |
| 13.301 | host1-to-mac-move-host | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source |
| 13.306 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.499 to 2.704 s, reply absent at source |
| 13.309 | mac-move-host-to-host1 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.497 to 2.704 s, request absent at destination |
| 13.448 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 16.138 | step | Flap 4 down |
| 16.154 | cable | host1:eth1 set down |
| 16.157 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 3 ms |
| 16.175 | switch1 log | interface,info host1 link down |
| 16.448 | switch1 log | interface,info ether3 link down |
| 17.157 | step | Flap 4 up |
| 17.172 | cable | host1:eth1 set up |
| 17.175 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 3 ms |
| 17.275 | switch1 log | interface,info host1 link up |
| 17.357 | host1-to-mac-move-host | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source |
| 17.365 | mac-move-host-to-host1 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.604 s, request absent at destination |
| 17.365 | host1-to-host2 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source |
| 17.457 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 20.175 | step | Flap 5 down |
| 20.191 | cable | host1:eth1 set down |
| 20.194 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 3 ms |
| 20.245 | switch1 log | interface,info host1 link down |
| 20.448 | switch1 log | interface,info ether3 link down |
| 21.194 | step | Flap 5 up |
| 21.210 | cable | host1:eth1 set up |
| 21.212 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 3 ms |
| 21.235 | switch1 log | interface,info host1 link up |
| 21.309 | host1-to-mac-move-host | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source |
| 21.317 | host1-to-host2 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source |
| 21.317 | mac-move-host-to-host1 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, request absent at destination |
| 21.449 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.213 | step | Flap recovery |
| 32.213 | state | bridge host-entry sampling stopped |
| 32.214 | steps | last step ended |
| 33.098 | state | check after the steps: pass |
| 33.098 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 33.098 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 33.099 | streams | measurement ended; captures wait for final replies |
| 33.614 | stopped | captures and streams stopped |
| 33.640 | switch1 log | script,info networka member-flap-repeat end |
| 33.673 | switch2 log | script,info networka member-flap-repeat end |
| 33.679 | switch log | marker 'networka member-flap-repeat end' written on switch1, switch2 |
