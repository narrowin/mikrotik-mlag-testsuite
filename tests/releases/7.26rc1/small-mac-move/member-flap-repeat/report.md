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
| Flap 1 up | host1:bond0 → mac-move-host:bond0 | 3 s | 25 at one ping every 100 ms | 2.49602 to 2.70404 s | pass |
| Flap 1 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 up | mac-move-host:bond0 → host1:bond0 | 3 s | 25 at one ping every 100 ms | 2.49602 to 2.70304 s | pass |
| Flap 1 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 1 up | host1:bond0 → host2:bond0 | 3 s | 24 at one ping every 100 ms | 2.393 to 2.599 s | pass |
| Flap 2 down | host1:bond0 → mac-move-host:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208013 s | pass |
| Flap 2 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 down | mac-move-host:bond0 → host1:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.20801 s | pass |
| Flap 2 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 down | host1:bond0 → host2:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.207998 s | pass |
| Flap 2 up | host1:bond0 → mac-move-host:bond0 | 3 s | 25 at one ping every 100 ms | 2.49603 to 2.70436 s | pass |
| Flap 2 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 up | mac-move-host:bond0 → host1:bond0 | 3 s | 25 at one ping every 100 ms | 2.49498 to 2.70405 s | pass |
| Flap 2 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 2 up | host1:bond0 → host2:bond0 | 3 s | 24 at one ping every 100 ms | 2.39201 to 2.60001 s | pass |
| Flap 3 down | host1:bond0 → mac-move-host:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.207994 s | pass |
| Flap 3 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 3 down | mac-move-host:bond0 → host1:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.207022 s | pass |
| Flap 3 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 3 down | host1:bond0 → host2:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.207993 s | pass |
| Flap 3 up | host1:bond0 → mac-move-host:bond0 | 3 s | 26 at one ping every 100 ms | 2.6 to 2.80802 s | pass |
| Flap 3 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 3 up | mac-move-host:bond0 → host1:bond0 | 3 s | 26 at one ping every 100 ms | 2.6 to 2.80802 s | pass |
| Flap 3 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 3 up | host1:bond0 → host2:bond0 | 3 s | 25 at one ping every 100 ms | 2.49602 to 2.70401 s | pass |
| Flap 4 down | host1:bond0 → mac-move-host:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 down | mac-move-host:bond0 → host1:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 down | host1:bond0 → host2:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 up | host1:bond0 → mac-move-host:bond0 | 3 s | 26 at one ping every 100 ms | 2.59901 to 2.808 s | pass |
| Flap 4 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 up | mac-move-host:bond0 → host1:bond0 | 3 s | 26 at one ping every 100 ms | 2.60002 to 2.8079 s | pass |
| Flap 4 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 4 up | host1:bond0 → host2:bond0 | 3 s | 25 at one ping every 100 ms | 2.49702 to 2.70298 s | pass |
| Flap 5 down | host1:bond0 → mac-move-host:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 down | mac-move-host:bond0 → host1:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 down | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 down | host1:bond0 → host2:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 up | host1:bond0 → mac-move-host:bond0 | 3 s | 25 at one ping every 100 ms | 2.49699 to 2.70304 s | pass |
| Flap 5 up | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 up | mac-move-host:bond0 → host1:bond0 | 3 s | 25 at one ping every 100 ms | 2.49601 to 2.70403 s | pass |
| Flap 5 up | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap 5 up | host1:bond0 → host2:bond0 | 3 s | 24 at one ping every 100 ms | 2.39201 to 2.6 s | pass |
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
- switch1 · 79 samples across 11 steps, longest interval 0.350126 s.
- switch2 · 79 samples across 11 steps, longest interval 0.350347 s.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.898535 to 33.9415 s, switch2 -0.864471 to 33.9683 s | must\_not heartbeat timeout | pass | not logged |
| Flap 1 down | switch1 3.93967 to 4.95828 s | must ether3 link down | pass | 2026-12-07T17:26:06.964066+00:00 switch1 interface,info ether3 link down |
| Flap 1 up | switch1 4.95828 to 7.97344 s | must ether3 link up | pass | 2026-12-07T17:26:07.964741+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Flap 2 down | switch1 7.97344 to 8.98898 s | must ether3 link down | pass | 2026-12-07T17:26:10.964991+00:00 switch1 interface,info ether3 link down |
| Flap 2 up | switch1 8.98898 to 12.0042 s | must ether3 link up | pass | 2026-12-07T17:26:11.966987+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Flap 3 down | switch1 12.0042 to 13.0191 s | must ether3 link down | pass | 2026-12-07T17:26:14.976496+00:00 switch1 interface,info ether3 link down |
| Flap 3 up | switch1 13.0191 to 16.0341 s | must ether3 link up | pass | 2026-12-07T17:26:15.976475+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Flap 4 down | switch1 16.0341 to 17.0491 s | must ether3 link down | pass | 2026-12-07T17:26:18.976566+00:00 switch1 interface,info ether3 link down |
| Flap 4 up | switch1 17.0491 to 20.0647 s | must ether3 link up | pass | 2026-12-07T17:26:19.969351+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Flap 5 down | switch1 20.0647 to 21.0803 s | must ether3 link down | pass | 2026-12-07T17:26:22.979374+00:00 switch1 interface,info ether3 link down |
| Flap 5 up | switch1 21.0803 to 29.0956 s | must ether3 link up | pass | 2026-12-07T17:26:23.988153+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.452 | test | member-flap-repeat started in lab small-mlag-mac-move |
| -0.926 | state | lab state before the test, try 1: pass |
| -0.899 | switch1 log | script,info networka member-flap-repeat start |
| -0.864 | switch2 log | script,info networka member-flap-repeat start |
| -0.860 | switch log | marker 'networka member-flap-repeat start' written on switch1, switch2 |
| -0.120 | state | check before the steps: pass |
| -0.120 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.120 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.066 | capture | started at host1:bond0 |
| -0.066 | capture | started at host1:eth1 |
| -0.066 | capture | started at host2:bond0 |
| -0.066 | capture | started at mac-move-host:bond0 |
| -0.065 | capture | started at switch1:eth2 |
| -0.012 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.009 | host2-to-mac-move-host | started from host2:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.007 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.004 | mac-move-host-to-host2 | started from mac-move-host:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.939 | quiet window | clean |
| 3.939 | state | watching bridge host entries on switch1, switch2 |
| 3.940 | step | Flap 1 down |
| 3.956 | cable | host1:eth1 set down |
| 3.958 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 3.977 | switch1 log | interface,info host1 link down |
| 4.532 | switch1 log | interface,info ether3 link down |
| 4.958 | step | Flap 1 up |
| 4.971 | cable | host1:eth1 set up |
| 4.973 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 5.077 | switch1 log | interface,info host1 link up |
| 5.089 | host1-to-mac-move-host | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source |
| 5.089 | mac-move-host-to-host1 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.703 s, request absent at destination |
| 5.097 | host1-to-host2 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.393 to 2.599 s, reply absent at source |
| 5.533 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 7.973 | step | Flap 2 down |
| 7.986 | cable | host1:eth1 set down |
| 7.989 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 8.001 | host1-to-mac-move-host | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 8.001 | mac-move-host-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 8.009 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 8.047 | switch1 log | interface,info host1 link down |
| 8.533 | switch1 log | interface,info ether3 link down |
| 8.989 | step | Flap 2 up |
| 9.002 | cable | host1:eth1 set up |
| 9.004 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 9.037 | switch1 log | interface,info host1 link up |
| 9.041 | host1-to-mac-move-host | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source |
| 9.042 | mac-move-host-to-host1 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.495 to 2.704 s, request absent at destination |
| 9.049 | host1-to-host2 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source |
| 9.535 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 12.004 | step | Flap 3 down |
| 12.017 | cable | host1:eth1 set down |
| 12.019 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 12.057 | host1-to-mac-move-host | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 12.057 | mac-move-host-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination |
| 12.065 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 12.117 | switch1 log | interface,info host1 link down |
| 12.545 | switch1 log | interface,info ether3 link down |
| 13.019 | step | Flap 3 up |
| 13.032 | cable | host1:eth1 set up |
| 13.034 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 13.107 | switch1 log | interface,info host1 link up |
| 13.201 | host1-to-mac-move-host | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.808 s, reply absent at source |
| 13.201 | mac-move-host-to-host1 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.808 s, request absent at destination |
| 13.209 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source |
| 13.545 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 16.034 | step | Flap 4 down |
| 16.047 | cable | host1:eth1 set down |
| 16.049 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 16.077 | switch1 log | interface,info host1 link down |
| 16.545 | switch1 log | interface,info ether3 link down |
| 17.049 | step | Flap 4 up |
| 17.062 | cable | host1:eth1 set up |
| 17.065 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 17.067 | switch1 log | interface,info host1 link up |
| 17.153 | mac-move-host-to-host1 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.808 s, request absent at destination |
| 17.154 | host1-to-mac-move-host | 26 pings lost at one ping every 100 ms, traffic stopped for 2.599 to 2.808 s, reply absent at source |
| 17.161 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.497 to 2.703 s, reply absent at source |
| 17.538 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 20.065 | step | Flap 5 down |
| 20.078 | cable | host1:eth1 set down |
| 20.080 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 20.147 | switch1 log | interface,info host1 link down |
| 20.548 | switch1 log | interface,info ether3 link down |
| 21.080 | step | Flap 5 up |
| 21.093 | cable | host1:eth1 set up |
| 21.095 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 3 ms |
| 21.137 | switch1 log | interface,info host1 link up |
| 21.209 | host1-to-mac-move-host | 25 pings lost at one ping every 100 ms, traffic stopped for 2.497 to 2.703 s, reply absent at source |
| 21.209 | mac-move-host-to-host1 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, request absent at destination |
| 21.217 | host1-to-host2 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source |
| 21.556 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.096 | step | Flap recovery |
| 32.096 | state | bridge host-entry sampling stopped |
| 32.096 | steps | last step ended |
| 33.411 | state | check after the steps: pass |
| 33.411 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 33.411 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 33.411 | streams | measurement ended; captures wait for final replies |
| 33.920 | stopped | captures and streams stopped |
| 33.941 | switch1 log | script,info networka member-flap-repeat end |
| 33.968 | switch2 log | script,info networka member-flap-repeat end |
| 33.976 | switch log | marker 'networka member-flap-repeat end' written on switch1, switch2 |
