# FAIL — member-flap-repeat

Flap the cable from host1 to switch1 five times. Measure each flap and check that the streams that do not cross this cable keep delivering.

- Step Flap 4 down is error.
- Step Flap 4 up is fail.
- Step Flap 5 down is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Flap 1 down | host1:bond0 → mac-move-host:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208013 s | pass |
| Flap 1 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 down | mac-move-host:bond0 → host1:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 down | host1:bond0 → host2:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 down | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 up | host1:bond0 → mac-move-host:bond0 | 3 s | 24 at one ping every 100 ms | 2.392 to 2.6 s | pass |
| Flap 1 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 up | mac-move-host:bond0 → host1:bond0 | 3 s | 24 at one ping every 100 ms | 2.39202 to 2.60101 s | pass |
| Flap 1 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 up | host1:bond0 → host2:bond0 | 3 s | 24 at one ping every 100 ms | 2.39202 to 2.60002 s | pass |
| Flap 1 up | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 down | host1:bond0 → mac-move-host:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.209005 s | pass |
| Flap 2 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 down | mac-move-host:bond0 → host1:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208008 s | pass |
| Flap 2 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 down | host1:bond0 → host2:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 down | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 up | host1:bond0 → mac-move-host:bond0 | 3 s | 24 at one ping every 100 ms | 2.39201 to 2.59903 s | pass |
| Flap 2 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 up | mac-move-host:bond0 → host1:bond0 | 3 s | 24 at one ping every 100 ms | 2.392 to 2.60001 s | pass |
| Flap 2 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 up | host1:bond0 → host2:bond0 | 3 s | 24 at one ping every 100 ms | 2.393 to 2.59901 s | pass |
| Flap 2 up | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 3 down | host1:bond0 → mac-move-host:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208006 s | pass |
| Flap 3 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 3 down | mac-move-host:bond0 → host1:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208002 s | pass |
| Flap 3 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 3 down | host1:bond0 → host2:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208012 s | pass |
| Flap 3 down | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 3 up | host1:bond0 → mac-move-host:bond0 | 3 s | 25 at one ping every 100 ms | 2.49885 to 2.70302 s | pass |
| Flap 3 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 3 up | mac-move-host:bond0 → host1:bond0 | 3 s | 25 at one ping every 100 ms | 2.49601 to 2.704 s | pass |
| Flap 3 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 3 up | host1:bond0 → host2:bond0 | 3 s | 25 at one ping every 100 ms | 2.496 to 2.70299 s | pass |
| Flap 3 up | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 down | host1:bond0 → mac-move-host:bond0 | 3 s | Diagnostic only: 1 pings recorded lost, 10 sent in this step (configured interval 100 ms) | 0 to 3.19019 s (diagnostic) | error. Sender cadence was invalid in this step. |
| Flap 4 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 down | mac-move-host:bond0 → host1:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208006 s | pass |
| Flap 4 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 down | host1:bond0 → host2:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208016 s | pass |
| Flap 4 down | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 up | host1:bond0 → mac-move-host:bond0 | 3 s | Diagnostic only: 0 pings recorded lost, 0 sent in this step (configured interval 100 ms) | error | error. No sender pings were captured in this step. |
| Flap 4 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 up | mac-move-host:bond0 → host1:bond0 | 3 s | 30 at one ping every 100 ms | 3.01602 to 3.22402 s | fail |
| Flap 4 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 up | host1:bond0 → host2:bond0 | 3 s | 25 at one ping every 100 ms | 2.49601 to 2.70402 s | pass |
| Flap 4 up | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 down | host1:bond0 → mac-move-host:bond0 | 3 s | Diagnostic only: 0 pings recorded lost, 9 sent in this step (configured interval 100 ms) | error | error. Sender cadence was invalid in this step. |
| Flap 5 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 down | mac-move-host:bond0 → host1:bond0 | 3 s | 30 at one ping every 100 ms | 3.01602 to 3.22402 s | fail |
| Flap 5 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 down | host1:bond0 → host2:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208008 s | pass |
| Flap 5 down | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 up | host1:bond0 → mac-move-host:bond0 | 3 s | 24 at one ping every 100 ms | 2.39202 to 2.59906 s | pass |
| Flap 5 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 up | mac-move-host:bond0 → host1:bond0 | 3 s | 25 at one ping every 100 ms | 2.496 to 2.70401 s | pass |
| Flap 5 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 up | host1:bond0 → host2:bond0 | 3 s | 25 at one ping every 100 ms | 2.49602 to 2.704 s | pass |
| Flap 5 up | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap recovery | host1:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap recovery | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap recovery | mac-move-host:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap recovery | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap recovery | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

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
- switch1:eth1 · 166 frames (83 from 52:54:00:eb:01:01, 83 from 52:54:00:f0:f5:01), most in 10 s: 56, from 2.36457 s (quiet window), most in 1 s: 12 · pass.
- switch2:eth1 · 166 frames (83 from 52:54:00:eb:01:01, 83 from 52:54:00:f0:f5:01), most in 10 s: 56, from 2.36458 s (quiet window), most in 1 s: 12 · pass.

## Bridge host entries

**pass**
- switch1 · 79 samples across 11 steps, longest interval 0.350116 s.
- switch2 · 79 samples across 11 steps, longest interval 0.350151 s.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.437751 to 33.6734 s, switch2 -0.400472 to 33.7182 s | must\_not heartbeat timeout | pass | not logged |
| Flap 1 down | switch1 4.09889 to 5.11714 s | must ether3 link down | pass | 2026-12-26T13:06:44.096299+00:00 switch1 interface,info ether3 link down |
| Flap 1 up | switch1 5.11714 to 8.13255 s | must ether3 link up | pass | 2026-12-26T13:06:45.094799+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Flap 2 down | switch1 8.13255 to 9.14768 s | must ether3 link down | pass | 2026-12-26T13:06:48.096002+00:00 switch1 interface,info ether3 link down |
| Flap 2 up | switch1 9.14768 to 12.1634 s | must ether3 link up | pass | 2026-12-26T13:06:49.096022+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Flap 3 down | switch1 12.1634 to 13.1791 s | must ether3 link down | pass | 2026-12-26T13:06:52.097079+00:00 switch1 interface,info ether3 link down |
| Flap 3 up | switch1 13.1791 to 16.1944 s | must ether3 link up | pass | 2026-12-26T13:06:53.097335+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Flap 4 down | switch1 16.1944 to 17.2101 s | must ether3 link down | pass | 2026-12-26T13:06:56.096931+00:00 switch1 interface,info ether3 link down |
| Flap 4 up | switch1 17.2101 to 20.2254 s | must ether3 link up | pass | 2026-12-26T13:06:57.097255+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Flap 5 down | switch1 20.2254 to 21.2408 s | must ether3 link down | pass | 2026-12-26T13:07:00.096989+00:00 switch1 interface,info ether3 link down |
| Flap 5 up | switch1 21.2408 to 29.2575 s | must ether3 link up | pass | 2026-12-26T13:07:01.097100+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.983 | test | member-flap-repeat started in lab small-mlag-mac-move |
| -0.459 | state | lab state before the test, try 1: pass |
| -0.438 | switch1 log | script,info networka member-flap-repeat start |
| -0.400 | switch2 log | script,info networka member-flap-repeat start |
| -0.393 | switch log | marker 'networka member-flap-repeat start' written on switch1, switch2 |
| -0.133 | state | check before the steps: pass |
| -0.133 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.133 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.075 | capture | started at host1:bond0 |
| -0.075 | capture | started at host1:eth1 |
| -0.075 | capture | started at host1:via-switch2 |
| -0.075 | capture | started at host2:bond0 |
| -0.075 | capture | started at mac-move-host:bond0 |
| -0.074 | capture | started at switch1:eth1 |
| -0.074 | capture | started at switch1:eth2 |
| -0.074 | capture | started at switch2:eth1 |
| -0.020 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.017 | host2-to-mac-move-host | started from host2:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.013 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.009 | mac-move-host-to-host2 | started from mac-move-host:bond0 to host2:bond0 at 10.110.0.12 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.098 | quiet window | clean |
| 4.098 | state | watching bridge host entries on switch1, switch2 |
| 4.099 | step | Flap 1 down |
| 4.115 | cable | host1:eth1 set down |
| 4.117 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 4.142 | switch1 log | interface,info host1 link down |
| 4.143 | host1-to-mac-move-host | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 4.324 | switch1 log | interface,info ether3 link down |
| 5.117 | step | Flap 1 up |
| 5.130 | cable | host1:eth1 set up |
| 5.132 | switch1 log | interface,info host1 link up |
| 5.132 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 5.183 | host1-to-mac-move-host | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source |
| 5.191 | mac-move-host-to-host1 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.601 s, request absent at destination |
| 5.199 | host1-to-host2 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source |
| 5.322 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 8.133 | step | Flap 2 down |
| 8.145 | cable | host1:eth1 set down |
| 8.147 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 8.199 | host1-to-mac-move-host | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 8.207 | mac-move-host-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 8.212 | switch1 log | interface,info host1 link down |
| 8.323 | switch1 log | interface,info ether3 link down |
| 9.148 | step | Flap 2 up |
| 9.161 | cable | host1:eth1 set up |
| 9.163 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 9.202 | switch1 log | interface,info host1 link up |
| 9.239 | host1-to-mac-move-host | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.599 s, reply absent at source, request absent at destination |
| 9.247 | mac-move-host-to-host1 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, request absent at destination |
| 9.255 | host1-to-host2 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.393 to 2.599 s, reply absent at source, request absent at destination |
| 9.323 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 12.163 | step | Flap 3 down |
| 12.176 | cable | host1:eth1 set down |
| 12.179 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 12.255 | host1-to-mac-move-host | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 12.263 | mac-move-host-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 12.267 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 12.282 | switch1 log | interface,info host1 link down |
| 12.324 | switch1 log | interface,info ether3 link down |
| 13.179 | step | Flap 3 up |
| 13.192 | cable | host1:eth1 set up |
| 13.194 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 13.272 | switch1 log | interface,info host1 link up |
| 13.292 | host1-to-mac-move-host | 25 pings lost at one ping every 100 ms, traffic stopped for 2.499 to 2.703 s, reply absent at source |
| 13.303 | mac-move-host-to-host1 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, request absent at destination |
| 13.311 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.703 s, reply absent at source |
| 13.325 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 16.194 | step | Flap 4 down |
| 16.207 | host1-to-mac-move-host | Diagnostic only: 1 pings recorded lost (configured interval 100 ms), observed outage bounds 0 to 0.208985 s, reply absent at source |
| 16.208 | cable | host1:eth1 set down |
| 16.210 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 16.215 | mac-move-host-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 16.223 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 16.242 | switch1 log | interface,info host1 link down |
| 16.324 | switch1 log | interface,info ether3 link down |
| 17.143 | host1-to-mac-move-host | Diagnostic only: 0 pings recorded lost (configured interval 100 ms), observed outage bounds 0 to 3.19019 s, not sent |
| 17.210 | step | Flap 4 up |
| 17.223 | cable | host1:eth1 set up |
| 17.225 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 17.232 | switch1 log | interface,info host1 link up |
| 17.255 | mac-move-host-to-host1 | 30 pings lost at one ping every 100 ms, traffic stopped for 3.016 to 3.224 s, reply absent at destination, request absent at destination |
| 17.263 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source |
| 17.325 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 20.225 | step | Flap 5 down |
| 20.238 | cable | host1:eth1 set down |
| 20.241 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 20.279 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 20.312 | switch1 log | interface,info host1 link down |
| 20.324 | switch1 log | interface,info ether3 link down |
| 21.241 | step | Flap 5 up |
| 21.254 | cable | host1:eth1 set up |
| 21.257 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 3 ms |
| 21.302 | switch1 log | interface,info host1 link up |
| 21.311 | mac-move-host-to-host1 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, request absent at destination |
| 21.319 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source |
| 21.324 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 21.375 | host1-to-mac-move-host | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.599 s, reply absent at source |
| 29.257 | step | Flap recovery |
| 32.258 | state | bridge host-entry sampling stopped |
| 32.258 | steps | last step ended |
| 33.131 | state | check after the steps: pass |
| 33.131 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 33.131 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 33.131 | streams | measurement ended; captures wait for final replies |
| 33.646 | stopped | captures and streams stopped |
| 33.673 | switch1 log | script,info networka member-flap-repeat end |
| 33.718 | switch2 log | script,info networka member-flap-repeat end |
| 33.722 | switch log | marker 'networka member-flap-repeat end' written on switch1, switch2 |
