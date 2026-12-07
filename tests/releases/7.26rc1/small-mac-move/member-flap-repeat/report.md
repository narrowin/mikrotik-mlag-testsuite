# PASS — member-flap-repeat

Flap the cable from host1 to switch1 five times. Measure each flap and check that the streams that do not cross this cable keep delivering.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Flap 1 down | host1:bond0 → mac-move-host:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 down | mac-move-host:bond0 → host1:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.207027 s | pass |
| Flap 1 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 down | host1:bond0 → host2:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 up | host1:bond0 → mac-move-host:bond0 | 3 s | 26 at one ping every 100 ms | 2.60003 to 2.80801 s | pass |
| Flap 1 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 up | mac-move-host:bond0 → host1:bond0 | 3 s | 26 at one ping every 100 ms | 2.60003 to 2.80801 s | pass |
| Flap 1 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 up | host1:bond0 → host2:bond0 | 3 s | 26 at one ping every 100 ms | 2.60001 to 2.80803 s | pass |
| Flap 2 down | host1:bond0 → mac-move-host:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.207979 s | pass |
| Flap 2 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 down | mac-move-host:bond0 → host1:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.207957 s | pass |
| Flap 2 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 down | host1:bond0 → host2:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.207989 s | pass |
| Flap 2 up | host1:bond0 → mac-move-host:bond0 | 3 s | 26 at one ping every 100 ms | 2.60001 to 2.80705 s | pass |
| Flap 2 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 up | mac-move-host:bond0 → host1:bond0 | 3 s | 26 at one ping every 100 ms | 2.6 to 2.80803 s | pass |
| Flap 2 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 up | host1:bond0 → host2:bond0 | 3 s | 26 at one ping every 100 ms | 2.60001 to 2.80801 s | pass |
| Flap 3 down | host1:bond0 → mac-move-host:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.207998 s | pass |
| Flap 3 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 3 down | mac-move-host:bond0 → host1:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.207998 s | pass |
| Flap 3 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 3 down | host1:bond0 → host2:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208996 s | pass |
| Flap 3 up | host1:bond0 → mac-move-host:bond0 | 3 s | 25 at one ping every 100 ms | 2.49614 to 2.70403 s | pass |
| Flap 3 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 3 up | mac-move-host:bond0 → host1:bond0 | 3 s | 25 at one ping every 100 ms | 2.49603 to 2.70403 s | pass |
| Flap 3 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 3 up | host1:bond0 → host2:bond0 | 3 s | 25 at one ping every 100 ms | 2.49601 to 2.70401 s | pass |
| Flap 4 down | host1:bond0 → mac-move-host:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208004 s | pass |
| Flap 4 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 down | mac-move-host:bond0 → host1:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208004 s | pass |
| Flap 4 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 down | host1:bond0 → host2:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208002 s | pass |
| Flap 4 up | host1:bond0 → mac-move-host:bond0 | 3 s | 25 at one ping every 100 ms | 2.49594 to 2.704 s | pass |
| Flap 4 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 up | mac-move-host:bond0 → host1:bond0 | 3 s | 25 at one ping every 100 ms | 2.49599 to 2.70303 s | pass |
| Flap 4 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 up | host1:bond0 → host2:bond0 | 3 s | 25 at one ping every 100 ms | 2.496 to 2.704 s | pass |
| Flap 5 down | host1:bond0 → mac-move-host:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 down | mac-move-host:bond0 → host1:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 down | host1:bond0 → host2:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 up | host1:bond0 → mac-move-host:bond0 | 3 s | 24 at one ping every 100 ms | 2.39201 to 2.60317 s | pass |
| Flap 5 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 up | mac-move-host:bond0 → host1:bond0 | 3 s | 24 at one ping every 100 ms | 2.39201 to 2.60316 s | pass |
| Flap 5 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 up | host1:bond0 → host2:bond0 | 3 s | 25 at one ping every 100 ms | 2.49601 to 2.70399 s | pass |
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
- switch1 · 79 samples across 11 steps, longest interval 0.35014 s.
- switch2 · 79 samples across 11 steps, longest interval 0.350191 s.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.91414 to 34.0911 s, switch2 -0.870825 to 34.1225 s | must\_not heartbeat timeout | pass | not logged |
| Flap 1 down | switch1 4.02257 to 5.04661 s | must ether3 link down | pass | 2026-12-07T21:08:02.032126+00:00 switch1 interface,info ether3 link down |
| Flap 1 up | switch1 5.04661 to 8.06517 s | must ether3 link up | pass | 2026-12-07T21:08:03.036543+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Flap 2 down | switch1 8.06517 to 9.08395 s | must ether3 link down | pass | 2026-12-07T21:08:06.038471+00:00 switch1 interface,info ether3 link down |
| Flap 2 up | switch1 9.08395 to 12.1024 s | must ether3 link up | pass | 2026-12-07T21:08:07.036691+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Flap 3 down | switch1 12.1024 to 13.1221 s | must ether3 link down | pass | 2026-12-07T21:08:10.039414+00:00 switch1 interface,info ether3 link down |
| Flap 3 up | switch1 13.1221 to 16.1434 s | must ether3 link up | pass | 2026-12-07T21:08:11.039911+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Flap 4 down | switch1 16.1434 to 17.1627 s | must ether3 link down | pass | 2026-12-07T21:08:14.036745+00:00 switch1 interface,info ether3 link down |
| Flap 4 up | switch1 17.1627 to 20.1875 s | must ether3 link up | pass | 2026-12-07T21:08:15.039463+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Flap 5 down | switch1 20.1875 to 21.2066 s | must ether3 link down | pass | 2026-12-07T21:08:18.039239+00:00 switch1 interface,info ether3 link down |
| Flap 5 up | switch1 21.2066 to 29.2259 s | must ether3 link up | pass | 2026-12-07T21:08:19.033790+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.492 | test | member-flap-repeat started in lab small-mlag-mac-move |
| -0.947 | state | lab state before the test, try 1: pass |
| -0.914 | switch1 log | script,info networka member-flap-repeat start |
| -0.871 | switch2 log | script,info networka member-flap-repeat start |
| -0.861 | switch log | marker 'networka member-flap-repeat start' written on switch1, switch2 |
| -0.125 | state | check before the steps: pass |
| -0.125 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.125 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.069 | capture | started at host1:bond0 |
| -0.069 | capture | started at host1:eth1 |
| -0.069 | capture | started at host2:bond0 |
| -0.069 | capture | started at mac-move-host:bond0 |
| -0.069 | capture | started at switch1:eth2 |
| -0.015 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.011 | host2-to-mac-move-host | started from host2:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.008 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.005 | mac-move-host-to-host2 | started from mac-move-host:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.022 | quiet window | clean |
| 4.022 | state | watching bridge host entries on switch1, switch2 |
| 4.023 | step | Flap 1 down |
| 4.043 | cable | host1:eth1 set down |
| 4.045 | switch1 log | interface,info host1 link down |
| 4.046 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 3 ms |
| 4.047 | mac-move-host-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination |
| 4.250 | switch1 log | interface,info ether3 link down |
| 5.047 | step | Flap 1 up |
| 5.062 | cable | host1:eth1 set up |
| 5.065 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 3 ms |
| 5.145 | switch1 log | interface,info host1 link up |
| 5.191 | host1-to-mac-move-host | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.808 s, reply absent at source |
| 5.191 | mac-move-host-to-host1 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.808 s, request absent at destination |
| 5.199 | host1-to-host2 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.808 s, reply absent at source |
| 5.255 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 8.065 | step | Flap 2 down |
| 8.081 | cable | host1:eth1 set down |
| 8.084 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 3 ms |
| 8.103 | host1-to-mac-move-host | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 8.103 | mac-move-host-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 8.111 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 8.115 | switch1 log | interface,info host1 link down |
| 8.257 | switch1 log | interface,info ether3 link down |
| 9.084 | step | Flap 2 up |
| 9.100 | cable | host1:eth1 set up |
| 9.102 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 3 ms |
| 9.105 | switch1 log | interface,info host1 link up |
| 9.143 | mac-move-host-to-host1 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.808 s, request absent at destination |
| 9.143 | host1-to-mac-move-host | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.807 s, reply absent at source |
| 9.151 | host1-to-host2 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.808 s, reply absent at source |
| 9.255 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 12.102 | step | Flap 3 down |
| 12.119 | cable | host1:eth1 set down |
| 12.122 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 3 ms |
| 12.159 | host1-to-mac-move-host | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 12.159 | mac-move-host-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 12.167 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 12.185 | switch1 log | interface,info host1 link down |
| 12.258 | switch1 log | interface,info ether3 link down |
| 13.122 | step | Flap 3 up |
| 13.140 | cable | host1:eth1 set up |
| 13.143 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 3 ms |
| 13.175 | switch1 log | interface,info host1 link up |
| 13.199 | host1-to-mac-move-host | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source |
| 13.199 | mac-move-host-to-host1 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, request absent at destination |
| 13.207 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source |
| 13.258 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 16.143 | step | Flap 4 down |
| 16.160 | cable | host1:eth1 set down |
| 16.163 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 3 ms |
| 16.215 | mac-move-host-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 16.215 | host1-to-mac-move-host | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 16.223 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 16.255 | switch1 log | interface,info ether3 link down |
| 16.255 | switch1 log | interface,info host1 link down |
| 17.163 | step | Flap 4 up |
| 17.184 | cable | host1:eth1 set up |
| 17.187 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 3 ms |
| 17.245 | switch1 log | interface,info host1 link up |
| 17.255 | mac-move-host-to-host1 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.703 s, request absent at destination |
| 17.255 | host1-to-mac-move-host | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source, request absent at destination |
| 17.258 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 17.263 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source, request absent at destination |
| 20.187 | step | Flap 5 down |
| 20.204 | cable | host1:eth1 set down |
| 20.206 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 3 ms |
| 20.215 | switch1 log | interface,info host1 link down |
| 20.257 | switch1 log | interface,info ether3 link down |
| 21.207 | step | Flap 5 up |
| 21.223 | cable | host1:eth1 set up |
| 21.226 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 3 ms |
| 21.252 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 21.315 | switch1 log | interface,info host1 link up |
| 21.319 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source, request absent at destination |
| 21.415 | host1-to-mac-move-host | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.603 s, reply absent at source, request absent at destination |
| 21.415 | mac-move-host-to-host1 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.603 s, request absent at destination |
| 29.226 | step | Flap recovery |
| 32.226 | state | bridge host-entry sampling stopped |
| 32.227 | steps | last step ended |
| 33.546 | state | check after the steps: pass |
| 33.546 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 33.546 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 33.547 | streams | measurement ended; captures wait for final replies |
| 34.061 | stopped | captures and streams stopped |
| 34.091 | switch1 log | script,info networka member-flap-repeat end |
| 34.122 | switch2 log | script,info networka member-flap-repeat end |
| 34.126 | switch log | marker 'networka member-flap-repeat end' written on switch1, switch2 |
