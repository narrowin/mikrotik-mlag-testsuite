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
| Reboot the primary with one peer bond member down | host1:bond0 → mac-move-host:bond0 | 5 s | 134 at one ping every 100 ms | 13.12 to 14.3839 s | fail |
| Reboot the primary with one peer bond member down | mac-move-host:bond0 → host1:bond0 | 5 s | 127 at one ping every 100 ms | 12.584 to 14.3844 s | fail |
| Reboot the primary with one peer bond member down | host1:bond0 → host2:bond0 | 5 s | 129 at one ping every 100 ms | 13.12 to 14.3834 s | fail |
| Peer bond member eth5 restored | host1:bond0 → mac-move-host:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.207998 s | pass |
| Peer bond member eth5 restored | mac-move-host:bond0 → host1:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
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

- Uptime before dispatch was 73 s. The switch reported 10 s at +12.3145 s.
- Full lab state was pass at +19.1431 s, against a 120 s limit.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Peer bond member eth5 down | switch1 7.97 to 24.2136 s, switch2 7.97 to 24.2136 s | must\_not peer link down | pass | not logged |
| Peer bond member eth5 down | switch1 7.97 to 24.2136 s, switch2 7.97 to 24.2136 s | must\_not heartbeat timeout | pass | not logged |
| Peer bond member eth5 restored | switch1 59.6629 to 67.7258 s, switch2 59.6629 to 67.7258 s | must\_not peer link down | pass | not logged |
| Peer bond member eth5 restored | switch1 59.6629 to 67.7258 s, switch2 59.6629 to 67.7258 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -7.188 | test | peer-bond-member-loss-and-primary-reboot started in lab small-bonded-peer-link |
| -6.584 | state | lab state before the test, try 1: fail |
| -1.342 | state | lab state before the test, try 2: pass |
| -1.313 | switch1 log | script,info networka peer-bond-member-loss-and-primary-reboot start |
| -1.274 | switch2 log | script,info networka peer-bond-member-loss-and-primary-reboot start |
| -1.266 | switch log | marker 'networka peer-bond-member-loss-and-primary-reboot start' written on switch1, switch2 |
| -0.269 | state | check before the steps: pass |
| -0.269 | state | Both peers run RouterOS 7.26rc2. pass |
| -0.269 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.269 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.269 | state | Both peers use the LACP bond as their peer port. pass |
| -0.269 | state | The surviving peer bond member forwards on both peers. pass |
| -0.066 | capture | started at host1:bond0 |
| -0.066 | capture | started at host2:bond0 |
| -0.066 | capture | started at mac-move-host:bond0 |
| -0.066 | capture | started at switch1:eth5 |
| -0.066 | capture | started at switch2:eth5 |
| -0.013 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.010 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.924 | quiet window | clean |
| 3.925 | step | Both peer bond members forwarding |
| 7.970 | state | Both peer bond members forwarding pass |
| 7.970 | step | Peer bond member eth5 down |
| 7.993 | cable | switch1:eth5 set down |
| 7.993 | cable | switch1:eth5 down at both ends |
| 8.235 | switch1 log | interface,info ether6 link down |
| 8.384 | switch2 log | interface,info ether6 link down |
| 24.214 | state | Peer bond member eth5 down pass |
| 24.214 | step | Reboot the primary with one peer bond member down |
| 24.300 | reboot | dispatching the reboot to switch1 |
| 24.330 | switch2 log | bridge,warning "bridge" peer rebooted |
| 24.330 | mac-move-host-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 24.331 | host1-to-mac-move-host | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination |
| 24.331 | switch2 log | bridge,warning "bridge" peer link down |
| 24.332 | switch1 log | bridge,warning "bridge" peer disconnected |
| 24.333 | switch1 log | bridge,warning "bridge" peer link down |
| 24.334 | reboot | switch1 command returned: accepted |
| 24.542 | host1-to-host2 | 129 pings lost at one ping every 100 ms, traffic stopped for 13.12 to 14.383 s, request absent at destination |
| 24.542 | host1-to-mac-move-host | 129 pings lost at one ping every 100 ms, traffic stopped for 13.12 to 14.384 s, request absent at destination |
| 24.542 | mac-move-host-to-host1 | 122 pings lost at one ping every 100 ms, traffic stopped for 12.584 to 14.384 s, request absent at destination |
| 27.054 | switch2 log | interface,info peer-bond link down |
| 32.224 | switch2 log | interface,info peer-bond link up |
| 37.540 | recovery | full lab state after reboot of switch1: fail |
| 38.344 | switch1 log | interface,info peer-bond link up |
| 39.337 | switch1 log | interface,info host1 link down |
| 39.338 | switch1 log | interface,info host1 link up |
| 39.343 | switch1 log | interface,info host2 link down |
| 39.346 | switch1 log | interface,info host2 link up |
| 39.358 | host1-to-mac-move-host | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, reply absent at source |
| 39.382 | mac-move-host-to-host1 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, request absent at destination |
| 43.443 | recovery | full lab state after reboot of switch1: pass |
| 59.663 | state | Reboot the primary with one peer bond member down pass |
| 59.663 | step | Peer bond member eth5 restored |
| 59.680 | cable | switch1:eth5 set up |
| 59.680 | cable | switch1:eth5 up at both ends |
| 60.395 | switch2 log | interface,info ether6 link up (speed 10G, full duplex) |
| 60.545 | switch1 log | interface,info ether6 link up (speed 10G, full duplex) |
| 62.238 | host1-to-mac-move-host | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 67.726 | state | Peer bond member eth5 restored pass |
| 67.726 | step | Peer bond recovery |
| 70.726 | steps | last step ended |
| 72.242 | state | check after the steps: pass |
| 72.242 | state | Both peers run RouterOS 7.26rc2. pass |
| 72.242 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 72.242 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 72.242 | state | Both peers use the LACP bond as their peer port. pass |
| 72.242 | state | The surviving peer bond member forwards on both peers. pass |
| 72.242 | streams | measurement ended; captures wait for final replies |
| 72.753 | stopped | captures and streams stopped |
| 72.782 | switch1 log | script,info networka peer-bond-member-loss-and-primary-reboot end |
| 72.816 | switch2 log | script,info networka peer-bond-member-loss-and-primary-reboot end |
| 72.819 | switch log | marker 'networka peer-bond-member-loss-and-primary-reboot end' written on switch1, switch2 |
