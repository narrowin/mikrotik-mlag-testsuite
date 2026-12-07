# FAIL — peer-bond-member-loss-and-primary-reboot

Cut one member of the two-member LACP peer link, then reboot the MLAG primary before restoring that member. Measure traffic through loss, reboot and return.

- Step Reboot the primary with one peer bond member down is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Both peer bond members forwarding | host1:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both peer bond members forwarding | mac-move-host:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both peer bond members forwarding | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond member eth5 down | host1:bond0 → mac-move-host:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond member eth5 down | mac-move-host:bond0 → host1:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond member eth5 down | host1:bond0 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the primary with one peer bond member down | host1:bond0 → mac-move-host:bond0 | 5 s | 56 at one ping every 100 ms | 5.49812 to 5.70397 s | fail |
| Reboot the primary with one peer bond member down | mac-move-host:bond0 → host1:bond0 | 5 s | 55 at one ping every 100 ms | 5.51199 to 5.72102 s | fail |
| Reboot the primary with one peer bond member down | host1:bond0 → host2:bond0 | 5 s | 56 at one ping every 100 ms | 5.4978 to 5.70406 s | fail |
| Peer bond member eth5 restored | host1:bond0 → mac-move-host:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond member eth5 restored | mac-move-host:bond0 → host1:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.208011 s | pass |
| Peer bond member eth5 restored | host1:bond0 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond recovery | host1:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond recovery | mac-move-host:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Both peer bond members forwarding state** · pass
- The peer bond member selected for withdrawal forwards on both peers. · pass

**Peer bond member eth5 down state** · pass
- Both peers keep ICCP and the surviving member while ether6 has no carrier. · pass

**Reboot the primary with one peer bond member down state** · pass
- Both peers keep ICCP and the surviving member while ether6 has no carrier. · pass

**Peer bond member eth5 restored state** · pass
- The peer bond member selected for withdrawal forwards on both peers. · pass

**quiet window** · pass

- host1:bond0 → mac-move-host:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- mac-move-host:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → mac-move-host:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- mac-move-host:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch1

Reboot the primary with one peer bond member down · pass

- Uptime before dispatch was 73 s. The switch reported 11 s at +14.4082 s.
- Full lab state was pass at +21.261 s, against a 120 s limit.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Peer bond member eth5 down | switch1 8.055 to 24.3055 s, switch2 8.055 to 24.3055 s | must\_not peer link down | pass | not logged |
| Peer bond member eth5 down | switch1 8.055 to 24.3055 s, switch2 8.055 to 24.3055 s | must\_not heartbeat timeout | pass | not logged |
| Peer bond member eth5 restored | switch1 61.8765 to 69.9451 s, switch2 61.8765 to 69.9451 s | must\_not peer link down | pass | not logged |
| Peer bond member eth5 restored | switch1 61.8765 to 69.9451 s, switch2 61.8765 to 69.9451 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -7.286 | test | peer-bond-member-loss-and-primary-reboot started in lab small-bonded-peer-link |
| -6.623 | state | lab state before the test, try 1: fail |
| -1.379 | state | lab state before the test, try 2: pass |
| -1.351 | switch1 log | script,info networka peer-bond-member-loss-and-primary-reboot start |
| -1.319 | switch2 log | script,info networka peer-bond-member-loss-and-primary-reboot start |
| -1.313 | switch log | marker 'networka peer-bond-member-loss-and-primary-reboot start' written on switch1, switch2 |
| -0.320 | state | check before the steps: pass |
| -0.320 | state | Both peers run RouterOS 7.26rc1. pass |
| -0.320 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.320 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.320 | state | Both peers use the LACP bond as their peer port. pass |
| -0.320 | state | The surviving peer bond member forwards on both peers. pass |
| -0.065 | capture | started at host1:bond0 |
| -0.065 | capture | started at host2:bond0 |
| -0.065 | capture | started at mac-move-host:bond0 |
| -0.065 | capture | started at switch1:eth5 |
| -0.065 | capture | started at switch2:eth5 |
| -0.011 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.008 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.008 | quiet window | clean |
| 4.008 | step | Both peer bond members forwarding |
| 8.055 | state | Both peer bond members forwarding pass |
| 8.055 | step | Peer bond member eth5 down |
| 8.088 | cable | switch1:eth5 set down |
| 8.088 | cable | switch1:eth5 down at both ends |
| 8.755 | switch2 log | interface,info ether6 link down |
| 9.010 | switch1 log | interface,info ether6 link down |
| 24.305 | state | Peer bond member eth5 down pass |
| 24.305 | step | Reboot the primary with one peer bond member down |
| 24.389 | reboot | dispatching the reboot to switch1 |
| 24.427 | switch2 log | bridge,warning "bridge" peer rebooted |
| 24.428 | switch2 log | bridge,warning "bridge" peer link down |
| 24.430 | switch1 log | bridge,warning "bridge" peer disconnected |
| 24.431 | host1-to-mac-move-host | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 24.431 | switch1 log | bridge,warning "bridge" peer link down |
| 24.433 | reboot | switch1 command returned: accepted |
| 24.640 | host1-to-mac-move-host | 55 pings lost at one ping every 100 ms, traffic stopped for 5.498 to 5.704 s, request absent at destination |
| 24.647 | host1-to-host2 | 55 pings lost at one ping every 100 ms, traffic stopped for 5.498 to 5.704 s, request absent at destination |
| 24.647 | mac-move-host-to-host1 | 54 pings lost at one ping every 100 ms, traffic stopped for 5.512 to 5.721 s, request absent at destination |
| 26.924 | switch2 log | interface,info peer-bond link down |
| 34.184 | switch2 log | interface,info peer-bond link up |
| 39.743 | recovery | full lab state after reboot of switch1: fail |
| 40.270 | switch1 log | interface,info peer-bond link up |
| 40.282 | switch1 log | interface,info host1 link down |
| 40.283 | switch1 log | interface,info host1 link up |
| 40.288 | switch1 log | interface,info host2 link down |
| 40.290 | switch1 log | interface,info host2 link up |
| 40.647 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 40.664 | mac-move-host-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 45.650 | recovery | full lab state after reboot of switch1: pass |
| 61.876 | state | Reboot the primary with one peer bond member down pass |
| 61.876 | step | Peer bond member eth5 restored |
| 61.899 | cable | switch1:eth5 set up |
| 61.899 | cable | switch1:eth5 up at both ends |
| 62.490 | switch1 log | interface,info ether6 link up (speed 10G, full duplex) |
| 62.785 | switch2 log | interface,info ether6 link up (speed 10G, full duplex) |
| 64.479 | mac-move-host-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 69.945 | state | Peer bond member eth5 restored pass |
| 69.945 | step | Peer bond recovery |
| 72.945 | steps | last step ended |
| 74.451 | state | check after the steps: pass |
| 74.451 | state | Both peers run RouterOS 7.26rc1. pass |
| 74.451 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 74.451 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 74.451 | state | Both peers use the LACP bond as their peer port. pass |
| 74.451 | state | The surviving peer bond member forwards on both peers. pass |
| 74.451 | streams | measurement ended; captures wait for final replies |
| 74.963 | stopped | captures and streams stopped |
| 74.984 | switch1 log | script,info networka peer-bond-member-loss-and-primary-reboot end |
| 75.011 | switch2 log | script,info networka peer-bond-member-loss-and-primary-reboot end |
| 75.011 | switch log | marker 'networka peer-bond-member-loss-and-primary-reboot end' written on switch1, switch2 |
